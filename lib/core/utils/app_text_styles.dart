import 'package:flutter/material.dart';

class AppTextStyles {
  static const TextStyle headlineLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );

  static const TextStyle headlineMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 0.83,
    letterSpacing: -0.3,
  );

  static const TextStyle titleLarge = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w400,
    height: 28 / 22,
  );

  static const TextStyle titleMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle titleSmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 1.4,
    letterSpacing: -0.3,
  );

  static const TextStyle bodyLarge = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle bodyMedium = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
  );

  static const TextStyle bodySmall = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle labelLarge = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle labelMedium = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );

  static const TextStyle labelSmall = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    height: 1.4,
    letterSpacing: -0.3,
  );

  static TextTheme textTheme(Color onBackground) => TextTheme(
    headlineLarge: headlineLarge.copyWith(color: onBackground),
    headlineMedium: headlineMedium.copyWith(color: onBackground),
    titleLarge: titleLarge.copyWith(color: onBackground),
    titleMedium: titleMedium.copyWith(color: onBackground),
    titleSmall: titleSmall.copyWith(color: onBackground),
    bodyLarge: bodyLarge.copyWith(color: onBackground),
    bodyMedium: bodyMedium.copyWith(color: onBackground),
    bodySmall: bodySmall.copyWith(color: onBackground),
    labelLarge: labelLarge.copyWith(color: onBackground),
    labelMedium: labelMedium.copyWith(color: onBackground),
    labelSmall: labelSmall.copyWith(color: onBackground),
  );
}
