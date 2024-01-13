// ignore_for_file: prefer_const_constructors

import 'package:caviar/presentation/features/tabs/home_tab/home_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HomeTabBody', () {
    testWidgets('renders Text', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: HomeTabBody()),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
