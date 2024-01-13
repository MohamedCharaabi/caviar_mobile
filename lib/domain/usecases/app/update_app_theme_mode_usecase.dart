import 'package:caviar/domain/repo/app/theme_mode_repo.dart';
import 'package:flutter/material.dart';

class UpdateAppThemeModeUseCase {
  UpdateAppThemeModeUseCase(this._themeModeRepo);

  final ThemeModeRepo _themeModeRepo;

  Future<bool> call(ThemeMode newTheme) async {
    return await _themeModeRepo.updateThemeMode(newTheme);
  }
}
