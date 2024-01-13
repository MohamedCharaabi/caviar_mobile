// ignore_for_file: prefer_const_constructors

import 'package:caviar/presentation/features/tabs/profile_tab/profile_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProfileTabBody', () {
    testWidgets('renders Text', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: ProfileTabBody()),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
