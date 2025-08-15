import 'package:fitness_chat_application/modals/chatMessage_model.dart'
    as chat_msg;
import 'package:fitness_chat_application/modals/getAll_chats_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../components/app_text.dart';
import '../../components/app_nav_bar.dart';
import '../../theme/app_colors.dart';
import '../../controllers/chat/chat_controller.dart';
import 'dart:io';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ChatController chatController = Get.put(ChatController());
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Obx(() => chatController.isInChat.value
                      ? GestureDetector(
                          onTap: chatController.backToChatList,
                          child: const Icon(
                            Icons.arrow_back,
                            color: AppColors.white,
                            size: 24,
                          ),
                        )
                      : const SizedBox.shrink()),
                  Expanded(
                    child: AppText.headlineMedium(
                      text: chatController.isInChat.value ? 'Chat' : 'Chats',
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Obx(() => !chatController.isInChat.value
                      ? GestureDetector(
                          onTap: chatController.startNewChat,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: AppColors.white,
                              size: 20,
                            ),
                          ),
                        )
                      : const SizedBox.shrink()),
                ],
              ),
            ),

            // Chat Content
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: Obx(() {
                  if (chatController.isInChat.value) {
                    return _buildChatView(chatController);
                  } else {
                    return _buildChatListView(chatController);
                  }
                }),
              ),
            ),

            // Bottom Navigation Bar
            const AppNavBar(currentIndex: 2),
          ],
        ),
      ),
    );
  }

  Widget _buildChatListView(ChatController chatController) {
    return Column(
      children: [
        const SizedBox(height: 20),

        // Chat List with GetBuilder
        GetBuilder<ChatController>(
          builder: (controller) {
            if (controller.allChats == null) {
              return Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // const CircularProgressIndicator(
                      //   color: AppColors.primary,
                      // ),
                      // const SizedBox(height: 16),
                      AppText.bodyMedium(
                        text: 'Loading chats...',
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ),
              );
            } else if (controller.allChats!.chats == null ||
                controller.allChats!.chats!.isEmpty) {
              return Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.chat_bubble_outline,
                        size: 80,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(height: 16),
                      AppText.titleLarge(
                        text: 'No Chats Yet',
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(height: 8),
                      AppText.bodyMedium(
                        text: 'Start a conversation with your fitness coach',
                        color: AppColors.textSecondary,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    controller.getAllChats();
                  },
                  color: AppColors.primary,
                  child: ListView.builder(
                    itemCount: controller.allChats!.chats!.length,
                    itemBuilder: (context, index) {
                      final chat = controller.allChats!.chats![index];
                      return GestureDetector(
                        onTap: () {
                          Get.toNamed('/chat-detail', parameters: {
                            'chatId': chat.id ?? '',
                            'chatTitle': chat.title ?? 'Chat',
                          });
                        },
                        child: _buildChatTile(chat),
                      );
                    },
                  ),
                ),
              );
            }
          },
        ),
      ],
    );
  }

  Widget _buildChatTile(Chat chat) {
    return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.fitness_center,
                    color: AppColors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.titleMedium(
                        text: _truncateTitle(chat.title ?? 'Untitled Chat'),
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                      const SizedBox(height: 4),
                      AppText.bodySmall(
                        text: _formatTime(chat.createdAt ?? DateTime.now()),
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: AppText.bodySmall(
                    text: '${chat.totalMessages ?? 0}',
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            if (chat.messages != null && chat.messages!.isNotEmpty) ...[
              const SizedBox(height: 8),
              AppText.bodyMedium(
                text: chat.messages!.last.content ?? 'No message content',
                color: AppColors.textSecondary,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      );
    }

  Widget _buildChatView(ChatController chatController) {
    return Column(
      children: [
        const SizedBox(height: 20),

        // Messages List
        GetBuilder<ChatController>(
          builder: (controller) {
            if (controller.chatMessages == null &&
                controller.messages.isEmpty &&
                controller.localMessages.isEmpty) {
              return Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.chat_bubble_outline,
                        size: 80,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(height: 16),
                      AppText.titleLarge(
                        text: 'Start New Chat',
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(height: 8),
                      AppText.bodyMedium(
                        text: 'Type a message to begin your conversation',
                        color: AppColors.textSecondary,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return Expanded(
                child: Column(
                  children: [
                    // Messages List
                    Expanded(
                      child: ListView.builder(
                        reverse: true,
                        itemCount: _getMessageCount(controller),
                                          itemBuilder: (context, index) {
                    final message = _getMessageAtIndex(controller, index);
                    return _buildMessageBubbleDynamic(message);
                  },
                      ),
                    ),
                    
                    // Typing Indicator
                    Obx(() => controller.isTyping.value
                        ? _buildTypingIndicator()
                        : const SizedBox.shrink()),
                    
                    // Voice Recording Indicator
                    Obx(() => controller.isListening.value
                        ? _buildVoiceRecordingIndicator()
                        : const SizedBox.shrink()),
                  ],
                ),
              );
            }
          },
        ),

        const SizedBox(height: 16),

        // Typing Indicator (removed socket functionality)

        // Message Input
        _buildMessageInput(chatController),
      ],
    );
  }

  Widget _buildMessageBubbleDynamic(dynamic message) {
    // Check if this is a user message or assistant message
    String role;
    String content;
    String? imageUrl;
    String? timestamp;
    String messageType;
    
    if (message is chat_msg.Message) {
      // Handle Message object from API
      role = message.role ?? 'user';
      content = message.content ?? '';
      imageUrl = message.imageUrl;
      timestamp = message.timestamp?.toIso8601String();
      messageType = message.messageType ?? 'text';
    } else if (message is Map<String, dynamic>) {
      // Handle dynamic map (local messages)
      role = (message['role'] as String?) ?? 'user';
      content = (message['content'] as String?) ?? '';
      imageUrl = message['imageUrl'] as String?;
      timestamp = message['timestamp'] as String?;
      messageType = (message['messageType'] as String?) ?? 'text';
    } else {
      // Fallback
      role = 'user';
      content = '';
      imageUrl = null;
      timestamp = null;
      messageType = 'text';
    }
    
    final isUserMessage = role == 'user';
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: isUserMessage ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUserMessage) ...[
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.smart_toy,
                color: AppColors.white,
                size: 16,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUserMessage ? AppColors.primary : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(20).copyWith(
                  bottomLeft: isUserMessage ? const Radius.circular(20) : const Radius.circular(4),
                  bottomRight: isUserMessage ? const Radius.circular(4) : const Radius.circular(20),
                ),
                border: isUserMessage ? null : Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (messageType == 'image' && imageUrl != null) ...[
                    Container(
                      width: 200,
                      height: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: imageUrl.startsWith('http') 
                              ? NetworkImage(imageUrl) 
                              : FileImage(File(imageUrl)) as ImageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  AppText.bodyMedium(
                    text: content,
                    color: isUserMessage ? AppColors.white : AppColors.textPrimary,
                  ),
                  const SizedBox(height: 4),
                  AppText.bodySmall(
                    text: _formatDynamicMessageTime(timestamp),
                    color: isUserMessage ? AppColors.white.withOpacity(0.7) : AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
          if (isUserMessage) ...[
            const SizedBox(width: 8),
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person,
                color: AppColors.white,
                size: 16,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMessageBubbleFromAPI(Message message) {
    // Check if this is a user message or assistant message
    final isUserMessage = message.role == Role.USER;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
            isUserMessage ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUserMessage) ...[
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.fitness_center,
                color: AppColors.white,
                size: 16,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUserMessage
                    ? AppColors.primary
                    : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(20).copyWith(
                  bottomLeft: isUserMessage
                      ? const Radius.circular(20)
                      : const Radius.circular(4),
                  bottomRight: isUserMessage
                      ? const Radius.circular(4)
                      : const Radius.circular(20),
                ),
                border:
                    isUserMessage ? null : Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (message.messageType == MessageType.IMAGE &&
                      message.imageUrl != null) ...[
                    Container(
                      width: 200,
                      height: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: NetworkImage(message.imageUrl!),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  AppText.bodyMedium(
                    text: message.content ?? '',
                    color:
                        isUserMessage ? AppColors.white : AppColors.textPrimary,
                  ),
                  const SizedBox(height: 4),
                  AppText.bodySmall(
                    text: _formatAPIMessageTime(message),
                    color: isUserMessage
                        ? AppColors.white.withOpacity(0.7)
                        : AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
          if (isUserMessage) ...[
            const SizedBox(width: 8),
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person,
                color: AppColors.white,
                size: 16,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMessageBubble(chat_msg.ChatMessage message) {
    // Check if this is a user message or assistant message
    final isUserMessage = message.chat?.messages?.first.role == 'user' ||
        (message.chat?.messages == null && message.message != null);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
            isUserMessage ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUserMessage) ...[
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.fitness_center,
                color: AppColors.white,
                size: 16,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUserMessage
                    ? AppColors.primary
                    : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(20).copyWith(
                  bottomLeft: isUserMessage
                      ? const Radius.circular(20)
                      : const Radius.circular(4),
                  bottomRight: isUserMessage
                      ? const Radius.circular(4)
                      : const Radius.circular(20),
                ),
                border:
                    isUserMessage ? null : Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.bodyMedium(
                    text: message.message ?? '',
                    color:
                        isUserMessage ? AppColors.white : AppColors.textPrimary,
                  ),
                  const SizedBox(height: 4),
                  AppText.bodySmall(
                    text: _formatMessageTime(message),
                    color: isUserMessage
                        ? AppColors.white.withOpacity(0.7)
                        : AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
          if (isUserMessage) ...[
            const SizedBox(width: 8),
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.person,
                color: AppColors.white,
                size: 16,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMessageInput(ChatController chatController) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          // Voice recording button
          Obx(() => GestureDetector(
            onTap: chatController.isListening.value 
                ? chatController.stopVoiceRecording 
                : chatController.startVoiceRecording,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: chatController.isListening.value 
                    ? AppColors.primary.withOpacity(0.2)
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: Icon(
                chatController.isListening.value 
                    ? Icons.mic 
                    : Icons.mic_none,
                color: chatController.isListening.value 
                    ? AppColors.primary 
                    : AppColors.textSecondary,
                size: 20,
              ),
            ),
          )),
          const SizedBox(width: 8),
          
          // Image picker button
          GestureDetector(
            onTap: chatController.pickImageFromGallery,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.image,
                color: AppColors.textSecondary,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 8),
          
          // Text input field
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Image selected indicator
                Obx(() => chatController.selectedImagePath.value.isNotEmpty
                    ? Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        margin: const EdgeInsets.only(bottom: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.image,
                              size: 16,
                              color: AppColors.primary,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Image selected - Type your prompt',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      )
                    : const SizedBox.shrink()),
                TextField(
                  controller: chatController.messageController,
                  decoration: InputDecoration(
                    hintText: chatController.selectedImagePath.value.isNotEmpty 
                        ? 'Describe your image...' 
                        : 'Type a message...',
                    border: InputBorder.none,
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                  maxLines: null,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => chatController.sendMessage(),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          
          // Send button
          GestureDetector(
            onTap: chatController.sendMessage,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.send,
                color: AppColors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _truncateTitle(String title) {
    if (title.length <= 40) {
      return title;
    }
    return '${title.substring(0, 40)}...';
  }

  int _getMessageCount(ChatController controller) {
    int count = 0;
    
    // Add API messages count
    if (controller.chatMessages?.chat?.messages != null) {
      count += controller.chatMessages!.chat!.messages!.length;
    } else {
      // Use local messages with proper role info
      count += controller.localMessages.length;
    }
    
    return count;
  }

  dynamic _getMessageAtIndex(ChatController controller, int index) {
    // Use API messages if available, otherwise use local messages with proper role info
    final allMessages = <dynamic>[];
    
    if (controller.chatMessages?.chat?.messages != null) {
      allMessages.addAll(controller.chatMessages!.chat!.messages!);
    } else {
      allMessages.addAll(controller.localMessages);
    }
    
    // Return the message at the specified index
    if (allMessages.isNotEmpty && index < allMessages.length) {
      return allMessages[allMessages.length - 1 - index];
    }
    
    return null;
  }

  String _formatDynamicMessageTime(String? timestamp) {
    if (timestamp != null) {
      final dateTime = DateTime.tryParse(timestamp);
      if (dateTime != null) {
        return _formatTime(dateTime);
      }
    }
    return 'Just now';
  }

  String _formatAPIMessageTime(Message message) {
    if (message.timestamp != null) {
      return _formatTime(message.timestamp!);
    }
    return 'Just now';
  }

  String _formatMessageTime(chat_msg.ChatMessage message) {
    if (message.chat?.messages?.first.timestamp != null) {
      return _formatTime(message.chat!.messages!.first.timestamp!);
    }
    return 'Just now';
  }

  Widget _buildTypingIndicator() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // AI Icon
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.smart_toy,
              color: AppColors.white,
              size: 16,
            ),
          ),
          const SizedBox(width: 8),
          
          // Typing bubble with animated dots
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(20).copyWith(
                bottomLeft: const Radius.circular(4),
                bottomRight: const Radius.circular(20),
              ),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText.bodyMedium(
                  text: 'AI thinking',
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 8),
                _buildAnimatedDots(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVoiceRecordingIndicator() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Voice recording bubble
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(20).copyWith(
                bottomLeft: const Radius.circular(20),
                bottomRight: const Radius.circular(4),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.mic,
                  color: AppColors.white,
                  size: 16,
                ),
                const SizedBox(width: 8),
                AppText.bodyMedium(
                  text: 'Listening...',
                  color: AppColors.white,
                ),
                const SizedBox(width: 8),
                _buildAnimatedDots(),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // User Icon
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              color: AppColors.white,
              size: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedDots() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildDot(0),
        const SizedBox(width: 4),
        _buildDot(1),
        const SizedBox(width: 4),
        _buildDot(2),
      ],
    );
  }

  Widget _buildDot(int index) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 600 + (index * 200)),
      builder: (context, value, child) {
        return Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: AppColors.textSecondary.withOpacity(0.3 + (value * 0.7)),
            shape: BoxShape.circle,
          ),
        );
      },
    );
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }
}
