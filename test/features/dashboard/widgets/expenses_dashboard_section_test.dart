import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/expenses_dashboard_section.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'dashboard_widget_test_utils.dart';

Widget _wrap({required ProviderContainer container}) {
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: ExpensesDashboardSection(onSeeAll: () {}, onRetry: () {}),
      ),
    ),
  );
}

void main() {
  testWidgets('renders loading state with skeleton by default', (tester) async {
    final container = ProviderContainer(
      overrides: [
        expensesDashboardProvider.overrideWithValue(const AsyncValue.loading()),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_wrap(container: container));
    await tester.pump();
    expect(find.text('Expenses'), findsOneWidget);
    expect(find.text('See all'), findsOneWidget);
  });

  testWidgets('renders data state when provider has stats', (tester) async {
    final container = ProviderContainer(
      overrides: [
        expensesDashboardProvider.overrideWithValue(
          AsyncValue.data(
            const ExpensesDashboardStats(
              netThisMonthLabel: r'+$1,234',
              activeBudgetsCount: 3,
              lowestBalanceLabel: r'$50',
            ),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_wrap(container: container));
    await tester.pump();
    expect(find.text(r'+$1,234'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text(r'$50'), findsOneWidget);
  });

  testWidgets('renders error state with retry button', (tester) async {
    final container = ProviderContainer(
      overrides: [
        expensesDashboardProvider.overrideWithValue(
          AsyncValue.error('boom', StackTrace.current),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_wrap(container: container));
    await tester.pump();
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('renders empty message when all stats are zero/empty', (
    tester,
  ) async {
    final container = ProviderContainer(
      overrides: [
        expensesDashboardProvider.overrideWithValue(
          const AsyncValue.data(
            ExpensesDashboardStats(
              netThisMonthLabel: '',
              activeBudgetsCount: 0,
              lowestBalanceLabel: '',
            ),
          ),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(_wrap(container: container));
    await tester.pump();
    expect(
      find.text('No expenses yet — tap + to add a transaction.'),
      findsOneWidget,
    );
  });

  testWidgets('see-all and retry callbacks wire through', (tester) async {
    var seeAllTaps = 0;
    var retryTaps = 0;
    final container = ProviderContainer(
      overrides: [
        expensesDashboardProvider.overrideWithValue(
          AsyncValue.error('boom', StackTrace.current),
        ),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ExpensesDashboardSection(
              onSeeAll: () => seeAllTaps++,
              onRetry: () => retryTaps++,
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('See all'));
    await tester.pump();
    await tester.tap(find.text('Retry'));
    await tester.pump();
    expect(seeAllTaps, 1);
    expect(retryTaps, 1);
  });

  group('layout and locale', () {
    const longStats = ExpensesDashboardStats(
      netThisMonthLabel: '',
      activeBudgetsCount: 12,
      lowestBalanceLabel: '',
      netThisMonth: -1234567.89,
      currency: 'EUR',
      lowestBalance: -98765.43,
      lowestBalanceCurrency: 'EUR',
    );

    testWidgets('formats raw amounts in the current locale', (tester) async {
      await pumpDashboardWidget(
        tester,
        ExpensesDashboardSection(onSeeAll: () {}, onRetry: () {}),
        locale: const Locale('de'),
        overrides: [
          expensesDashboardProvider.overrideWithValue(
            const AsyncValue.data(longStats),
          ),
        ],
      );
      expect(find.textContaining('1.234.567,89'), findsOneWidget);
      expect(find.textContaining('98.765,43'), findsOneWidget);
    });

    testWidgets('missing lowest balance shows a dash, not blank', (
      tester,
    ) async {
      await pumpDashboardWidget(
        tester,
        ExpensesDashboardSection(onSeeAll: () {}, onRetry: () {}),
        overrides: [
          expensesDashboardProvider.overrideWithValue(
            const AsyncValue.data(
              ExpensesDashboardStats(
                netThisMonthLabel: r'$0.00',
                activeBudgetsCount: 1,
                lowestBalanceLabel: '',
              ),
            ),
          ),
        ],
      );
      expect(find.text('—'), findsOneWidget);
    });

    testWidgets('raw zero net with no budgets or accounts is empty', (
      tester,
    ) async {
      await pumpDashboardWidget(
        tester,
        ExpensesDashboardSection(onSeeAll: () {}, onRetry: () {}),
        overrides: [
          expensesDashboardProvider.overrideWithValue(
            const AsyncValue.data(
              ExpensesDashboardStats(
                netThisMonthLabel: r'$0.00',
                activeBudgetsCount: 0,
                lowestBalanceLabel: '',
                netThisMonth: 0,
              ),
            ),
          ),
        ],
      );
      expect(
        find.text('No expenses yet — tap + to add a transaction.'),
        findsOneWidget,
      );
    });

    testWidgets('error never shows raw exception text', (tester) async {
      await pumpDashboardWidget(
        tester,
        ExpensesDashboardSection(onSeeAll: () {}, onRetry: () {}),
        overrides: [
          expensesDashboardProvider.overrideWithValue(
            AsyncValue.error(
              Exception('SocketException: boom'),
              StackTrace.empty,
            ),
          ),
        ],
      );
      expect(find.textContaining('SocketException'), findsNothing);
      expect(find.text("Couldn't load your expenses."), findsOneWidget);
    });

    for (final (locale, scale, width) in [
      (const Locale('en'), 2.0, 320.0),
      (const Locale('ar'), 2.0, 320.0),
      (const Locale('de'), 2.0, 320.0),
      (const Locale('de'), 1.0, 1024.0),
    ]) {
      testWidgets('no overflow at ${width}px, $locale, x$scale', (
        tester,
      ) async {
        await pumpDashboardWidget(
          tester,
          ExpensesDashboardSection(onSeeAll: () {}, onRetry: () {}),
          width: width,
          locale: locale,
          textScale: scale,
          overrides: [
            expensesDashboardProvider.overrideWithValue(
              const AsyncValue.data(longStats),
            ),
          ],
        );
        expectNoCollapsedText(tester);
      });
    }

    testWidgets('empty state survives 320px at x2 in RTL', (tester) async {
      await pumpDashboardWidget(
        tester,
        ExpensesDashboardSection(onSeeAll: () {}, onRetry: () {}),
        width: 320,
        locale: const Locale('ar'),
        textScale: 2,
        overrides: [
          expensesDashboardProvider.overrideWithValue(
            const AsyncValue.data(
              ExpensesDashboardStats(
                netThisMonthLabel: '',
                activeBudgetsCount: 0,
                lowestBalanceLabel: '',
              ),
            ),
          ),
        ],
      );
      expectNoCollapsedText(tester);
    });
  });
}
