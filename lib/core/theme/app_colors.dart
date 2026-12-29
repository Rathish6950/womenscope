import 'package:flutter/material.dart';

/// WomenScope brand color palette built around lavender, deep purple, and crisp white.
class AppColors {
  const AppColors._();

  // Brand purples & lavenders
  static const Color primary = Color(0xFF6B21A8); // Royal Purple
  static const Color primaryLight = Color(0xFF9333EA); // Vivid Amethyst
  static const Color primaryDark = Color(0xFF4C1D95); // Deep Plum

  static const Color lavender = Color(0xFFC084FC); // Soft Lavender
  static const Color lavenderSoft = Color(0xFFE9D5FF); // Mist Lavender
  static const Color lavenderTint = Color(0xFFF5F3FF); // Whisper Lavender

  // Neutrals
  static const Color white = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFFCFaff);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE9E2F5);

  static const Color backgroundDark = Color(0xFF120C1A);
  static const Color surfaceDark = Color(0xFF1C1428);
  static const Color borderDark = Color(0xFF2F2342);

  // Text
  static const Color textPrimaryLight = Color(0xFF1E132B);
  static const Color textSecondaryLight = Color(0xFF635772);
  static const Color textPrimaryDark = Color(0xFFF5F0FA);
  static const Color textSecondaryDark = Color(0xFFB8A9CA);

  // Semantic
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFD97706);
  static const Color error = Color(0xFFDC2626);
  static const Color info = Color(0xFF7C3AED);

  // Brand Gradients
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight, lavender],
  );

  static const LinearGradient softLavenderGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [lavenderTint, white],
  );
}
