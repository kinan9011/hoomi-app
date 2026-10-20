import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/budget_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/budget_progress_controller.dart';
import 'package:hoomi_app/features/expenses/data/category_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_budget_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

BudgetOut _budget(String id, {RepeatCycle cycle = RepeatCycle.monthly}) {
  return BudgetOut(
    id: id,
    groupId: 'g1',
    name: 'Groceries',
    amount: 250.0,
    currency: 'EUR',
    periodStart: '2026-01-01',
    periodEnd: '2026-01-31',
    repeatCycle: cycle,
    rollover: false,
    categoryId: 'cat-1',
    walletId: null,
    createdAt: null,
    updatedAt: null,
  );
}

BudgetProgressOut _progress({double percent = 50}) {
  return BudgetProgressOut(
    // Minor units (cents), as GetBudgetProgress sends them.
    spent: '${percent * 25000 ~/ 100}',
    limit: '25000',
    percent: percent,
    remaining: '${(100 - percent) * 25000 ~/ 100}',
    currency: 'EUR',
    periodStart: '1704067200000',
    periodEnd: '1706745600000',
  );
}

Widget _wrap(Widget child, List<Override> overrides) {
  return ProviderScope(
    overrides: [
      // The header resolves the budget's category name.
      categoryListControllerProvider.overrideWith(
        (ref) => _StubCategoryListController(),
      ),
      // "Spent on …" lists the period's expenses; wallets give currencies.
      expensesRepositoryProvider.overrideWithValue(_UnusedRepo()),
      ...overrides,
    ],
    child: MaterialApp(
      theme: ThemeData(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: child,
    ),
  );
}

void main() {
  testWidgets('renders progress bar + amount row when progress loaded', (
    tester,
  ) async {
    final budget = _budget('b1');
    final progress = _progress(percent: 40);

    await tester.pumpWidget(
      _wrap(const ExpensesBudgetDetailScreen(budgetId: 'b1'), [
        budgetListControllerProvider.overrideWith(
          (ref) => _StubBudgetListController([budget]),
        ),
        budgetProgressControllerProvider('b1').overrideWith(
          (ref) => _StubBudgetProgressController(
            const BudgetProgressState(
              status: BudgetProgressStatus.loaded,
              progress: null,
              error: null,
            ).copyWith(progress: progress),
          ),
        ),
      ]),
    );
    await tester.pumpAndSettle();
    // Title shows the budget name.
    expect(find.text('Groceries'), findsWidgets);
    // Progress numeric row shows "40" percent.
    expect(find.textContaining('40'), findsWidgets);
    // Minor units on the wire (limit '25000') render as major units.
    expect(find.textContaining('250.00'), findsWidgets);
    expect(find.textContaining('100.00'), findsWidgets); // spent
    expect(find.textContaining('150.00 left'), findsOneWidget);
    expect(find.textContaining('25,000'), findsNothing);
    expect(find.textContaining('Food'), findsOneWidget);
  });

  testWidgets(
    'renders budget without progress (loading state) without crashing',
    (tester) async {
      final budget = _budget('b2');
      await tester.pumpWidget(
        _wrap(const ExpensesBudgetDetailScreen(budgetId: 'b2'), [
          budgetListControllerProvider.overrideWith(
            (ref) => _StubBudgetListController([budget]),
          ),
          budgetProgressControllerProvider('b2').overrideWith(
            (ref) => _StubBudgetProgressController(
              const BudgetProgressState.initial(),
            ),
          ),
        ]),
      );
      await tester.pump();
      expect(find.byType(ExpensesBudgetDetailScreen), findsOneWidget);
    },
  );
}

class _StubBudgetListController extends BudgetListController {
  _StubBudgetListController(this._budgets)
    : super(repository: _UnusedRepo(), cancelToken: CancelToken()) {
    state = BudgetListState(status: BudgetListStatus.loaded, budgets: _budgets);
  }

  final List<BudgetOut> _budgets;
}

class _StubBudgetProgressController extends BudgetProgressController {
  _StubBudgetProgressController(BudgetProgressState initial)
    : super(
        repository: _UnusedRepo(),
        budgetId: 'ignored',
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }
}

class _UnusedRepo extends ExpensesRepository {
  _UnusedRepo() : super(Dio());

  @override
  Future<TransactionListOut> fetchTransactions(
    TransactionQuery query, {
    CancelToken? cancelToken,
  }) async => const TransactionListOut();

  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async =>
      const [];
}

class _StubCategoryListController extends CategoryListController {
  _StubCategoryListController()
    : super(repository: _UnusedRepo(), cancelToken: CancelToken()) {
    state = const CategoryListState(
      status: CategoryListStatus.loaded,
      categories: [CategoryOut(id: 'cat-1', name: 'Food')],
    );
  }
}
