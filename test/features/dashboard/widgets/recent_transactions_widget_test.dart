import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/recent_transactions_widget.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

Widget _wrap({required Widget child, required ProviderContainer container}) {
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

void main() {
  testWidgets('renders loading state with skeleton', (tester) async {
    final container = ProviderContainer(
      overrides: [
        recentTransactionsProvider.overrideWithValue(
          const AsyncValue.loading(),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      _wrap(
        container: container,
        child: RecentTransactionsWidget(onSeeAll: () {}, onRetry: () {}),
      ),
    );
    await tester.pump();
    expect(find.text('Recent'), findsOneWidget);
    expect(find.text('See all'), findsOneWidget);
  });

  testWidgets('renders empty state when list is empty', (tester) async {
    final container = ProviderContainer(
      overrides: [
        recentTransactionsProvider.overrideWithValue(
          const AsyncValue.data(<RecentTransactionRow>[]),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      _wrap(
        container: container,
        child: RecentTransactionsWidget(onSeeAll: () {}, onRetry: () {}),
      ),
    );
    await tester.pump();
    expect(find.text('No transactions yet.'), findsOneWidget);
  });

  testWidgets('renders rows when data present', (tester) async {
    final container = ProviderContainer(
      overrides: [
        recentTransactionsProvider.overrideWithValue(
          AsyncValue.data([
            RecentTransactionRow(
              payeeLabel: 'Coffee Shop',
              amountLabel: r'-$5.50',
              relativeDateLabel: 'Today',
              isExpense: true,
              onTap: () {},
            ),
            RecentTransactionRow(
              payeeLabel: 'Paycheck',
              amountLabel: r'+$1,200',
              relativeDateLabel: 'Yesterday',
              isExpense: false,
              onTap: () {},
            ),
          ]),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      _wrap(
        container: container,
        child: RecentTransactionsWidget(onSeeAll: () {}, onRetry: () {}),
      ),
    );
    await tester.pump();
    expect(find.text('Coffee Shop'), findsOneWidget);
    expect(find.text('Paycheck'), findsOneWidget);
    expect(find.text(r'-$5.50'), findsOneWidget);
    expect(find.text(r'+$1,200'), findsOneWidget);
  });

  testWidgets('renders error state with retry', (tester) async {
    final container = ProviderContainer(
      overrides: [
        recentTransactionsProvider.overrideWithValue(
          AsyncValue.error('boom', StackTrace.current),
        ),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      _wrap(
        container: container,
        child: RecentTransactionsWidget(onSeeAll: () {}, onRetry: () {}),
      ),
    );
    await tester.pump();
    expect(find.text('Retry'), findsOneWidget);
  });
}
