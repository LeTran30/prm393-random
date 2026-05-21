// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:random/main.dart';

void main() {
  testWidgets('Random number generator UI smoke test',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('True Random Number Generator'), findsOneWidget);
    expect(find.text('Min: '), findsOneWidget);
    expect(find.text('Max: '), findsOneWidget);
    expect(find.text('Generate'), findsOneWidget);
    expect(find.text('Result: -'), findsOneWidget);
    expect(find.byType(TextField), findsNWidgets(2));
  });
}
