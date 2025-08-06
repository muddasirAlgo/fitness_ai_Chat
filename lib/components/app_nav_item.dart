  import 'package:fitness_chat_application/components/app_text.dart';
import 'package:fitness_chat_application/theme/app_colors.dart';
import 'package:flutter/material.dart';

Widget buildNavItem(IconData icon, String label, bool isSelected) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isSelected ? AppColors.primary : AppColors.white,
          size: 24,
        ),
        const SizedBox(height: 4),
        AppText.label(
          text: label,
          color: isSelected ? AppColors.primary : AppColors.white,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ],
    );
  }