// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/order/order.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('OrderDetailsBody', () {
    testWidgets('renders Text', (tester) async {
      // await tester.pumpWidget(
      //   MaterialApp(home: OrderDetailsBody),
      // );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
