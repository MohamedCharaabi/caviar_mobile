import 'package:caviar/core/constants/string_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ThemeModeDataSource {
  ThemeModeDataSource(this._secureStorage);
  final FlutterSecureStorage _secureStorage;

  Future<ThemeMode> getAppThemeMode() async {
    final storedThemeMode =
        await _secureStorage.read(key: StringConstants.themeModeKey);

    if (storedThemeMode == null) {
      throw Exception('No theme mode stored');
    } else {
      return ThemeMode.values.firstWhere(
        (element) => element.name == storedThemeMode,
      );
    }
  }

  Future<bool> storeAppThemeMode(ThemeMode mode) async {
    await _secureStorage.write(
      key: StringConstants.themeModeKey,
      value: mode.name,
    );

    return await getAppThemeMode() == mode;
  }
}
