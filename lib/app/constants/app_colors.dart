// lib/app/constants/app_colors.dart
import 'package:flutter/material.dart';

class AppColors {
  // Primary theme colors
  static const Color primary = Color(0xFF6C4AB6); // Deep purple
  static const Color secondary = Color(0xFF8D72E1); // Soft purple
  static const Color accent = Color(0xFFB9E0FF); // Light blue accent

  // Gradient colors
  static const Color gradientStart = Color(0xFF6C4AB6);
  static const Color gradientEnd = Color(0xFF3D2B56);

  // Background colors
  static const Color backgroundDark = Color(0xFF0F0F1A);
  static const Color backgroundCard = Color(0xFF1E1E2E);
  static const Color backgroundLight = Color(0xFFF8F9FA);

  // Card & surface colors
  static const Color cardBg = Colors.white;
  static const Color cardBgDark = Color(0xFF2A2A3A);
  static const Color glassBg = Color(
    0xFFFFFFFF,
  ); // White with opacity applied in widget

  // Text colors
  static const Color textDark = Color(0xFF1A1A2E);
  static const Color textLight = Color(0xFF6B7280);
  static const Color textWhite = Colors.white;
  static const Color textWhite70 = Color(0xB3FFFFFF); // White with 70% opacity

  // Status colors
  static const Color error = Color(0xFFE74C3C);
  static const Color success = Color(0xFF2ECC71);
  static const Color warning = Color(0xFFF39C12);
  static const Color info = Color(0xFF3498DB);

  // Border & divider colors
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFEEEEEE);

  // Shadow colors
  static const Color shadowLight = Color(0x1A000000); // 10% black
  static const Color shadowDark = Color(0x4D000000); // 30% black

  // Specific UI elements
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);
  static const Color iconDefault = Color(0xFF9CA3AF);

  // Buttons
  static const Color buttonPrimary = Color(0xFF6C4AB6);
  static const Color buttonDanger = Color(0xFFE74C3C);
  static const Color buttonDisabled = Color(0xFFBDBDBD);

  // Input fields
  static const Color inputFill = Color(0xFFF5F5F5);
  static const Color inputBorder = Color(0xFFE0E0E0);
  static const Color inputFocusedBorder = Color(0xFF6C4AB6);
  static const Color inputErrorBorder = Color(0xFFE74C3C);
}
