import 'package:flutter/material.dart';

class AppColors {
  static const background = Color(0xFFF7F4EF);
  static const surface = Colors.white;

  static const primary = Color(0xFF5C8D89);
  static const primaryLight = Color(0xFFEAF3EA);
  static const primaryDark = Color(0xFF3F6F6B);

  static const textPrimary = Color(0xFF2D2D2D);
  static const textSecondary = Color(0xFF777777);
  static const textMuted = Color(0xFF999999);

  static const border = Color(0xFFE0DDD8);

  static const success = Color(0xFF7BAE7F);
  static const warning = Color(0xFFFFB84D);
  static const danger = Color(0xFFE57373);

  static const pointsEasy = Color(0xFF67B26F);
  static const pointsMedium = Color(0xFFFFB84D);
  static const pointsHard = Color(0xFFE57373);

  static const pointsBackground = Color(0xFFFFE7B8);
  static const pointsText = Color(0xFF8A5A00);

  static const grey = Color(0x7A7A7A7A);
}

class AppSpacing {
  static const xs = 4.0;
  static const s = 8.0;
  static const m = 12.0;
  static const l = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;
}

class AppRadius {
  static const s = 8.0;
  static const m = 12.0;
  static const l = 18.0;
  static const round = 999.0;
}

class AppTextStyles {
  static const headline = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const sectionTitle = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const cardTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const body = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static const small = TextStyle(
    fontSize: 13,
    color: AppColors.textSecondary,
  );
}