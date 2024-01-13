// ignore_for_file: prefer_const_constructors

import 'package:caviar/presentation/features/tabs/favorites_tab/favorites_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('FavoritesTabBody', () {
    testWidgets('renders Text', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: FavoritesTabBody()),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
