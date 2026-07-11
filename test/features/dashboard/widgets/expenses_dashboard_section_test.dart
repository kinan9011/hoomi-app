import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/expenses_dashboard_section.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap() {
  return ProviderScope(
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: ExpensesDashboardSection(
          onSeeAll: () {},
          onRetry: () {},
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('renders loading state with skeleton by default',
      (tester) async {
    await tester.pumpWidget(_wrap());
    await tester.pump();
    expect(find.text('Expenses'), findsOneWidget);
    expect(find.text('See all'), findsOneWidget);
  });

  testWidgets('renders data state when provider has stats', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(expensesDashboardProvider.notifier).state =
        AsyncValue.data(
      const ExpensesDashboardStats(
        netThisMonthLabel: r'+$1,234',
        activeBudgetsCount: 3,
        lowestBalanceLabel: r'$50',
      ),
    );

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ExpensesDashboardSection(onSeeAll: () {}, onRetry: () {}),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text(r'+$1,234'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text(r'$50'), findsOneWidget);
  });

  testWidgets('renders error state with retry button', (tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    container.read(expensesDashboardProvider.notifier).state =
        AsyncValue.error('boom', StackTrace.current);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: ExpensesDashboardSection(onSeeAll: () {}, onRetry: () {}),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Retry'), findsOneWidget);
  });
}