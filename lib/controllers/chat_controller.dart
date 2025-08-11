import 'package:fitness_chat_application/modals/chatMessage_model.dart' as chat_msg;
import 'package:fitness_chat_application/modals/getAll_chats_model.dart';
import 'package:fitness_chat_application/services/network/api_list.dart';
import 'package:fitness_chat_application/services/network/api_service.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:dio/dio.dart' as dio;
import 'dart:io';


class ChatController extends GetxController {
  final messages = <chat_msg.ChatMessage>[].obs;
  final localMessages = <chat_msg.Message>[].obs; // Store local messages with proper role info
  final isInChat = false.obs;
  final isTyping = false.obs;
  final isListening = false.obs; // For voice recording state
  final messageController = TextEditingController();
  String? currentSessionId;
  
  // Speech to text
  final SpeechToText _speechToText = SpeechToText();
  bool _speechEnabled = false;
  
  // Image picker
  final ImagePicker _imagePicker = ImagePicker();
  
  // Selected image path for prompt flow
  final selectedImagePath = RxString('');

  @override
  void onInit() {
    super.onInit();
    getAllChats();
    _initSpeechToText();
    _checkPermissions();
    _loadSessionId();
    print("currentSessionId: $currentSessionId");
  }

  void _loadSessionId() {
    // Load session ID from storage if available
    final storedSessionId = Api().localStorage.read('currentSessionId');
    if (storedSessionId != null) {
      currentSessionId = storedSessionId;
      print('Loaded session ID from storage: $currentSessionId');
    }
  }

  String _getContentType(String extension) {
    switch (extension.toLowerCase()) {
      case 'jpg':
      case 'jpeg':
        return 'image/jpeg';
      case 'png':
        return 'image/png';
      case 'gif':
        return 'image/gif';
      case 'webp':
        return 'image/webp';
      case 'bmp':
        return 'image/bmp';
      default:
        return 'image/jpeg'; // Default to JPEG
    }
  }

  Future<bool> _validateImageFile(File file, String extension) async {
    try {
      final bytes = await file.openRead(0, 8).first;
      
      // Check for common image file signatures
      switch (extension.toLowerCase()) {
        case 'jpg':
        case 'jpeg':
          // JPEG files start with FF D8 FF
          return bytes.length >= 3 && 
                 bytes[0] == 0xFF && 
                 bytes[1] == 0xD8 && 
                 bytes[2] == 0xFF;
        case 'png':
          // PNG files start with 89 50 4E 47 0D 0A 1A 0A
          return bytes.length >= 8 && 
                 bytes[0] == 0x89 && 
                 bytes[1] == 0x50 && 
                 bytes[2] == 0x4E && 
                 bytes[3] == 0x47;
        case 'gif':
          // GIF files start with GIF87a or GIF89a
          return bytes.length >= 6 && 
                 (bytes[0] == 0x47 && bytes[1] == 0x49 && bytes[2] == 0x46);
        case 'webp':
          // WebP files start with RIFF....WEBP
          return bytes.length >= 12 && 
                 bytes[0] == 0x52 && bytes[1] == 0x49 && 
                 bytes[2] == 0x46 && bytes[3] == 0x46;
        case 'bmp':
          // BMP files start with BM
          return bytes.length >= 2 && 
                 bytes[0] == 0x42 && bytes[1] == 0x4D;
        default:
          return true; // For unknown extensions, assume it's valid
      }
    } catch (e) {
      print('Error validating image file: $e');
      return false;
    }
  }

  Future<void> _checkPermissions() async {
    // Check microphone permission
    if (await Permission.microphone.status.isDenied) {
      print('Microphone permission not granted');
    }
    
    // Check photo library permission
    if (await Permission.photos.status.isDenied && 
        await Permission.storage.status.isDenied) {
      print('Photo library permission not granted');
    }
  }

  Future<bool> _requestPhotoPermission() async {
    // Try photos permission first (Android 13+)
    if (await Permission.photos.status.isGranted) {
      return true;
    }
    
    final photosStatus = await Permission.photos.request();
    if (photosStatus.isGranted) {
      return true;
    }
    
    // Fallback to storage permission (older Android versions)
    if (await Permission.storage.status.isGranted) {
      return true;
    }
    
    final storageStatus = await Permission.storage.request();
    if (storageStatus.isGranted) {
      return true;
    }
    
    // If both permissions are permanently denied, show settings dialog
    if (photosStatus.isPermanentlyDenied || storageStatus.isPermanentlyDenied) {
      _showPermissionSettingsDialog('Photo Library');
    }
    
    return false;
  }

  void _showPermissionSettingsDialog(String permissionName) {
    Get.dialog(
      AlertDialog(
        title: Text('Permission Required'),
        content: Text('$permissionName permission is required for this feature. Please enable it in app settings.'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Get.back();
              openAppSettings();
            },
            child: Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  void _showImagePromptDialog() {
    final promptController = TextEditingController();
    
    Get.dialog(
      AlertDialog(
        title: Text('Describe your image'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Please describe what you want to know about this image or what you\'d like the AI to help you with.'),
            SizedBox(height: 16),
            TextField(
              controller: promptController,
              decoration: InputDecoration(
                hintText: 'e.g., "What exercises can I do with this equipment?" or "Analyze my workout form"',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              autofocus: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              // Remove the image message if user cancels
              if (localMessages.isNotEmpty) {
                localMessages.removeLast();
                if (messages.isNotEmpty) {
                  messages.removeLast();
                }
                _saveLocalMessages();
                update();
              }
              selectedImagePath.value = '';
            },
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final prompt = promptController.text.trim();
              if (prompt.isNotEmpty && selectedImagePath.value.isNotEmpty) {
                Get.back();
                _sendImageWithPrompt(selectedImagePath.value, prompt);
              } else {
                Get.snackbar(
                  'Error',
                  'Please enter a prompt for the image',
                  snackPosition: SnackPosition.BOTTOM,
                );
              }
            },
            child: Text('Send'),
          ),
        ],
      ),
    );
  }

  Future<void> _sendImageWithPrompt(String imagePath, String prompt) async {
    print('_sendImageWithPrompt called with imagePath: $imagePath, prompt: $prompt');
    
    // Update the image message with the prompt
    if (localMessages.isNotEmpty) {
      final lastMessage = localMessages.last;
      if (lastMessage.messageType == 'image') {
        lastMessage.content = prompt;
        _saveLocalMessages();
        update();
        print('Updated image message with prompt');
      }
    }
    
    // Show typing indicator
    print('Setting isTyping to true');
    isTyping.value = true;
    
    try {
      print('Calling _sendImageToPersonalizedChat');
      // Upload image and send to personalized chat API with prompt
      await _sendImageToPersonalizedChat(imagePath, prompt);
      print('_sendImageToPersonalizedChat completed successfully');
    } catch (e) {
      print('Error sending image with prompt: $e');
      Get.snackbar(
        'Error',
        'Failed to send image with prompt',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      print('Setting isTyping to false');
      isTyping.value = false;
      selectedImagePath.value = ''; // Clear selected image
      print('Cleared selectedImagePath');
    }
  }

  Future<void> _initSpeechToText() async {
    _speechEnabled = await _speechToText.initialize(
      onError: (error) {
        print('Speech recognition error: $error');
        isListening.value = false;
      },
      onStatus: (status) {
        print('Speech recognition status: $status');
        if (status == 'done' || status == 'notListening') {
          isListening.value = false;
        }
      },
    );
    print('Speech recognition enabled: $_speechEnabled');
  }

  void startNewChat() async {
    isInChat.value = true;
    messages.clear();
    localMessages.clear();
    chatMessages = null; // Clear any existing chat messages
    
    // Clear any stored local messages for this session
    _clearStoredLocalMessages();
    
    // Call newChat API
    await _createNewChat();
  }

  void _clearStoredLocalMessages() {
    // Clear stored local messages for the current session
    if (currentSessionId != null) {
      Api().localStorage.remove('localMessages_$currentSessionId');
    }
  }

  void _saveLocalMessages() {
    // Save local messages to persistent storage
    if (currentSessionId != null && localMessages.isNotEmpty) {
      final messagesData = localMessages.map((msg) => {
        'role': msg.role,
        'content': msg.content,
        'timestamp': msg.timestamp?.toIso8601String(),
        'messageType': msg.messageType,
        'imageUrl': msg.imageUrl,
      }).toList();
      
      Api().localStorage.write('localMessages_$currentSessionId', messagesData);
    }
  }

  void _loadLocalMessages() {
    // Load local messages from persistent storage
    if (currentSessionId != null) {
      final messagesData = Api().localStorage.read('localMessages_$currentSessionId') as List?;
      if (messagesData != null) {
        localMessages.clear();
        for (var data in messagesData) {
          localMessages.add(chat_msg.Message(
            role: data['role'],
            content: data['content'],
            timestamp: data['timestamp'] != null ? DateTime.parse(data['timestamp']) : null,
            messageType: data['messageType'],
            imageUrl: data['imageUrl'],
          ));
        }
        update();
      }
    }
  }

  Future<void> _createNewChat() async {
    try {
      // Make API call to create new chat
      final response = await Api().post(
        {}, // Empty payload for new chat
        newChat,
      );

      if (response.statusCode == 201) {
        final data = response.data['chat']['sessionId'];
        print('New chat created successfully: $data');
        
        // Store the new chat session ID locally
        if (data != null) {
          currentSessionId = data;
          Api().localStorage.write('currentSessionId', currentSessionId);
        }
      } else {
        print('Error creating new chat: ${response.statusCode}');
        print('Error response: ${response.data}');
      }
    } catch (e) {
      print('Exception creating new chat: $e');
    }
  }

  void backToChatList() {
    isInChat.value = false;
  }

  void sendMessage() async {
    if (messageController.text.trim().isEmpty) return;
    final message = messageController.text.trim();
    
    // Check if there's a selected image waiting for a prompt
    if (selectedImagePath.value.isNotEmpty) {
      // Send image with the text prompt
      await _sendImageWithPrompt(selectedImagePath.value, message);
      messageController.clear();
      return;
    }
    
    // Add user message to local list immediately
    _addLocalMessage(message);
    messageController.clear();
    
    // Show typing indicator
    isTyping.value = true;
    
    // Send message to personalized chat API
    await _sendToPersonalizedChat(message);
    
    // Hide typing indicator
    isTyping.value = false;
  }

  Future<void> _sendToPersonalizedChat(String userMessage) async {
    try {
      // Check if session ID is available
      if (currentSessionId == null || currentSessionId!.isEmpty) {
        print('Error: No session ID available for text message');
        Get.snackbar(
          'Error',
          'No active chat session. Please start a new chat.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      
      // Prepare the payload
      final payload = {
        'prompt': userMessage,
        'sessionId': currentSessionId,
      };

      print('Sending text message to API with sessionId: $currentSessionId');

      // Make API call to personalized chat (without loading indicator)
      final response = await Api().post(
        payload,
        personalizedChat,
        isShowLoading: false,
      );

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['response'] != null) {
          _addAIResponse(data['response']);
        }
      } else {
        print('Error sending message: ${response.statusCode}');
        print('Error response: ${response.data}');
      }
    } catch (e) {
      print('Exception sending message: $e');
    }
  }

  void _addAIResponse(String aiResponse) {
    // Add AI response to local messages list for immediate display
    final aiMessage = chat_msg.ChatMessage(
      message: aiResponse,
    );
    messages.add(aiMessage);
    
    // Also add to localMessages with proper role info
    final localAIMessage = chat_msg.Message(
      role: 'assistant',
      content: aiResponse,
      timestamp: DateTime.now(),
      messageType: 'text',
      imageUrl: null,
    );
    localMessages.add(localAIMessage);
    
    // Also add to chatMessages if available
    if (chatMessages?.chat?.messages != null) {
      // Create a proper Message object for the AI response
      final apiMessage = chat_msg.Message(
        role: 'assistant',
        content: aiResponse,
        timestamp: DateTime.now(),
        messageType: 'text',
        imageUrl: null,
      );
      
      // Add to the messages list
      chatMessages!.chat!.messages!.add(apiMessage);
    }
    
    // Save local messages to persistent storage
    _saveLocalMessages();
    
    update(); // Update UI
  }

  void _addLocalMessage(String message) {
    final chatMessage = chat_msg.ChatMessage(
      message: message,
    );
    messages.add(chatMessage);
    
    // Also add to localMessages with proper role info
    final localUserMessage = chat_msg.Message(
      role: 'user',
      content: message,
      timestamp: DateTime.now(),
      messageType: 'text',
      imageUrl: null,
    );
    localMessages.add(localUserMessage);
    
    // Save local messages to persistent storage
    _saveLocalMessages();
    
    update(); // Update UI to show user message immediately
  }

  // Voice recording methods
  Future<void> startVoiceRecording() async {
    if (!_speechEnabled) {
      print('Speech recognition not available');
      Get.snackbar(
        'Error',
        'Speech recognition is not available on this device',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Request microphone permission
    if (await Permission.microphone.status.isGranted) {
      // Permission already granted
    } else {
      final status = await Permission.microphone.request();
      if (status != PermissionStatus.granted) {
        print('Microphone permission denied');
        if (status.isPermanentlyDenied) {
          _showPermissionSettingsDialog('Microphone');
        } else {
          Get.snackbar(
            'Permission Required',
            'Microphone permission is required for voice recording',
            snackPosition: SnackPosition.BOTTOM,
          );
        }
        return;
      }
    }

    try {
      isListening.value = true;
      await _speechToText.listen(
        onResult: (result) {
          if (result.finalResult) {
            final recognizedText = result.recognizedWords;
            if (recognizedText.isNotEmpty) {
              messageController.text = recognizedText;
              // Auto-stop recording after successful recognition
              stopVoiceRecording();
            }
          }
        },
        listenFor: const Duration(seconds: 30),
        pauseFor: const Duration(seconds: 3),
        partialResults: true,
        localeId: 'en_US',
      );
    } catch (e) {
      print('Error starting voice recording: $e');
      isListening.value = false;
      Get.snackbar(
        'Error',
        'Failed to start voice recording',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> stopVoiceRecording() async {
    try {
      await _speechToText.stop();
      isListening.value = false;
    } catch (e) {
      print('Error stopping voice recording: $e');
      isListening.value = false;
    }
  }

  // Image picking methods
  Future<void> pickImageFromGallery() async {
    try {
      // Request photo library permission
      final hasPermission = await _requestPhotoPermission();
      
      if (!hasPermission) {
        print('Photo library permission denied');
        Get.snackbar(
          'Permission Required',
          'Photo library permission is required to select images',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }

      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );

      if (image != null) {
        await _sendImageMessage(image.path);
      }
    } catch (e) {
      print('Error picking image: $e');
      Get.snackbar(
        'Error',
        'Failed to pick image from gallery',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> _sendImageMessage(String imagePath) async {
    // Add image message to local list immediately for UI feedback
    final imageMessage = chat_msg.Message(
      role: 'user',
      content: 'Image selected - waiting for prompt...',
      timestamp: DateTime.now(),
      messageType: 'image',
      imageUrl: imagePath,
    );
    localMessages.add(imageMessage);
    
    // Also add to messages list for compatibility
    final chatMessage = chat_msg.ChatMessage(
      message: 'Image selected - waiting for prompt...',
    );
    messages.add(chatMessage);
    
    // Save local messages to persistent storage
    _saveLocalMessages();
    
    update(); // Update UI to show image message immediately
    
    // Store the selected image path for later use
    selectedImagePath.value = imagePath;
    
    // Show prompt to user for the image
    _showImagePromptDialog();
  }

  Future<void> _sendImageToPersonalizedChat(String imagePath, [String? prompt]) async {
    try {
      print('Sending image to API with prompt: $prompt');
      print('Image path: $imagePath');
      print('Session ID: $currentSessionId');
      
      // Check if session ID is available
      if (currentSessionId == null || currentSessionId!.isEmpty) {
        print('Error: No session ID available');
        Get.snackbar(
          'Error',
          'No active chat session. Please start a new chat.',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      
      // Validate that the file exists and is readable
      final file = File(imagePath);
      if (!await file.exists()) {
        print('Error: Image file does not exist: $imagePath');
        Get.snackbar(
          'Error',
          'Selected image file not found',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      
      // Get file extension from the original image path
      final fileExtension = imagePath.split('.').last.toLowerCase();
      final contentType = _getContentType(fileExtension);
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      
      // Validate file extension
      if (!['jpg', 'jpeg', 'png', 'gif', 'webp', 'bmp'].contains(fileExtension)) {
        print('Error: Invalid file extension: $fileExtension');
        Get.snackbar(
          'Error',
          'Please select a valid image file (JPG, PNG, GIF, WebP, BMP)',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      
      print('File extension: $fileExtension');
      print('Content type: $contentType');
      print('File size: ${await file.length()} bytes');
      
      // Validate that the file is actually an image by checking file signature
      final isValidImage = await _validateImageFile(file, fileExtension);
      if (!isValidImage) {
        print('Error: File is not a valid image');
        Get.snackbar(
          'Error',
          'Selected file is not a valid image',
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
      
      // Create FormData for multipart upload using Dio
      final formData = dio.FormData.fromMap({
        'sessionId': currentSessionId,
        'image': await dio.MultipartFile.fromFile(
          imagePath,
          filename: 'image_$timestamp.$fileExtension',
          contentType: dio.DioMediaType.parse(contentType),
        ),
        if (prompt != null) 'prompt': prompt,
      });

      print('FormData created successfully');
      print('FormData fields: ${formData.fields}');
      print('FormData files: ${formData.files}');

      // Make API call to personalized chat with image and prompt
      final response = await Api().post(
        formData,
        personalizedChat,
        multipart: true,
        isShowLoading: false,
      );

      print('API Response Status: ${response.statusCode}');
      print('API Response Data: ${response.data}');

      if (response.statusCode == 200) {
        final data = response.data;
        if (data['response'] != null) {
          // Add AI response for the image
          _addAIResponse(data['response']);
          
          // Update the image message with the server response
          // Find the last image message and update it with server data
          if (localMessages.isNotEmpty) {
            final lastMessage = localMessages.last;
            if (lastMessage.messageType == 'image') {
              // Store the uploaded image URL if provided by server
              if (data['imageUrl'] != null) {
                lastMessage.imageUrl = data['imageUrl'];
              }
              // Update the message content if server provides additional info
              if (data['imageDescription'] != null) {
                lastMessage.content = data['imageDescription'];
              }
              print('Image uploaded successfully');
              update(); // Update UI with new data
            }
          }
        }
      } else {
        print('Error sending image: ${response.statusCode}');
        print('Error response: ${response.data}');
        Get.snackbar(
          'Error',
          'Failed to send image to server',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      print('Exception sending image: $e');
      Get.snackbar(
        'Error',
        'Network error while sending image',
        snackPosition: SnackPosition.BOTTOM,
      );
      rethrow;
    }
  }


  GetAllChats? allChats;
  void getAllChats() async {
    final response = await Api().get(url: fetchAllChatHistory);
    if (response.statusCode == 200) {
      allChats = GetAllChats.fromJson(response.data);
      print("allChats: ${allChats?.chats?.length}");
      update(); // Update UI with GetBuilder
    } else {
      print("error: ${response.statusCode}");
    }
  }

  chat_msg.ChatMessage? chatMessages;
  void getChatMessages(String chatId) async {
    print("chatId: $chatId");
    // Set current session ID for this chat
    currentSessionId = chatId;
    
    // Load local messages for this chat session
    _loadLocalMessages();
    
    final response = await Api().get(url: "$fetchChatMessages/$chatId");
    if (response.statusCode == 200) {
      chatMessages = chat_msg.ChatMessage.fromJson(response.data);
      print("chatMessages: ${chatMessages?.message}");
      update(); // Update UI with GetBuilder
    } else {
      print("error: ${response.statusCode}");
    }
  }

    @override
  void onClose() {
    messageController.dispose();
    _speechToText.stop();
    super.onClose();
  }
}
