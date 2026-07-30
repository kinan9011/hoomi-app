import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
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
      totalIncome: '1000',
      totalExpense: '400',
      totalNet: '600',
    );
    await tester.pumpWidget(wrap(TransactionTotalsCard(
      data: data,
      selectedCount: 3,
      view: TransactionView.list,
      onViewChanged: (_) {},
    )));
    expect(find.text('Selected'), findsOneWidget);
    expect(find.text('Income'), findsOneWidget);
    expect(find.text('Expense'), findsOneWidget);
    expect(find.text('Net'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('1000'), findsOneWidget);
    expect(find.text('400'), findsOneWidget);
    expect(find.text('600'), findsOneWidget);
  });

  testWidgets('view-mode toggle fires onViewChanged for List and Calendar',
      (tester) async {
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

    final segmented = find.byType(SegmentedButton<TransactionView>);
    expect(segmented, findsOneWidget);

    await tester.tap(find.descendant(
      of: segmented,
      matching: find.text('Calendar'),
    ));
    expect(fired, [TransactionView.calendar]);
    current = TransactionView.calendar;
    await tester.pumpWidget(wrap(rebuild()));

    await tester.tap(find.descendant(
      of: segmented,
      matching: find.text('List'),
    ));
    expect(fired, [TransactionView.calendar, TransactionView.list]);
  });
}