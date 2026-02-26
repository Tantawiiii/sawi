import 'package:flutter/material.dart';

final class AppColors {
  // Brand colors
  static const Color  primary = Color(0xFF08148C);
  static const Color secondary = Color(0xFF2563EB);
  static const Color accent = Color(0xFFFFC857);

  // Surfaces & background
  static const Color background = Color(0xFF020617); // near-black blue
  static const Color surface = Color(0xFF0B1220); // card background
  static const Color surfaceVariant = Color(0xFF111827);

  // Text
  static const Color textPrimary = Colors.white;
  static const Color textOnPrimary = Colors.white;
  static const Color textOnDark = Colors.white;
  static const Color textSecondary = Color(0xFFCBD5F5);
  static const Color textTertiary = Color(0xFF94A3B8);

  // Status
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF97316);

  // Borders & divider
  static const Color border = Color(0xFF1F2937);
  static const Color divider = Color(0xFF111827);

  // Shadows & glow
  static const Color shadowGlow = Color(0x803B82F6);
  static const Color shadowDark = Color(0xB3000000);

  // Button colors
  static const Color buttonLight = Color(0xFFE5E7EB);
  static const Color buttonLightText = Color(0xFF1F2937);

  // Gradients
  static const Gradient brandGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF020617),
      Color(0xFF020617),
      Color(0xFF020617),
      Color(0xFF020617),
      Color(0xFF0B1120),
    ],
  );
}
