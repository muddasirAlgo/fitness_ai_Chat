import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth/forgot_password_controller.dart';
import '../../components/app_text.dart';
import '../../components/app_text_field.dart';
import '../../components/app_button.dart';
import '../../theme/app_colors.dart';

class SetNewPasswordScreen extends StatelessWidget {
  const SetNewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ForgotPasswordController controller = Get.find<ForgotPasswordController>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button
            Container(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Get.back(),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: AppColors.white,
                      size: 24,
                    ),
                  ),
                  Expanded(
                    child: AppText.headlineMedium(
                      text: 'Set New Password',
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 48), // Balance the layout
                ],
              ),
            ),

            // Set New Password Form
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
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 14),

                    // New Password Field
                    Obx(() => AppTextField.password(
                      hintText: 'New Password',
                      onChanged: (value) => controller.newPassword.value = value,
                      onToggleVisibility: controller.toggleNewPasswordVisibility,
                      isVisible: controller.isNewPasswordVisible.value,
                    )),

                    const SizedBox(height: 16),

                    // Confirm Password Field
                    Obx(() => AppTextField.password(
                      hintText: 'Confirm New Password',
                      onChanged: (value) => controller.confirmPassword.value = value,
                      onToggleVisibility: controller.toggleConfirmPasswordVisibility,
                      isVisible: controller.isConfirmPasswordVisible.value,
                    )),

                    const SizedBox(height: 24),

                    // Password Requirements
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.background.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.primary.withOpacity(0.2),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.info_outline,
                                color: AppColors.primary,
                                size: 16,
                              ),
                              const SizedBox(width: 8),
                              AppText.titleSmall(
                                text: 'Password Requirements',
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          AppText.bodySmall(
                            text: 'Your password must be at least 8 characters long and include a mix of letters, numbers, and symbols.',
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),

                    const Spacer(),

                    // Update Password Button
                    AppButton.primary(
                      text: 'Update Password',
                      onPressed: controller.updatePassword,
                    ),

                
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 