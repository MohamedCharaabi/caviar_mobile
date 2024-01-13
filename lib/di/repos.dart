import 'package:caviar/data/local/data_sources/app/theme_mode_data_source.dart';
import 'package:caviar/data/local/data_sources/user/user_local_data_source.dart';
import 'package:caviar/data/repo/app/theme_mode_repo_impl.dart';
import 'package:caviar/data/repo/user/user_repo_impl.dart';
import 'package:caviar/domain/repo/app/theme_mode_repo.dart';
import 'package:caviar/domain/repo/user/user_repo.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:isar/isar.dart';

final locator = GetIt.instance;

void setupReposLocator() {
  locator
    ..registerLazySingleton<ThemeModeDataSource>(
      () => ThemeModeDataSource(
        GetIt.I<FlutterSecureStorage>(),
      ),
    )
    ..registerLazySingleton<ThemeModeRepo>(
      () => ThemeModeRepoImpl(GetIt.I<ThemeModeDataSource>()),
    )
    ..registerLazySingleton<UserLocalDataSource>(
      () => UserLocalDataSource(isar: GetIt.I<Isar>()),
    )
    ..registerLazySingleton<UserRepo>(
      () => UserRepoImpl(userLocalDataSource: GetIt.I<UserLocalDataSource>()),
    );
}
