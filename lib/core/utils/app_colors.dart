import 'package:flutter/material.dart';

abstract final class AppColors {
  AppColors._();

  // Brand
  static const Color primary = Color(0xFF0D6EFD);
  static const Color primaryDark = Color(0xFF0757D8);
  static const Color primaryLight = Color(0xFF5AA2FF);
  static const Color accent = Color(0xFF19A7FF);

  // Backgrounds & Surfaces
  static const Color background = Color(0xFFF6F9FE);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceSoft = Color(0xFFF0F5FC);
  static const Color card = Color(0xFFFFFFFF);

  // Text
  static const Color textPrimary = Color(0xFF0B1F44);
  static const Color textSecondary = Color(0xFF667896);
  static const Color textMuted = Color(0xFF98A7BD);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // Borders & Dividers
  static const Color border = Color(0xFFE2EAF5);
  static const Color divider = Color(0xFFE9EFF7);

  // States
  static const Color success = Color(0xFF22B573);
  static const Color warning = Color(0xFFFFB020);
  static const Color error = Color(0xFFFF4D4F);
  static const Color info = Color(0xFF2F80ED);

  // Icons
  static const Color iconPrimary = Color(0xFF0B1F44);
  static const Color iconSecondary = Color(0xFF6D809F);

  // Extra UI colors
  static const Color chipBackground = Color(0xFFF2F6FC);
  static const Color inputFill = Color(0xFFF0F5FC);
  static const Color shadow = Color(0x1A0B1F44);
  static const Color grey = Color(0xFFebf0f8);

  // Rating
  static const Color rating = Color(0xFFFFB800);

  // Transparent
  static const Color transparent = Colors.transparent;
}
