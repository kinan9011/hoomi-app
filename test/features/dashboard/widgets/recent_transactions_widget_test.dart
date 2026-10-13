import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/hidden_amount_text.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/recent_transactions_widget.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'dashboard_widget_test_utils.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart'
    show TransactionType;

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

  testWidgets('raw amount and date are localized with sign', (tester) async {
    final now = DateTime.now();
    await pumpDashboardWidget(
      tester,
      RecentTransactionsWidget(onSeeAll: () {}, onRetry: () {}),
      locale: const Locale('de'),
      overrides: [
        recentTransactionsProvider.overrideWithValue(
          AsyncValue.data([
            RecentTransactionRow(
              payeeLabel: 'Bäckerei',
              amountLabel: 'ignored',
              relativeDateLabel: 'ignored',
              isExpense: true,
              type: TransactionType.expense,
              amount: 1234.5,
              currency: 'EUR',
              date: now.subtract(const Duration(days: 3)),
              onTap: () {},
            ),
            RecentTransactionRow(
              payeeLabel: 'Gehalt',
              amountLabel: 'ignored',
              relativeDateLabel: 'ignored',
              isExpense: false,
              type: TransactionType.income,
              amount: 10,
              currency: 'EUR',
              date: now,
              onTap: () {},
            ),
          ]),
        ),
      ],
    );
    expect(find.textContaining('−1.234,50'), findsOneWidget);
    expect(find.textContaining('+10,00'), findsOneWidget);
    expect(find.text('vor 3 Tagen'), findsOneWidget);
    expect(find.text('Heute'), findsOneWidget);
    expect(find.text('ignored'), findsNothing);
  });

  testWidgets('hidden amount is masked, announced as hidden, revealed on tap', (
    tester,
  ) async {
    HiddenAmountText.resetReveals();
    addTearDown(HiddenAmountText.resetReveals);
    final semantics = tester.ensureSemantics();
    var opened = 0;
    final container = ProviderContainer(
      overrides: [
        recentTransactionsProvider.overrideWithValue(
          AsyncValue.data([
            RecentTransactionRow(
              payeeLabel: 'Secret Shop',
              amountLabel: '',
              relativeDateLabel: 'Today',
              isExpense: true,
              type: TransactionType.expense,
              amount: 42,
              currency: 'USD',
              hideAmount: true,
              transactionId: 'tx-hidden',
              onTap: () => opened++,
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

    expect(find.text(kHiddenAmountMask), findsOneWidget);
    expect(find.textContaining('42.00'), findsNothing);
    expect(
      find.bySemanticsLabel(RegExp('Secret Shop.*Amount hidden')),
      findsOneWidget,
    );
    expect(find.bySemanticsLabel(RegExp('42')), findsNothing);

    await tester.tap(find.text(kHiddenAmountMask));
    await tester.pump();
    expect(find.text(kHiddenAmountMask), findsNothing);
    expect(find.textContaining('42.00'), findsOneWidget);
    expect(opened, 0, reason: 'revealing must not open the transaction');
    semantics.dispose();
  });

  for (final (locale, scale, width) in [
    (const Locale('en'), 2.0, 320.0),
    (const Locale('ar'), 2.0, 320.0),
    (const Locale('de'), 2.0, 320.0),
  ]) {
    testWidgets('no overflow at ${width}px, $locale, x$scale', (tester) async {
      await pumpDashboardWidget(
        tester,
        RecentTransactionsWidget(onSeeAll: () {}, onRetry: () {}),
        width: width,
        locale: locale,
        textScale: scale,
        overrides: [
          recentTransactionsProvider.overrideWithValue(
            AsyncValue.data([
              RecentTransactionRow(
                payeeLabel: 'A merchant with a remarkably long name GmbH',
                amountLabel: '',
                relativeDateLabel: '',
                isExpense: true,
                amount: 98765432.1,
                currency: 'EUR',
                date: DateTime(2024, 2, 29),
                onTap: () {},
              ),
            ]),
          ),
        ],
      );
      expectNoCollapsedText(tester);
    });
  }
}
