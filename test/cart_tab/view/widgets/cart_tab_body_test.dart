// ignore_for_file: prefer_const_constructors

import 'package:caviar/presentation/features/tabs/cart_tab/cart_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CartTabBody', () {
    testWidgets('renders Text', (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: CartTabBody()),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
