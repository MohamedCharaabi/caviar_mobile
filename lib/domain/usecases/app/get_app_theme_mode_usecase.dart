import 'package:caviar/domain/repo/app/theme_mode_repo.dart';
import 'package:flutter/material.dart';

class GetAppThemeModeUseCase {
  GetAppThemeModeUseCase(this._themeModeRepo);

  final ThemeModeRepo _themeModeRepo;

  Future<ThemeMode> call() async {
    return await _themeModeRepo.getAppThemeMode();
  }
}
