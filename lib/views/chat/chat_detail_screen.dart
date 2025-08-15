import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../components/app_text.dart';
import '../../components/app_nav_bar.dart';
import '../../theme/app_colors.dart';
import '../../controllers/chat/chat_controller.dart';
import '../../modals/chatMessage_model.dart';
import 'dart:io';

class ChatDetailScreen extends StatelessWidget {
  final String chatId;
  final String chatTitle;
  
  const ChatDetailScreen({
    super.key,
    required this.chatId,
    required this.chatTitle,
  });

  @override
  Widget build(BuildContext context) {
    final ChatController chatController = Get.find<ChatController>();
    
    // Load chat messages when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      chatController.getChatMessages(chatId);
    });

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
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: const Icon(
                      Icons.arrow_back,
                      color: AppColors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppText.headlineMedium(
                      text: chatTitle,
                      textAlign: TextAlign.left,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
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
                child: Column(
                  children: [
                    // Messages List
                    Expanded(
                      child: _buildChatMessages(chatController),
                    ),
                    
                    // Typing Indicator
                    Obx(() => chatController.isTyping.value
                        ? _buildTypingIndicator()
                        : const SizedBox.shrink()),
                  ],
                ),
              ),
            ),

            // Bottom Navigation Bar
            const AppNavBar(currentIndex: 2),
          ],
        ),
      ),
    );
  }

  Widget _buildChatMessages(ChatController chatController) {
    return GetBuilder<ChatController>(
      builder: (controller) {
        if (controller.chatMessages == null && controller.messages.isEmpty) {
          return Center(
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
          );
        }

        // Use API messages if available, otherwise use local messages with proper role info
        final allMessages = <Message>[];
        
        if (controller.chatMessages?.chat?.messages != null) {
          // Use API messages which have proper role information
          allMessages.addAll(controller.chatMessages!.chat!.messages!);
        } else {
          // Use local messages with proper role information
          allMessages.addAll(controller.localMessages);
        }
        
        // Sort messages by timestamp to ensure proper order
        allMessages.sort((a, b) => (a.timestamp ?? DateTime.now())
            .compareTo(b.timestamp ?? DateTime.now()));

        if (allMessages.isEmpty) {
          return Center(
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
                  text: 'No Messages',
                  color: AppColors.textSecondary,
                ),
                const SizedBox(height: 8),
                AppText.bodyMedium(
                  text: 'This chat has no messages yet',
                  color: AppColors.textSecondary,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          reverse: true,
          itemCount: allMessages.length,
          itemBuilder: (context, index) {
            final message = allMessages[allMessages.length - 1 - index];
            return _buildMessageBubble(message);
          },
        );
      },
    );
  }

  Widget _buildMessageBubble(Message message) {
    // Check if this is a user message or assistant message
    final isUserMessage = message.role == 'user';
    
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
                  if (message.messageType == 'image' && message.imageUrl != null) ...[
                    Container(
                      width: 200,
                      height: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: message.imageUrl!.startsWith('http') 
                              ? NetworkImage(message.imageUrl!) 
                              : FileImage(File(message.imageUrl!)) as ImageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                  ],
                  AppText.bodyMedium(
                    text: message.content ?? '',
                    color: isUserMessage ? AppColors.white : AppColors.textPrimary,
                  ),
                  const SizedBox(height: 4),
                  AppText.bodySmall(
                    text: _formatMessageTime(message),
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

  String _formatMessageTime(Message message) {
    if (message.timestamp != null) {
      return _formatTime(message.timestamp!);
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