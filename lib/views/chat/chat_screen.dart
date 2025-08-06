
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../components/app_text.dart';
import '../../components/app_nav_bar.dart';
import '../../theme/app_colors.dart';
import '../../controllers/chat_controller.dart';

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
        
        // Loading State
        Obx(() {
          print('UI Update - isLoading: ${chatController.isLoading.value}, sessions: ${chatController.chatSessions.length}');
          if (chatController.isLoading.value) {
            return Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: 16),
                    AppText.bodyMedium(
                      text: 'Loading chats...',
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            );
          } else if (chatController.chatSessions.isEmpty) {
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
                  chatController.loadAllChatHistory();
                },
                color: AppColors.primary,
                child: ListView.builder(
                  itemCount: chatController.chatSessions.length,
                  itemBuilder: (context, index) {
                    final session = chatController.chatSessions[index];
                    return _buildChatSessionTile(session);
                  },
                ),
              ),
            );
          }
        }),
      ],
    );
  }

  Widget _buildChatSessionTile(ChatSession session) {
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
                      text: session.title,
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 4),
                    AppText.bodySmall(
                      text: _formatTime(session.lastMessageTime),
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: AppText.bodySmall(
                  text: '${session.messageCount}',
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
          if (session.lastMessage.isNotEmpty) ...[
            const SizedBox(height: 8),
            AppText.bodyMedium(
              text: session.lastMessage,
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
        
        // Connection Status
        Obx(() => chatController.isLoading.value
            ? Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
                      ),
                    ),
                    const SizedBox(width: 8),
                    AppText.bodySmall(
                      text: 'Connecting...',
                      color: AppColors.primary,
                    ),
                  ],
                ),
              )
            : chatController.isConnected.value
                ? Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        AppText.bodySmall(
                          text: 'Connected',
                          color: Colors.green,
                        ),
                      ],
                    ),
                  )
                : Container(
                    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        AppText.bodySmall(
                          text: 'Disconnected',
                          color: Colors.red,
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: chatController.reconnect,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: AppText.bodySmall(
                              text: 'Retry',
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )),
        
        const SizedBox(height: 16),
        
        // Messages List
        Obx(() => chatController.messages.isEmpty
            ? Expanded(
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
              )
            : Expanded(
                child: ListView.builder(
                  reverse: true,
                  itemCount: chatController.messages.length,
                  itemBuilder: (context, index) {
                    final message = chatController.messages[chatController.messages.length - 1 - index];
                    return _buildMessageBubble(message);
                  },
                ),
              )),
        
        const SizedBox(height: 16),
        
        // Typing Indicator
        Obx(() => chatController.isTyping.value
            ? Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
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
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: AppColors.textSecondary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: AppColors.textSecondary,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: AppColors.textSecondary,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            : const SizedBox.shrink()),
        
        // Message Input
        _buildMessageInput(chatController),
      ],
    );
  }

  Widget _buildMessageBubble(ChatMessage message) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: message.isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!message.isMe) ...[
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
                color: message.isMe ? AppColors.primary : AppColors.cardBackground,
                borderRadius: BorderRadius.circular(20).copyWith(
                  bottomLeft: message.isMe ? const Radius.circular(20) : const Radius.circular(4),
                  bottomRight: message.isMe ? const Radius.circular(4) : const Radius.circular(20),
                ),
                border: message.isMe ? null : Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.bodyMedium(
                    text: message.message,
                    color: message.isMe ? AppColors.white : AppColors.textPrimary,
                  ),
                  const SizedBox(height: 4),
                  AppText.bodySmall(
                    text: _formatTime(message.timestamp),
                    color: message.isMe ? AppColors.white.withOpacity(0.7) : AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ),
          if (message.isMe) ...[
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
          Expanded(
            child: TextField(
              controller: chatController.messageController,
              decoration: const InputDecoration(
                hintText: 'Type a message...',
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              maxLines: null,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => chatController.sendMessage(),
              onChanged: (text) {
                if (text.isNotEmpty) {
                  chatController.startTyping();
                } else {
                  chatController.stopTyping();
                }
              },
            ),
          ),
          const SizedBox(width: 8),
          Obx(() => GestureDetector(
            onTap: chatController.isConnected.value ? chatController.sendMessage : null,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: chatController.isConnected.value ? AppColors.primary : AppColors.textSecondary,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.send,
                color: AppColors.white,
                size: 20,
              ),
            ),
          )),
        ],
      ),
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