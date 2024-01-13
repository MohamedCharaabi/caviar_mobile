import 'package:caviar/presentation/features/app/view/app.dart';
import 'package:flutter/material.dart';
import 'package:patrol/patrol.dart';

void main() {
  patrolTest('open signin page as first page when no user found', ($) async {
    await $.pumpWidget(
      const App(
        appThemeMode: ThemeMode.dark,
        defaultLocale: Locale('fr'),
      ),
    );
  });
}
