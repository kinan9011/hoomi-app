import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/explorer_results_controller.dart';
import 'package:hoomi_app/features/expenses/data/explorers_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_explorer_results_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_explorers_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  ExplorerOut makeExp({
    required String id,
    required String name,
    int displayOrder = 0,
  }) {
    return ExplorerOut(
      id: id,
      name: name,
      settingsJson: '{"chartType":"category"}',
      displayOrder: displayOrder,
    );
  }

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

  group('ExpensesExplorersScreen', () {
    testWidgets('renders rows from state', (tester) async {
      final state = ExplorersListState(
        status: ExplorersListStatus.loaded,
        explorers: [
          makeExp(id: 'e1', name: 'Q1 Food'),
          makeExp(id: 'e2', name: 'Q2 Rent'),
        ],
      );
      await tester.pumpWidget(
        _wrap(const ExpensesExplorersScreen(), [
          explorersListControllerProvider.overrideWith(
            (ref) => _FakeExplorersController(state),
          ),
        ]),
      );
      await tester.pumpAndSettle();
      expect(find.text('Q1 Food'), findsOneWidget);
      expect(find.text('Q2 Rent'), findsOneWidget);
    });

    testWidgets('renders empty state when no explorers', (tester) async {
      const state = ExplorersListState(
        status: ExplorersListStatus.loaded,
        explorers: [],
      );
      await tester.pumpWidget(
        _wrap(const ExpensesExplorersScreen(), [
          explorersListControllerProvider.overrideWith(
            (ref) => _FakeExplorersController(state),
          ),
        ]),
      );
      await tester.pumpAndSettle();
      expect(find.text('No explorers yet'), findsOneWidget);
      expect(find.byIcon(Icons.insights), findsOneWidget);
    });

    testWidgets('renders error state on failure', (tester) async {
      const state = ExplorersListState(
        status: ExplorersListStatus.error,
        explorers: [],
        error: 'boom',
      );
      await tester.pumpWidget(
        _wrap(const ExpensesExplorersScreen(), [
          explorersListControllerProvider.overrideWith(
            (ref) => _FakeExplorersController(state),
          ),
        ]),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('Could not load'), findsOneWidget);
    });
  });

  group('ExpensesExplorerResultsScreen', () {
    testWidgets('renders rows from state', (tester) async {
      final state = ExplorerResultsState(
        status: ExplorerResultsStatus.loaded,
        result: const TransactionListOut(
          transactions: [
            TransactionOut(
              id: 't1',
              type: TransactionType.expense,
              accountId: 'a1',
              amount: '200',
              merchant: 'Food',
            ),
          ],
          totalCount: 1,
          totalIncome: '0',
          totalExpense: '200',
          totalNet: '-200',
          page: 1,
          pageSize: 50,
        ),
      );
      await tester.pumpWidget(
        _wrap(const ExpensesExplorerResultsScreen(explorerId: 'e1'), [
          explorerResultsControllerProvider(
            'e1',
          ).overrideWith((ref) => _FakeResultsController(state)),
          explorersListControllerProvider.overrideWith(
            (ref) => _FakeExplorersController(
              const ExplorersListState(
                status: ExplorersListStatus.loaded,
                explorers: [],
              ),
            ),
          ),
        ]),
      );
      await tester.pumpAndSettle();
      expect(find.text('Food'), findsOneWidget);
    });

    testWidgets('renders empty state when no transactions', (tester) async {
      const state = ExplorerResultsState(
        status: ExplorerResultsStatus.loaded,
        result: TransactionListOut(transactions: [], totalCount: 0),
      );
      await tester.pumpWidget(
        _wrap(const ExpensesExplorerResultsScreen(explorerId: 'e1'), [
          explorerResultsControllerProvider(
            'e1',
          ).overrideWith((ref) => _FakeResultsController(state)),
          explorersListControllerProvider.overrideWith(
            (ref) => _FakeExplorersController(
              const ExplorersListState(
                status: ExplorersListStatus.loaded,
                explorers: [],
              ),
            ),
          ),
        ]),
      );
      await tester.pumpAndSettle();
      expect(find.text('No results yet'), findsOneWidget);
    });
  });
}

class _FakeExplorersController extends ExplorersListController {
  _FakeExplorersController(this._initial)
    : super(repository: _FakeRepo(), cancelToken: CancelToken()) {
    state = _initial;
  }

  final ExplorersListState _initial;

  @override
  Future<void> load() async {}
}

class _FakeResultsController extends ExplorerResultsController {
  _FakeResultsController(this._initial)
    : super(
        repository: _FakeRepo(),
        cancelToken: CancelToken(),
        explorerId: 'e1',
      ) {
    state = _initial;
  }

  final ExplorerResultsState _initial;

  @override
  Future<void> load() async {}
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo() : super(Dio());
}
