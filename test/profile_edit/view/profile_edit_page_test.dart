// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/profile_edit/profile_edit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ProfileEditPage', () {
    group('route', () {
      test('is routable', () {
        expect(ProfileEditPage.route(), isA<MaterialPageRoute>());
      });
    });

    testWidgets('renders ProfileEditView', (tester) async {
      await tester.pumpWidget(MaterialApp(home: ProfileEditPage()));
      expect(find.byType(ProfileEditView), findsOneWidget);
    });
  });
}
