import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/transaction_list_row.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: Scaffold(body: child),
      );

  testWidgets('renders merchant, amount, and currency badge', (tester) async {
    final tx = TransactionOut(
      id: 'tx1',
      type: TransactionType.expense,
      accountId: 'a1',
      amount: '123.45',
      merchant: 'Acme',
      transactionTime: '1700000000000',
    );
    final account = AccountOut(
      id: 'a1',
      name: 'Main',
      currency: 'usd',
      accountType: 'cash',
      status: AccountStatus.active,
      balance: '0',
    );
    await tester.pumpWidget(wrap(TransactionListRow(
      tx: tx,
      account: account,
      category: null,
      onTap: () {},
      onEdit: () {},
      onDelete: () {},
    )));
    expect(find.text('Acme'), findsOneWidget);
    expect(find.text('USD'), findsOneWidget);
    expect(find.text('-123.45'), findsOneWidget);
  });
}