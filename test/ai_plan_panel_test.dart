import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:liik_mobile/l10n/app_localizations.dart';
import 'package:liik_mobile/pages/ai_activity_widgets.dart';

void main() {
  testWidgets('free MCP usage displays the real limits and upgrade option',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: SingleChildScrollView(
            child: AiPlanPanel(plan: {
          'plan': 'free',
          'active_connections': 1,
          'connection_limit': 1,
          'monthly_changes_used': 7,
          'monthly_changes_limit': 10,
          'timezone': 'Europe/Istanbul',
          'plans': {
            'free': {'connections': 1, 'monthly_changes': 10},
            'premium': {'connections': 10, 'monthly_changes': null},
          },
        })),
      ),
    ));
    expect(find.text('Active connections: 1 / 1'), findsOneWidget);
    expect(find.text('Approved changes this month: 7 / 10'), findsOneWidget);
    expect(find.textContaining('Europe/Istanbul'), findsOneWidget);
    expect(find.text('View Premium'), findsOneWidget);
    await tester.tap(find.text('Compare plans and limits'));
    await tester.pumpAndSettle();
    expect(find.text('10 approved changes per month'), findsOneWidget);
    expect(find.text('Up to 10 active AI connections'), findsOneWidget);
    expect(
        find.textContaining(
            'Only approved changes that are successfully applied'),
        findsOneWidget);
  });

  testWidgets('premium MCP usage has no monthly limit', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: AiPlanPanel(plan: {
          'plan': 'premium',
          'active_connections': 2,
          'connection_limit': 10,
          'monthly_changes_used': 20,
          'monthly_changes_limit': null,
          'timezone': 'UTC',
        }),
      ),
    ));
    expect(find.text('Active connections: 2 / 10'), findsOneWidget);
    expect(find.text('No monthly MCP change limit'), findsOneWidget);
    expect(find.text('View Premium'), findsNothing);
  });
}
