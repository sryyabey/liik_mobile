// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:liik_mobile/main.dart';

void main() {
  testWidgets('LiikApp renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: LiikApp()));

    // Wait for initial async operations (e.g. SharedPreferences token check)
    await tester.pumpAndSettle(const Duration(seconds: 1));

    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
