// ignore_for_file: prefer_const_constructors

import 'package:caviar/presentation/features/auth/otp/otp.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('OtpPage', () {
    group('route', () {});

    testWidgets('renders OtpView', (tester) async {
      await tester.pumpWidget(MaterialApp(home: OtpPage()));
      expect(find.byType(OtpBody), findsOneWidget);
    });
  });
}
