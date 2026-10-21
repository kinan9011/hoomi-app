import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/hidden_amount_text.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/money_hub_provider.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/money_hub_screen.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/expense_quick_sheet.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

/// The active collection, without the network.
class _Group extends ActiveGroupNotifier {
  _Group(GroupInfo group) {
    state = group;
  }
}

AccountOut _wallet(String id, String name, {String category = 'cash'}) =>
    AccountOut(id: id, name: name, currency: 'EUR', category: category);

BudgetOut _budget(
  String id,
  String name, {
  double amount = 1800,
  String? categoryId,
}) => BudgetOut(
  id: id,
  groupId: 'g',
  name: name,
  categoryId: categoryId,
  amount: amount,
  currency: 'EUR',
  periodStart: '',
  periodEnd: '',
  repeatCycle: RepeatCycle.monthly,
  rollover: false,
);

BudgetProgressOut _progress(String spentMinor, String limitMinor) =>
    BudgetProgressOut(
      spent: spentMinor,
      limit: limitMinor,
      percent: 0,
      remaining: '0',
      currency: 'EUR',
      periodStart: '',
      periodEnd: '',
    );

TransactionOut _tx(
  String id, {
  String amount = '1250',
  TransactionType type = TransactionType.expense,
  String merchant = 'Bakery',
  bool hide = false,
}) => TransactionOut(
  id: id,
  type: type,
  accountId: 'w1',
  categoryId: 'c1',
  amount: amount,
  merchant: merchant,
  hideAmount: hide,
  transactionTime: DateTime.now().millisecondsSinceEpoch.toString(),
);

/// Month totals: [spentMinor] expenses in EUR.
TransactionListOut _month(String spentMinor) => TransactionListOut(
  totalCount: 3,
  totals: [TransactionCurrencyTotal(currency: 'EUR', expense: spentMinor)],
);

void _stub(
  _MockRepo repo, {
  List<AccountOut>? accounts,
  Map<String, String> balances = const {'w1': '25000', 'w2': '-500'},
  TransactionListOut? month,
  List<TransactionOut>? recent,
  List<BudgetOut> budgets = const [],
  Map<String, BudgetProgressOut> progress = const {},
}) {
  final wallets =
      accounts ?? [_wallet('w1', 'Joint account'), _wallet('w2', 'Card')];
  when(
    () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => wallets);
  when(
    () =>
        repo.fetchAccountBalance(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((inv) async {
    final id = inv.positionalArguments.first as String;
    return AccountBalanceOut(accountId: id, balance: balances[id] ?? '0');
  });
  when(
    () => repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((inv) async {
    final q = inv.positionalArguments.first as TransactionQuery;
    return q.startTime != null
        ? (month ?? _month('42000'))
        : TransactionListOut(
            transactions: recent ?? [_tx('t1')],
            totalCount: 1,
          );
  });
  when(
    () => repo.fetchBudgets(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => budgets);
  when(
    () =>
        repo.fetchBudgetProgress(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((inv) async {
    final p = progress[inv.positionalArguments.first as String];
    if (p == null) throw StateError('no progress');
    return p;
  });
  when(
    () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer(
    (_) async => const [
      CategoryOut(
        id: 'c1',
        name: 'Groceries',
        categoryType: 'expense',
        icon: 'shopping_cart_outlined',
      ),
    ],
  );
}

Future<GoRouter> _pumpHub(
  WidgetTester tester,
  _MockRepo repo, {
  Size size = const Size(390, 3200),
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: Routes.expensesRoot_,
    routes: [
      GoRoute(
        path: Routes.expensesRoot_,
        builder: (_, _) => const MoneyHubScreen(),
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
  await tester.pumpAndSettle();
  return router;
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

final _en = lookupAppLocalizations(const Locale('en'));

/// Money tools rows (`hoomi-screens2.jsx` + brief): label → route.
final _tools = <(String, String)>[
  (_en.drawerSubTransactions, Routes.expensesTransactionsList_),
  (_en.drawerSubCategories, Routes.expensesCategories_),
  (_en.drawerSubBudgets, Routes.expensesBudgets_),
  (_en.expensesEnvelopesTitle, Routes.expensesEnvelopes_),
  (_en.drawerSubTags, Routes.expensesTags_),
  (_en.drawerSubTemplates, Routes.expensesTemplates_),
  (_en.expensesStatisticsTitle, Routes.expensesStatistics_),
  (_en.expensesMapTitle, Routes.expensesMap_),
  (_en.expensesClustersTitle, Routes.expensesClusters_),
  (_en.expensesExplorersTitle, Routes.expensesExplorers_),
  (_en.expensesExchangeRatesTitle, Routes.expensesExchangeRates_),
  (_en.expensesImportTitle, Routes.expensesImport_),
  (_en.drawerSubFormat, Routes.expensesFormat_),
  (_en.expensesMcpTitle, Routes.expensesMcp_),
  (_en.expensesSettingsTitle, Routes.expensesSettings_),
];

Finder _toolRow(String label) =>
    find.descendant(of: find.byType(HRow), matching: find.text(label)).last;

void main() {
  late _MockRepo repo;

  setUpAll(() => registerFallbackValue(TransactionQuery.empty()));

  setUp(() {
    repo = _MockRepo();
    HiddenAmountText.resetReveals();
  });

  group('Step 0 keep-list (DESIGN_HANDOFF.md:957-1217)', () {
    // Each expenses screen is reachable from the hub (a tap that lands on
    // its route) or, for nested create/edit/detail screens, from a screen
    // the hub reaches; the drawer tree still lists every drawer entry.
    testWidgets('drawer nav tree keeps every expenses entry', (tester) async {
      final tree = moduleNavTree(usable: {'expenses'}, permissions: null);
      final money = tree.singleWhere((n) => n.route == Routes.expensesRoot_);
      expect(money.children.map((c) => c.route), [
        Routes.expensesWallets_,
        Routes.expensesCategories_,
        Routes.expensesTransactionsList_,
        Routes.expensesBudgets_,
        Routes.expensesTags_,
        Routes.expensesTemplates_,
        Routes.expensesStatistics_,
        Routes.expensesFormat_,
        Routes.expensesSettings_,
        Routes.expensesClusters_,
        Routes.expensesEnvelopes_,
        Routes.expensesMcp_,
        Routes.expensesMap_,
      ]);
    });

    testWidgets('wallets list: Manage', (tester) async {
      _stub(repo);
      await _pumpHub(tester, repo);
      await _tap(tester, find.text('Manage'));
      expect(find.text('at ${Routes.expensesWallets_}'), findsOneWidget);
    });

    testWidgets('wallet detail: wallet card', (tester) async {
      _stub(repo);
      await _pumpHub(tester, repo);
      await _tap(tester, find.text('Card'));
      expect(
        find.text('at ${Routes.expensesWalletDetail_(id: 'w2')}'),
        findsOneWidget,
      );
    });

    testWidgets('wallet create: Add Wallet when there are no wallets', (
      tester,
    ) async {
      _stub(repo, accounts: const []);
      await _pumpHub(tester, repo);
      expect(find.text(_en.expensesWalletsEmpty), findsOneWidget);
      // No wallet, nothing to book on: no Add expense.
      expect(find.byType(HFab), findsNothing);
      await _tap(tester, find.text(_en.expensesAddWalletCta));
      expect(find.text('at ${Routes.expensesWalletCreate_}'), findsOneWidget);
    });

    testWidgets('transaction detail: Recent row', (tester) async {
      _stub(repo);
      await _pumpHub(tester, repo);
      await _tap(tester, find.text('Bakery'));
      expect(
        find.text('at ${Routes.expensesTransactionDetail_(txId: 't1')}'),
        findsOneWidget,
      );
    });

    testWidgets('all transactions: See all', (tester) async {
      _stub(repo);
      await _pumpHub(tester, repo);
      await _tap(tester, find.text('See all'));
      expect(
        find.text('at ${Routes.expensesTransactionsList_}'),
        findsOneWidget,
      );
    });

    testWidgets('budget detail: budget row', (tester) async {
      _stub(
        repo,
        budgets: [_budget('b1', 'Food', categoryId: 'c1', amount: 300)],
        progress: {'b1': _progress('10000', '30000')},
      );
      await _pumpHub(tester, repo);
      await _tap(tester, find.text('Food'));
      expect(
        find.text('at ${Routes.expensesBudgetDetail_(budgetId: 'b1')}'),
        findsOneWidget,
      );
    });

    testWidgets('transaction create: Add expense opens the quick sheet', (
      tester,
    ) async {
      _stub(repo);
      await _pumpHub(tester, repo);
      await tester.tap(find.widgetWithText(HFab, 'Add expense'));
      await tester.pumpAndSettle();
      expect(find.byType(ExpenseQuickSheet), findsOneWidget);
    });

    // Screens nested under a hub destination (their entry points live on
    // that screen, owned by its slice): wallet create/edit/transactions →
    // wallets; category create/edit/reorder → categories; transaction
    // create/edit, map picker → transactions; budget create/edit →
    // budgets; tag groups → tags/settings; template create/edit →
    // templates; explorer create/edit/results → explorers; normalization
    // rules → clusters/import.
    for (final (label, route) in _tools) {
      testWidgets('$route reachable from Money tools', (tester) async {
        _stub(repo);
        await _pumpHub(tester, repo);
        await _tap(tester, _toolRow(label));
        expect(find.text('at $route'), findsOneWidget);
      });
    }
  });

  testWidgets('hero shows spent and left from provider', (tester) async {
    _stub(
      repo,
      month: _month('42000'),
      budgets: [_budget('b0', 'Monthly')],
      progress: {'b0': _progress('42000', '180000')},
    );
    await _pumpHub(tester, repo);

    expect(find.text('Spent this month'), findsOneWidget);
    expect(find.text('€420.00'), findsOneWidget);
    expect(find.text('€1,380.00 left'), findsOneWidget);
    expect(find.textContaining('Budget €1,800.00 · '), findsOneWidget);
    expect(find.textContaining('to go'), findsOneWidget);
    // Month total came from the month-bounded query, not a client sum.
    final queries = verify(
      () => repo.fetchTransactions(
        captureAny(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).captured.cast<TransactionQuery>();
    expect(queries.where((q) => q.startTime != null), hasLength(1));
    expect(find.text('Set a monthly budget'), findsNothing);
  });

  testWidgets('over budget shows the overrun in danger', (tester) async {
    _stub(
      repo,
      month: _month('200000'),
      budgets: [_budget('b0', 'Monthly')],
      progress: {'b0': _progress('200000', '180000')},
    );
    await _pumpHub(tester, repo);
    final over = tester.widget<Text>(find.text('€200.00 over budget'));
    final g = tester.element(find.byType(MoneyHubScreen)).glass;
    expect(over.style?.color, g.danger.fg);
    // The budget row says it too.
    expect(find.text('Over budget by €200.00'), findsOneWidget);
  });

  testWidgets('no budget hides bar and shows CTA', (tester) async {
    _stub(repo);
    await _pumpHub(tester, repo);

    expect(find.text('€420.00'), findsOneWidget);
    expect(find.byType(HBar), findsNothing);
    expect(find.textContaining('left'), findsNothing);
    await _tap(tester, find.text('Set a monthly budget'));
    expect(find.text('at ${Routes.expensesBudgetCreate_}'), findsOneWidget);
  });

  testWidgets('wallet with negative balance uses danger colour', (
    tester,
  ) async {
    _stub(repo);
    await _pumpHub(tester, repo);
    final g = tester.element(find.byType(MoneyHubScreen)).glass;

    final negative = tester.widget<Text>(find.text('−€5.00'));
    expect(negative.style?.color, g.danger.fg);
    final positive = tester.widget<Text>(find.text('€250.00'));
    expect(positive.style?.color, g.ink);
  });

  testWidgets('Money tools rows navigate to each route', (tester) async {
    _stub(repo);
    final router = await _pumpHub(tester, repo);
    expect(find.text('Money tools'), findsOneWidget);
    for (final (label, route) in _tools) {
      await _tap(tester, _toolRow(label));
      expect(find.text('at $route'), findsOneWidget, reason: label);
      router.pop();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('privacy: hidden transaction amount is masked in Recent', (
    tester,
  ) async {
    _stub(
      repo,
      recent: [
        _tx('t1', amount: '1250', hide: true),
        _tx(
          't2',
          amount: '300000',
          type: TransactionType.income,
          merchant: 'Salary',
        ),
      ],
    );
    await _pumpHub(tester, repo);

    expect(find.text('−€12.50'), findsNothing);
    expect(find.text(kHiddenAmountMask), findsOneWidget);
    // Income is signed and not masked.
    expect(find.text('+€3,000.00'), findsOneWidget);
    // Aggregates keep the real number (HiddenAmountText contract).
    expect(find.text('€420.00'), findsOneWidget);

    await _tap(tester, find.text(kHiddenAmountMask));
    expect(find.text('−€12.50'), findsOneWidget);
  });

  testWidgets('Recent signs: + only for income, transfers and balance '
      'changes unsigned', (tester) async {
    _stub(
      repo,
      recent: [
        _tx('t1', amount: '1250'),
        _tx('t2', amount: '2000', type: TransactionType.income),
        _tx('t3', amount: '3300', type: TransactionType.transfer),
        _tx('t4', amount: '4400', type: TransactionType.modifyBalance),
      ],
    );
    await _pumpHub(tester, repo);

    expect(find.text('−€12.50'), findsOneWidget);
    expect(find.text('+€20.00'), findsOneWidget);
    expect(find.text('€33.00'), findsOneWidget);
    expect(find.text('+€33.00'), findsNothing);
    expect(find.text('€44.00'), findsOneWidget);
    expect(find.text('+€44.00'), findsNothing);
    final g = tester.element(find.text('€33.00')).glass;
    expect(tester.widget<Text>(find.text('+€20.00')).style?.color, g.ok.fg);
    expect(tester.widget<Text>(find.text('€33.00')).style?.color, g.ink);
    expect(tester.widget<Text>(find.text('€44.00')).style?.color, g.ink);
  });

  testWidgets('FAB does not cover the last Money tools row at scroll end', (
    tester,
  ) async {
    _stub(repo);
    await _pumpHub(tester, repo, size: const Size(390, 844));
    await tester.drag(find.byType(ListView).first, const Offset(0, -10000));
    await tester.pumpAndSettle();
    final last = _toolRow(_en.expensesSettingsTitle);
    final rowBottom = tester
        .getRect(find.ancestor(of: last, matching: find.byType(HRow)).first)
        .bottom;
    final fabTop = tester.getRect(find.byType(HFab)).top;
    expect(rowBottom, lessThanOrEqualTo(fabTop));
  });

  testWidgets('hub refetches when a pushed screen returns', (tester) async {
    _stub(repo);
    final router = await _pumpHub(tester, repo);
    expect(find.text('Bakery'), findsOneWidget);

    // Deleted from its detail screen, then back to the hub.
    await _tap(tester, find.text('Bakery'));
    _stub(repo, recent: const [], month: _month('0'));
    router.pop();
    await tester.pumpAndSettle();

    expect(find.text('Bakery'), findsNothing);
    expect(find.text('No transactions yet.'), findsOneWidget);
  });

  testWidgets('month header and Money title', (tester) async {
    _stub(repo);
    await _pumpHub(tester, repo);
    expect(find.text('Money'), findsOneWidget);
    expect(find.byType(BigTitle), findsOneWidget);
  });

  testWidgets('hero error offers retry', (tester) async {
    _stub(repo);
    when(
      () => repo.fetchBudgets(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('offline'));
    await _pumpHub(tester, repo);
    expect(
      find.text("Could not load this month's spending. Try again."),
      findsOneWidget,
    );
    _stub(repo);
    await _tap(tester, find.text(_en.commonRetry));
    expect(find.text('€420.00'), findsOneWidget);
  });

  for (final locale in const [Locale('ar'), Locale('de')]) {
    testWidgets('fits 320x640 at 2x text in ${locale.languageCode}', (
      tester,
    ) async {
      _stub(
        repo,
        budgets: [
          _budget('b0', 'Monthly'),
          _budget('b1', 'A very long budget name for food', categoryId: 'c1'),
        ],
        progress: {
          'b0': _progress('42000', '180000'),
          'b1': _progress('500000', '30000'),
        },
      );
      await _pumpHub(
        tester,
        repo,
        size: const Size(320, 640),
        locale: locale,
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      // Scroll the whole hub so every section lays out.
      await tester.drag(find.byType(ListView).first, const Offset(0, -6000));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  group('hero currency (W9)', () {
    const gbp = AccountOut(id: 'g', name: 'Pounds', currency: 'GBP');
    final twoCurrencies = TransactionListOut(
      totalCount: 2,
      totals: [
        TransactionCurrencyTotal(currency: 'GBP', expense: '1000'),
        TransactionCurrencyTotal(currency: 'USD', expense: '2500'),
      ],
    );

    Future<MoneyHubData> hub(
      String? collectionCurrency,
      List<AccountOut> accounts,
      TransactionListOut month, {
      GroupInfo? group,
    }) async {
      _stub(repo, accounts: accounts, month: month);
      final c = ProviderContainer(
        overrides: [
          expensesRepositoryProvider.overrideWithValue(repo),
          if (group != null)
            // The real source: the active collection's GroupInfo.
            activeGroupNotifierProvider.overrideWith((ref) => _Group(group))
          else
            moneyCollectionCurrencyProvider.overrideWithValue(
              collectionCurrency,
            ),
        ],
      );
      addTearDown(c.dispose);
      final sub = c.listen(moneyHubProvider, (_, _) {});
      addTearDown(sub.close);
      return c.read(moneyHubProvider.future);
    }

    test('moneyHeroCurrency: collection, else first wallet, else EUR', () {
      expect(moneyHeroCurrency('usd', const [gbp]), 'USD');
      expect(moneyHeroCurrency(' ', const [gbp]), 'GBP');
      expect(moneyHeroCurrency(null, const [gbp]), 'GBP');
      expect(moneyHeroCurrency(null, const []), 'EUR');
    });

    test('the collection currency picks the month total row', () async {
      final d = await hub('USD', const [gbp], twoCurrencies);
      expect(d.currency, 'USD');
      expect(d.spent, 25);
    });

    test('the active GroupInfo.currency reaches the hero', () async {
      final d = await hub(
        null,
        const [gbp],
        twoCurrencies,
        group: const GroupInfo(id: 'g1', name: 'Home', currency: 'usd'),
      );
      expect(d.currency, 'USD');
      expect(d.spent, 25);
    });

    test('without a collection currency the first wallet decides', () async {
      final d = await hub('', const [gbp], twoCurrencies);
      expect(d.currency, 'GBP');
      expect(d.spent, 10);
    });

    test('no collection currency and no wallet falls back to EUR', () async {
      final d = await hub(null, const [], const TransactionListOut());
      expect(d.currency, 'EUR');
      expect(d.spent, isNull);
    });
  });
}
