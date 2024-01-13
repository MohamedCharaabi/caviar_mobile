// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/order/order.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('OrderDetailsPage', () {
    group('route', () {
      test('is routable', () {
        expect(OrderDetailsPage.route(), isA<MaterialPageRoute>());
      });
    });

    testWidgets('renders OrderDetailsView', (tester) async {
      await tester.pumpWidget(MaterialApp(home: OrderDetailsPage()));
      expect(find.byType(OrderDetailsView), findsOneWidget);
    });
  });
}
