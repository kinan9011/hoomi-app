import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/budget_progress_widget.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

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
}
