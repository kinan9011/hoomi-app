import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/data/account_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/category_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/import_batches_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/import_rules_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_import_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(
    Widget child,
    List<Override> overrides, {
    List<AccountOut> accounts = const <AccountOut>[],
  }) {
    return ProviderScope(
      overrides: [
        ...overrides,
        accountListControllerProvider.overrideWith(
          (ref) => _FakeAccountsController(accounts),
        ),
        categoryListControllerProvider.overrideWith(
          (ref) => _FakeCategoriesController(),
        ),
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

  group('ExpensesImportScreen', () {
    testWidgets('renders wizard title + tabs', (tester) async {
      await tester.pumpWidget(
        wrap(const ExpensesImportScreen(), [
          importBatchesListControllerProvider.overrideWith(
            (ref) => _FakeBatchesController(
              const ImportBatchesListState(
                status: ImportBatchesListStatus.loaded,
                batches: <ImportBatchOut>[],
              ),
            ),
          ),
          importRulesListControllerProvider.overrideWith(
            (ref) => _FakeRulesController(
              const ImportRulesListState(
                status: ImportRulesListStatus.loaded,
                rules: <ImportRuleOut>[],
              ),
            ),
          ),
        ]),
      );
      await tester.pump();
      expect(find.text('Import'), findsAtLeastNWidgets(1));
      // Tabs (rendered as Tab labels; preview CTA duplicates the text so use a
      // length-bound assertion).
      expect(find.text('New import'), findsAtLeastNWidgets(1));
      expect(find.text('Batches'), findsAtLeastNWidgets(1));
      expect(find.text('Rules'), findsAtLeastNWidgets(1));
    });

    testWidgets('preview tab shows file picker button when empty', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(const ExpensesImportScreen(), [
          importBatchesListControllerProvider.overrideWith(
            (ref) => _FakeBatchesController(
              const ImportBatchesListState(
                status: ImportBatchesListStatus.loaded,
                batches: <ImportBatchOut>[],
              ),
            ),
          ),
          importRulesListControllerProvider.overrideWith(
            (ref) => _FakeRulesController(
              const ImportRulesListState(
                status: ImportRulesListStatus.loaded,
                rules: <ImportRuleOut>[],
              ),
            ),
          ),
        ]),
      );
      await tester.pump();
      expect(find.byIcon(Icons.upload_file_outlined), findsOneWidget);
    });

    testWidgets('batches tab shows empty state when no batches', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrap(const ExpensesImportScreen(), [
          importBatchesListControllerProvider.overrideWith(
            (ref) => _FakeBatchesController(
              const ImportBatchesListState(
                status: ImportBatchesListStatus.loaded,
                batches: <ImportBatchOut>[],
              ),
            ),
          ),
          importRulesListControllerProvider.overrideWith(
            (ref) => _FakeRulesController(
              const ImportRulesListState(
                status: ImportRulesListStatus.loaded,
                rules: <ImportRuleOut>[],
              ),
            ),
          ),
        ]),
      );
      await tester.pump();
      // Switch to batches tab
      await tester.tap(find.text('Batches').first);
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.history), findsWidgets);
    });

    testWidgets('renders import format dropdown picker with format options', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1000, 2600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        wrap(const ExpensesImportScreen(), [
          importBatchesListControllerProvider.overrideWith(
            (ref) => _FakeBatchesController(
              const ImportBatchesListState(
                status: ImportBatchesListStatus.loaded,
                batches: <ImportBatchOut>[],
              ),
            ),
          ),
          importRulesListControllerProvider.overrideWith(
            (ref) => _FakeRulesController(
              const ImportRulesListState(
                status: ImportRulesListStatus.loaded,
                rules: <ImportRuleOut>[],
              ),
            ),
          ),
        ]),
      );
      await tester.pump();
      expect(find.byKey(const Key('importFormatDropdown')), findsOneWidget);
      await tester.tap(find.byKey(const Key('importFormatDropdown')));
      await tester.pumpAndSettle();
      // Backend registry keys only — plain "csv" is not an importer.
      expect(find.text('CSV (Hoomi template)'), findsWidgets);
      expect(find.text('OFX'), findsWidgets);
    });

    testWidgets('import stays disabled until a file is previewed', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1000, 2600);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        wrap(
          const ExpensesImportScreen(),
          [
            importBatchesListControllerProvider.overrideWith(
              (ref) => _FakeBatchesController(
                const ImportBatchesListState(
                  status: ImportBatchesListStatus.loaded,
                  batches: <ImportBatchOut>[],
                ),
              ),
            ),
          ],
          accounts: const [
            AccountOut(id: 'a1', name: 'Checking', currency: 'eur'),
          ],
        ),
      );
      await tester.pump();
      await tester.pump();
      final button = tester.widget<HButton>(
        find.byKey(const Key('importConfirmButton')),
      );
      expect(button.onPressed, isNull);
      // The single account is pre-selected for first-time users.
      expect(find.textContaining('Checking'), findsOneWidget);
    });
  });

  group('file name helpers', () {
    test('map extensions to backend importer keys', () {
      expect(expensesImportFormatForFilename('bank.CSV'), 'csv-default');
      expect(expensesImportFormatForFilename('stmt.ofx'), 'ofx');
      expect(expensesImportFormatForFilename('stmt.xlsx'), 'excel');
      expect(expensesImportFormatForFilename('ledger.txt'), isNull);
      expect(expensesImportFormatForFilename('noext'), isNull);
    });

    test('reject unsupported extensions', () {
      expect(expensesImportSupportsFilename('photo.jpg'), isFalse);
      expect(expensesImportSupportsFilename('x.qif'), isTrue);
      expect(expensesImportSupportsFilename('x.txt'), isTrue);
      for (final f in kExpensesImportFormats) {
        expect(f, isNot('csv'));
        expect(f, isNot('csv-generic'));
      }
    });
  });
}

class _FakeAccountsController extends AccountListController {
  _FakeAccountsController(List<AccountOut> accounts)
    : super(repository: _FakeRepo(), cancelToken: CancelToken()) {
    state = AccountListState(
      status: AccountListStatus.loaded,
      accounts: accounts,
    );
  }

  @override
  Future<void> load() async {}
}

class _FakeCategoriesController extends CategoryListController {
  _FakeCategoriesController()
    : super(repository: _FakeRepo(), cancelToken: CancelToken());

  @override
  Future<void> load() async {}
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo() : super(Dio());
}

class _FakeBatchesController extends ImportBatchesListController {
  _FakeBatchesController(this._initial)
    : super(repository: _FakeRepo(), cancelToken: CancelToken()) {
    state = _initial;
  }

  final ImportBatchesListState _initial;

  @override
  Future<void> load() async {}
}

class _FakeRulesController extends ImportRulesListController {
  _FakeRulesController(this._initial)
    : super(repository: _FakeRepo(), cancelToken: CancelToken()) {
    state = _initial;
  }

  final ImportRulesListState _initial;

  @override
  Future<void> load() async {}
}
