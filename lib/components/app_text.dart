import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class AppText {
  // Display Text Styles
  static Widget displayLarge({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 32,
        fontWeight: fontWeight ?? FontWeight.bold,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget displayMedium({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 28,
        fontWeight: fontWeight ?? FontWeight.bold,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget displaySmall({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 24,
        fontWeight: fontWeight ?? FontWeight.bold,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Headline Text Styles
  static Widget headlineLarge({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 22,
        fontWeight: fontWeight ?? FontWeight.w600,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget headlineMedium({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 20,
        fontWeight: fontWeight ?? FontWeight.w600,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget headlineSmall({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 18,
        fontWeight: fontWeight ?? FontWeight.w600,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Title Text Styles
  static Widget titleLarge({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 16,
        fontWeight: fontWeight ?? FontWeight.w600,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget titleMedium({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 14,
        fontWeight: fontWeight ?? FontWeight.w500,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget titleSmall({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 12,
        fontWeight: fontWeight ?? FontWeight.w500,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Body Text Styles
  static Widget bodyLarge({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 16,
        fontWeight: fontWeight ?? FontWeight.normal,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget bodyMedium({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textPrimary,
        fontSize: 14,
        fontWeight: fontWeight ?? FontWeight.normal,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  static Widget bodySmall({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textSecondary,
        fontSize: 12,
        fontWeight: fontWeight ?? FontWeight.normal,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }

  // Label Text Styles
  static Widget label({
    required String text,
    Color? color,
    TextAlign? textAlign,
    FontWeight? fontWeight,
    int? maxLines,
    TextOverflow? overflow,
  }) {
    return Text(
      text,
      style: TextStyle(
        color: color ?? AppColors.textSecondary,
        fontSize: 10,
        fontWeight: fontWeight ?? FontWeight.normal,
        fontFamily: 'sans-serif',
      ),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
} 