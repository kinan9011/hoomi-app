import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/hidden_amount_text.dart';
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

  testWidgets('renders merchant, account badge and cents amount in major '
      'units with the account currency', (tester) async {
    final tx = TransactionOut(
      id: 'tx1',
      type: TransactionType.expense,
      accountId: 'a1',
      amount: '12345', // wire value is Int64String cents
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
    await tester.pumpWidget(
      wrap(
        TransactionListRow(
          tx: tx,
          account: account,
          category: null,
          onTap: () {},
          onEdit: () {},
          onDelete: () {},
        ),
      ),
    );
    expect(find.text('Acme'), findsOneWidget);
    expect(find.text('Main'), findsOneWidget);
    expect(find.text('\u2212\$123.45'), findsOneWidget);
  });

  testWidgets('long category names do not overflow the row', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final tx = TransactionOut(
      id: 'tx2',
      type: TransactionType.income,
      accountId: 'a1',
      amount: '500',
      comment: 'Some fairly long comment for the row',
      transactionTime: '1700000000000',
    );
    final category = CategoryOut(
      id: 'c1',
      name: 'A very very long category name that would overflow',
    );
    await tester.pumpWidget(
      wrap(
        TransactionListRow(
          tx: tx,
          account: null,
          category: category,
          onTap: () {},
          onEdit: () {},
          onDelete: () {},
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('+5.00'), findsOneWidget);
  });

  testWidgets('hideAmount masks the amount until tapped', (tester) async {
    HiddenAmountText.resetReveals();
    addTearDown(HiddenAmountText.resetReveals);
    final semantics = tester.ensureSemantics();
    var opened = 0;
    final tx = TransactionOut(
      id: 'tx-hidden',
      type: TransactionType.expense,
      accountId: 'a1',
      amount: '12345',
      merchant: 'Acme',
      hideAmount: true,
      transactionTime: '1700000000000',
    );
    await tester.pumpWidget(
      wrap(
        TransactionListRow(
          tx: tx,
          account: null,
          category: null,
          onTap: () => opened++,
          onEdit: () {},
          onDelete: () {},
        ),
      ),
    );
    expect(find.text(kHiddenAmountMask), findsOneWidget);
    expect(find.text('\u2212123.45'), findsNothing);
    expect(
      find.bySemanticsLabel(RegExp(r'^Acme, Amount hidden')),
      findsOneWidget,
    );

    await tester.tap(find.text(kHiddenAmountMask));
    await tester.pump();
    expect(find.text('\u2212123.45'), findsOneWidget);
    expect(opened, 0);

    // The reveal is remembered for the session, keyed by transaction id.
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      wrap(
        TransactionListRow(
          tx: tx,
          account: null,
          category: null,
          onTap: () {},
          onEdit: () {},
          onDelete: () {},
        ),
      ),
    );
    expect(find.text('\u2212123.45'), findsOneWidget);
    semantics.dispose();
  });
}
