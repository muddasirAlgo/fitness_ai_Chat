import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../components/app_text.dart';
import '../../components/app_text_field.dart';
import '../../components/app_button.dart';
import '../../theme/app_colors.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController controller = Get.find<AuthController>();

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
                      text: 'Sign Up',
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 48), // Balance the layout
                ],
              ),
            ),

            // Sign Up Form
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 20),

                      // Full Name Field
                      AppTextField.name(
                        hintText: 'Full Name',
                        onChanged: (value) => controller.fullName.value = value,
                      ),

                      const SizedBox(height: 16),

                      // Email Field
                      AppTextField.email(
                        hintText: 'Email',
                        onChanged: (value) => controller.email.value = value,
                      ),

                      const SizedBox(height: 16),

                      // Username Field
                      AppTextField.username(
                        hintText: 'Username',
                        onChanged: (value) => controller.username.value = value,
                      ),

                      const SizedBox(height: 16),

                      // Password Field
                      Obx(() => AppTextField.password(
                        hintText: 'Password',
                        onChanged: (value) => controller.password.value = value,
                        onToggleVisibility: controller.togglePasswordVisibility,
                        isVisible: controller.isPasswordVisible.value,
                      )),

                      const SizedBox(height: 16),

                      // Confirm Password Field
                      Obx(() => AppTextField.password(
                        hintText: 'Confirm Password',
                        onChanged: (value) => controller.confirmPassword.value = value,
                        onToggleVisibility: controller.toggleConfirmPasswordVisibility,
                        isVisible: controller.isConfirmPasswordVisible.value,
                      )),

                      const SizedBox(height: 32),

                      // Create Account Button
                      AppButton.primary(
                        text: 'Create Account',
                        onPressed: controller.signUp,
                      ),

                      const SizedBox(height: 14),

                      // Sign In Link
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppText.bodyMedium(
                            text: 'Already have an account? ',
                            color: AppColors.textSecondary,
                          ),
                          AppButton.text(
                            text: 'Sign In',
                            onPressed: () => Get.back(),
                            textColor: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),

                
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 