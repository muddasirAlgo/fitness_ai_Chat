import 'package:fitness_chat_application/controllers/auth/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../components/app_text.dart';
import '../../components/app_button.dart';
import '../../components/app_nav_bar.dart';
import '../../theme/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late AuthController authController;

  @override
  void initState() {
    super.initState();
    authController = Get.put(AuthController());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              child: AppText.headlineMedium(
                text: 'Settings',
                textAlign: TextAlign.center,
              ),
            ),

            // Settings Content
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
                    const SizedBox(height: 20),
                    
                    // Settings options
                    Expanded(
                      child: Column(
                        children: [
                          _buildSettingItem(
                            icon: Icons.person_outline,
                            title: 'Edit Profile',
                            subtitle: 'Update your personal information',
                            onTap: () async {
                              // Fetch user profile data before navigating to edit profile
                              await authController.checkAndFetchUserProfile();
                              // Navigate to create profile screen for editing
                              Get.toNamed('/create-profile');
                            },
                          ),
                          _buildSettingItem(
                            icon: Icons.notifications_outlined,
                            title: 'Notifications',
                            subtitle: 'Manage your notification preferences',
                            onTap: () {
                              // Navigate to notifications
                            },
                          ),
                          _buildSettingItem(
                            icon: Icons.security_outlined,
                            title: 'Privacy & Security',
                            subtitle: 'Manage your privacy settings',
                            onTap: () {
                              // Navigate to privacy settings
                            },
                          ),
                          _buildSettingItem(
                            icon: Icons.help_outline,
                            title: 'Help & Support',
                            subtitle: 'Get help and contact support',
                            onTap: () {
                              // Navigate to help
                            },
                          ),
                          _buildSettingItem(
                            icon: Icons.password,
                            title: 'Change Password',
                            subtitle: 'Change your password with simple steps',
                            onTap: () {
                              // Navigate to change password screen
                              Get.toNamed('/change-password');
                            },
                          ),
                          const Spacer(),
                          
                          // Logout button
                          AppButton.secondary(
                            text: 'Logout',
                            onPressed: () {
                              // Add logout functionality
                              Get.dialog(
                                AlertDialog(
                                  backgroundColor: AppColors.cardBackground,
                                  title: AppText.headlineSmall(
                                    text: 'Logout',
                                    textAlign: TextAlign.center,
                                  ),
                                  content: AppText.bodyMedium(
                                    text: 'Are you sure you want to logout?',
                                    textAlign: TextAlign.center,
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Get.back(),
                                      child: AppText.bodyMedium(
                                        text: 'Cancel',
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    AppButton.primary(
                                      text: 'Logout',
                                      onPressed: () async {
                                       await authController.userLogout();
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Navigation Bar
            const AppNavBar(currentIndex: 3),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: AppColors.primary,
                  size: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText.titleMedium(
                        text: title,
                      ),
                      const SizedBox(height: 4),
                      AppText.bodySmall(
                        text: subtitle,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: AppColors.textSecondary,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
} 