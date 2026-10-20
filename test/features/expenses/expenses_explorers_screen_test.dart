import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/explorer_results_controller.dart';
import 'package:hoomi_app/features/expenses/data/explorers_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_explorer_form_screen.dart';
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

  Widget wrap(Widget child, List<Override> overrides) {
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
        wrap(const ExpensesExplorersScreen(), [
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
        wrap(const ExpensesExplorersScreen(), [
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
        wrap(const ExpensesExplorersScreen(), [
          explorersListControllerProvider.overrideWith(
            (ref) => _FakeExplorersController(state),
          ),
        ]),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('Could not load'), findsOneWidget);
    });
  });

  group('ExpensesExplorerFormScreen', () {
    Override listOverride(List<ExplorerOut> explorers) =>
        explorersListControllerProvider.overrideWith(
          (ref) => _FakeExplorersController(
            ExplorersListState(
              status: ExplorersListStatus.loaded,
              explorers: explorers,
            ),
          ),
        );

    testWidgets('empty name shows a localized validation message', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(const ExpensesExplorerFormScreen(), [listOverride(const [])]),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('Enter a name'), findsOneWidget);
      expect(find.text('!'), findsNothing);
    });

    testWidgets(
      'editing a missing explorer shows not-found, not a blank form',
      (tester) async {
        await tester.pumpWidget(
          wrap(const ExpensesExplorerFormScreen(explorerId: 'gone'), [
            listOverride(const []),
          ]),
        );
        await tester.pumpAndSettle();
        expect(find.text('This explorer no longer exists.'), findsOneWidget);
        expect(find.byType(TextFormField), findsNothing);
      },
    );
  });

  group('ExpensesExplorerResultsScreen', () {
    testWidgets('renders rows from state', (tester) async {
      final state = ExplorerResultsState(
        status: ExplorerResultsStatus.loaded,
        result: const [
          AmountsQueryRow(
            dimensionId: 'c1',
            dimensionName: 'Food',
            totalIncome: '0',
            totalExpense: '20000',
            net: '-20000',
            transactionCount: 4,
          ),
        ],
      );
      await tester.pumpWidget(
        wrap(const ExpensesExplorerResultsScreen(explorerId: 'e1'), [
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
      // Chart axis label + list row.
      expect(find.text('Food'), findsWidgets);
      // Cents → major units (200.00), net shown negative (U+2212 minus).
      expect(find.text('\u2212200.00'), findsWidgets);
    });

    testWidgets('time-based explorer explains missing grouped results', (
      tester,
    ) async {
      const state = ExplorerResultsState(
        status: ExplorerResultsStatus.loaded,
        result: [],
      );
      await tester.pumpWidget(
        wrap(const ExpensesExplorerResultsScreen(explorerId: 'e1'), [
          explorerResultsControllerProvider(
            'e1',
          ).overrideWith((ref) => _FakeResultsController(state)),
          explorersListControllerProvider.overrideWith(
            (ref) => _FakeExplorersController(
              const ExplorersListState(
                status: ExplorersListStatus.loaded,
                explorers: [
                  ExplorerOut(
                    id: 'e1',
                    name: 'Trend',
                    settingsJson: '{"chartType":"trend"}',
                    displayOrder: 0,
                  ),
                ],
              ),
            ),
          ),
        ]),
      );
      await tester.pumpAndSettle();
      expect(find.text('Open statistics'), findsOneWidget);
    });

    testWidgets('renders empty state when no transactions', (tester) async {
      const state = ExplorerResultsState(
        status: ExplorerResultsStatus.loaded,
        result: [],
      );
      await tester.pumpWidget(
        wrap(const ExpensesExplorerResultsScreen(explorerId: 'e1'), [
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
