/// App Assets Constants
/// This file contains all the asset paths used throughout the application
class AppAssets {
  // Private constructor to prevent instantiation
  AppAssets._();

  // Base paths
  static const String _imagesPath = 'assets/images/';

  // Background Images
  static const String background1 = '${_imagesPath}bg_1.png';
  static const String background2 = '${_imagesPath}bg_2.png';
  static const String background3 = '${_imagesPath}bg_3.jpg';
  static const String background4 = '${_imagesPath}bg-4.jpg';
  
  // Character Images
  static const String girlCharacter = '${_imagesPath}bg_girl.png';

  // Onboarding Images (for swiper)
  static const List<String> onboardingImages = [
    background1,
    background2,
    background3,
  ];

  // All Images List
  static const List<String> allImages = [
    background1,
    background2,
    background3,
    background4,
    girlCharacter,
  ];

  // Image Descriptions (for accessibility and documentation)
  static const Map<String, String> imageDescriptions = {
    background1: 'Background image 1 - Fitness theme',
    background2: 'Background image 2 - Health theme',
    background3: 'Background image 3 - Wellness theme',
    background4: 'Background image 4 - Additional theme',
    girlCharacter: 'Girl character - Fitness model',
  };

  // Get image description
  static String getImageDescription(String imagePath) {
    return imageDescriptions[imagePath] ?? 'Image';
  }

  // Validate if image exists in assets
  static bool isValidImage(String imagePath) {
    return allImages.contains(imagePath);
  }
} 