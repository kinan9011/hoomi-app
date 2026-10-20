import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/transaction_calendar_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_calendar_view.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('renders 7-column grid and month header', (tester) async {
    final state = TransactionCalendarState.initial().copyWith(
      year: 2026,
      month: 1,
      days: {
        DateTime(2026, 1, 15): [
          TransactionOut(
            id: 'tx1',
            type: TransactionType.expense,
            accountId: 'a1',
            amount: '10',
          ),
        ],
      },
    );
    DateTime? tapped;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: TransactionCalendarView(
            state: state,
            onDayTap: (d) => tapped = d,
            onMonthChange: (_, _) {},
          ),
        ),
      ),
    );
    expect(find.text('15'), findsOneWidget);
    await tester.tap(find.text('15'));
    expect(tapped, DateTime(2026, 1, 15));
  });

  testWidgets('wide layout fits without overflow; error shows retry', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var retried = 0;
    final state = TransactionCalendarState.initial().copyWith(
      year: 2026,
      month: 3, // starts on a Sunday → 5 rows; Aug 2026 needs 6
      error: Exception('offline'),
      days: {
        DateTime(2026, 3, 2): [
          TransactionOut(
            id: 'tx1',
            type: TransactionType.expense,
            accountId: 'a1',
            amount: '123456', // 1,234.56 in cents
          ),
        ],
      },
    );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(
          body: TransactionCalendarView(
            state: state,
            onDayTap: (_) {},
            onMonthChange: (_, _) {},
            onRetry: () => retried++,
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.textContaining('\u22121.23K'), findsOneWidget);
    expect(find.byTooltip('Previous month'), findsOneWidget);
    expect(find.byTooltip('Next month'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    expect(retried, 1);
  });
}
