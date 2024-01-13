// ignore_for_file: prefer_const_constructors

import 'package:caviar/presentation/features/article/article.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ArticlePage', () {
    testWidgets('renders ArticleView', (tester) async {
      await tester.pumpWidget(MaterialApp(home: ArticlePage()));
      expect(find.byType(ArticleBody), findsOneWidget);
    });
  });
}
