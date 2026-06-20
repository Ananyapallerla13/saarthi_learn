import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  static const _family = 'Inter';

  static const titleHero = TextStyle(
    color: AppColors.text,
    fontSize: 36,
    fontFamily: _family,
    fontWeight: FontWeight.w700,
    height: 1.18,
    letterSpacing: -0.9,
  );

  static const titleLarge = TextStyle(
    color: AppColors.text,
    fontSize: 24,
    fontFamily: _family,
    fontWeight: FontWeight.w700,
    height: 1.33,
    letterSpacing: -0.6,
  );

  static const titleMedium = TextStyle(
    color: AppColors.text,
    fontSize: 20,
    fontFamily: _family,
    fontWeight: FontWeight.w700,
    height: 1.4,
  );

  static const titleSmall = TextStyle(
    color: AppColors.text,
    fontSize: 16,
    fontFamily: _family,
    fontWeight: FontWeight.w700,
    height: 1.5,
  );

  static const bodyLarge = TextStyle(
    color: AppColors.textMuted,
    fontSize: 16,
    fontFamily: _family,
    fontWeight: FontWeight.w400,
    height: 1.55,
  );

  static const bodyMedium = TextStyle(
    color: AppColors.textSubtle,
    fontSize: 14,
    fontFamily: _family,
    fontWeight: FontWeight.w500,
    height: 1.43,
  );

  static const bodySmall = TextStyle(
    color: AppColors.textSubtle,
    fontSize: 12,
    fontFamily: _family,
    fontWeight: FontWeight.w500,
    height: 1.33,
  );

  static const label = TextStyle(
    color: AppColors.primary,
    fontSize: 12,
    fontFamily: _family,
    fontWeight: FontWeight.w700,
    height: 1.5,
    letterSpacing: 0.6,
  );

  static const button = TextStyle(
    color: Colors.white,
    fontSize: 16,
    fontFamily: _family,
    fontWeight: FontWeight.w700,
    height: 1.5,
  );

  static const nav = TextStyle(
    color: AppColors.navMuted,
    fontSize: 11,
    fontFamily: _family,
    fontWeight: FontWeight.w500,
    height: 1.5,
  );

  static TextStyle icon(Color color, double size) {
    return TextStyle(
      color: color,
      fontSize: size,
      fontFamily: 'Material Symbols Rounded',
      fontFeatures: const [FontFeature.enable('liga')],
      fontWeight: FontWeight.w400,
      height: 1,
    );
  }
}
