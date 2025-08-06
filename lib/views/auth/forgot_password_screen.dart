import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth/forgot_password_controller.dart';
import '../../components/app_text.dart';
import '../../components/app_text_field.dart';
import '../../components/app_button.dart';
import '../../theme/app_colors.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ForgotPasswordController controller =
        Get.put(ForgotPasswordController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back,
                      color: AppColors.white,
                      size: 24,
                    ),
                    onPressed: () => Get.back(),
                  ),
                  Expanded(
                    child: AppText.headlineMedium(
                      text: 'Forgot Password',
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 48), // Balance the layout
                ],
              ),
            ),

            // Enhanced Forgot Password Form
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(32),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppText.bodyMedium(
                        text:
                            'Enter your email address and we\'ll send you a verification code to reset your password.',
                        textAlign: TextAlign.center,
                        color: AppColors.textSecondary,
                      ),

                      const SizedBox(height: 32),

                      // Enhanced Email Field
                      AppTextField.email(
                        hintText: 'Enter your email address',
                        onChanged: (value) => controller.email.value = value,
                      ),

                      const SizedBox(height: 24),

                      // Enhanced Submit Button
                      AppButton.primary(
                        text: 'Send Reset Code',
                        onPressed: controller.sendResetEmail,
                        backgroundColor: AppColors.primary,
                        textColor: AppColors.white,
                        fontWeight: FontWeight.bold,
                        borderRadius: 16,
                        height: 56,
                        padding: const EdgeInsets.symmetric(
                            vertical: 16, horizontal: 32),
                      ),

                      const SizedBox(height: 14),

                      // Enhanced Back to Login Link
                      Center(
                        child: AppButton.text(
                          text: 'Back to Login',
                          onPressed: () => Get.back(),
                          textColor: AppColors.primary,     
                        ),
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