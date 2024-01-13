// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/notifications/notifications.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NotificationsBody', () {
    testWidgets('renders Text', (tester) async { 
      await tester.pumpWidget(
        MaterialApp(home: NotificationsBody()),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
