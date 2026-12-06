import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/expense_quick_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

AccountOut _wallet(String id, String name, {String? parent}) =>
    AccountOut(id: id, name: name, currency: 'EUR', parentAccountId: parent);

CategoryOut _cat(
  String id,
  String name,
  int count, {
  String type = 'expense',
}) => CategoryOut(
  id: id,
  name: name,
  transactionCount: count,
  categoryType: type,
);

final _categories = [
  _cat('c1', 'Groceries', 40),
  _cat('c2', 'Eating out', 30),
  _cat('c3', 'Utilities', 20),
  _cat('c4', 'Kids', 10),
  _cat('c5', 'Health', 9),
  _cat('c6', 'Pets', 8),
  _cat('c7', 'Garden', 2),
  _cat('c8', 'Gifts', 1),
  _cat('i1', 'Salary', 99, type: 'income'),
];

void _stub(
  _MockRepo repo, {
  List<AccountOut>? accounts,
  List<CategoryOut>? categories,
}) {
  when(
    () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer(
    (_) async =>
        accounts ?? [_wallet('w1', 'Joint account'), _wallet('w2', 'Card')],
  );
  when(
    () =>
        repo.fetchAccountBalance(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => const AccountBalanceOut());
  when(
    () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => categories ?? _categories);
  when(
    () => repo.createTransaction(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((inv) async {
    final r = inv.positionalArguments.first as TransactionCreate;
    return TransactionOut(
      id: 'new',
      type: r.type,
      accountId: r.accountId,
      amount: r.amount,
    );
  });
}

Future<GoRouter> _pump(
  WidgetTester tester,
  _MockRepo repo, {
  Size size = const Size(390, 1000),
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => showExpenseQuickSheet(context),
              child: const Text('open'),
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/:rest(.*)',
        builder: (_, s) => Scaffold(body: Text('at ${s.uri}')),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        routerConfig: router,
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return router;
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Finder get _amountField => find.descendant(
  of: find.byType(ExpenseQuickSheet),
  matching: find.byType(TextField),
);

TransactionCreate _captured(_MockRepo repo) =>
    verify(
          () => repo.createTransaction(
            captureAny(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).captured.single
        as TransactionCreate;

void main() {
  late _MockRepo repo;

  setUpAll(
    () => registerFallbackValue(
      const TransactionCreate(
        type: TransactionType.expense,
        accountId: 'x',
        amount: '0',
      ),
    ),
  );

  setUp(() {
    repo = _MockRepo();
    _stub(repo);
  });

  testWidgets('quick sheet saves transaction with chosen category and wallet', (
    tester,
  ) async {
    await _pump(tester, repo);
    expect(find.text('Add an expense'), findsOneWidget);
    expect(find.text('How much?'), findsOneWidget);

    await tester.enterText(_amountField, '12.5');
    await _tap(tester, find.widgetWithText(HChip, 'Eating out'));
    await _tap(tester, find.text('Card'));
    await _tap(tester, find.widgetWithText(HButton, 'Save expense'));

    final r = _captured(repo);
    expect(r.type, TransactionType.expense);
    expect(r.accountId, 'w2');
    expect(r.categoryId, 'c2');
    expect(r.amount, '1250');
    expect(find.byType(ExpenseQuickSheet), findsNothing);
    expect(find.text('€12.50 saved'), findsOneWidget);
  });

  testWidgets('Arabic-Indic digits with a comma decimal parse', (tester) async {
    await _pump(tester, repo, locale: const Locale('ar'));
    await tester.enterText(_amountField, '١٢,٥');
    final save = lookupAppLocalizations(const Locale('ar')).expenseSheetSave;
    await _tap(tester, find.widgetWithText(HButton, save));

    final r = _captured(repo);
    expect(r.amount, '1250');
    expect(r.accountId, 'w1'); // first wallet by default
    expect(r.categoryId, isNull);
  });

  testWidgets('top 6 expense categories by usage, More… shows the rest', (
    tester,
  ) async {
    await _pump(tester, repo);
    for (final name in [
      'Groceries',
      'Eating out',
      'Utilities',
      'Kids',
      'Health',
      'Pets',
    ]) {
      expect(find.widgetWithText(HChip, name), findsOneWidget, reason: name);
    }
    expect(find.text('Garden'), findsNothing);
    expect(find.text('Salary'), findsNothing); // income category

    await _tap(tester, find.widgetWithText(HChip, 'More…'));
    expect(find.widgetWithText(HChip, 'Garden'), findsOneWidget);
    expect(find.widgetWithText(HChip, 'Gifts'), findsOneWidget);
    expect(find.text('More…'), findsNothing);
    expect(find.text('Salary'), findsNothing);
  });

  testWidgets('tapping the chosen category again clears it', (tester) async {
    await _pump(tester, repo);
    await tester.enterText(_amountField, '3');
    await _tap(tester, find.widgetWithText(HChip, 'Kids'));
    await _tap(tester, find.widgetWithText(HChip, 'Kids'));
    await _tap(tester, find.widgetWithText(HButton, 'Save expense'));
    expect(_captured(repo).categoryId, isNull);
  });

  testWidgets('up to 3 wallets use a segmented control', (tester) async {
    await _pump(tester, repo);
    expect(find.byType(HSeg<String>), findsOneWidget);
  });

  testWidgets('more than 3 wallets become scrollable chips', (tester) async {
    _stub(
      repo,
      accounts: [
        _wallet('w1', 'Joint account'),
        _wallet('w2', 'Card'),
        _wallet('w3', 'Cash'),
        _wallet('w4', 'Savings'),
        // A parent wallet cannot be booked on.
        _wallet('p', 'Bank group'),
        _wallet('w5', 'Sub', parent: 'p'),
      ],
    );
    await _pump(tester, repo);
    expect(find.byType(HSeg<String>), findsNothing);
    expect(find.widgetWithText(HChip, 'Savings'), findsOneWidget);
    expect(find.text('Bank group'), findsNothing);

    await tester.enterText(_amountField, '1');
    await _tap(tester, find.widgetWithText(HChip, 'Sub'));
    await _tap(tester, find.widgetWithText(HButton, 'Save expense'));
    expect(_captured(repo).accountId, 'w5');
  });

  testWidgets('More options opens the full form prefilled', (tester) async {
    await _pump(tester, repo);
    await tester.enterText(_amountField, '12,5');
    await _tap(tester, find.text('Card'));
    await _tap(tester, find.widgetWithText(HButton, 'More options'));

    expect(find.byType(ExpenseQuickSheet), findsNothing);
    expect(
      find.text(
        'at ${Routes.expensesTransactionCreate_}?accountId=w2&amount=12.50',
      ),
      findsOneWidget,
    );
    verifyNever(
      () =>
          repo.createTransaction(any(), cancelToken: any(named: 'cancelToken')),
    );
  });

  testWidgets('More options carries the chosen category', (tester) async {
    await _pump(tester, repo);
    await tester.enterText(_amountField, '3');
    await _tap(tester, find.widgetWithText(HChip, 'Eating out'));
    await _tap(tester, find.widgetWithText(HButton, 'More options'));

    expect(
      find.text(
        'at ${Routes.expensesTransactionCreate_}'
        '?accountId=w1&amount=3.00&categoryId=c2',
      ),
      findsOneWidget,
    );
  });

  testWidgets('empty amount shows an error and saves nothing', (tester) async {
    await _pump(tester, repo);
    await _tap(tester, find.widgetWithText(HButton, 'Save expense'));
    expect(find.text('Enter an amount above zero'), findsOneWidget);
    expect(find.byType(ExpenseQuickSheet), findsOneWidget);
    verifyNever(
      () =>
          repo.createTransaction(any(), cancelToken: any(named: 'cancelToken')),
    );
  });

  testWidgets('save failure keeps the sheet open with an error', (
    tester,
  ) async {
    when(
      () =>
          repo.createTransaction(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('offline'));
    await _pump(tester, repo);
    await tester.enterText(_amountField, '4');
    await _tap(tester, find.widgetWithText(HButton, 'Save expense'));
    expect(find.byType(ExpenseQuickSheet), findsOneWidget);
    expect(find.text('Could not save transaction. Try again.'), findsOneWidget);
  });

  testWidgets('no wallet offers Add Wallet instead of the form', (
    tester,
  ) async {
    _stub(repo, accounts: const []);
    await _pump(tester, repo);
    expect(find.text('Add a wallet first to log expenses.'), findsOneWidget);
    expect(find.text('Save expense'), findsNothing);
    await _tap(tester, find.widgetWithText(HButton, 'Add Wallet'));
    expect(find.text('at ${Routes.expensesWalletCreate_}'), findsOneWidget);
  });

  testWidgets('fits 320x640 at 2x text in Arabic', (tester) async {
    await _pump(
      tester,
      repo,
      size: const Size(320, 640),
      locale: const Locale('ar'),
      textScale: 2,
    );
    expect(tester.takeException(), isNull);
    expect(find.byType(ExpenseQuickSheet), findsOneWidget);
  });
}
