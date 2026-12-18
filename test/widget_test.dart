import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:tip_calculator/main.dart';

void main() {
  group('computeTip', () {
    test('a 500 bill at 15% gives a 75 tip and a 575 total', () {
      final result = computeTip(500, 15);
      expect(result.tip, 75);
      expect(result.total, 575);
    });

    test('a 0 bill gives a 0 tip', () {
      final result = computeTip(0, 20);
      expect(result.tip, 0);
      expect(result.total, 0);
    });
  });

  group('parseBill', () {
    test('reads a number and ignores spaces', () {
      expect(parseBill(' 500 '), 500);
      expect(parseBill('12.50'), 12.5);
    });

    test('returns null for empty, text, negative and NaN input', () {
      expect(parseBill(''), isNull);
      expect(parseBill('abc'), isNull);
      expect(parseBill('-5'), isNull);
      expect(parseBill('NaN'), isNull);
    });
  });

  testWidgets('totals update as the user types and picks a percent', (
    tester,
  ) async {
    await tester.pumpWidget(const TipApp());

    // Empty bill shows the message instead of a number.
    expect(find.text('Enter a valid amount'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '500');
    await tester.pump();
    expect(find.text('75.00'), findsOneWidget);
    expect(find.text('575.00'), findsOneWidget);

    await tester.tap(find.text('20%'));
    await tester.pump();
    expect(find.text('100.00'), findsOneWidget);
    expect(find.text('600.00'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'abc');
    await tester.pump();
    expect(find.text('Enter a valid amount'), findsOneWidget);
  });
}
