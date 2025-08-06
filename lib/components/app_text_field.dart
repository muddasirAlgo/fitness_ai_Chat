import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_colors.dart';

class AppTextField {
  // Basic Text Field
  static Widget basic({
    required String hintText,
    required Function(String) onChanged,
    TextEditingController? controller,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
    Widget? prefixIcon,
    String? Function(String?)? validator,
    int? maxLines = 1,
    int? maxLength,
    List<TextInputFormatter>? inputFormatters,
    bool enabled = true,
    bool readOnly = false,
    VoidCallback? onTap,
    FocusNode? focusNode,
    EdgeInsetsGeometry? contentPadding,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
        ),
      ),
      child: TextFormField(
        controller: controller,
        onChanged: onChanged,
        keyboardType: keyboardType,
        obscureText: obscureText,
        validator: validator,
        maxLines: maxLines,
        maxLength: maxLength,
        inputFormatters: inputFormatters,
        enabled: enabled,
        readOnly: readOnly,
        onTap: onTap,
        focusNode: focusNode,
        style: const TextStyle(
          color: AppColors.white,
          fontFamily: 'sans-serif',
        ),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: const TextStyle(
            color: AppColors.textSecondary,
            fontFamily: 'sans-serif',
          ),
          border: InputBorder.none,
          contentPadding: contentPadding ?? const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          suffixIcon: suffixIcon,
          prefixIcon: prefixIcon,
        ),
      ),
    );
  }

  // Email Text Field
  static Widget email({
    required String hintText,
    required Function(String) onChanged,
    TextEditingController? controller,
    String? Function(String?)? validator,
    bool enabled = true,
  }) {
    return basic(
      hintText: hintText,
      onChanged: onChanged,
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      validator: validator,
      enabled: enabled,
      prefixIcon: const Icon(
        Icons.email_outlined,
        color: AppColors.textSecondary,
        size: 20,
      ),
    );
  }

  // Password Text Field
  static Widget password({
    required String hintText,
    required Function(String) onChanged,
    required VoidCallback onToggleVisibility,
    required bool isVisible,
    TextEditingController? controller,
    String? Function(String?)? validator,
    bool enabled = true,
  }) {
    return basic(
      hintText: hintText,
      onChanged: onChanged,
      controller: controller,
      obscureText: !isVisible,
      validator: validator,
      enabled: enabled,
      prefixIcon: const Icon(
        Icons.lock_outline,
        color: AppColors.textSecondary,
        size: 20,
      ),
      suffixIcon: IconButton(
        onPressed: onToggleVisibility,
        icon: Icon(
          isVisible ? Icons.visibility_off : Icons.visibility,
          color: AppColors.textSecondary,
          size: 20,
        ),
      ),
    );
  }

  // Name Text Field
  static Widget name({
    required String hintText,
    required Function(String) onChanged,
    TextEditingController? controller,
    String? Function(String?)? validator,
    bool enabled = true,
  }) {
    return basic(
      hintText: hintText,
      onChanged: onChanged,
      controller: controller,
      keyboardType: TextInputType.name,
      validator: validator,
      enabled: enabled,
      prefixIcon: const Icon(
        Icons.person_outline,
        color: AppColors.textSecondary,
        size: 20,
      ),
    );
  }

  // Username Text Field
  static Widget username({
    required String hintText,
    required Function(String) onChanged,
    TextEditingController? controller,
    String? Function(String?)? validator,
    bool enabled = true,
  }) {
    return basic(
      hintText: hintText,
      onChanged: onChanged,
      controller: controller,
      keyboardType: TextInputType.text,
      validator: validator,
      enabled: enabled,
      prefixIcon: const Icon(
        Icons.account_circle_outlined,
        color: AppColors.textSecondary,
        size: 20,
      ),
    );
  }

  // Number Text Field
  static Widget number({
    required String hintText,
    required Function(String) onChanged,
    TextEditingController? controller,
    String? Function(String?)? validator,
    bool enabled = true,
  }) {
    return basic(
      hintText: hintText,
      onChanged: onChanged,
      controller: controller,
      keyboardType: TextInputType.number,
      validator: validator,
      enabled: enabled,
      prefixIcon: const Icon(
        Icons.numbers,
        color: AppColors.textSecondary,
        size: 20,
      ),
    );
  }

  // Phone Text Field
  static Widget phone({
    required String hintText,
    required Function(String) onChanged,
    TextEditingController? controller,
    String? Function(String?)? validator,
    bool enabled = true,
  }) {
    return basic(
      hintText: hintText,
      onChanged: onChanged,
      controller: controller,
      keyboardType: TextInputType.phone,
      validator: validator,
      enabled: enabled,
      prefixIcon: const Icon(
        Icons.phone_outlined,
        color: AppColors.textSecondary,
        size: 20,
      ),
    );
  }

  // Search Text Field
  static Widget search({
    required String hintText,
    required Function(String) onChanged,
    TextEditingController? controller,
    VoidCallback? onClear,
    bool enabled = true,
  }) {
    return basic(
      hintText: hintText,
      onChanged: onChanged,
      controller: controller,
      enabled: enabled,
      prefixIcon: const Icon(
        Icons.search,
        color: AppColors.textSecondary,
        size: 20,
      ),
      suffixIcon: controller?.text.isNotEmpty == true
          ? IconButton(
              onPressed: onClear,
              icon: const Icon(
                Icons.clear,
                color: AppColors.textSecondary,
                size: 20,
              ),
            )
          : null,
    );
  }

  // Multi-line Text Field
  static Widget multiLine({
    required String hintText,
    required Function(String) onChanged,
    TextEditingController? controller,
    String? Function(String?)? validator,
    int maxLines = 3,
    bool enabled = true,
  }) {
    return basic(
      hintText: hintText,
      onChanged: onChanged,
      controller: controller,
      validator: validator,
      maxLines: maxLines,
      enabled: enabled,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
    );
  }
} 