import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../components/app_text.dart';
import '../../components/app_text_field.dart';
import '../../components/app_button.dart';
import '../../theme/app_colors.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  late AuthController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<AuthController>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: AppColors.white,
          ),
          onPressed: () => Get.back(),
        ),
        title: AppText.headlineSmall(
          text: 'Change Password',
          color: AppColors.white,
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),

              // Instructions
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText.titleMedium(
                      text: 'Password Requirements',
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                    const SizedBox(height: 8),
                    AppText.bodySmall(
                      text: '• At least 8 characters long\n• One uppercase letter\n• One lowercase letter\n• One number\n• One special character',
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Old Password Field
              Obx(() => AppTextField.password(
                    hintText: 'Current Password',
                    onChanged: controller.updateOldPassword,
                    onToggleVisibility: controller.toggleOldPasswordVisibility,
                    isVisible: controller.isOldPasswordVisible.value,
                    controller: controller.oldPasswordController,
                  )),

              const SizedBox(height: 16),

              // New Password Field
              Obx(() => AppTextField.password(
                    hintText: 'New Password',
                    onChanged: controller.updateNewPassword,
                    onToggleVisibility: controller.toggleNewPasswordVisibility,
                    isVisible: controller.isNewPasswordVisible.value,
                    controller: controller.newPasswordController,
                  )),

              const SizedBox(height: 16),

              // Confirm Password Field
              Obx(() => AppTextField.password(
                    hintText: 'Confirm New Password',
                    onChanged: controller.updateConfirmNewPassword,
                    onToggleVisibility: controller.toggleConfirmNewPasswordVisibility,
                    isVisible: controller.isConfirmNewPasswordVisible.value,
                    controller: controller.confirmNewPasswordController,
                  )),

              const SizedBox(height: 32),

              // Change Password Button
              Obx(() => AppButton.primary(
                    text: controller.isChangingPassword.value
                        ? 'Changing Password...'
                        : 'Change Password',
                    onPressed: controller.isChangingPassword.value
                        ? () {}
                        : controller.changePassword,
                  )),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
} 