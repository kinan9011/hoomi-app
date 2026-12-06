// Widget tests for the parity template form sheet.
//
// Coverage:
//   - Conditional category field (hidden for transfer).
//   - Conditional destination account field (only for transfer).
//   - Scheduled-only controls (frequency picker, next-run, preview).
//   - Validation messages (name, amount).
//   - Save dispatch (create vs update) and dismiss-on-success / preserve-on-failure.
//   - Edit-mode pre-population.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/data/expenses_templates_page_controller.dart';
import 'package:hoomi_app/features/expenses/ui/widgets/expenses_template_form_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

TemplateOut _tpl({
  required String id,
  required String name,
  String templateType = 'normal',
  TransactionType type = TransactionType.expense,
  String amount = '100',
  String? accountId,
  String? categoryId,
  String? relatedAccountId,
  String relatedAccountAmount = '0',
  String comment = '',
  ScheduleType scheduleType = ScheduleType.monthly,
  int scheduleInterval = 1,
  String scheduleNextTime = '1700000000000',
  List<String> tagIds = const <String>[],
  bool isActive = true,
  bool autoExecute = false,
}) {
  return TemplateOut(
    id: id,
    groupId: 'g1',
    templateType: templateType,
    name: name,
    transactionType: type,
    accountId: accountId,
    categoryId: categoryId,
    amount: amount,
    relatedAccountId: relatedAccountId,
    relatedAccountAmount: relatedAccountAmount,
    comment: comment,
    scheduleType: scheduleType,
    scheduleInterval: scheduleInterval,
    scheduleNextTime: scheduleNextTime,
    autoExecute: autoExecute,
    isActive: isActive,
    tagIds: tagIds,
    createdAt: null,
    updatedAt: null,
  );
}

AccountOut _acct(String id, {String name = 'A'}) =>
    AccountOut(id: id, name: name, accountType: 'cash', currency: 'USD');

CategoryOut _cat(String id, {String name = 'C'}) =>
    CategoryOut(id: id, name: name);

const Size _kFormViewport = Size(800, 2400);

TemplatesPageController _makeController({
  List<TemplateOut> templates = const <TemplateOut>[],
  List<AccountOut> accounts = const <AccountOut>[],
  List<CategoryOut> categories = const <CategoryOut>[],
  List<TagOut> tags = const <TagOut>[],
  List<TagGroupOut> tagGroups = const <TagGroupOut>[],
  List<ImportRuleOut> importRules = const <ImportRuleOut>[],
  _MockRepo? repo,
  Object? mutationError,
}) {
  final mock = repo ?? _MockRepo();
  if (repo != null) {
    when(
      () => mock.fetchTemplates(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => templates);
    when(
      () => mock.fetchAccounts(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => accounts);
    when(
      () => mock.fetchCategories(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => categories);
    when(
      () => mock.fetchTagGroups(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => tagGroups);
    when(
      () => mock.fetchTags(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => tags);
    when(
      () => mock.fetchImportRules(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => importRules);
  }
  final controller = TemplatesPageController(
    repository: mock,
    cancelToken: CancelToken(),
  );
  controller.state = TemplatesPageState(
    tab: TemplatesPageTab.normal,
    query: '',
    filter: TemplatesFilter.none,
    sort: TemplatesSort.name,
    sortDir: TemplatesSortDir.asc,
    primaryAccountId: null,
    templates: templates,
    accounts: accounts,
    categories: categories,
    tags: tags,
    tagGroups: tagGroups,
    importRules: importRules,
    loading: false,
    mutationInFlight: false,
    presetInFlight: false,
    mutationError: mutationError,
  );
  return controller;
}

Widget _wrap({
  required TemplatesPageController controller,
  TemplateOut? template,
  bool isScheduled = false,
}) {
  return ProviderScope(
    overrides: [
      templatesPageControllerProvider.overrideWith((ref) => controller),
    ],
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: TemplateFormSheet(template: template, isScheduled: isScheduled),
      ),
    ),
  );
}

Future<void> _pumpForm(
  WidgetTester tester, {
  required TemplatesPageController controller,
  TemplateOut? template,
  bool isScheduled = false,
}) async {
  tester.view.physicalSize = _kFormViewport;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    _wrap(controller: controller, template: template, isScheduled: isScheduled),
  );
  await tester.pump();
}

void main() {
  setUpAll(() {
    registerFallbackValue(
      const TemplateCreate(
        name: '',
        scheduleType: ScheduleType.daily,
        scheduleInterval: 1,
        scheduleNextTime: '0',
      ),
    );
    registerFallbackValue(const TemplateUpdate());
    registerFallbackValue(const AssignTagsRequest());
    registerFallbackValue(
      const ImportRuleCreate(payeePattern: '', priority: 0),
    );
    registerFallbackValue(const TagCreate(name: ''));
  });

  // ---------------------------------------------------------------------------
  // Conditional field visibility
  // ---------------------------------------------------------------------------

  testWidgets('name field is present', (tester) async {
    final controller = _makeController();
    await _pumpForm(tester, controller: controller);
    expect(find.byKey(const Key('templateForm.name')), findsOneWidget);
  });

  testWidgets('category field is hidden for transfer', (tester) async {
    final controller = _makeController(
      accounts: [_acct('a1', name: 'Cash')],
      categories: [_cat('c1', name: 'Food')],
    );
    await _pumpForm(tester, controller: controller);
    expect(find.byKey(const Key('templateForm.category')), findsOneWidget);
    // Switch to transfer.
    await tester.tap(find.byKey(const Key('templateForm.transactionType')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Transfer').last);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('templateForm.category')), findsNothing);
  });

  testWidgets(
    'destination account is hidden by default and shown for transfer',
    (tester) async {
      final controller = _makeController(
        accounts: [
          _acct('a1', name: 'Cash'),
          _acct('a2', name: 'Bank'),
        ],
      );
      await _pumpForm(tester, controller: controller);
      expect(
        find.byKey(const Key('templateForm.relatedAccount')),
        findsNothing,
      );
      // Switch to transfer.
      await tester.tap(find.byKey(const Key('templateForm.transactionType')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Transfer').last);
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('templateForm.relatedAccount')),
        findsOneWidget,
      );
    },
  );

  // ---------------------------------------------------------------------------
  // Scheduled-only controls
  // ---------------------------------------------------------------------------

  testWidgets('schedule controls are hidden when not scheduled', (
    tester,
  ) async {
    final controller = _makeController();
    await _pumpForm(tester, controller: controller);
    expect(find.byKey(const Key('templateForm.scheduleType')), findsNothing);
    expect(find.byKey(const Key('templateForm.frequency')), findsNothing);
  });

  testWidgets('schedule controls are visible when scheduled', (tester) async {
    final controller = _makeController();
    await _pumpForm(tester, controller: controller, isScheduled: true);
    expect(find.byKey(const Key('templateForm.scheduleType')), findsOneWidget);
    expect(find.byKey(const Key('templateForm.frequency')), findsOneWidget);
  });

  // ---------------------------------------------------------------------------
  // Scheduled-edit and normal-create regressions (Task 6)
  // ---------------------------------------------------------------------------

  testWidgets(
    'edit mode with scheduled template turns the scheduled switch on and shows frequency controls',
    (tester) async {
      final controller = _makeController();
      final existing = _tpl(
        id: 'sched-1',
        name: 'Weekly groceries',
        templateType: 'scheduled',
        scheduleType: ScheduleType.weekly,
        scheduleInterval: 2,
        scheduleNextTime: '1700000000000',
      );
      await _pumpForm(tester, controller: controller, template: existing);
      expect(_scheduledToggle(tester).value, isTrue);
      expect(find.byKey(const Key('templateForm.frequency')), findsOneWidget);
    },
  );

  testWidgets(
    'normal create form keeps the scheduled switch off and hides schedule controls',
    (tester) async {
      final controller = _makeController();
      await _pumpForm(tester, controller: controller);
      expect(_scheduledToggle(tester).value, isFalse);
      expect(find.byKey(const Key('templateForm.frequency')), findsNothing);
      expect(find.byKey(const Key('templateForm.scheduleType')), findsNothing);
    },
  );

  // ---------------------------------------------------------------------------
  // Preview updates
  // ---------------------------------------------------------------------------

  testWidgets(
    'scheduled-create opens with interval 1 and monthly type while next date stays required',
    (tester) async {
      final controller = _makeController();
      await _pumpForm(tester, controller: controller, isScheduled: true);
      // Frequency picker is visible.
      expect(find.byKey(const Key('templateForm.frequency')), findsOneWidget);
      // Interval field is initialised to 1 (the empty-default was 0).
      expect(
        find.descendant(
          of: find.byKey(const Key('templateForm.interval')),
          matching: find.text('1'),
        ),
        findsOneWidget,
      );
      // Schedule type dropdown defaults to Monthly.
      expect(
        find.descendant(
          of: find.byKey(const Key('templateForm.scheduleType')),
          matching: find.text('Monthly'),
        ),
        findsOneWidget,
      );
      // Preview reflects Monthly (sanity check that the form is wired).
      expect(
        find.descendant(
          of: find.byKey(const Key('templateForm.preview')),
          matching: find.text('Monthly'),
        ),
        findsOneWidget,
      );
      // Saving without a next date must trigger next-date-required
      // validation — scheduleNextTime stays '0' so the user has to
      // explicitly choose a date before the form is valid.
      await tester.enterText(
        find.byKey(const Key('templateForm.name')),
        'Coffee',
      );
      await tester.enterText(
        find.byKey(const Key('templateForm.amount')),
        '10',
      );
      await tester.pump();
      await tester.tap(find.byKey(const Key('templateForm.saveButton')));
      await tester.pump();
      expect(find.text('Next run date is required'), findsOneWidget);
    },
  );

  // ---------------------------------------------------------------------------
  // Validation messages
  // ---------------------------------------------------------------------------

  testWidgets('shows name-required validation on save with empty name', (
    tester,
  ) async {
    final controller = _makeController();
    await _pumpForm(tester, controller: controller);
    // Enter amount so we only fail on name.
    await tester.enterText(find.byKey(const Key('templateForm.amount')), '10');
    await tester.pump();
    await tester.tap(find.byKey(const Key('templateForm.saveButton')));
    await tester.pump();
    expect(find.text('Template name is required.'), findsOneWidget);
  });

  testWidgets('shows amount-required validation on save with empty amount', (
    tester,
  ) async {
    final controller = _makeController();
    await _pumpForm(tester, controller: controller);
    await tester.enterText(
      find.byKey(const Key('templateForm.name')),
      'Coffee',
    );
    await tester.pump();
    await tester.tap(find.byKey(const Key('templateForm.saveButton')));
    await tester.pump();
    expect(find.text('Amount is required'), findsOneWidget);
  });

  // ---------------------------------------------------------------------------
  // Save dispatch
  // ---------------------------------------------------------------------------

  testWidgets('create mode calls controller.create with valid form', (
    tester,
  ) async {
    final repo = _MockRepo();
    TemplateCreate? captured;
    when(
      () => repo.createTemplate(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((inv) async {
      captured = inv.positionalArguments[0] as TemplateCreate;
      return _tpl(id: 'new', name: captured!.name);
    });

    final controller = _makeController(repo: repo);
    await _pumpForm(tester, controller: controller);
    await tester.enterText(
      find.byKey(const Key('templateForm.name')),
      'Coffee',
    );
    await tester.enterText(find.byKey(const Key('templateForm.amount')), '10');
    await tester.pump();
    await tester.tap(find.byKey(const Key('templateForm.saveButton')));
    await tester.pump();

    expect(captured, isNotNull);
    expect(captured!.name, 'Coffee');
    // 10 (major units) goes out as 1000 minor units — the backend stores
    // template amounts in cents like transactions.
    expect(captured!.amount, '1000');
  });

  testWidgets('failed save keeps the sheet open', (tester) async {
    final repo = _MockRepo();
    when(
      () => repo.createTemplate(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('boom'));

    final controller = _makeController(repo: repo);
    await _pumpForm(tester, controller: controller);
    await tester.enterText(
      find.byKey(const Key('templateForm.name')),
      'Coffee',
    );
    await tester.enterText(find.byKey(const Key('templateForm.amount')), '10');
    await tester.pump();
    await tester.tap(find.byKey(const Key('templateForm.saveButton')));
    await tester.pump();

    // The form is still mounted (failure preserves values).
    expect(find.byKey(const Key('templateForm.name')), findsOneWidget);
    expect(find.byKey(const Key('templateForm.saveButton')), findsOneWidget);
    // The entered values remain in the form fields after a failed save.
    expect(
      find.descendant(
        of: find.byKey(const Key('templateForm.name')),
        matching: find.text('Coffee'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('templateForm.amount')),
        matching: find.text('10'),
      ),
      findsOneWidget,
    );
  });

  // ---------------------------------------------------------------------------
  // Edit mode pre-population
  // ---------------------------------------------------------------------------

  testWidgets('edit mode pre-populates name, amount, and transaction type', (
    tester,
  ) async {
    final controller = _makeController();
    final existing = _tpl(
      id: '123',
      name: 'Salary',
      type: TransactionType.income,
      amount: '100050', // cents on the wire
    );
    await _pumpForm(tester, controller: controller, template: existing);
    expect(
      find.descendant(
        of: find.byKey(const Key('templateForm.name')),
        matching: find.text('Salary'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('templateForm.amount')),
        matching: find.text('1000.50'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('validation errors stay hidden until the first save attempt', (
    tester,
  ) async {
    final controller = _makeController();
    await _pumpForm(tester, controller: controller);
    expect(find.text('Template name is required.'), findsNothing);
    await tester.tap(find.byKey(const Key('templateForm.saveButton')));
    await tester.pump();
    expect(find.text('Template name is required.'), findsOneWidget);
  });

  testWidgets('scheduled switch is locked in edit mode', (tester) async {
    final controller = _makeController();
    final existing = _tpl(
      id: 's1',
      name: 'Rent',
      templateType: 'scheduled',
      scheduleNextTime: '1700000000000',
    );
    await _pumpForm(tester, controller: controller, template: existing);
    final toggle = _scheduledToggle(tester);
    // Backend TemplateUpdate has no templateType; flipping it used to send
    // interval 0 for a still-scheduled row (backend scheduler hang).
    expect(toggle.enabled, isFalse);
    await tester.tap(find.byKey(const Key('templateForm.isScheduled')));
    await tester.pump();
    expect(_scheduledToggle(tester).value, isTrue);
  });

  testWidgets('scheduled template without an account fails validation', (
    tester,
  ) async {
    final repo = _MockRepo();
    final controller = _makeController(repo: repo);
    await _pumpForm(tester, controller: controller, isScheduled: true);
    await tester.enterText(find.byKey(const Key('templateForm.name')), 'Rent');
    await tester.enterText(find.byKey(const Key('templateForm.amount')), '5');
    await tester.pump();
    await tester.tap(find.byKey(const Key('templateForm.saveButton')));
    await tester.pump();
    expect(
      find.text('Choose an account — scheduled templates post into it.'),
      findsOneWidget,
    );
    verifyNever(
      () => repo.createTemplate(any(), cancelToken: any(named: 'cancelToken')),
    );
  });

  testWidgets('unknown account id on an existing template does not crash', (
    tester,
  ) async {
    final controller = _makeController(accounts: [_acct('a1', name: 'Cash')]);
    final existing = _tpl(id: 'x', name: 'Old', accountId: 'deleted-account');
    await _pumpForm(tester, controller: controller, template: existing);
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('templateForm.account')), findsOneWidget);
  });

  testWidgets('failed save shows the error inline', (tester) async {
    final repo = _MockRepo();
    when(
      () => repo.createTemplate(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('boom'));
    final controller = _makeController(repo: repo);
    await _pumpForm(tester, controller: controller);
    await tester.enterText(find.byKey(const Key('templateForm.name')), 'A');
    await tester.enterText(find.byKey(const Key('templateForm.amount')), '1');
    await tester.pump();
    await tester.tap(find.byKey(const Key('templateForm.saveButton')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('templateForm.saveError')), findsOneWidget);
  });
}

/// The glass switch inside the "Scheduled" row.
HToggle _scheduledToggle(WidgetTester tester) => tester.widget<HToggle>(
  find.descendant(
    of: find.byKey(const Key('templateForm.isScheduled')),
    matching: find.byType(HToggle),
  ),
);
