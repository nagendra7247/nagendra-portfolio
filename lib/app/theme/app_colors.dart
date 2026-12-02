import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Deep obsidian slate background palette
  static const Color primaryBackground = Color(0xFF0B0F17);
  static const Color secondaryBackground = Color(0xFF111827);
  static const Color surfaceDark = Color(0xFF161F2E);
  static const Color cardDark = Color(0xFF1E293B);
  
  // Accents
  static const Color accent = Color(0xFF38BDF8);       // Electric Sky Blue
  static const Color accentSecondary = Color(0xFF818CF8); // Soft Indigo
  static const Color accentGold = Color(0xFFF59E0B);    // Amber Gold (Achievements)
  static const Color accentEmerald = Color(0xFF10B981); // Emerald Green (Available Badge)
  static const Color lightAccent = Color(0xFF7DD3FC);

  // Neutral Colors
  static const Color primaryDark = Color(0xFF0B0F17);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);
  static const Color white = Color(0xFFFFFFFF);
  static const Color border = Color(0x1F94A3B8);        // Subtle Slate Border
  static const Color borderHighlight = Color(0x6638BDF8);
}

class AppTextStyles {
  static TextStyle heroHeading(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return GoogleFonts.plusJakartaSans(
      fontSize: width > 1200 ? 76 : (width > 768 ? 56 : 38),
      fontWeight: FontWeight.w800,
      color: AppColors.textPrimary,
      height: 1.1,
      letterSpacing: -1.5,
    );
  }

  static TextStyle heading(BuildContext context, {double fontSize = 32, Color? color}) {
    return GoogleFonts.plusJakartaSans(
      fontSize: fontSize,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.textPrimary,
      height: 1.2,
      letterSpacing: -0.5,
    );
  }

  static TextStyle subHeading(BuildContext context, {double fontSize = 18, Color? color}) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: FontWeight.w600,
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
    return GoogleFonts.plusJakartaSans(
      fontSize: 13,
      fontWeight: FontWeight.w700,
      color: color ?? AppColors.white,
      letterSpacing: 0.8,
    );
  }
}
