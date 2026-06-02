import 'package:flutter/material.dart';
import 'app_colors.dart';

class TextStyles {
  // Large headings
  static const screenHeading = TextStyle(
    fontSize: 44,
    fontWeight: FontWeight.bold,
    color: Colors.white,
    height: 1.2,
    shadows: [
      Shadow(blurRadius: 10, color: Colors.black26, offset: Offset(2, 2)),
    ],
  );

  static const heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textDark,
  );

  static const heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );

  static const heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );

  // Subheadings
  static const screenSubheading = TextStyle(
    fontSize: 16,
    color: Colors.white70,
  );

  static const subheading1 = TextStyle(
    fontSize: 16,
    color: AppColors.textLight,
  );

  // Body text
  static const bodyText = TextStyle(fontSize: 14, color: AppColors.textLight);

  static const bodyTextBold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );

  // Button text
  static const buttonText = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  // Error text
  static const errorText = TextStyle(fontSize: 12, color: AppColors.error);

  // Card titles
  static const cardTitle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textDark,
  );

  static const cardSubtitle = TextStyle(
    fontSize: 14,
    color: AppColors.textLight,
  );
}
