import 'package:flutter/material.dart';

abstract class ThemeModeRepo {
  Future<bool> isDarkMode();
  Future<bool> updateThemeMode(ThemeMode mode);

  Future<ThemeMode> getAppThemeMode();
}
