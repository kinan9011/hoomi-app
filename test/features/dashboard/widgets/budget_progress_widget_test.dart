import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/budget_progress_widget.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'dashboard_widget_test_utils.dart';

void main() {
  Widget wrap({required Widget child, required ProviderContainer container}) {
    return UncontrolledProviderScope(
      container: container,
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: child),
      ),
    );
  }

  testWidgets('renders loading skeleton', (tester) async {
    final container = ProviderContainer(
      overrides: [
        budgetProgressProvider.overrideWithValue(const AsyncValue.loading()),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      wrap(
        container: container,
        child: BudgetProgressWidget(onManage: () {}, onRetry: () {}),
      ),
    );
    await tester.pump();
    expect(find.text('Budgets'), findsOneWidget);
    expect(find.text('Manage'), findsOneWidget);
  });

  testWidgets('renders empty state', (tester) async {
    final container = ProviderContainer(
      overrides: [
        budgetProgressProvider.overrideWithValue(
          const AsyncValue.data(<BudgetProgressRow>[]),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      wrap(
        container: container,
        child: BudgetProgressWidget(onManage: () {}, onRetry: () {}),
      ),
    );
    await tester.pump();
    expect(find.text('No active budgets.'), findsOneWidget);
  });

  testWidgets('renders rows with progress', (tester) async {
    final container = ProviderContainer(
      overrides: [
        budgetProgressProvider.overrideWithValue(
          AsyncValue.data([
            BudgetProgressRow(label: 'Food', percentUsed: 0.4, onTap: () {}),
            BudgetProgressRow(
              label: 'Transport',
              percentUsed: 0.95,
              onTap: () {},
            ),
          ]),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      wrap(
        container: container,
        child: BudgetProgressWidget(onManage: () {}, onRetry: () {}),
      ),
    );
    await tester.pump();
    expect(find.text('Food'), findsOneWidget);
    expect(find.text('40%'), findsOneWidget);
    expect(find.text('Transport'), findsOneWidget);
    expect(find.text('95%'), findsOneWidget);
  });

  testWidgets('renders error state', (tester) async {
    final container = ProviderContainer(
      overrides: [
        budgetProgressProvider.overrideWithValue(
          AsyncValue.error('boom', StackTrace.current),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      wrap(
        container: container,
        child: BudgetProgressWidget(onManage: () {}, onRetry: () {}),
      ),
    );
    await tester.pump();
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('over budget: bar clamped, label shows the real value', (
    tester,
  ) async {
    await pumpDashboardWidget(
      tester,
      BudgetProgressWidget(onManage: () {}, onRetry: () {}),
      overrides: [
        budgetProgressProvider.overrideWithValue(
          AsyncValue.data([
            BudgetProgressRow(
              label: 'Groceries',
              percentUsed: 1.35,
              onTap: () {},
            ),
          ]),
        ),
      ],
    );
    expect(find.text('135%'), findsOneWidget);
    final bar = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(bar.value, 1.0);
    expect(find.byIcon(Icons.warning_amber_rounded), findsOneWidget);
  });

  testWidgets('unknown progress shows a dash instead of 0%', (tester) async {
    await pumpDashboardWidget(
      tester,
      BudgetProgressWidget(onManage: () {}, onRetry: () {}),
      overrides: [
        budgetProgressProvider.overrideWithValue(
          AsyncValue.data([
            BudgetProgressRow(label: 'Rent', percentUsed: null, onTap: () {}),
          ]),
        ),
      ],
    );
    expect(find.text('—'), findsOneWidget);
    expect(find.text('0%'), findsNothing);
  });

  testWidgets('row tap fires the row callback', (tester) async {
    var taps = 0;
    await pumpDashboardWidget(
      tester,
      BudgetProgressWidget(onManage: () {}, onRetry: () {}),
      overrides: [
        budgetProgressProvider.overrideWithValue(
          AsyncValue.data([
            BudgetProgressRow(
              label: 'Fuel',
              percentUsed: 0.5,
              onTap: () => taps++,
            ),
          ]),
        ),
      ],
    );
    await tester.tap(find.text('Fuel'));
    expect(taps, 1);
  });

  for (final (locale, scale, width) in [
    (const Locale('en'), 2.0, 320.0),
    (const Locale('ar'), 2.0, 320.0),
    (const Locale('de'), 2.0, 320.0),
  ]) {
    testWidgets('no overflow at ${width}px, $locale, x$scale', (tester) async {
      await pumpDashboardWidget(
        tester,
        BudgetProgressWidget(onManage: () {}, onRetry: () {}),
        width: width,
        locale: locale,
        textScale: scale,
        overrides: [
          budgetProgressProvider.overrideWithValue(
            AsyncValue.data([
              BudgetProgressRow(
                label: 'Household & cleaning supplies for the whole family',
                percentUsed: 12.5,
                onTap: () {},
              ),
              BudgetProgressRow(label: 'Fuel', percentUsed: 0.2, onTap: () {}),
            ]),
          ),
        ],
      );
      expectNoCollapsedText(tester);
    });
  }
}
