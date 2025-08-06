import 'package:fitness_chat_application/components/app_text.dart';
import 'package:fitness_chat_application/controllers/auth/auth_controller.dart';
import 'package:fitness_chat_application/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

Widget buildDatePickerSection(AuthController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText.titleMedium(
          text: 'Date of Birth',
        ),
        const SizedBox(height: 12),
        Obx(() => Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.primary.withOpacity(0.3),
            ),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: () {
                  final newDate = DateTime(
                    controller.selectedDate.value.year,
                    controller.selectedDate.value.month - 1,
                    controller.selectedDate.value.day,
                  );
                  if (newDate.isAfter(DateTime(1900))) {
                    controller.updateSelectedDate(newDate);
                  }
                },
                icon: const Icon(
                  Icons.chevron_left,
                  color: AppColors.white,
                ),
              ),
              Expanded(
                child: AppText.titleLarge(
                  text: '${getMonthName(controller.selectedDate.value.month)} ${controller.selectedDate.value.year}',
                  textAlign: TextAlign.center,
                ),
              ),
              IconButton(
                onPressed: () {
                  final newDate = DateTime(
                    controller.selectedDate.value.year,
                    controller.selectedDate.value.month + 1,
                    controller.selectedDate.value.day,
                  );
                  if (newDate.isBefore(DateTime.now())) {
                    controller.updateSelectedDate(newDate);
                  }
                },
                icon: const Icon(
                  Icons.chevron_right,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        )),
        const SizedBox(height: 8),
        Center(
          child: Container(
            width: 40,
            height: 40,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: AppText.titleLarge(
                text: '${controller.selectedDate.value.day}',
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

    String getMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }