import 'package:caviar/domain/repo/app/theme_mode_repo.dart';
import 'package:caviar/domain/usecases/app/get_app_theme_mode_usecase.dart';
import 'package:caviar/domain/usecases/app/update_app_theme_mode_usecase.dart';
import 'package:get_it/get_it.dart';

final locator = GetIt.instance;

void setUpUseCasesLocator() {
  locator
    ..registerLazySingleton<GetAppThemeModeUseCase>(
      () => GetAppThemeModeUseCase(GetIt.I<ThemeModeRepo>()),
    )
    ..registerLazySingleton<UpdateAppThemeModeUseCase>(
      () => UpdateAppThemeModeUseCase(GetIt.I<ThemeModeRepo>()),
    );
}
