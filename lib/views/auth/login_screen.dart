import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../components/app_text.dart';
import '../../components/app_text_field.dart';
import '../../components/app_button.dart';
import '../../theme/app_colors.dart';
import '../../constants/app_assets.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController controller = Get.put(AuthController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.background,
              AppColors.background.withOpacity(0.8),
              AppColors.cardBackground,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Enhanced Header with Icon
              Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // App Icon
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppColors.primary,
                            AppColors.primary.withOpacity(0.8),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: AppColors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(height: 16),
                    AppText.displaySmall(
                      text: 'HealthTrack',
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.bold,
                    ),
                    const SizedBox(height: 8),
                    AppText.bodyMedium(
                      text: 'Your journey to wellness starts here',
                      textAlign: TextAlign.center,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),

              // Enhanced Background Image Card
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                height: 240,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Stack(
                    children: [
                      // Background Image with Animation
                      Positioned.fill(
                        child: Hero(
                          tag: 'login_background',
                          child: Image.asset(
                            AppAssets.background4,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      AppColors.primary.withOpacity(0.4),
                                      AppColors.secondary.withOpacity(0.8),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      // Enhanced Gradient Overlay
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                AppColors.background.withOpacity(0.2),
                                AppColors.background.withOpacity(0.6),
                                AppColors.background.withOpacity(0.9),
                              ],
                            ),
                          ),
                        ),
                      ),
                      // Floating Elements
                      Positioned(
                        top: 20,
                        right: 20,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(20),
                          ),
                                                     child: AppText.bodySmall(
                             text: 'NEW',
                             color: AppColors.white,
                             fontWeight: FontWeight.bold,
                           ),
                        ),
                      ),
                      // Enhanced Text Overlay
                      Positioned(
                        bottom: 30,
                        left: 25,
                        right: 25,
                        child: Column(
                          children: [
                            AppText.headlineSmall(
                              text: 'EMOTIONAL SUCCESS WEED',
                              textAlign: TextAlign.center,
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                            ),
                            const SizedBox(height: 8),
                            AppText.bodySmall(
                              text: 'Transform your life with mindful wellness',
                              textAlign: TextAlign.center,
                              color: AppColors.white.withOpacity(0.9),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // Enhanced Login Form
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
                        const SizedBox(height: 10),
                        
                        // Welcome Text
                        AppText.headlineSmall(
                          text: 'Welcome Back!',
                          textAlign: TextAlign.center,
                          fontWeight: FontWeight.bold,
                        ),
                        const SizedBox(height: 8),
                        AppText.bodyMedium(
                          text: 'Sign in to continue your wellness journey',
                          textAlign: TextAlign.center,
                          color: AppColors.textSecondary,
                        ),
                        const SizedBox(height: 24),

                        // Username/Email Field
                        AppTextField.basic(
                          hintText: 'Username or Email',
                          onChanged: (value) => controller.email.value = value,
                          prefixIcon: const Icon(
                            Icons.person_outline,
                            color: AppColors.textSecondary,
                            size: 20,
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        ),

                        const SizedBox(height: 16),

                        // Password Field
                        Obx(() => AppTextField.password(
                          hintText: 'Password',
                          onChanged: (value) => controller.password.value = value,
                          onToggleVisibility: controller.togglePasswordVisibility,
                          isVisible: controller.isPasswordVisible.value,
                        )),

                        const SizedBox(height: 20),

                        // Enhanced Login Button
                        AppButton.primary(
                          text: 'Sign In',
                          onPressed: controller.login,
                          backgroundColor: AppColors.primary,
                          textColor: AppColors.white,
                          fontWeight: FontWeight.bold,
                          borderRadius: 16,
                          height: 56,
                          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
                        ),

                        const SizedBox(height: 16),

                        // Forgot Password Link with Icon
                        Center(
                          child: AppButton.text(
                            text: 'Forgot Password?',
                            onPressed: () => Get.toNamed('/forgot-password'),
                            textColor: AppColors.primary,
                            icon: const Icon(
                              Icons.help_outline,
                              color: AppColors.primary,
                              size: 18,
                            ),
                          ),
                        ),

                        

                        // Enhanced Sign Up Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppText.bodyMedium(
                              text: "Don't have an account? ",
                              color: AppColors.textSecondary,
                            ),
                            AppButton.text(
                              text: 'Sign Up',
                              onPressed: () => Get.toNamed('/signup'),
                              textColor: AppColors.primary,
                              fontWeight: FontWeight.bold,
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
      ),
    );
  }
} 