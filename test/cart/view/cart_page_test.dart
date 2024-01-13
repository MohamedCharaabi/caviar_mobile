// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/cart/cart.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CartPage', () {
    group('route', () {
      test('is routable', () {
        expect(CartPage.route(), isA<MaterialPageRoute>());
      });
    });

    testWidgets('renders CartView', (tester) async {
      await tester.pumpWidget(MaterialApp(home: CartPage()));
      expect(find.byType(CartView), findsOneWidget);
    });
  });
}
