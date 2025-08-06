import 'package:fitness_chat_application/services/network/api_service.dart';
import 'package:fitness_chat_application/services/network/api_list.dart';
import 'package:get/get.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;
import 'package:flutter/material.dart';

class ChatMessage {
  final String id;
  final String message;
  final String sender;
  final DateTime timestamp;
  final bool isMe;

  ChatMessage({
    required this.id,
    required this.message,
    required this.sender,
    required this.timestamp,
    required this.isMe,
  });
}

class ChatSession {
  final String sessionId;
  final String title;
  final String lastMessage;
  final DateTime lastMessageTime;
  final int messageCount;

  ChatSession({
    required this.sessionId,
    required this.title,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.messageCount,
  });

  factory ChatSession.fromJson(Map<String, dynamic> json) {
    return ChatSession(
      sessionId: json['sessionId'] ?? '',
      title: json['title'] ?? 'Chat',
      lastMessage: json['lastMessage'] ?? '',
      lastMessageTime: DateTime.tryParse(json['lastMessageTime'] ?? '') ?? DateTime.now(),
      messageCount: json['messageCount'] ?? 0,
    );
  }
}

class ChatController extends GetxController {
  late IO.Socket socket;
  final messages = <ChatMessage>[].obs;
  final chatSessions = <ChatSession>[].obs;
  final isConnected = false.obs;
  final isLoading = false.obs;
  final isTyping = false.obs;
  final isInChat = false.obs;
  final messageController = TextEditingController();
  
  // You can replace this with actual token from your auth system
  // Example: Get token from your auth controller or storage
  // String _authToken = Get.find<AuthController>().token;
  // or
  // String _authToken = GetStorage().read('auth_token');
  String _authToken = Api().localStorage.read("token");
  
  String get authToken => _authToken;
  
  void setAuthToken(String token) {
    _authToken = token;
    // Reconnect with new token if already connected
    if (isConnected.value) {
      reconnect();
    }
  }

  @override
  void onInit() {
    super.onInit();
    loadAllChatHistory();
  }

  void connectToSocket() {
    try {
      isLoading.value = true;
      
      // Use your computer's IP address instead of localhost
      socket = IO.io('http://192.168.100.138:3000', <String, dynamic>{
        'transports': ['websocket'],
        'autoConnect': false,
        'extraHeaders': {
          'Authorization': 'Bearer $authToken',
        },
      });

      socket.onConnect((_) {
        print('Connected to socket server');
        isConnected.value = true;
        isLoading.value = false;
      });

      socket.onDisconnect((_) {
        print('Disconnected from socket server');
        isConnected.value = false;
      });

      // Handle all backend events
      socket.on('message_received', (data) {
        print('Message received: $data');
        // Check if this is an assistant response format
        if (data is Map<String, dynamic> && 
            data.containsKey('message') && 
            data['message'] is Map<String, dynamic>) {
          _addAssistantMessage(data);
        } else {
          _addMessage(data);
        }
      });

      // Handle assistant response (backend emits this)
      socket.on('assistant_response', (data) {
        print('Assistant response received: $data');
        isTyping.value = false; // Stop typing indicator when response arrives
        _addAssistantMessage(data);
      });

      // Handle when backend starts generating response
      socket.on('generating_response', (data) {
        print('Backend is generating response...');
        isTyping.value = true; // Show typing indicator
      });

      socket.on('chat_history', (data) {
        print('Chat history received: $data');
        _loadChatHistory(data);
      });

      socket.on('typing_started', (data) {
        print('Typing started: $data');
        isTyping.value = true;
      });

      socket.on('typing_stopped', (data) {
        print('Typing stopped: $data');
        isTyping.value = false;
      });

      socket.on('auth_error', (data) {
        print('Authentication error: $data');
        isLoading.value = false;
        // Handle authentication error - maybe redirect to login
      });

      socket.onConnectError((error) {
        print('Connection error: $error');
        isLoading.value = false;
        // Retry connection after 3 seconds
        Future.delayed(const Duration(seconds: 3), () {
          if (!isConnected.value) {
            connectToSocket();
          }
        });
      });

      socket.onError((error) {
        print('Socket error: $error');
        isLoading.value = false;
      });

      socket.connect();
    } catch (e) {
      print('Error connecting to socket: $e');
      isLoading.value = false;
    }
  }


  void leaveChat() {
    if (socket.connected) {
      socket.emit('leave_chat');
      print('Leaving chat...');
    }
  }

  void startTyping() {
    if (socket.connected) {
      socket.emit('typing_started');
    }
  }

  void stopTyping() {
    if (socket.connected) {
      socket.emit('typing_stopped');
    }
  }

  Future<void> loadAllChatHistory() async {
    try {
      isLoading.value = true;
      print('Fetching all chat history...');
      
      final response = await Api().get(url: fetchAllChatHistory);
      
      if (response.statusCode == 200) {
        final data = response.data;
        print('Chat history response: $data');
        print('Response data type: ${data.runtimeType}');
        
        if (data is Map<String, dynamic>) {
          print('Response is a Map with keys: ${data.keys.toList()}');
          if (data.containsKey('data')) {
            final sessions = data['data'];
            print('Sessions data: $sessions');
            print('Sessions type: ${sessions.runtimeType}');
            if (sessions is List) {
              _loadChatSessions(sessions);
              print('Loaded ${sessions.length} chat sessions');
            }
          } else if (data.containsKey('chats')) {
            final sessions = data['chats'];
            print('Chats data: $sessions');
            if (sessions is List) {
              _loadChatSessions(sessions);
              print('Loaded ${sessions.length} chat sessions');
            }
          } else if (data.containsKey('sessions')) {
            final sessions = data['sessions'];
            print('Sessions data: $sessions');
            if (sessions is List) {
              _loadChatSessions(sessions);
              print('Loaded ${sessions.length} chat sessions');
            }
          } else {
            print('No data, chats, or sessions key found in response');
            print('Available keys: ${data.keys.toList()}');
          }
        } else if (data is List) {
          print('Response is a direct List');
          _loadChatSessions(data);
          print('Loaded ${data.length} chat sessions');
        } else {
          print('Unexpected response format: ${data.runtimeType}');
        }
      } else {
        print('Failed to fetch chat history: ${response.statusCode}');
        print('Error response: ${response.data}');
      }
    } catch (e) {
      print('Error fetching chat history: $e');
    } finally {
      isLoading.value = false;
      
      // Debug: If no sessions loaded, add a test session
      if (chatSessions.isEmpty) {
        print('No sessions loaded, adding test session');
        final testSession = ChatSession(
          sessionId: 'test_${DateTime.now().millisecondsSinceEpoch}',
          title: 'Test Chat Session',
          lastMessage: 'This is a test chat session to verify UI is working',
          lastMessageTime: DateTime.now(),
          messageCount: 5,
        );
        chatSessions.add(testSession);
        chatSessions.refresh();
        print('Added test session');
      }
    }
  }

  void _loadChatSessions(dynamic data) {
    print('Loading chat sessions with data: $data');
    if (data is List) {
      chatSessions.clear();
      print('Processing ${data.length} sessions');
      
      for (var sessionData in data) {
        print('Processing session: $sessionData');
        if (sessionData is Map<String, dynamic>) {
          try {
            final session = ChatSession.fromJson(sessionData);
            chatSessions.add(session);
            print('Added session: ${session.title}');
          } catch (e) {
            print('Error creating session from data: $e');
            print('Problematic data: $sessionData');
          }
        } else {
          print('Session data is not a Map: ${sessionData.runtimeType}');
        }
      }
      // Sort by last message time (newest first)
      chatSessions.sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));
      print('Total sessions loaded: ${chatSessions.length}');
      print('Sessions: ${chatSessions.map((s) => '${s.title}: ${s.messageCount} messages').toList()}');
      
      // Force UI update
      chatSessions.refresh();
    } else {
      print('Data is not a List: ${data.runtimeType}');
    }
  }

  void startNewChat() {
    isInChat.value = true;
    messages.clear();
    connectToSocket();
  }

  void backToChatList() {
    isInChat.value = false;
    if (socket.connected) {
      socket.disconnect();
    }
  }

  void reconnect() {
    if (socket.connected) {
      socket.disconnect();
    }
    connectToSocket();
  }

  void sendMessage() {
    if (messageController.text.trim().isEmpty) return;

    final message = messageController.text.trim();
    final messageData = {
      'message': message,
      'timestamp': DateTime.now().toIso8601String(),
    };

    // Add message to local list immediately
    _addLocalMessage(message);

    // Send message to server
    if (socket.connected) {
      socket.emit('send_message', messageData);
      // Stop typing indicator after sending
      stopTyping();
    } else {
      print('Socket not connected, cannot send message');
    }
    
    // Clear input field
    messageController.clear();
  }

  void _addLocalMessage(String message) {
    final chatMessage = ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      message: message,
      sender: 'user',
      timestamp: DateTime.now(),
      isMe: true,
    );
    messages.add(chatMessage);
  }

  void _loadChatHistory(dynamic data) {
    if (data is List) {
      messages.clear();
      for (var messageData in data) {
        if (messageData is Map<String, dynamic>) {
          // Handle both old format and new assistant response format
          if (messageData.containsKey('message') && messageData['message'] is Map<String, dynamic>) {
            // New format (assistant response)
            final nestedMessage = messageData['message'];
            final chatMessage = ChatMessage(
              id: messageData['sessionId'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
              message: nestedMessage['content'] ?? '',
              sender: nestedMessage['role'] ?? 'assistant',
              timestamp: DateTime.tryParse(nestedMessage['timestamp'] ?? '') ?? DateTime.now(),
              isMe: nestedMessage['role'] == 'user',
            );
            messages.add(chatMessage);
          } else {
            // Old format
            final chatMessage = ChatMessage(
              id: messageData['id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
              message: messageData['message'] ?? '',
              sender: messageData['sender'] ?? 'coach',
              timestamp: DateTime.tryParse(messageData['timestamp'] ?? '') ?? DateTime.now(),
              isMe: messageData['sender'] == 'user',
            );
            messages.add(chatMessage);
          }
        }
      }
      // Sort messages by timestamp
      messages.sort((a, b) => a.timestamp.compareTo(b.timestamp));
    }
  }

  void _addAssistantMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final messageData = data['message'];
      if (messageData is Map<String, dynamic>) {
        final chatMessage = ChatMessage(
          id: data['sessionId'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
          message: messageData['content'] ?? '',
          sender: messageData['role'] ?? 'assistant',
          timestamp: DateTime.tryParse(messageData['timestamp'] ?? '') ?? DateTime.now(),
          isMe: false, // Assistant messages are never from the user
        );
        messages.add(chatMessage);
        print('Added assistant message: ${chatMessage.message}');
      }
    }
  }

  void _addMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      // Handle both string message and nested message object
      String messageContent = '';
      String sender = 'coach';
      
      if (data['message'] is String) {
        // Simple string message
        messageContent = data['message'] ?? '';
        sender = data['sender'] ?? 'coach';
      } else if (data['message'] is Map<String, dynamic>) {
        // Nested message object (like assistant response)
        final messageData = data['message'];
        messageContent = messageData['content'] ?? '';
        sender = messageData['role'] ?? 'assistant';
      }
      
      final chatMessage = ChatMessage(
        id: data['id'] ?? data['sessionId'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
        message: messageContent,
        sender: sender,
        timestamp: DateTime.tryParse(data['timestamp'] ?? '') ?? DateTime.now(),
        isMe: sender == 'user',
      );
      messages.add(chatMessage);
      print('Added message: $messageContent');
    }
  }

  @override
  void onClose() {
    socket.disconnect();
    messageController.dispose();
    super.onClose();
  }
} 