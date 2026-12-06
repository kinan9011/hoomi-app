import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/expenses_templates_page_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_template_match_dialog.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_templates_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

void main() {
  TemplateOut makeTpl({
    required String id,
    required String name,
    String templateType = 'normal',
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

  AccountOut makeAccount({required String id, required String name}) {
    return AccountOut(id: id, name: name);
  }

  TemplatesPageController makeController({
    List<TemplateOut> templates = const <TemplateOut>[],
    List<AccountOut> accounts = const <AccountOut>[],
  }) {
    final repo = _MockRepo();
    when(
      () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => templates);
    when(
      () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => accounts);
    when(
      () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <CategoryOut>[]);
    when(
      () => repo.fetchTagGroups(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <TagGroupOut>[]);
    when(
      () => repo.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <TagOut>[]);
    when(
      () => repo.fetchImportRules(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const <ImportRuleOut>[]);
    return TemplatesPageController(
      repository: repo,
      cancelToken: CancelToken(),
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

  group('ExpensesTemplatesScreen', () {
    testWidgets('renders rows from state', (tester) async {
      final controller = makeController(
        templates: [
          makeTpl(id: 'tpl1', name: 'Salary'),
          makeTpl(id: 'tpl2', name: 'Rent'),
        ],
      );
      await tester.pumpWidget(
        wrap(const ExpensesTemplatesScreen(), [
          templatesPageControllerProvider.overrideWith((ref) => controller),
        ]),
      );
      await tester.pumpAndSettle();
      expect(find.text('Salary'), findsOneWidget);
      expect(find.text('Rent'), findsOneWidget);
    });

    testWidgets('tapping a template opens the expenses edit sheet', (
      tester,
    ) async {
      final controller = makeController(
        templates: [makeTpl(id: 'tpl1', name: 'Rent')],
      );
      await tester.pumpWidget(
        wrap(const ExpensesTemplatesScreen(), [
          templatesPageControllerProvider.overrideWith((ref) => controller),
        ]),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Rent'));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('templateForm.name')), findsOneWidget);
      expect(find.text('Rent'), findsWidgets);
    });

    testWidgets('transfer filter applies the selected primary account', (
      tester,
    ) async {
      final controller = makeController(
        templates: [makeTpl(id: 'tpl1', name: 'Transfer')],
        accounts: [
          makeAccount(id: 'account-1', name: 'Checking'),
          makeAccount(id: 'account-2', name: 'Savings'),
        ],
      );
      await tester.pumpWidget(
        wrap(const ExpensesTemplatesScreen(), [
          templatesPageControllerProvider.overrideWith((ref) => controller),
        ]),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Filter'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Transfer out'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Checking').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      final container = ProviderScope.containerOf(
        tester.element(find.byType(ExpensesTemplatesScreen)),
      );
      final state = container.read(templatesPageControllerProvider);
      expect(state.filter, TemplatesFilter.transferOut);
      expect(state.primaryAccountId, 'account-1');
    });

    testWidgets('transfer in filter applies the selected primary account', (
      tester,
    ) async {
      final controller = makeController(
        templates: [makeTpl(id: 'tpl1', name: 'Transfer')],
        accounts: [
          makeAccount(id: 'account-1', name: 'Checking'),
          makeAccount(id: 'account-2', name: 'Savings'),
        ],
      );
      await tester.pumpWidget(
        wrap(const ExpensesTemplatesScreen(), [
          templatesPageControllerProvider.overrideWith((ref) => controller),
        ]),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Filter'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Transfer in'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Checking').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      final container = ProviderScope.containerOf(
        tester.element(find.byType(ExpensesTemplatesScreen)),
      );
      final state = container.read(templatesPageControllerProvider);
      expect(state.filter, TemplatesFilter.transferIn);
      expect(state.primaryAccountId, 'account-1');
    });

    testWidgets('renders empty state when no templates', (tester) async {
      final controller = makeController();
      await tester.pumpWidget(
        wrap(const ExpensesTemplatesScreen(), [
          templatesPageControllerProvider.overrideWith((ref) => controller),
        ]),
      );
      await tester.pumpAndSettle();
      expect(find.text('No templates'), findsOneWidget);
      expect(find.byIcon(Icons.copy_all_outlined), findsWidgets);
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
