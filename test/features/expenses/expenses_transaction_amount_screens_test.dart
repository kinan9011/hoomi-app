import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/transaction_detail_controller.dart';
import 'package:hoomi_app/features/expenses/data/transaction_pictures_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transaction_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

const _transaction = TransactionOut(
  id: 'tx1',
  type: TransactionType.expense,
  accountId: 'account1',
  categoryId: 'cat1',
  amount: '100000', // Int64String cents
);

Widget _wrap(Widget child, List<Override> overrides) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: ThemeData(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: child,
    ),
  );
}

List<Override> _overrides(TransactionOut tx) => [
  expensesRepositoryProvider.overrideWithValue(_StubRepo()),
  transactionDetailControllerProvider(
    tx.id,
  ).overrideWith((ref) => _StubTransactionDetailController(tx)),
  transactionPicturesControllerProvider(
    tx.id,
  ).overrideWith((ref) => _StubTransactionPicturesController()),
];

void main() {
  testWidgets('transaction detail shows the cents amount in major units', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        const ExpensesTransactionDetailScreen(transactionId: 'tx1'),
        _overrides(_transaction),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    // Expense amounts carry the design's minus sign (U+2212).
    expect(find.text('\u2212€1,000.00'), findsOneWidget);
  });

  testWidgets('transaction detail resolves wallet and category names', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(
        const ExpensesTransactionDetailScreen(transactionId: 'tx1'),
        _overrides(_transaction),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Main wallet'), findsOneWidget);
    expect(find.text('Groceries'), findsOneWidget);
    expect(find.text('account1'), findsNothing);
    expect(find.text('cat1'), findsNothing);
    // The primary action reads "Edit", not a screen title.
    expect(find.widgetWithText(HButton, 'Edit'), findsOneWidget);
  });

  testWidgets('modify-balance is not labelled as a transfer', (tester) async {
    await tester.pumpWidget(
      _wrap(
        const ExpensesTransactionDetailScreen(transactionId: 'tx1'),
        _overrides(_transaction.copyWith(type: TransactionType.modifyBalance)),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Modify balance'), findsOneWidget);
    expect(find.text('Transfer'), findsNothing);
  });
}

class _StubTransactionDetailController extends TransactionDetailController {
  _StubTransactionDetailController(TransactionOut transaction)
    : super(
        repository: _StubRepo(),
        txId: transaction.id,
        cancelToken: CancelToken(),
      ) {
    state = AsyncValue.data(transaction);
  }
}

class _StubTransactionPicturesController extends TransactionPicturesController {
  _StubTransactionPicturesController()
    : super(
        repository: _StubRepo(),
        txId: _transaction.id,
        cancelToken: CancelToken(),
      ) {
    state = const TransactionPicturesState(
      status: TransactionPicturesStatus.loaded,
      pictures: [],
      txId: 'tx1',
    );
  }
}

class _StubRepo extends ExpensesRepository {
  _StubRepo() : super(Dio());

  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async => [
    const AccountOut(
      id: 'account1',
      name: 'Main wallet',
      currency: 'eur',
      accountType: 'cash',
      balance: '0',
    ),
  ];

  @override
  Future<List<CategoryOut>> fetchCategories({CancelToken? cancelToken}) async =>
      const [CategoryOut(id: 'cat1', name: 'Groceries')];
}
