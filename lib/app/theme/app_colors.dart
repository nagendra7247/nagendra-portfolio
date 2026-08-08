import 'package:flutter/material.dart';

class AppColors {
  // Primary Navy
  static const Color primaryNavy = Color(0xFF123B6D);
  static const Color hoverNavy = Color(0xFF0D2F56);
  
  // Backgrounds
  static const Color background = Color(0xFFF7F8FA);
  static const Color card = Color(0xFFFFFFFF);
  static const Color footerBg = Color(0xFF172033);
  static const Color lightNavyBg = Color(0xFFEAF1F8);

  // Text
  static const Color textPrimary = Color(0xFF172033);
  static const Color textSecondary = Color(0xFF5F6B7A);
  static const Color textMuted = Color(0xFF7B8492);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textFooterSecondary = Color(0xFFD0D5DD);

  // Status & Borders
  static const Color border = Color(0xFFE4E7EC);
  static const Color timeline = Color(0xFFD0D5DD);
  static const Color success = Color(0xFF35D07F);
}

class AppTextStyles {
  static TextStyle heroHeading(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return TextStyle(
      fontSize: width >= 1024 ? 72 : (width >= 768 ? 56 : 40),
      fontWeight: FontWeight.w800,
      color: AppColors.textPrimary,
      letterSpacing: -1.5,
      height: 1.1,
      fontFamily: 'Inter',
    );
  }

  static TextStyle sectionHeading(BuildContext context, [bool? isDark]) {
    final width = MediaQuery.of(context).size.width;
    return TextStyle(
      fontSize: width >= 768 ? 40 : 32,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: -0.5,
      fontFamily: 'Inter',
    );
  }

  static const TextStyle body = TextStyle(
    fontSize: 16,
    color: AppColors.textSecondary,
    height: 1.6,
    fontFamily: 'Inter',
  );

  static const TextStyle button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    fontFamily: 'Inter',
  );
}
