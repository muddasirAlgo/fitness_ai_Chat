import 'package:get/get.dart';
import '../../routes/app_routes.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _navigateToLanding();
  }

  void _navigateToLanding() async {
    // Wait for 3 seconds
    await Future.delayed(const Duration(seconds: 3));
    
    // Navigate to landing screen
    Get.offAllNamed(AppRoutes.landing);
  }
} 