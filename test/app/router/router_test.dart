import 'package:caviar/core/router/router.dart';
import 'package:caviar/core/router/router_paths.dart';
import 'package:caviar/data/local/data_sources/user/user_local_data_source.dart';
import 'package:caviar/data/local/model/user_model.dart';
import 'package:caviar/data/repo/user/user_repo_impl.dart';

import 'package:caviar/domain/repo/user/user_repo.dart';
import 'package:caviar/domain/usecases/user/get_current_user_use_case.dart';
import 'package:caviar/presentation/features/app/view/app.dart';
import 'package:caviar/presentation/features/auth/signin/view/signin_page.dart';
import 'package:caviar/presentation/features/auth/signup/provider/provider.dart';
import 'package:caviar/presentation/features/home/home.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:isar/isar.dart';
import 'package:mocktail/mocktail.dart';

// class MockIsarCollection<UserModel> extends Mock
//     implements IsarCollection<UserModel> {}

// class MockQueryBuilder<UserModel, Mo, QWhere> extends Mock
//     implements QueryBuilder<UserModel, UserModel, QWhere> {}

// class MockIsar extends Mock implements Isar {}

class MockUserLocalDataSource extends Mock implements UserLocalDataSource {}

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Isar.initializeIsarCore(download: true);
    final isar = await Isar.open([UserModelSchema], directory: '');

    GetIt.instance
      ..registerLazySingleton<Isar>(() => isar)
      ..registerLazySingleton<UserLocalDataSource>(
        () => UserLocalDataSource(isar: GetIt.instance<Isar>()),
      )
      ..registerLazySingleton<UserRepo>(
        () => UserRepoImpl(
          userLocalDataSource: GetIt.instance<UserLocalDataSource>(),
        ),
      )
      ..registerLazySingleton<GetCurrentUserUseCase>(
        () => GetCurrentUserUseCase(GetIt.instance<UserRepo>()),
      );
  });

  group('test user repo', () {
    // setUpAll(() async {
    //   await Isar.initializeIsarCore(download: true);
    //   final isar = await Isar.open([UserModelSchema], directory: '');

    //   GetIt.instance
    //     ..registerLazySingleton<Isar>(() => isar)
    //     ..registerLazySingleton<UserLocalDataSource>(
    //       () => UserLocalDataSource(isar: GetIt.instance<Isar>()),
    //     )
    //     ..registerLazySingleton<UserRepo>(
    //       () => UserRepoImpl(
    //         userLocalDataSource: GetIt.instance<UserLocalDataSource>(),
    //       ),
    //     )
    //     ..registerLazySingleton<GetCurrentUserUseCase>(
    //       () => GetCurrentUserUseCase(GetIt.instance<UserRepo>()),
    //     );
    // });

    test('locator should be able to return isar instance', () {
      final isar = GetIt.instance<Isar>();

      expect(isar, isA<Isar>());
    });

    test('db usersmodels query should return empty list', () async {
      final savedUsers =
          await GetIt.instance<Isar>().userModels.where().findAll();

      expect(<UserModel>[], savedUsers);
    });

    test('when no user in db datasource should return null', () async {
      final savedUserResult =
          await GetIt.instance<UserLocalDataSource>().getCurrentUser();
      expect(savedUserResult, null);
    });
  });

  group('test router', () {});
}

extension PumpApp on WidgetTester {
  Future<void> pumpRealRouterApp(
    String location,
    Widget Function(Widget child) builder, {
    bool isConnected = true,
  }) {
    return pumpWidget(
      builder(
        MaterialApp.router(routerConfig: router(initialRoute: location)),
      ),
    );
  }
}
