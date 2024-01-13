// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:caviar/presentation/features/article/article.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ArticleBody', () {
    testWidgets('renders Text', (tester) async { 
      await tester.pumpWidget(
        MaterialApp(home: ArticleBody()),
      );

      expect(find.byType(Text), findsOneWidget);
    });
  });
}
