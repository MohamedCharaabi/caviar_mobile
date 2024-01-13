import 'package:caviar/data/local/data_sources/user/user_local_data_source.dart';
import 'package:caviar/data/local/model/user_model.dart';
import 'package:caviar/data/repo/user/user_repo_impl.dart';
import 'package:caviar/domain/repo/user/user_repo.dart';
import 'package:caviar/domain/usecases/user/get_current_user_use_case.dart';
import 'package:caviar/presentation/features/app/provider/provider.dart';
import 'package:caviar/presentation/features/app/view/app.dart';
import 'package:caviar/presentation/features/auth/signin/provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:isar/isar.dart';

void main() {
  // WidgetsFlutterBinding.ensureInitialized();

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

  testWidgets('when current user is null the default page should be /signin',
      (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: App(appThemeMode: ThemeMode.dark),
      ),
    );

    await tester.pump(const Duration(seconds: 3));

    final currentWidget = tester.element;

    expect(currentWidget, isA<App>());

    expect(find.byElementType(Signin), findsOneWidget);
  });
}
