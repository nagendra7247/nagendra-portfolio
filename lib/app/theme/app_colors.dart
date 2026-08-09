import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Primary background: Warm Ivory
  static const Color primaryBackground = Color(0xFFF5F1EA);
  // Secondary background: Slightly deeper ivory
  static const Color secondaryBackground = Color(0xFFEAE3D8);
  // Primary dark: Charcoal
  static const Color primaryDark = Color(0xFF171717);
  // Secondary dark: Lighter charcoal
  static const Color secondaryDark = Color(0xFF2B2926);
  // Accent: Muted Gold/Brown
  static const Color accent = Color(0xFF8A6A45);
  // Light accent
  static const Color lightAccent = Color(0xFFB79A73);
  
  static const Color textPrimary = Color(0xFF171717);
  static const Color textSecondary = Color(0xFF68635D);
  static const Color white = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFDED9D1);
}

class AppTextStyles {
  static TextStyle heading(BuildContext context, {double fontSize = 32, Color? color}) {
    return GoogleFonts.playfairDisplay(
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
      color: color ?? AppColors.textPrimary,
      height: 1.2,
      letterSpacing: -0.5,
    );
  }

  static TextStyle subHeading(BuildContext context, {double fontSize = 18, Color? color}) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: FontWeight.w500,
      color: color ?? AppColors.textSecondary,
      height: 1.4,
      letterSpacing: 0.2,
    );
  }

  static TextStyle body({double fontSize = 16, Color? color, FontWeight? fontWeight}) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight ?? FontWeight.normal,
      color: color ?? AppColors.textSecondary,
      height: 1.6,
    );
  }

  static TextStyle button({Color? color}) {
    return GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: color ?? AppColors.white,
      letterSpacing: 1.0,
    );
  }

  static TextStyle heroHeading(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return GoogleFonts.playfairDisplay(
      fontSize: width > 1200 ? 84 : (width > 768 ? 64 : 42),
      fontWeight: FontWeight.w900,
      color: AppColors.textPrimary,
      height: 1.1,
      letterSpacing: -2.0,
    );
  }
}
