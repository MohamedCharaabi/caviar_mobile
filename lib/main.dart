import 'package:caviar/core/constants/string_constants.dart';
import 'package:caviar/di/network.dart';
import 'package:caviar/di/repos.dart';
import 'package:caviar/di/services.dart';
import 'package:caviar/di/usecases.dart';
import 'package:caviar/domain/usecases/app/get_app_theme_mode_usecase.dart';
import 'package:caviar/presentation/features/app/view/app.dart';
import 'package:facebook_app_events/facebook_app_events.dart';

import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final facebookAppEvents = FacebookAppEvents();

  try {
    // setup locators
    await setupNetworkLocator(); // should be before the repos setup
    setupServicesLocator();
    setupReposLocator();
    setUpUseCasesLocator();

    await facebookAppEvents.setUserData(
      email: 'test@tzt.er',
      firstName: 'Oddbit',
      dateOfBirth: '2019-10-19',
      city: 'Denpasar',
      country: 'Indonesia',
    );

    await facebookAppEvents.logEvent(
      name: 'APP_OPENED',
      parameters: {
        'fb_currency': 'USD',
      },
    );

// get App stored theme

    final storedTheme = await GetIt.instance<GetAppThemeModeUseCase>().call();

    final storedLanguage = await GetIt.instance<FlutterSecureStorage>()
        .read(key: StringConstants.languageKey);
    final locale = Locale(storedLanguage ?? 'en');

    runApp(
      ProviderScope(
        child: App(
          appThemeMode: storedTheme,
          defaultLocale: locale,
        ),
      ),
    );
  } catch (exception) {
    // runApp(
    // ProviderScope(
    //   // //   child: App(
    //   //     appThemeMode: storedTheme,
    //   //     defaultLocale: locale,
    //   //   ),
    //   // ),
    // );
  }
}
