import 'package:flutter/material.dart';

class AppColors {
  // Primary Blue Water Palette
  static const Color primaryBlue = Color(0xFF2196F3);
  static const Color primaryLight = Color(0xFF64B5F6);
  static const Color primaryDark = Color(0xFF1565C0);
  static const Color primaryDeep = Color(0xFF0D47A1);

  // Accent Colors
  static const Color accentCyan = Color(0xFF00BCD4);
  static const Color accentTeal = Color(0xFF009688);

  // Water Gradient
  static const Color waterLight = Color(0xFF81D4FA);
  static const Color waterMedium = Color(0xFF29B6F6);
  static const Color waterDark = Color(0xFF0288D1);

  // Surface Colors - Light
  static const Color surfaceLight = Color(0xFFF8FBFF);
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF0F7FF);

  // Surface Colors - Dark
  static const Color surfaceDark = Color(0xFF121827);
  static const Color cardDark = Color(0xFF1E293B);
  static const Color backgroundDark = Color(0xFF0F172A);

  // Text Colors
  static const Color textPrimaryLight = Color(0xFF1E293B);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color textPrimaryDark = Color(0xFFF1F5F9);
  static const Color textSecondaryDark = Color(0xFF94A3B8);

  // Status Colors
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF3B82F6);

  // Drink Type Colors
  static const Color waterColor = Color(0xFF2196F3);
  static const Color coffeeColor = Color(0xFF795548);
  static const Color teaColor = Color(0xFF8BC34A);
  static const Color juiceColor = Color(0xFFFF9800);
  static const Color sodaColor = Color(0xFFE91E63);
  static const Color milkColor = Color(0xFFFFF9C4);

  // Theme Colors
  static const Color themeBlue = Color(0xFF2196F3);
  static const Color themeGreen = Color(0xFF4CAF50);
  static const Color themePurple = Color(0xFF9C27B0);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, accentCyan],
  );

  static const LinearGradient waterGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [waterLight, waterMedium, waterDark],
  );

  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [surfaceDark, cardDark],
  );

  static const LinearGradient successGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
  );
}
