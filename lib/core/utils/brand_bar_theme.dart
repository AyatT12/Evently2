import 'package:flutter/material.dart';

class BrandBarTheme extends ThemeExtension<BrandBarTheme> {
  const BrandBarTheme({
    required this.background,
    required this.foreground,
    required this.chipFill,
    required this.chipLabel,
    required this.chipBorder,
  });

  final Color background;

  final Color foreground;

  final Color chipFill;

  final Color chipLabel;

  final Color chipBorder;

  static BrandBarTheme of(BuildContext context) =>
      Theme.of(context).extension<BrandBarTheme>()!;

  @override
  BrandBarTheme copyWith({
    Color? background,
    Color? foreground,
    Color? chipFill,
    Color? chipLabel,
    Color? chipBorder,
  }) {
    return BrandBarTheme(
      background: background ?? this.background,
      foreground: foreground ?? this.foreground,
      chipFill: chipFill ?? this.chipFill,
      chipLabel: chipLabel ?? this.chipLabel,
      chipBorder: chipBorder ?? this.chipBorder,
    );
  }

  @override
  BrandBarTheme lerp(covariant BrandBarTheme? other, double t) {
    if (other == null) return this;
    return BrandBarTheme(
      background: Color.lerp(background, other.background, t)!,
      foreground: Color.lerp(foreground, other.foreground, t)!,
      chipFill: Color.lerp(chipFill, other.chipFill, t)!,
      chipLabel: Color.lerp(chipLabel, other.chipLabel, t)!,
      chipBorder: Color.lerp(chipBorder, other.chipBorder, t)!,
    );
  }
}
