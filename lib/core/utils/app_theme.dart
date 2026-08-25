import 'package:evently2/core/utils/app_colors.dart';
import 'package:evently2/core/utils/app_text_styles.dart';
import 'package:evently2/core/utils/brand_bar_theme.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static const double radius = 16;
  static const double chipRadius = 15;
  static const double fabBorderWidth = 5;

  static final ThemeData lightTheme = _build(
    brightness: Brightness.light,
    background: AppColors.backgroundLight,
    onBackground: AppColors.onBackgroundLight,
    surface: AppColors.surfaceLight,
    onSurface: AppColors.onSurfaceLight,
    secondary: AppColors.secondaryLight,
    onSecondary: AppColors.onSecondaryLight,
    stroke: AppColors.strokeLight,
    error: AppColors.errorLight,
    accent: AppColors.primaryLight,
    brandBarBackground: AppColors.surfaceLight,
    brandBarForeground: AppColors.grey,
    chipFill: AppColors.primaryLight,
    chipLabel: AppColors.onPrimary,
    chipBorder: AppColors.primaryLight,
    fabBackground: AppColors.primaryLight,
    fabForeground: AppColors.onPrimary,
  );

  static final ThemeData darkTheme = _build(
    brightness: Brightness.dark,
    background: AppColors.backgroundDark,
    onBackground: AppColors.onBackgroundDark,
    surface: AppColors.surfaceDark,
    onSurface: AppColors.onSurfaceDark,
    secondary: AppColors.secondaryDark,
    onSecondary: AppColors.onSecondaryDark,
    stroke: AppColors.strokeDark,
    error: AppColors.errorDark,
    accent: AppColors.primary,
    brandBarBackground: AppColors.backgroundDark,
    brandBarForeground: AppColors.grey,
    chipFill: AppColors.primary,
    chipLabel: AppColors.onPrimary,
    chipBorder: AppColors.primary,
    fabBackground: AppColors.primary,
    fabForeground: AppColors.onPrimary,
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color onBackground,
    required Color surface,
    required Color onSurface,
    required Color secondary,
    required Color onSecondary,
    required Color stroke,
    required Color error,
    required Color accent,
    required Color brandBarBackground,
    required Color brandBarForeground,
    required Color chipFill,
    required Color chipLabel,
    required Color chipBorder,
    required Color fabBackground,
    required Color fabForeground,
  }) {
    final textTheme = AppTextStyles.textTheme(onBackground);
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide(color: stroke),
    );

    return ThemeData(
      brightness: brightness,
      primaryColor: accent,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: accent,
        onPrimary: AppColors.onPrimary,
        secondary: secondary,
        onSecondary: onSecondary,
        error: error,
        onError: AppColors.onPrimary,
        surface: surface,
        onSurface: onSurface,
        outline: stroke,
      ),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: accent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.titleLarge.copyWith(color: accent),
        iconTheme: IconThemeData(
          color: brightness == Brightness.dark
              ? Colors.white
              : AppColors.backgroundDark,
        ),
      ),
      actionIconTheme: ActionIconThemeData(
        backButtonIconBuilder: (context) =>
            const Icon(Icons.arrow_back_ios_new),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: brandBarBackground,
        selectedItemColor: accent,
        unselectedItemColor: brandBarForeground,
        selectedLabelStyle: AppTextStyles.labelSmall,
        unselectedLabelStyle: AppTextStyles.labelSmall,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: chipLabel,
        unselectedLabelColor: chipBorder,
        labelStyle: AppTextStyles.labelMedium,
        unselectedLabelStyle: AppTextStyles.labelMedium,
        indicatorSize: TabBarIndicatorSize.tab,
        dividerColor: AppColors.transparent,
        indicator: BoxDecoration(
          color: chipFill,
          borderRadius: BorderRadius.circular(chipRadius),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: fabBackground,
        foregroundColor: fabForeground,
        elevation: 0,
        shape: CircleBorder(
          side: BorderSide(color: fabForeground, width: fabBorderWidth),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        contentPadding: const EdgeInsets.all(radius),
        border: border,
        enabledBorder: border,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: accent),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radius),
          borderSide: BorderSide(color: error),
        ),
        hintStyle: AppTextStyles.bodyLarge.copyWith(color: secondary),
        prefixIconColor: secondary,
        labelStyle: AppTextStyles.bodyLarge.copyWith(color: stroke),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: AppColors.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.all(radius),
          textStyle: AppTextStyles.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: accent),
        ),
      ),
      iconTheme: IconThemeData(color: onBackground),
      dividerColor: stroke,
      extensions: [
        BrandBarTheme(
          background: brandBarBackground,
          foreground: brandBarForeground,
          chipFill: chipFill,
          chipLabel: chipLabel,
          chipBorder: chipBorder,
        ),
      ],
    );
  }
}
