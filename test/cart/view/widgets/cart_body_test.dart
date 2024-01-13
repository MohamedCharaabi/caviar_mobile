// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/cart/cart.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CartBody', () {
    testWidgets('renders Text', (tester) async { 
      await tester.pumpWidget(
        MaterialApp(home: CartBody()),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
