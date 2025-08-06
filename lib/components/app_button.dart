import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppButton {
  // Primary Button
  static Widget primary({
    required String text,
    required VoidCallback onPressed,
    bool isLoading = false,
    bool isFullWidth = true,
    double? width,
    double? height,
    EdgeInsetsGeometry? padding,
    double borderRadius = 12,
    Color? backgroundColor,
    Color? textColor,
    double? fontSize,
    FontWeight? fontWeight,
    Widget? icon,
    bool iconBeforeText = true,
  }) {
    Widget buttonContent = isLoading
        ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null && iconBeforeText) ...[
                icon,
                const SizedBox(width: 8),
              ],
              Text(
                text,
                style: TextStyle(
                  color: textColor ?? AppColors.white,
                  fontSize: fontSize ?? 16,
                  fontWeight: fontWeight ?? FontWeight.w600,
                  fontFamily: 'sans-serif',
                ),
              ),
              if (icon != null && !iconBeforeText) ...[
                const SizedBox(width: 8),
                icon,
              ],
            ],
          );

    Widget button = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? AppColors.primary,
        foregroundColor: textColor ?? AppColors.white,
        elevation: 0,
        padding: padding ?? const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        minimumSize: Size(width ?? 0, height ?? 48),
      ),
      child: buttonContent,
    );

    return isFullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }

  // Secondary Button
  static Widget secondary({
    required String text,
    required VoidCallback onPressed,
    bool isLoading = false,
    bool isFullWidth = true,
    double? width,
    double? height,
    EdgeInsetsGeometry? padding,
    double borderRadius = 12,
    Color? backgroundColor,
    Color? textColor,
    double? fontSize,
    FontWeight? fontWeight,
    Widget? icon,
    bool iconBeforeText = true,
  }) {
    Widget buttonContent = isLoading
        ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null && iconBeforeText) ...[
                icon,
                const SizedBox(width: 8),
              ],
              Text(
                text,
                style: TextStyle(
                  color: textColor ?? AppColors.white,
                  fontSize: fontSize ?? 16,
                  fontWeight: fontWeight ?? FontWeight.w600,
                  fontFamily: 'sans-serif',
                ),
              ),
              if (icon != null && !iconBeforeText) ...[
                const SizedBox(width: 8),
                icon,
              ],
            ],
          );

    Widget button = OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: textColor ?? AppColors.white,
        side: const BorderSide(color: AppColors.buttonBorder, width: 1),
        backgroundColor: backgroundColor ?? AppColors.buttonSecondary,
        padding: padding ?? const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        minimumSize: Size(width ?? 0, height ?? 48),
      ),
      child: buttonContent,
    );

    return isFullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }

  // Text Button
  static Widget text({
    required String text,
    required VoidCallback onPressed,
    bool isLoading = false,
    Color? textColor,
    double? fontSize,
    FontWeight? fontWeight,
    Widget? icon,
    bool iconBeforeText = true,
  }) {
    Widget buttonContent = isLoading
        ? const SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null && iconBeforeText) ...[
                icon,
                const SizedBox(width: 8),
              ],
              Text(
                text,
                style: TextStyle(
                  color: textColor ?? AppColors.white,
                  fontSize: fontSize ?? 14,
                  fontWeight: fontWeight ?? FontWeight.normal,
                  fontFamily: 'sans-serif',
                ),
              ),
              if (icon != null && !iconBeforeText) ...[
                const SizedBox(width: 8),
                icon,
              ],
            ],
          );

    return TextButton(
      onPressed: isLoading ? null : onPressed,
      child: buttonContent,
    );
  }

  // Icon Button
  static Widget icon({
    required IconData icon,
    required VoidCallback onPressed,
    bool isLoading = false,
    double? size,
    Color? iconColor,
    Color? backgroundColor,
    double borderRadius = 12,
    EdgeInsetsGeometry? padding,
  }) {
    Widget buttonContent = isLoading
        ? SizedBox(
            width: size ?? 24,
            height: size ?? 24,
            child: const CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
            ),
          )
        : Icon(
            icon,
            color: iconColor ?? AppColors.white,
            size: size ?? 24,
          );

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.primary,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: IconButton(
        onPressed: isLoading ? null : onPressed,
        padding: padding ?? const EdgeInsets.all(12),
        icon: buttonContent,
      ),
    );
  }

  // Floating Action Button
  static Widget floating({
    required IconData icon,
    required VoidCallback onPressed,
    bool isLoading = false,
    Color? backgroundColor,
    Color? iconColor,
    double? size,
  }) {
    return FloatingActionButton(
      onPressed: isLoading ? null : onPressed,
      backgroundColor: backgroundColor ?? AppColors.primary,
      child: isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
              ),
            )
          : Icon(
              icon,
              color: iconColor ?? AppColors.white,
              size: size ?? 24,
            ),
    );
  }

  // Social Login Button
  static Widget social({
    required String text,
    required IconData icon,
    required VoidCallback onPressed,
    Color backgroundColor = Colors.white,
    Color textColor = Colors.black87,
    bool isLoading = false,
    bool isFullWidth = true,
  }) {
    Widget buttonContent = isLoading
        ? const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.black87),
            ),
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: textColor,
                size: 20,
              ),
              const SizedBox(width: 12),
              Text(
                text,
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'sans-serif',
                ),
              ),
            ],
          );

    Widget button = ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        elevation: 1,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 32),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: buttonContent,
    );

    return isFullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }
} 