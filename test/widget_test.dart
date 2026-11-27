import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:knowit_game/main.dart';

void main() {
  testWidgets('Math Magic sprint runs for one minute', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const KnowItApp());

    final mathMagic = find.text('Math Magic');
    await tester.ensureVisible(mathMagic);
    await tester.tap(mathMagic);
    await tester.pumpAndSettle();

    expect(find.text('60-Second Sprint'), findsOneWidget);
    await tester.tap(find.text('PLAY THIS MODE →'));
    await tester.pumpAndSettle();

    expect(find.text('01:00'), findsOneWidget);
    for (var index = 0; index < 4; index++) {
      expect(find.byKey(ValueKey('math-option-$index')), findsOneWidget);
    }
    await tester.tap(find.byKey(const ValueKey('math-option-0')));
    await tester.pump();
    expect(find.byKey(const ValueKey('math-option-0')), findsOneWidget);

    await tester.pump(const Duration(seconds: 60));
    await tester.pumpAndSettle();
    expect(find.text('TIME’S UP!'), findsOneWidget);
    expect(find.textContaining('You answered 1 question.'), findsOneWidget);
    expect(find.textContaining('Accuracy:'), findsOneWidget);
  });
}
