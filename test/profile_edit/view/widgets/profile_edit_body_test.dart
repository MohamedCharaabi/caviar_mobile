// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/profile_edit/profile_edit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProfileEditBody', () {
    testWidgets('renders Text', (tester) async { 
      await tester.pumpWidget(
        MaterialApp(home: ProfileEditBody()),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
