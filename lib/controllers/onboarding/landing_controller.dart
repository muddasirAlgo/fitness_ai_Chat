import 'package:get/get.dart';
import 'package:carousel_slider/carousel_controller.dart'; // Import this
import '../../constants/app_assets.dart';

class LandingController extends GetxController {
  // Correct type for CarouselController
  final CarouselSliderController carouselController = CarouselSliderController();

  final RxInt currentIndex = 0.obs;

  final List<String> onboardingImages = AppAssets.onboardingImages;

  final List<String> onboardingTitles = [
    'Transform Your Health Journey',
    'Track Your Fitness Progress',
    'Monitor Your Nutrition Goals',
  ];

  final List<String> onboardingDescriptions = [
    'Start your fitness journey with personalized workouts and expert guidance',
    'Monitor your progress with detailed analytics and achievement tracking',
    'Achieve your nutrition goals with smart meal planning and tracking',
  ];

  void onGetStartedPressed() {
    Get.toNamed('/login');
  }

  void onCarouselPageChanged(int index) {
    currentIndex.value = index;
  }

  void onDotIndicatorTapped(int index) {
    carouselController.animateToPage(index);
  }
}
