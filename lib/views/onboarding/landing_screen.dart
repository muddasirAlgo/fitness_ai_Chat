import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:carousel_slider/carousel_slider.dart';
import '../../controllers/onboarding/landing_controller.dart';
import '../../components/app_text.dart';
import '../../components/app_button.dart';
import '../../theme/app_colors.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    LandingController cont = Get.put(LandingController());
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // App Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: AppText.headlineMedium(
                text: 'HealthHub',
                textAlign: TextAlign.center,
              ),
            ),

            // Hero Image Carousel Section
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Carousel
                    Expanded(
                      child: CarouselSlider.builder(
                        carouselController: cont.carouselController,
                        itemCount: cont.onboardingImages.length,
                        itemBuilder: (context, index, realIndex) {
                          return buildCarouselItem(cont, index);
                        },
                        options: CarouselOptions(
                          height: double.infinity,
                          viewportFraction: 1.0,
                          enableInfiniteScroll: true,
                          autoPlay: true,
                          autoPlayInterval: const Duration(seconds: 4),
                          autoPlayAnimationDuration: const Duration(milliseconds: 800),
                          autoPlayCurve: Curves.fastOutSlowIn,
                          enlargeCenterPage: false,
                          onPageChanged: (index, reason) {
                            cont.onCarouselPageChanged(index);
                          },
                        ),
                      ),
                    ),
                    
                    // Dot Indicators
                    const SizedBox(height: 16),
                    Obx(() => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: cont.onboardingImages.asMap().entries.map((entry) {
                        return GestureDetector(
                          onTap: () => cont.onDotIndicatorTapped(entry.key),
                          child: Container(
                            width: 8,
                            height: 8,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: cont.currentIndex.value == entry.key
                                  ? AppColors.primary
                                  : AppColors.textSecondary.withOpacity(0.5),
                            ),
                          ),
                        );
                      }).toList(),
                    )),
                  ],
                ),
              ),
            ),

           

            const SizedBox(height: 12),

            // Call-to-Action Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: AppButton.secondary(
                text: 'Get Started',
                onPressed: () => cont.onGetStartedPressed(),
              ),
            ),

          

            // Footer Section
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Privacy Policy and Terms of Service
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppButton.text(
                        text: 'Privacy Policy',
                        onPressed: () {},
                        fontSize: 12,
                      ),
                      const Text(
                        ' | ',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 12,
                        ),
                      ),
                      AppButton.text(
                        text: 'Terms of Service',
                        onPressed: () {},
                        fontSize: 12,
                      ),
                      const Text(
                        ' | ',
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 12,
                        ),
                      ),
                      AppButton.text(
                        text: 'Help',
                        onPressed: () {},
                        fontSize: 12,
                      ),
                    ],
                  ),

             
                  // Social Media Icons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.flutter_dash, // Twitter-like icon
                          color: AppColors.white,
                          size: 20,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.camera_alt, // Instagram-like icon
                          color: AppColors.white,
                          size: 20,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.facebook, // Facebook icon
                          color: AppColors.white,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
               
                  // Copyright Text
                  AppText.label(
                    text: '@2024 HealthHub. All rights reserved.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCarouselItem(LandingController cont, int index) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.cardBackground,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.asset(
                cont.onboardingImages[index],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    decoration: BoxDecoration(
                      color: AppColors.background.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.image,
                        size: 80,
                        color: AppColors.primary,
                      ),
                    ),
                  );
                },
              ),
            ),
            
            // Gradient Overlay
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      AppColors.background.withOpacity(0.7),
                      AppColors.background.withOpacity(0.9),
                    ],
                  ),
                ),
              ),
            ),
            
            // Content Overlay
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  AppText.headlineSmall(
                    text: cont.onboardingTitles[index],
                    color: AppColors.white,
                  ),
                  const SizedBox(height: 8),
                  AppText.bodyMedium(
                    textAlign: TextAlign.center,
                    text: cont.onboardingDescriptions[index],
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
