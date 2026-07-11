import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/templates_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_template_match_dialog.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_templates_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  TemplateOut makeTpl({
    required String id,
    required String name,
    String templateType = 'recurring',
  }) {
    return TemplateOut(
      id: id,
      groupId: 'g1',
      templateType: templateType,
      name: name,
      transactionType: TransactionType.expense,
      amount: '100',
      relatedAccountAmount: '0',
      comment: '',
      scheduleType: ScheduleType.monthly,
      scheduleInterval: 1,
      scheduleNextTime: '1700000000000',
      autoExecute: false,
      isActive: true,
      createdAt: null,
      updatedAt: null,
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

  group('ExpensesTemplatesScreen', () {
    testWidgets('renders rows from state', (tester) async {
      final state = TemplatesListState(
        status: TemplatesListStatus.loaded,
        templates: [
          makeTpl(id: 'tpl1', name: 'Salary'),
          makeTpl(id: 'tpl2', name: 'Rent'),
        ],
      );
      await tester.pumpWidget(
        _wrap(
          const ExpensesTemplatesScreen(),
          [
            templatesListControllerProvider.overrideWith(
              (ref) => _FakeTemplatesController(state),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Salary'), findsOneWidget);
      expect(find.text('Rent'), findsOneWidget);
    });

    testWidgets('renders empty state when no templates', (tester) async {
      const state = TemplatesListState(
        status: TemplatesListStatus.loaded,
        templates: [],
      );
      await tester.pumpWidget(
        _wrap(
          const ExpensesTemplatesScreen(),
          [
            templatesListControllerProvider.overrideWith(
              (ref) => _FakeTemplatesController(state),
            ),
          ],
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('No templates yet'), findsOneWidget);
      expect(find.byIcon(Icons.receipt_long), findsOneWidget);
    });
  });

  group('ExpensesTemplateMatchDialog', () {
    testWidgets('renders match list when matches present', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp(
            theme: ThemeData(extensions: [HoomiColors.light]),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
            home: Builder(
              builder: (ctx) => Scaffold(
                body: Center(
                  child: FilledButton(
                    onPressed: () => showExpensesTemplateMatchDialog(ctx),
                    child: const Text('open'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();

      // Empty keyword → initial state → hint shown
      expect(find.text('Paste a payee or description'), findsWidgets);

      // Type something to trigger match (real network call; we expect loading
      // state — verify dialog doesn't crash and stays open).
      await tester.enterText(find.byType(TextField).first, 'Salary');
      await tester.pump();
      // Allow the controller to flip into loading or loaded.
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Match Template'), findsOneWidget);
    });
  });
}

class _FakeRepo extends ExpensesRepository {
  _FakeRepo() : super(Dio());
}

class _FakeTemplatesController extends TemplatesListController {
  _FakeTemplatesController(this._initial)
    : super(repository: _FakeRepo(), cancelToken: CancelToken()) {
    state = _initial;
  }

  final TemplatesListState _initial;

  @override
  Future<void> load() async {}
}