import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_totals_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: Scaffold(body: child),
  );

  testWidgets('renders income, expense, and net totals', (tester) async {
    const data = TransactionListOut(
      totalIncome: '100000', // Int64String cents
      totalExpense: '40000',
      totalNet: '60000',
    );
    await tester.pumpWidget(
      wrap(
        TransactionTotalsCard(
          data: data,
          selectedCount: 3,
          view: TransactionView.list,
          onViewChanged: (_) {},
        ),
      ),
    );
    expect(find.text('3 selected'), findsOneWidget);
    expect(find.text('Income'), findsOneWidget);
    expect(find.text('Expense'), findsOneWidget);
    expect(find.text('Net'), findsOneWidget);
    expect(find.text('1,000.00'), findsOneWidget);
    expect(find.text('400.00'), findsOneWidget);
    expect(find.text('600.00'), findsOneWidget);
  });

  testWidgets('uses the wallet currency when scoped to one wallet', (
    tester,
  ) async {
    const data = TransactionListOut(
      totalIncome: '1250',
      totalExpense: '0',
      totalNet: '1250',
    );
    await tester.pumpWidget(
      wrap(
        TransactionTotalsCard(
          data: data,
          selectedCount: 0,
          view: TransactionView.list,
          onViewChanged: (_) {},
          currency: 'usd',
        ),
      ),
    );
    expect(find.text('\$12.50'), findsNWidgets(2));
    expect(find.text('\$0.00'), findsOneWidget);
  });

  testWidgets('D5: one labelled row per currency from totals[]', (
    tester,
  ) async {
    const data = TransactionListOut(
      totals: [
        TransactionCurrencyTotal(
          currency: 'EUR',
          income: '1000',
          expense: '400',
          net: '600',
        ),
        TransactionCurrencyTotal(
          currency: 'USD',
          income: '0',
          expense: '250',
          net: '-250',
        ),
      ],
    );
    await tester.pumpWidget(
      wrap(
        TransactionTotalsCard(
          data: data,
          selectedCount: 0,
          view: TransactionView.list,
          onViewChanged: (_) {},
          // A scoped-wallet currency must not override server currencies.
          currency: 'gbp',
        ),
      ),
    );
    expect(find.text('EUR'), findsOneWidget);
    expect(find.text('USD'), findsOneWidget);
    expect(find.text('Income'), findsNWidgets(2));
    expect(find.text('€10.00'), findsOneWidget);
    expect(find.text('\$2.50'), findsOneWidget);
    expect(find.textContaining('£'), findsNothing);
  });

  testWidgets('D5: a single totals[] entry shows no currency label', (
    tester,
  ) async {
    const data = TransactionListOut(
      totals: [
        TransactionCurrencyTotal(
          currency: 'EUR',
          income: '1000',
          expense: '0',
          net: '1000',
        ),
      ],
    );
    await tester.pumpWidget(
      wrap(
        TransactionTotalsCard(
          data: data,
          selectedCount: 0,
          view: TransactionView.list,
          onViewChanged: (_) {},
        ),
      ),
    );
    expect(find.text('EUR'), findsNothing);
    expect(find.text('€10.00'), findsNWidgets(2));
  });

  testWidgets('view-mode toggle fires onViewChanged for List and Calendar', (
    tester,
  ) async {
    const data = TransactionListOut(
      totalIncome: '1000',
      totalExpense: '400',
      totalNet: '600',
    );
    var current = TransactionView.list;
    final fired = <TransactionView>[];
    Widget rebuild() => TransactionTotalsCard(
      data: data,
      selectedCount: 0,
      view: current,
      onViewChanged: (v) => fired.add(v),
    );
    await tester.pumpWidget(wrap(rebuild()));

    final segmented = find.byType(HSeg<TransactionView>);
    expect(segmented, findsOneWidget);

    await tester.tap(
      find.descendant(of: segmented, matching: find.text('Calendar')),
    );
    expect(fired, [TransactionView.calendar]);
    current = TransactionView.calendar;
    await tester.pumpWidget(wrap(rebuild()));

    await tester.tap(
      find.descendant(of: segmented, matching: find.text('List')),
    );
    expect(fired, [TransactionView.calendar, TransactionView.list]);
  });
}
