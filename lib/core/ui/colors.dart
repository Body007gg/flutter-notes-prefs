import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary
  static const Color primaryAccent = Color(0xFF6C4DF6);
  static const Color primaryAccentLight = Color(0xFFEEEAFF);

  // Secondary
  static const Color secondaryCoral = Color(0xFFFF7A59);
  static const Color secondaryMint = Color(0xFF22C3A6);

  // Neutral
  static const Color neutralBackground = Color(0xFFF6F4FF);
  static const Color neutralSurface = Color(0xFFFFFFFF);
  static const Color neutralBorder = Color(0xFFE4E1F0);

  // Text
  static const Color textPrimary = Color(0xFF1E1B3A);
  static const Color textSecondary = Color(0xFF6E6A86);
  static const Color textHint = Color(0xFFA9A6BF);

  // State
  static const Color stateDisabled = Color(0xFFE4E0F2);
  static const Color stateDanger = Color(0xFFFF4D6D);

  // Overlay (#1E1B3A, прозрачность 50%)
  static const Color overlayScrim = Color(0x801E1B3A);

  // Готовые цвета для заметок (можно менять состав)
  static const List<Color> noteColors = [
    primaryAccentLight,
    secondaryCoral,
    secondaryMint,
    primaryAccent,
    stateDanger,
  ];
}
