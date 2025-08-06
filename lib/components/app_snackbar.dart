import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_colors.dart';

class AppSnackbar {
  static void showSuccess({
    required String title,
    required String message,
    Duration duration = const Duration(seconds: 2),
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.primary.withOpacity(0.2),
      colorText: AppColors.textPrimary,
      duration: duration,
      borderRadius: 12,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      icon: const Icon(
        Icons.error,
        color: AppColors.primary,
        size: 20,
      ),
    );
  }

  static void showError({
    required String title,
    required String message,
    Duration duration = const Duration(seconds: 2),
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.redColor.withOpacity(0.2),
      colorText: AppColors.textPrimary,
      duration: duration,
      borderRadius: 12,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      icon:  const Icon(
        Icons.error,
        color: AppColors.redColor,
        size: 20,
      ),
    );
  }

  static void showInfo({
    required String title,
    required String message,
    Duration duration = const Duration(seconds: 2),
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.yellow.withOpacity(0.2),
      colorText: AppColors.textPrimary,
      duration: duration,
      borderRadius: 12,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      icon: const Icon(
        Icons.error,
        color: AppColors.yellow,
        size: 20,
      ),
    );
  }

  static void showWarning({
    required String title,
    required String message,
    Duration duration = const Duration(seconds: 2),
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.TOP,
      backgroundColor: AppColors.primary.withOpacity(0.2),
      colorText: AppColors.textPrimary,
      duration: duration,
      borderRadius: 12,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      icon: const Icon(
        Icons.error,
        color: AppColors.primary,
        size: 20,
      ),
    );
  }
}
