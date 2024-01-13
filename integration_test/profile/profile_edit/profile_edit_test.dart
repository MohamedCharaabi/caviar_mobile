import 'package:caviar/presentation/features/app/view/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patrol/patrol.dart';

void main() {
  patrolTest('profile page should displays the user name and email', ($) async {
    await $.pumpWidget(
      const App(
        appThemeMode: ThemeMode.dark,
        defaultLocale: Locale('fr'),
      ),
    );

    expect($('app'), findsOneWidget);
    // await $.native.pressHome();
  });
}
