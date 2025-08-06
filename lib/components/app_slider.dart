import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_colors.dart';
import 'app_text.dart';

class AppSlider {
  // Basic Slider
  static Widget basic({
    required double value,
    required double min,
    required double max,
    required Function(double) onChanged,
    String? label,
    String? unit,
    Color? activeColor,
    Color? inactiveColor,
    Color? thumbColor,
    double trackHeight = 4,
    bool showValue = true,
    bool showLabel = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLabel && label != null) ...[
          Row(
            children: [
              Expanded(
                child: AppText.titleMedium(
                  text: label,
                ),
              ),
              if (showValue && unit != null)
                AppText.titleMedium(
                  text: '${value.toInt()} $unit',
                  fontWeight: FontWeight.w600,
                ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        SliderTheme(
          data: SliderTheme.of(Get.context!).copyWith(
            activeTrackColor: activeColor ?? AppColors.primary,
            inactiveTrackColor: inactiveColor ?? AppColors.background,
            thumbColor: thumbColor ?? AppColors.primary,
            overlayColor: (thumbColor ?? AppColors.primary).withOpacity(0.2),
            trackHeight: trackHeight,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  // Range Slider
  static Widget range({
    required RangeValues value,
    required double min,
    required double max,
    required Function(RangeValues) onChanged,
    String? label,
    String? unit,
    Color? activeColor,
    Color? inactiveColor,
    Color? thumbColor,
    double trackHeight = 4,
    bool showValue = true,
    bool showLabel = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLabel && label != null) ...[
          Row(
            children: [
              Expanded(
                child: AppText.titleMedium(
                  text: label,
                ),
              ),
              if (showValue && unit != null)
                AppText.titleMedium(
                  text: '${value.start.toInt()} - ${value.end.toInt()} $unit',
                  fontWeight: FontWeight.w600,
                ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        SliderTheme(
          data: SliderTheme.of(Get.context!).copyWith(
            activeTrackColor: activeColor ?? AppColors.primary,
            inactiveTrackColor: inactiveColor ?? AppColors.background,
            thumbColor: thumbColor ?? AppColors.primary,
            overlayColor: (thumbColor ?? AppColors.primary).withOpacity(0.2),
            trackHeight: trackHeight,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
          ),
          child: RangeSlider(
            values: value,
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  // Custom Slider with Steps
  static Widget stepped({
    required double value,
    required double min,
    required double max,
    required Function(double) onChanged,
    required int divisions,
    String? label,
    String? unit,
    Color? activeColor,
    Color? inactiveColor,
    Color? thumbColor,
    double trackHeight = 4,
    bool showValue = true,
    bool showLabel = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showLabel && label != null) ...[
          Row(
            children: [
              Expanded(
                child: AppText.titleMedium(
                  text: label,
                ),
              ),
              if (showValue && unit != null)
                AppText.titleMedium(
                  text: '${value.toInt()} $unit',
                  fontWeight: FontWeight.w600,
                ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        SliderTheme(
          data: SliderTheme.of(Get.context!).copyWith(
            activeTrackColor: activeColor ?? AppColors.primary,
            inactiveTrackColor: inactiveColor ?? AppColors.background,
            thumbColor: thumbColor ?? AppColors.primary,
            overlayColor: (thumbColor ?? AppColors.primary).withOpacity(0.2),
            trackHeight: trackHeight,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  // Vertical Slider
  static Widget vertical({
    required double value,
    required double min,
    required double max,
    required Function(double) onChanged,
    String? label,
    String? unit,
    Color? activeColor,
    Color? inactiveColor,
    Color? thumbColor,
    double trackHeight = 4,
    bool showValue = true,
    bool showLabel = true,
  }) {
    return Row(
      children: [
        if (showLabel && label != null) ...[
          Expanded(
            child: AppText.titleMedium(
              text: label,
            ),
          ),
          const SizedBox(width: 16),
        ],
        SizedBox(
          height: 200,
          child: RotatedBox(
            quarterTurns: 3,
            child: SliderTheme(
              data: SliderTheme.of(Get.context!).copyWith(
                activeTrackColor: activeColor ?? AppColors.primary,
                inactiveTrackColor: inactiveColor ?? AppColors.background,
                thumbColor: thumbColor ?? AppColors.primary,
                overlayColor: (thumbColor ?? AppColors.primary).withOpacity(0.2),
                trackHeight: trackHeight,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
              ),
              child: Slider(
                value: value,
                min: min,
                max: max,
                onChanged: onChanged,
              ),
            ),
          ),
        ),
        if (showValue && unit != null) ...[
          const SizedBox(width: 16),
          AppText.titleMedium(
            text: '${value.toInt()} $unit',
            fontWeight: FontWeight.w600,
          ),
        ],
      ],
    );
  }
} 