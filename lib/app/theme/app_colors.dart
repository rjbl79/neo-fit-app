import 'package:flutter/material.dart';

class AppColors {
  // Primary Palette - Energy Neon Green / Emerald
  static const Color primary = Color(0xFF00E676);
  static const Color primaryLight = Color(0xFF69F0AE);
  static const Color primaryDark = Color(0xFF00A859);
  static const Color primaryGlow = Color(0x6600E676);

  // Secondary Accent - Electric Orange / Amber
  static const Color accent = Color(0xFFFF6D00);
  static const Color accentLight = Color(0xFFFF9E40);
  static const Color accentDark = Color(0xFFC53D00);

  // Backgrounds & Surface (Cyber Dark)
  static const Color background = Color(0xFF0F111A);
  static const Color surface = Color(0xFF181B28);
  static const Color surfaceCard = Color(0xFF222638);
  static const Color surfaceCardLight = Color(0xFF2B3047);

  // Glassmorphism overlays
  static const Color glassBackground = Color(0x3D222638);
  static const Color glassBorder = Color(0x2BFFFFFF);

  // Status & Feedback
  static const Color success = Color(0xFF00E676);
  static const Color warning = Color(0xFFFFB300);
  static const Color error = Color(0xFFFF5252);
  static const Color info = Color(0xFF40C4FF);

  // Text colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9499B7);
  static const Color textMuted = Color(0xFF626784);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF00E676), Color(0xFF00B0FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient accentGradient = LinearGradient(
    colors: [Color(0xFFFF6D00), Color(0xFFFF3D00)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF222638), Color(0xFF181B28)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
