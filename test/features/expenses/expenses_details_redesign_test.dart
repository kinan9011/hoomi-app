// Wave 09 S2 — transaction detail, budget detail, budget list / form
// (`hoomi-details2.jsx:188-252`). Keep-list tests (one per action that
// existed before the redesign) + the plan's named tests.
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/core/widgets/hidden_amount_text.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_budget_detail_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_budget_form_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_budget_list_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transaction_detail_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_transactions_map_view.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ─── Fixtures ────────────────────────────────────────────────────────────────

const _expense = TransactionOut(
  id: 'tx1',
  type: TransactionType.expense,
  accountId: 'acc1',
  categoryId: 'cat1',
  amount: '4280', // cents
  merchant: 'Corner market',
  comment: 'Birthday cake',
  transactionTime: '1790812800000',
  tags: [TagOut(id: 't1', name: 'Family')],
  locationName: 'Main street',
);

BudgetOut _budget({double amount = 250, String? walletId}) => BudgetOut(
  id: 'b1',
  groupId: 'g',
  name: 'Groceries',
  categoryId: 'cat1',
  walletId: walletId,
  amount: amount,
  currency: 'EUR',
  periodStart: '2026-10-01T00:00:00Z',
  periodEnd: '2026-11-01T00:00:00Z',
  repeatCycle: RepeatCycle.monthly,
  rollover: false,
);

/// Current month around today, so "days left" and per-day maths run.
BudgetProgressOut _progress({required int spent, int limit = 25000}) {
  final now = DateTime.now().toUtc();
  final start = DateTime.utc(now.year, now.month);
  final end = DateTime.utc(now.year, now.month + 1);
  return BudgetProgressOut(
    spent: '$spent',
    limit: '$limit',
    percent: spent * 100 / limit,
    remaining: '${limit - spent}',
    currency: 'EUR',
    periodStart: '${start.millisecondsSinceEpoch}',
    periodEnd: '${end.millisecondsSinceEpoch}',
  );
}

class _Repo extends ExpensesRepository {
  _Repo({
    this.tx = _expense,
    BudgetOut? budget,
    BudgetProgressOut? progress,
    this.spending = const [],
    this.budgets,
  }) : budget = budget ?? _budget(),
       progress = progress ?? _progress(spent: 10000),
       super(Dio());

  TransactionOut tx;
  BudgetOut budget;
  BudgetProgressOut progress;
  List<TransactionOut> spending;
  List<BudgetOut>? budgets;
  final deletedTx = <String>[];
  final txUpdates = <TransactionUpdate>[];
  final budgetUpdates = <(String, BudgetUpdate)>[];
  final deletedBudgets = <String>[];
  final createdBudgets = <BudgetCreate>[];

  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async => [
    const AccountOut(
      id: 'acc1',
      name: 'Joint account',
      currency: 'eur',
      accountType: 'cash',
      balance: '0',
    ),
  ];

  @override
  Future<AccountBalanceOut> fetchAccountBalance(
    String id, {
    CancelToken? cancelToken,
  }) async => throw UnimplementedError();

  @override
  Future<List<CategoryOut>> fetchCategories({CancelToken? cancelToken}) async =>
      const [CategoryOut(id: 'cat1', name: 'Food', categoryType: 'expense')];

  @override
  Future<TransactionOut> fetchTransaction(
    String id, {
    CancelToken? cancelToken,
  }) async => tx;

  @override
  Future<List<PictureOut>> fetchPictures(
    String txId, {
    CancelToken? cancelToken,
  }) async => const [];

  final tileFetches = <(String, int)>[];

  @override
  Future<List<int>> fetchMapTile(
    String provider,
    int z,
    int x,
    int y, {
    CancelToken? cancelToken,
  }) async {
    tileFetches.add((provider, z));
    return const <int>[];
  }

  @override
  Future<void> deleteTransaction(String id, {CancelToken? cancelToken}) async =>
      deletedTx.add(id);

  @override
  Future<TransactionOut> updateTransaction(
    String id,
    TransactionUpdate request, {
    CancelToken? cancelToken,
  }) async {
    txUpdates.add(request);
    tx = tx.copyWith(comment: request.comment ?? tx.comment);
    return tx;
  }

  @override
  Future<TransactionListOut> fetchTransactions(
    TransactionQuery query, {
    CancelToken? cancelToken,
  }) async => TransactionListOut(transactions: spending);

  @override
  Future<List<BudgetOut>> fetchBudgets({CancelToken? cancelToken}) async =>
      budgets ?? [budget];

  @override
  Future<BudgetOut> fetchBudget(String id, {CancelToken? cancelToken}) async =>
      budget;

  @override
  Future<BudgetProgressOut> fetchBudgetProgress(
    String id, {
    CancelToken? cancelToken,
  }) async => progress;

  @override
  Future<BudgetOut> updateBudget(
    String id,
    BudgetUpdate request, {
    CancelToken? cancelToken,
  }) async {
    budgetUpdates.add((id, request));
    budget = budget.copyWith(amount: request.amount ?? budget.amount);
    return budget;
  }

  @override
  Future<void> deleteBudget(String id, {CancelToken? cancelToken}) async =>
      deletedBudgets.add(id);

  @override
  Future<BudgetOut> createBudget(
    BudgetCreate request, {
    CancelToken? cancelToken,
  }) async {
    createdBudgets.add(request);
    return budget;
  }
}

class _Settings extends Mock implements SettingsRepository {}

class _Currencies extends CurrenciesController {
  _Currencies(SharedPreferences prefs)
    : super(repository: _Settings(), prefs: prefs) {
    state = const [CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€')];
  }
}

// ─── Harness ────────────────────────────────────────────────────────────────

late GoRouter _router;

Widget _target(String label) => Scaffold(body: Center(child: Text(label)));

/// Pumps a root page, then pushes [path] so `pop` has somewhere to go.
Future<void> _pump(
  WidgetTester tester,
  String path,
  _Repo repo, {
  double width = 390,
  double height = 1400,
  Locale locale = const Locale('en'),
  double textScale = 1,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  _router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, _) => _target('root')),
      GoRoute(
        path: '/tx/:id',
        builder: (_, s) => ExpensesTransactionDetailScreen(
          transactionId: s.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/budgets',
        builder: (_, _) => const ExpensesBudgetListScreen(),
      ),
      GoRoute(
        path: '/budget/:id',
        builder: (_, s) =>
            ExpensesBudgetDetailScreen(budgetId: s.pathParameters['id']!),
      ),
      GoRoute(
        path: '/form',
        builder: (_, _) => const ExpensesBudgetFormScreen(),
      ),
      GoRoute(
        path: '/expenses/transactions/:txId',
        builder: (_, s) => _target('tx-detail ${s.pathParameters['txId']}'),
        routes: [GoRoute(path: 'edit', builder: (_, _) => _target('tx-edit'))],
      ),
      GoRoute(
        path: '/expenses/budgets/create',
        builder: (_, _) => _target('budget-create'),
      ),
      GoRoute(
        path: '/expenses/budgets/:budgetId',
        builder: (_, s) =>
            _target('budget-detail ${s.pathParameters['budgetId']}'),
        routes: [
          GoRoute(path: 'edit', builder: (_, _) => _target('budget-edit')),
        ],
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        expensesRepositoryProvider.overrideWithValue(repo),
        currenciesControllerProvider.overrideWith((_) => _Currencies(prefs)),
      ],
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
        routerConfig: _router,
      ),
    ),
  );
  await tester.pumpAndSettle();
  _router.push(path);
  await tester.pumpAndSettle();
}

HoomiGlass _glass(WidgetTester tester, Finder f) =>
    tester.element(f.first).glass;

Color? _textColor(WidgetTester tester, String text) =>
    tester.widget<Text>(find.text(text)).style?.color;

void main() {
  // ─── Transaction detail ────────────────────────────────────────────────────
  group('transaction detail', () {
    testWidgets('income amount uses ok colour with plus sign', (tester) async {
      final repo = _Repo(
        tx: _expense.copyWith(type: TransactionType.income, amount: '1250'),
      );
      await _pump(tester, '/tx/tx1', repo);

      expect(find.text('+€12.50'), findsOneWidget);
      final g = _glass(tester, find.text('+€12.50'));
      expect(_textColor(tester, '+€12.50'), g.ok.fg);
    });

    testWidgets('expense amount uses ink with minus sign', (tester) async {
      await _pump(tester, '/tx/tx1', _Repo());

      expect(find.text('−€42.80'), findsOneWidget);
      final g = _glass(tester, find.text('−€42.80'));
      expect(_textColor(tester, '−€42.80'), g.ink);
    });

    testWidgets('delete asks confirmation then pops', (tester) async {
      final repo = _Repo();
      await _pump(tester, '/tx/tx1', repo);

      await tester.tap(find.widgetWithText(HButton, 'Delete'));
      await tester.pumpAndSettle();
      expect(find.byType(ConfirmDeleteSheet), findsOneWidget);
      expect(find.text('Delete Transaction'), findsOneWidget);
      expect(repo.deletedTx, isEmpty);

      await tester.tap(
        find.descendant(
          of: find.byType(ConfirmDeleteSheet),
          matching: find.text('Delete'),
        ),
      );
      await tester.pumpAndSettle();

      expect(repo.deletedTx, ['tx1']);
      expect(find.byType(ExpensesTransactionDetailScreen), findsNothing);
      expect(find.text('root'), findsOneWidget);
      expect(find.text('Transaction deleted'), findsOneWidget);
    });

    testWidgets('delete Keep leaves the transaction', (tester) async {
      final repo = _Repo();
      await _pump(tester, '/tx/tx1', repo);

      await tester.tap(find.widgetWithText(HButton, 'Delete'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Keep'));
      await tester.pumpAndSettle();

      expect(repo.deletedTx, isEmpty);
      expect(find.byType(ExpensesTransactionDetailScreen), findsOneWidget);
    });

    testWidgets('keep-list: Edit opens the edit form', (tester) async {
      await _pump(tester, '/tx/tx1', _Repo());

      await tester.tap(find.widgetWithText(HButton, 'Edit'));
      await tester.pumpAndSettle();
      expect(find.text('tx-edit'), findsOneWidget);
    });

    testWidgets('keep-list: facts show payee, wallet, category, budget, '
        'tags, location and type', (tester) async {
      await _pump(tester, '/tx/tx1', _Repo());

      expect(find.text('Corner market'), findsOneWidget); // payee = title
      expect(find.textContaining('Expense'), findsWidgets); // type
      expect(find.text('Paid from'), findsOneWidget);
      expect(find.text('Joint account'), findsOneWidget);
      expect(find.text('Food'), findsOneWidget);
      expect(find.text('Budget'), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
      expect(find.text('Family'), findsOneWidget);
      expect(find.text('Main street'), findsOneWidget);
      // Design-only "Split" and "Added by" have no API (D8).
      expect(find.text('Split'), findsNothing);
      expect(find.text('Added by'), findsNothing);
    });

    testWidgets('geotagged transaction shows the location map preview', (
      tester,
    ) async {
      final repo = _Repo(
        tx: _expense.copyWith(geoLatitude: 52.5, geoLongitude: 13.4),
      );
      await _pump(tester, '/tx/tx1', repo);

      final preview = find.byType(TransactionLocationPreview);
      expect(preview, findsOneWidget);
      expect(
        find.descendant(of: preview, matching: find.byType(GlassCard)),
        findsOneWidget,
      );
      expect(repo.tileFetches, hasLength(9));
      expect(repo.tileFetches.every((f) => f == ('osm', 13)), isTrue);
    });

    testWidgets('transaction without coordinates has no map preview', (
      tester,
    ) async {
      final repo = _Repo(); // location name only, no geo
      await _pump(tester, '/tx/tx1', repo);

      expect(find.text('Main street'), findsOneWidget);
      expect(find.byType(TransactionLocationPreview), findsNothing);
      expect(repo.tileFetches, isEmpty);
    });

    testWidgets('budget fact skips a budget of another wallet', (tester) async {
      await _pump(
        tester,
        '/tx/tx1',
        _Repo(budget: _budget(walletId: 'acc-other')),
      );
      expect(find.text('Budget'), findsNothing);
      expect(find.text('Groceries'), findsNothing);
    });

    testWidgets('budget fact matches a budget of the same wallet', (
      tester,
    ) async {
      await _pump(tester, '/tx/tx1', _Repo(budget: _budget(walletId: 'acc1')));
      expect(find.text('Budget'), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
    });

    testWidgets('keep-list: receipt gallery keeps add from gallery / camera '
        'and the empty placeholder', (tester) async {
      await _pump(tester, '/tx/tx1', _Repo());

      expect(find.text('Receipt'), findsOneWidget);
      expect(find.byTooltip('Add from Gallery'), findsOneWidget);
      expect(find.byTooltip('Take Photo'), findsOneWidget);
      expect(
        find.text('Photograph a receipt or add one from your gallery'),
        findsOneWidget,
      );
    });

    testWidgets('privacy: a hidden amount stays masked until tapped', (
      tester,
    ) async {
      await _pump(
        tester,
        '/tx/tx1',
        _Repo(tx: _expense.copyWith(id: 'tx-hidden', hideAmount: true)),
      );

      expect(find.text(kHiddenAmountMask), findsOneWidget);
      expect(find.text('−€42.80'), findsNothing);
      await tester.tap(find.text(kHiddenAmountMask));
      await tester.pumpAndSettle();
      expect(find.text('−€42.80'), findsOneWidget);
    });

    testWidgets('keep-list: the note shows and saves as a partial update', (
      tester,
    ) async {
      final repo = _Repo();
      await _pump(tester, '/tx/tx1', repo);

      expect(find.widgetWithText(TextField, 'Birthday cake'), findsOneWidget);
      expect(find.text('Save note'), findsNothing);

      await tester.enterText(find.byType(TextField), 'Cake for Mia');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save note'));
      await tester.pumpAndSettle();

      expect(repo.txUpdates, hasLength(1));
      final body = repo.txUpdates.single;
      expect(body.comment, 'Cake for Mia');
      expect(body.amount, isNull);
      expect(body.accountId, isNull);
      expect(find.text('Note saved'), findsOneWidget);
    });

    testWidgets('fits at 320 px with 2x text in German', (tester) async {
      await _pump(
        tester,
        '/tx/tx1',
        _Repo(),
        width: 320,
        height: 640,
        locale: const Locale('de'),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(ExpensesTransactionDetailScreen), findsOneWidget);
    });
  });

  // ─── Budget detail ─────────────────────────────────────────────────────────
  group('budget detail', () {
    testWidgets('budget ring over limit uses danger', (tester) async {
      await _pump(
        tester,
        '/budget/b1',
        _Repo(progress: _progress(spent: 30000)),
      );

      final ring = tester.widget<HRing>(find.byType(HRing));
      final g = _glass(tester, find.byType(HRing));
      expect(ring.color, g.danger.fg);
      expect(find.text('€50.00 over budget'), findsOneWidget);
    });

    testWidgets('under the limit: module ring and a per-day hint', (
      tester,
    ) async {
      await _pump(tester, '/budget/b1', _Repo());

      final ring = tester.widget<HRing>(find.byType(HRing));
      expect(
        ring.color,
        HoomiColors.oklch(0.62, 0.15, HoomiModule.expenses.hue),
      );
      expect(ring.value, closeTo(0.4, 0.001));
      expect(find.text('€150.00 left'), findsOneWidget);
      expect(find.textContaining('About €'), findsOneWidget);
      expect(find.text('of €250.00'), findsOneWidget);
    });

    testWidgets('limit stepper updates budget', (tester) async {
      final repo = _Repo();
      await _pump(tester, '/budget/b1', repo);

      await tester.tap(find.byTooltip('Raise the limit'));
      await tester.pumpAndSettle();
      expect(repo.budgetUpdates, hasLength(1));
      expect(repo.budgetUpdates.single.$1, 'b1');
      expect(repo.budgetUpdates.single.$2.amount, 300);
      // Partial update: nothing else is sent.
      expect(repo.budgetUpdates.single.$2.name, isNull);
      expect(repo.budgetUpdates.single.$2.periodStart, isNull);
      expect(
        tester
            .widget<Text>(find.byKey(const ValueKey('budgetDetailLimit')))
            .data,
        '€300.00',
      );

      await tester.tap(find.byTooltip('Lower the limit'));
      await tester.pumpAndSettle();
      expect(repo.budgetUpdates.last.$2.amount, 250);
    });

    testWidgets('limit stepper never goes below 50', (tester) async {
      final repo = _Repo(budget: _budget(amount: 50));
      await _pump(tester, '/budget/b1', repo);

      await tester.tap(find.byTooltip('Lower the limit'));
      await tester.pumpAndSettle();
      expect(repo.budgetUpdates, isEmpty);
    });

    testWidgets('keep-list: Edit opens the budget form', (tester) async {
      await _pump(tester, '/budget/b1', _Repo());

      await tester.tap(find.byTooltip('Edit Budget'));
      await tester.pumpAndSettle();
      expect(find.text('budget-edit'), findsOneWidget);
    });

    testWidgets('keep-list: Delete confirms, deletes and pops', (tester) async {
      final repo = _Repo();
      await _pump(tester, '/budget/b1', repo);

      await tester.tap(find.byTooltip('Delete Budget'));
      await tester.pumpAndSettle();
      expect(find.byType(ConfirmDeleteSheet), findsOneWidget);
      expect(
        find.text('This will permanently remove the budget.'),
        findsOneWidget,
      );
      await tester.tap(
        find.descendant(
          of: find.byType(ConfirmDeleteSheet),
          matching: find.text('Delete'),
        ),
      );
      await tester.pumpAndSettle();

      expect(repo.deletedBudgets, ['b1']);
      expect(find.text('root'), findsOneWidget);
    });

    testWidgets('keep-list: facts keep cycle, period and category', (
      tester,
    ) async {
      await _pump(tester, '/budget/b1', _Repo());

      expect(find.text('Monthly'), findsOneWidget);
      expect(find.text('Period'), findsOneWidget);
      expect(find.text('Food'), findsOneWidget);
      expect(find.text('40% used'), findsOneWidget);
    });

    testWidgets('spent on lists the period expenses, masked when hidden', (
      tester,
    ) async {
      final repo = _Repo(
        spending: [
          _expense,
          _expense.copyWith(id: 'tx2', merchant: 'Bakery', hideAmount: true),
        ],
      );
      await _pump(tester, '/budget/b1', repo);

      expect(find.text('Spent on Groceries'), findsOneWidget);
      expect(find.text('Corner market'), findsOneWidget);
      expect(find.text('−€42.80'), findsOneWidget);
      expect(find.text(kHiddenAmountMask), findsOneWidget);

      await tester.tap(find.text('Corner market'));
      await tester.pumpAndSettle();
      expect(find.text('tx-detail tx1'), findsOneWidget);
    });

    testWidgets('no spending shows the empty hint', (tester) async {
      await _pump(tester, '/budget/b1', _Repo());
      expect(
        find.text('No spending recorded here yet in this period.'),
        findsOneWidget,
      );
    });

    testWidgets('keep-list: a missing budget shows not-found with Back', (
      tester,
    ) async {
      await _pump(tester, '/budget/b1', _Repo(budgets: const []));
      expect(find.text('This budget no longer exists.'), findsOneWidget);
      expect(find.byTooltip('Back'), findsOneWidget);
    });

    testWidgets('fits at 320 px with 2x text in Arabic', (tester) async {
      await _pump(
        tester,
        '/budget/b1',
        _Repo(progress: _progress(spent: 30000)),
        width: 320,
        height: 640,
        locale: const Locale('ar'),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── Budget list ───────────────────────────────────────────────────────────
  group('budget list', () {
    testWidgets('keep-list: tap opens detail, long-press deletes, FAB adds', (
      tester,
    ) async {
      final repo = _Repo();
      await _pump(tester, '/budgets', repo);

      expect(find.text('1 budget'), findsOneWidget);
      await tester.tap(find.text('Groceries'));
      await tester.pumpAndSettle();
      expect(find.text('budget-detail b1'), findsOneWidget);
      _router.pop();
      await tester.pumpAndSettle();

      await tester.longPress(find.text('Groceries'));
      await tester.pumpAndSettle();
      expect(find.text('Delete Budget'), findsOneWidget);
      await tester.tap(
        find.descendant(
          of: find.byType(ConfirmDeleteSheet),
          matching: find.text('Delete'),
        ),
      );
      await tester.pumpAndSettle();
      expect(repo.deletedBudgets, ['b1']);

      await tester.tap(find.byType(HFab));
      await tester.pumpAndSettle();
      expect(find.text('budget-create'), findsOneWidget);
    });

    testWidgets('keep-list: empty state offers New Budget', (tester) async {
      await _pump(tester, '/budgets', _Repo(budgets: const []));

      expect(find.text('No budgets yet'), findsOneWidget);
      await tester.tap(find.widgetWithText(HButton, 'New Budget'));
      await tester.pumpAndSettle();
      expect(find.text('budget-create'), findsOneWidget);
    });

    testWidgets('fits at 320 px with 2x text in German', (tester) async {
      await _pump(
        tester,
        '/budgets',
        _Repo(progress: _progress(spent: 30000)),
        width: 320,
        height: 640,
        locale: const Locale('de'),
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
    });
  });

  // ─── Budget form ───────────────────────────────────────────────────────────
  group('budget form', () {
    testWidgets('keep-list: validation, cycle chips, rollover, Save creates', (
      tester,
    ) async {
      final repo = _Repo();
      await _pump(tester, '/form', repo);

      expect(find.text('New Budget'), findsOneWidget);
      expect(find.byTooltip('Close'), findsOneWidget);

      // Save with nothing typed → validation messages.
      await tester.tap(find.widgetWithText(HButton, 'Save Budget').last);
      await tester.pumpAndSettle();
      expect(find.text('Name is required'), findsOneWidget);
      expect(find.text('Enter a valid positive amount'), findsOneWidget);

      // Custom period shows the date tiles.
      expect(find.text('Start Date'), findsNothing);
      await tester.tap(find.widgetWithText(HChip, 'Custom'));
      await tester.pumpAndSettle();
      expect(find.text('Start Date'), findsOneWidget);
      expect(find.text('End Date'), findsOneWidget);
      await tester.tap(find.widgetWithText(HChip, 'Monthly'));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(HToggle));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Budget Name'),
        'Groceries',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Amount'),
        '250',
      );
      await tester.tap(find.widgetWithText(HButton, 'Save Budget').last);
      await tester.pumpAndSettle();

      expect(repo.createdBudgets, hasLength(1));
      final body = repo.createdBudgets.single;
      expect(body.name, 'Groceries');
      expect(body.amount, 250);
      expect(body.repeatCycle, RepeatCycle.monthly);
      expect(body.rollover, isTrue);
      expect(find.text('root'), findsOneWidget);
    });

    testWidgets('keep-list: Close leaves the form', (tester) async {
      await _pump(tester, '/form', _Repo());
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(find.text('root'), findsOneWidget);
    });
  });
}
