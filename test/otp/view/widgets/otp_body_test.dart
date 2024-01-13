// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/auth/otp/otp.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('OtpBody', () {
    testWidgets('renders Text', (tester) async { 
      await tester.pumpWidget(
        MaterialApp(home: OtpBody()),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
