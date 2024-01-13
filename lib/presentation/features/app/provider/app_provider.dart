import 'package:flutter/material.dart';
import 'package:riverpod/riverpod.dart';

final appProvider = StateNotifierProvider<AppProvider, AppProviderAtts>((ref) {
  return AppProvider();
});

class AppProvider extends StateNotifier<AppProviderAtts> {
  AppProvider() : super(AppProviderAtts(ThemeMode.system, const Locale('en')));

  void setThemeMode(ThemeMode themeMode) {
    state = state.copyWith(themeMode: themeMode);
  }

  void setLocale(Locale locale) {
    state = state.copyWith(defaultLocale: locale);
  }

  ThemeMode get themeMode => state.themeMode;
}

class AppProviderAtts {
  AppProviderAtts(this.themeMode, this.defaultLocale);

  final ThemeMode themeMode;
  final Locale defaultLocale;

  AppProviderAtts copyWith({
    ThemeMode? themeMode,
    Locale? defaultLocale,
  }) {
    return AppProviderAtts(
      themeMode ?? this.themeMode,
      defaultLocale ?? this.defaultLocale,
    );
  }
}
