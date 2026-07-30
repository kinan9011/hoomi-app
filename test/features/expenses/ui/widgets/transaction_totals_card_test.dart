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
      selectedCount: 0,
      view: TransactionView.list,
      onViewChanged: (_) {},
    )));
    expect(find.text('1000'), findsOneWidget);
    expect(find.text('400'), findsOneWidget);
    expect(find.text('600'), findsOneWidget);
  });
}