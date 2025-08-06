import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import '../../controllers/auth/forgot_password_controller.dart';
import '../../components/app_text.dart';
import '../../components/app_button.dart';
import '../../theme/app_colors.dart';

class OtpVerificationScreen extends StatelessWidget {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ForgotPasswordController controller = Get.put(ForgotPasswordController());
    final String email = Get.arguments ?? '';
    debugPrint("Email : $email");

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
                    child:  AppText.headlineMedium(
                      text: 'Reset Password',
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 48), // Balance the layout
                ],
              ),
            ),

            // OTP Verification Form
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
                    

                    // Instructions
                    AppText.headlineMedium(
                      text: 'Enter the code',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 16),

                    AppText.bodyMedium(
                      text: 'We sent a verification code to your email. Please enter it below.',
                      textAlign: TextAlign.center,
                      color: AppColors.textSecondary,
                    ),

                    const SizedBox(height: 40),

                    // OTP Input Fields
                    Pinput(
                      length: 6,
                      onCompleted: (pin) {
                        controller.updateOTPCode(pin);
                      },
                      onChanged: (value) {
                        controller.updateOTPCode(value);
                      },
                      defaultPinTheme: PinTheme(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: AppColors.primary.withOpacity(0.3),
                          ),
                        ),
                        textStyle: const TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'sans-serif',
                        ),
                      ),
                      focusedPinTheme: PinTheme(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: AppColors.primary,
                            width: 2,
                          ),
                        ),
                        textStyle: const TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'sans-serif',
                        ),
                      ),
                      submittedPinTheme: PinTheme(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: AppColors.background,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(
                            color: AppColors.primary,
                          ),
                        ),
                        textStyle: const TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'sans-serif',
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Timer
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Minutes
                        Column(
                          children: [
                            Center(
                              child: Obx(() => AppText.titleLarge(
                                text: controller.minutes.value.toString().padLeft(2, '0'),
                                color: AppColors.white,
                              )),
                            ),
                            const SizedBox(height: 8),
                            AppText.label(
                              text: 'Minutes',
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),

                        const SizedBox(width: 20),

                        // Seconds
                        Column(
                          children: [
                            Center(
                              child: Obx(() => AppText.titleLarge(
                                text: controller.seconds.value.toString().padLeft(2, '0'),
                                color: AppColors.white,
                              )),
                            ),
                            const SizedBox(height: 8),
                            AppText.label(
                              text: 'Seconds',
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Resend Code
                    Center(
                      child: Obx(() => AppButton.text(
                        text: 'Resend Code',
                        onPressed: controller.canResend.value ? controller.resendOTP : () {},
                        textColor: controller.canResend.value 
                            ? AppColors.primary 
                            : AppColors.textSecondary,
                        fontSize: 14,
                      )),
                    ),

                    const Spacer(),

                    // Verify Button
                    AppButton.primary(
                      text: 'Verify',
                      onPressed: () => controller.verifyOTP(email: controller.email.value, otp: controller.otpCode.value),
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