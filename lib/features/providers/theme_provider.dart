import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode selectedThemeMode = ThemeMode.light;

  bool get isDarkMode => selectedThemeMode == ThemeMode.dark;

  void toggleTheme() {
    selectedThemeMode = selectedThemeMode == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
    notifyListeners();
  }

  void setTheme(ThemeMode mode) {
    if (selectedThemeMode == mode) return;
    selectedThemeMode = mode;
    notifyListeners();
  }
}
