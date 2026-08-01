import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/import_batches_list_controller.dart';
import 'package:hoomi_app/features/expenses/data/import_rules_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_import_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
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

  group('ExpensesImportScreen', () {
    testWidgets('renders wizard title + tabs', (tester) async {
      await tester.pumpWidget(
        _wrap(const ExpensesImportScreen(), [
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
      expect(find.text('Import'), findsOneWidget);
      // Tabs (rendered as Tab labels; preview CTA duplicates the text so use a
      // length-bound assertion).
      expect(find.text('Preview'), findsAtLeastNWidgets(1));
      expect(find.text('Batches'), findsAtLeastNWidgets(1));
      expect(find.text('Rules'), findsAtLeastNWidgets(1));
    });

    testWidgets('preview tab shows file picker button when empty', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(const ExpensesImportScreen(), [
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
        _wrap(const ExpensesImportScreen(), [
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
      await tester.pumpWidget(
        _wrap(const ExpensesImportScreen(), [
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
      expect(find.text('CSV'), findsWidgets);
    });
  });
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
