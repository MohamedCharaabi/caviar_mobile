import 'package:caviar/data/local/data_sources/app/theme_mode_data_source.dart';
import 'package:caviar/domain/repo/app/theme_mode_repo.dart';
import 'package:flutter/src/material/app.dart';

class ThemeModeRepoImpl implements ThemeModeRepo {
  ThemeModeRepoImpl(this._themeModeDataSource);

  final ThemeModeDataSource _themeModeDataSource;

  @override
  Future<bool> isDarkMode() async {
    return (await _themeModeDataSource.getAppThemeMode()) == ThemeMode.dark;
  }

  @override
  Future<bool> updateThemeMode(ThemeMode mode) async {
    final result = await _themeModeDataSource.storeAppThemeMode(mode);
    return result;
  }

  @override
  Future<ThemeMode> getAppThemeMode() async {
    try {
      return await _themeModeDataSource.getAppThemeMode();
    } catch (e) {
      return ThemeMode.system; // default
    }
  }
}
