import 'package:caviar/presentation/features/search/search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SearchPage', () {
    group('route', () {
      test('is routable', () {});
    });

    testWidgets('renders SearchView', (tester) async {
      await tester.pumpWidget(MaterialApp(home: SearchPage()));
      expect(find.byType(SearchPage), findsOneWidget);
    });
  });
}
