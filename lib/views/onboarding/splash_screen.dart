import 'package:fitness_chat_application/services/network/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/onboarding/splash_controller.dart';
import '../../components/app_text.dart';
import '../../theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late SplashController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(SplashController());
    _loadResources();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _loadResources() async {
    Future.delayed(const Duration(seconds: 3), () {
      final localStorage = Api().localStorage;
      final isFirstLaunch = localStorage.read("is_first_launch") ?? true;
      if (isFirstLaunch) {
        localStorage.write("is_first_launch", false);
        Get.offAllNamed('/landing');
      } else {
        if (localStorage.read("token") == null) {
          Get.offAllNamed('/login');
        } else {
          Get.offAllNamed('/home');
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // App Icon/Logo
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Icon(
                Icons.favorite,
                size: 60,
                color: AppColors.white,
              ),
            ),
            
            const SizedBox(height: 40),
            
            // App Name
            AppText.displayLarge(
              text: 'HealthHub',
            ),
            
            const SizedBox(height: 16),
            
            // Tagline
            AppText.bodyLarge(
              text: 'Your Health, Your Journey',
              color: AppColors.textSecondary,
            ),
            
            const SizedBox(height: 60),
            
            // Loading indicator
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              strokeWidth: 3,
            ),
          ],
        ),
      ),
    );
  }
} 