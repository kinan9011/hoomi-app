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
import 'package:hoomi_app/features/expenses/ui/expenses_budget_list_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_category_list_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _UnusedRepo extends ExpensesRepository {
  _UnusedRepo() : super(Dio());
}

class _Budgets extends BudgetListController {
  _Budgets(List<BudgetOut> budgets)
    : super(repository: _UnusedRepo(), cancelToken: CancelToken()) {
    state = BudgetListState(status: BudgetListStatus.loaded, budgets: budgets);
  }
}

class _Progress extends BudgetProgressController {
  _Progress(BudgetProgressOut p)
    : super(
        repository: _UnusedRepo(),
        budgetId: 'x',
        cancelToken: CancelToken(),
      ) {
    state = BudgetProgressState(
      status: BudgetProgressStatus.loaded,
      progress: p,
      error: null,
    );
  }
}

class _Categories extends CategoryListController {
  _Categories(List<CategoryOut> categories)
    : super(repository: _UnusedRepo(), cancelToken: CancelToken()) {
    state = CategoryListState(
      status: CategoryListStatus.loaded,
      categories: categories,
    );
  }

  @override
  Future<void> load() async {}
}

Widget _wrap(Widget child, List<Override> overrides) => ProviderScope(
  overrides: overrides,
  child: MaterialApp(
    theme: ThemeData(extensions: [HoomiColors.light]),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    locale: const Locale('en'),
    home: child,
  ),
);

void main() {
  testWidgets('budget tile shows major units and over-budget amount', (
    tester,
  ) async {
    const budget = BudgetOut(
      id: 'b1',
      groupId: 'g',
      name: 'Groceries',
      amount: 250,
      currency: 'EUR',
      periodStart: '2026-10-01T00:00:00Z',
      periodEnd: '2026-11-01T00:00:00Z',
      repeatCycle: RepeatCycle.monthly,
      rollover: false,
    );
    const progress = BudgetProgressOut(
      spent: '30000',
      limit: '25000',
      percent: 120,
      remaining: '-5000',
      currency: 'EUR',
      periodStart: '1790812800000',
      periodEnd: '1793491200000',
    );
    await tester.pumpWidget(
      _wrap(const ExpensesBudgetListScreen(), [
        budgetListControllerProvider.overrideWith((ref) => _Budgets([budget])),
        budgetProgressControllerProvider(
          'b1',
        ).overrideWith((ref) => _Progress(progress)),
      ]),
    );
    await tester.pump();

    expect(find.text('Monthly'), findsOneWidget); // localized cycle chip
    expect(find.textContaining('€300.00 of €250.00'), findsOneWidget);
    expect(find.text('Over budget by €50.00'), findsOneWidget);
    expect(find.text('120% used'), findsOneWidget);
    // Current period (end exclusive → last day Oct 31).
    expect(find.text('Oct 1, 2026 – Oct 31, 2026'), findsOneWidget);
  });

  testWidgets('category list keeps server order and filters by type', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final categories = [
      const CategoryOut(id: 'c1', name: 'Zoo', categoryType: 'expense'),
      const CategoryOut(id: 'c2', name: 'Apples', categoryType: 'expense'),
      const CategoryOut(id: 'c3', name: 'Salary', categoryType: 'income'),
    ];
    await tester.pumpWidget(
      _wrap(const ExpensesCategoryListScreen(), [
        categoryListControllerProvider.overrideWith(
          (ref) => _Categories(categories),
        ),
      ]),
    );
    await tester.pump();

    // Display order from the backend (not alphabetical).
    final zoo = tester.getTopLeft(find.text('Zoo')).dy;
    final apples = tester.getTopLeft(find.text('Apples')).dy;
    expect(zoo, lessThan(apples));
    expect(find.text('All (3)'), findsOneWidget);
    // No transfer categories → no transfer chip.
    expect(find.textContaining('Transfer ('), findsNothing);

    await tester.tap(find.text('Income only (1)'));
    await tester.pump();
    expect(find.text('Salary'), findsOneWidget);
    expect(find.text('Zoo'), findsNothing);
  });
}
