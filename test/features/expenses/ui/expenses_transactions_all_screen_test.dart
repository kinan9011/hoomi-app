import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_all_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void _useViewport(WidgetTester tester, {required Size logicalSize}) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = logicalSize;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

GoRouter _routerWithPushCapture(
  void Function(String) onPush,
  String? initialAccountId,
) {
  final capture = onPush;
  return GoRouter(
    initialLocation: '/expenses/transactions',
    routes: [
      GoRoute(
        path: '/expenses/transactions',
        builder: (_, _) =>
            ExpensesTransactionsAllScreen(initialAccountId: initialAccountId),
        routes: [
          GoRoute(
            path: ':txId',
            builder: (_, state) =>
                Scaffold(body: Text('detail:${state.pathParameters['txId']}')),
          ),
          GoRoute(
            path: 'create',
            builder: (_, _) => const Scaffold(body: Text('create')),
          ),
        ],
      ),
    ],
    redirect: (context, state) {
      capture(state.uri.toString());
      return null;
    },
  );
}

void main() {
  late _MockRepo repo;
  setUp(() {
    repo = _MockRepo();
    registerFallbackValue(TransactionQuery.empty());
    registerFallbackValue(<String, dynamic>{});
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const TransactionListOut());
    when(
      () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <AccountOut>[]);
    when(
      () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <CategoryOut>[]);
    when(
      () => repo.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <TagOut>[]);
    when(
      () => repo.fetchTagGroups(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <TagGroupOut>[]);
  });

  Widget scopedRouter({
    String? initialAccountId,
    required void Function(String) onPush,
  }) {
    return ProviderScope(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp.router(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        routerConfig: _routerWithPushCapture(onPush, initialAccountId),
      ),
    );
  }

  Widget scopedHome({String? initialAccountId}) {
    return ProviderScope(
      overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        theme: ThemeData(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: ExpensesTransactionsAllScreen(initialAccountId: initialAccountId),
      ),
    );
  }

  testWidgets('renders summary cards, totals, and FAB', (tester) async {
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [
          TransactionOut(
            id: 'tx1',
            type: TransactionType.expense,
            accountId: 'a1',
            amount: '5000', // Int64String cents
            merchant: 'Acme',
          ),
        ],
        totalCount: 1,
        totalIncome: '0',
        totalExpense: '5000',
        totalNet: '-5000',
      ),
    );
    when(
      () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => [
        AccountOut(
          id: 'a1',
          name: 'Main',
          currency: 'usd',
          accountType: 'cash',
          status: AccountStatus.active,
          balance: '0',
        ),
      ],
    );
    _useViewport(tester, logicalSize: const Size(400, 800));
    await tester.pumpWidget(scopedRouter(onPush: (_) {}));
    await tester.pumpAndSettle();
    expect(find.text('All Transactions'), findsOneWidget);
    // Row amount uses the wallet currency; mixed-wallet totals are plain.
    expect(find.text('\u2212\$50.00'), findsOneWidget);
    expect(find.text('\u221250.00'), findsOneWidget);
    expect(find.text('1 transaction'), findsOneWidget);
  });

  testWidgets('account filter pins when initialAccountId set', (tester) async {
    _useViewport(tester, logicalSize: const Size(400, 800));
    await tester.pumpWidget(scopedHome(initialAccountId: 'a1'));
    await tester.pumpAndSettle();
    verify(
      () => repo.fetchTransactions(
        any(that: predicate<TransactionQuery>((q) => q.accountId == 'a1')),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(greaterThan(0));
  });

  testWidgets('tapping row opens detail route', (tester) async {
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [
          TransactionOut(
            id: 'tx1',
            type: TransactionType.expense,
            accountId: 'a1',
            amount: '50',
            merchant: 'Acme',
          ),
        ],
        totalCount: 1,
        totalIncome: '0',
        totalExpense: '50',
        totalNet: '-50',
      ),
    );
    _useViewport(tester, logicalSize: const Size(400, 800));
    final pushedPaths = <String>[];
    await tester.pumpWidget(scopedRouter(onPush: pushedPaths.add));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Acme'));
    await tester.pumpAndSettle();
    expect(pushedPaths, contains('/expenses/transactions/tx1'));
  });

  testWidgets('day-grouping header is localized, not hardcoded English', (
    tester,
  ) async {
    final nowMs = DateTime.now().millisecondsSinceEpoch.toString();
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => TransactionListOut(
        transactions: [
          TransactionOut(
            id: 'tx1',
            type: TransactionType.expense,
            accountId: 'a1',
            amount: '50',
            merchant: 'Acme',
            transactionTime: nowMs,
          ),
        ],
        totalCount: 1,
        totalIncome: '0',
        totalExpense: '50',
        totalNet: '-50',
      ),
    );
    _useViewport(tester, logicalSize: const Size(400, 800));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
        child: MaterialApp(
          theme: ThemeData(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('ar'),
          home: const ExpensesTransactionsAllScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('اليوم'), findsOneWidget);
    expect(find.text('Today'), findsNothing);
  });

  List<TransactionOut> manyTx(int n, {int offset = 0}) => [
    for (var i = 0; i < n; i++)
      TransactionOut(
        id: 'tx${i + offset}',
        type: TransactionType.expense,
        accountId: 'a1',
        amount: '100',
        merchant: 'Shop ${i + offset}',
      ),
  ];

  testWidgets('pagination follows the page the list is on', (tester) async {
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((inv) async {
      final q = inv.positionalArguments.first as TransactionQuery;
      return TransactionListOut(
        transactions: manyTx(25, offset: (q.page - 1) * 25),
        totalCount: 60,
        page: q.page,
      );
    });
    _useViewport(tester, logicalSize: const Size(400, 800));
    await tester.pumpWidget(scopedHome());
    await tester.pumpAndSettle();
    expect(find.text('Showing 1-25 of 60'), findsOneWidget);

    await tester.tap(find.byTooltip('Next page'));
    await tester.pumpAndSettle();
    expect(find.text('Showing 26-50 of 60'), findsOneWidget);
    final prev = tester.widget<HIconButton>(
      find.widgetWithIcon(HIconButton, Icons.chevron_left_rounded),
    );
    expect(prev.onPressed, isNotNull);
  });

  testWidgets('deleting a row from the table asks for confirmation first', (
    tester,
  ) async {
    when(
      () =>
          repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => TransactionListOut(transactions: manyTx(1), totalCount: 1),
    );
    when(
      () =>
          repo.deleteTransaction(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});
    _useViewport(tester, logicalSize: const Size(1200, 900));
    await tester.pumpWidget(scopedHome());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byTooltip('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Delete'));
    await tester.pumpAndSettle();
    verifyNever(
      () =>
          repo.deleteTransaction(any(), cancelToken: any(named: 'cancelToken')),
    );
    expect(find.text('Delete Transaction'), findsOneWidget);

    await tester.tap(find.widgetWithText(HButton, 'Delete'));
    await tester.pumpAndSettle();
    verify(
      () =>
          repo.deleteTransaction('tx0', cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  testWidgets('empty result with active filters offers to reset them', (
    tester,
  ) async {
    _useViewport(tester, logicalSize: const Size(400, 800));
    await tester.pumpWidget(scopedHome());
    await tester.pumpAndSettle();
    expect(find.text('No transactions yet'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No transactions match'), findsOneWidget);
    final reset = find.widgetWithText(HButton, 'Reset filters');
    await tester.ensureVisible(reset);
    await tester.pumpAndSettle();
    await tester.tap(reset);
    await tester.pumpAndSettle();
    expect(find.text('No transactions yet'), findsOneWidget);
    // Search field is cleared together with the filters.
    expect(find.text('zzz'), findsNothing);
  });

  testWidgets('FAB opens create without an empty accountId', (tester) async {
    final pushed = <String>[];
    _useViewport(tester, logicalSize: const Size(400, 800));
    await tester.pumpWidget(scopedRouter(onPush: pushed.add));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(HFab));
    await tester.pumpAndSettle();
    expect(pushed.last, '/expenses/transactions/create');
  });
}
