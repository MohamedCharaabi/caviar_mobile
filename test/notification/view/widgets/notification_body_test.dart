// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/notification/notification.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NotificationBody', () {
    testWidgets('renders Text', (tester) async { 
      await tester.pumpWidget(
        MaterialApp(home: NotificationBody()),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
