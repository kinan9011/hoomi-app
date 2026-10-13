import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/data/expenses_templates_page_controller.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements ExpensesRepository {}

TemplateOut _tpl({
  required String id,
  required String name,
  String templateType = 'scheduled',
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
    autoExecute: false,
    isActive: true,
    tagIds: tagIds,
    createdAt: null,
    updatedAt: null,
  );
}

AccountOut _acct(String id, {String name = 'A'}) =>
    AccountOut(id: id, name: name, accountType: 'cash', currency: 'USD');

CategoryOut _cat(String id, {String name = 'C'}) =>
    CategoryOut(id: id, name: name);

TagOut _tag(String id, {String name = 'T', String? groupId}) =>
    TagOut(id: id, name: name, tagGroupId: groupId);

TagGroupOut _group(String id, {String name = 'G'}) =>
    TagGroupOut(id: id, name: name);

ImportRuleOut _rule({String id = 'r1', String pattern = '*amazon*'}) =>
    ImportRuleOut(
      id: id,
      payeePattern: pattern,
      categoryId: 'c1',
      priority: 10,
    );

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

  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
  });

  TemplatesPageController make() =>
      TemplatesPageController(repository: repo, cancelToken: CancelToken());

  group('TemplatesPageState.initial', () {
    test('default tab is normal, query/filter/sort are null/default', () {
      const state = TemplatesPageState.initial();
      expect(state.tab, TemplatesPageTab.normal);
      expect(state.query, isEmpty);
      expect(state.filter, TemplatesFilter.none);
      expect(state.sort, TemplatesSort.name);
      expect(state.sortDir, TemplatesSortDir.asc);
      expect(state.mutationInFlight, isFalse);
      expect(state.error, isNull);
      expect(state.mutationError, isNull);
      expect(state.importResult, isNull);
      expect(state.presetInFlight, isFalse);
    });

    test('copyWith preserves untouched fields', () {
      const s = TemplatesPageState.initial();
      final next = s.copyWith(tab: TemplatesPageTab.scheduled);
      expect(next.tab, TemplatesPageTab.scheduled);
      expect(next.query, s.query);
      expect(next.filter, s.filter);
    });

    test('copyWith clearMutationError wipes mutationError', () {
      const s = TemplatesPageState.initial();
      final err = s.copyWith(mutationError: 'boom');
      expect(err.mutationError, 'boom');
      final cleared = err.copyWith(clearMutationError: true);
      expect(cleared.mutationError, isNull);
    });
  });

  group('classification', () {
    test('normal vs scheduled uses templateType', () {
      const state = TemplatesPageState.initial();
      final normal = _tpl(id: 'a', name: 'A', templateType: 'normal');
      final scheduled = _tpl(id: 'b', name: 'B', templateType: 'scheduled');
      expect(state.classify(normal), TemplatesPageTab.normal);
      expect(state.classify(scheduled), TemplatesPageTab.scheduled);
    });

    test('templatesByTab returns only matching tab', () {
      final tpls = [
        _tpl(id: 'a', name: 'A', templateType: 'normal'),
        _tpl(id: 'b', name: 'B', templateType: 'scheduled'),
        _tpl(id: 'c', name: 'C', templateType: 'scheduled'),
      ];
      const state = TemplatesPageState.initial();
      expect(
        state.templatesByTab(tpls, TemplatesPageTab.normal).map((t) => t.id),
        ['a'],
      );
      expect(
        state.templatesByTab(tpls, TemplatesPageTab.scheduled).map((t) => t.id),
        ['b', 'c'],
      );
    });
  });

  group('search', () {
    test('matches name, comment, type label, account name, related account, '
        'and category name case-insensitively', () {
      final tpls = [
        _tpl(id: '1', name: 'Coffee', accountId: 'a1'),
        _tpl(
          id: '2',
          name: 'Salary',
          comment: 'monthly pay',
          type: TransactionType.income,
        ),
        _tpl(
          id: '3',
          name: 'Transfer',
          relatedAccountId: 'a2',
          type: TransactionType.transfer,
        ),
        _tpl(id: '4', name: 'Rent', categoryId: 'c1'),
        _tpl(
          id: '5',
          name: 'Misc',
          type: TransactionType.expense,
          comment: 'auto',
        ),
      ];
      const state = TemplatesPageState.initial();
      expect(state.filtered(tpls, query: 'coffee').map((t) => t.id), ['1']);
      expect(state.filtered(tpls, query: 'Monthly').map((t) => t.id), ['2']);
      expect(state.filtered(tpls, query: 'income').map((t) => t.id), ['2']);
      expect(
        state
            .filtered(
              tpls,
              query: 'bank',
              accounts: [
                _acct('a1', name: 'Cash'),
                _acct('a2', name: 'Bank'),
              ],
            )
            .map((t) => t.id),
        ['3'],
      );
      expect(
        state
            .filtered(
              tpls,
              query: 'rent',
              categories: [_cat('c1', name: 'Rent')],
            )
            .map((t) => t.id),
        ['4'],
      );
      expect(state.filtered(tpls, query: 'auto').map((t) => t.id), ['5']);
    });

    test('empty query returns all templates unchanged', () {
      final tpls = [_tpl(id: '1', name: 'A'), _tpl(id: '2', name: 'B')];
      const state = TemplatesPageState.initial();
      expect(state.filtered(tpls, query: '').map((t) => t.id), ['1', '2']);
    });
  });

  group('transaction filter', () {
    final tpls = [
      _tpl(id: '1', name: 'A', type: TransactionType.modifyBalance),
      _tpl(id: '2', name: 'B', type: TransactionType.income),
      _tpl(id: '3', name: 'C', type: TransactionType.expense),
      _tpl(
        id: '4',
        name: 'D',
        type: TransactionType.transfer,
        accountId: 'a1',
        relatedAccountId: 'a2',
      ),
      _tpl(
        id: '5',
        name: 'E',
        type: TransactionType.transfer,
        accountId: 'a2',
        relatedAccountId: 'a1',
      ),
      _tpl(id: '6', name: 'F', type: TransactionType.transfer),
    ];

    test('none returns everything', () {
      const state = TemplatesPageState.initial();
      expect(state.filtered(tpls, filter: TemplatesFilter.none).length, 6);
    });

    test('modifyBalance filters to modifyBalance type', () {
      const state = TemplatesPageState.initial();
      expect(
        state
            .filtered(tpls, filter: TemplatesFilter.modifyBalance)
            .map((t) => t.id),
        ['1'],
      );
    });

    test('income filters to income', () {
      const state = TemplatesPageState.initial();
      expect(
        state.filtered(tpls, filter: TemplatesFilter.income).map((t) => t.id),
        ['2'],
      );
    });

    test('expense filters to non-transfer, non-income, non-modify', () {
      const state = TemplatesPageState.initial();
      expect(
        state.filtered(tpls, filter: TemplatesFilter.expense).map((t) => t.id),
        ['3'],
      );
    });

    test('transferOut keeps transfers where account == primary', () {
      const state = TemplatesPageState.initial();
      // primary accountId 'a1' — only tpl 4 has accountId a1.
      expect(
        state
            .filtered(
              tpls,
              filter: TemplatesFilter.transferOut,
              primaryAccountId: 'a1',
            )
            .map((t) => t.id),
        ['4'],
      );
    });

    test('transferIn keeps transfers where relatedAccount == primary', () {
      const state = TemplatesPageState.initial();
      // primary accountId 'a1' — only tpl 5 has relatedAccountId a1.
      expect(
        state
            .filtered(
              tpls,
              filter: TemplatesFilter.transferIn,
              primaryAccountId: 'a1',
            )
            .map((t) => t.id),
        ['5'],
      );
    });
  });

  group('sort', () {
    final tpls = [
      _tpl(id: '1', name: 'Banana', amount: '200'),
      _tpl(id: '2', name: 'Apple', amount: '50'),
      _tpl(
        id: '3',
        name: 'Cherry',
        type: TransactionType.income,
        amount: '300',
        scheduleNextTime: '1700000003000',
      ),
      _tpl(
        id: '4',
        name: 'Date',
        type: TransactionType.income,
        amount: '500',
        scheduleNextTime: '1700000001000',
      ),
    ];

    test('sort name asc / desc', () {
      const state = TemplatesPageState.initial();
      expect(
        state
            .filtered(
              tpls,
              sort: TemplatesSort.name,
              sortDir: TemplatesSortDir.asc,
            )
            .map((t) => t.id),
        ['2', '1', '3', '4'],
      );
      expect(
        state
            .filtered(
              tpls,
              sort: TemplatesSort.name,
              sortDir: TemplatesSortDir.desc,
            )
            .map((t) => t.id),
        ['4', '3', '1', '2'],
      );
    });

    test('sort amount asc / desc (numeric)', () {
      const state = TemplatesPageState.initial();
      expect(
        state
            .filtered(
              tpls,
              sort: TemplatesSort.amount,
              sortDir: TemplatesSortDir.asc,
            )
            .map((t) => t.id),
        ['2', '1', '3', '4'],
      );
      expect(
        state
            .filtered(
              tpls,
              sort: TemplatesSort.amount,
              sortDir: TemplatesSortDir.desc,
            )
            .map((t) => t.id),
        ['4', '3', '1', '2'],
      );
    });

    test('sort transactionType asc / desc', () {
      const state = TemplatesPageState.initial();
      // expense before income alphabetically; stable within each group.
      expect(
        state
            .filtered(
              tpls,
              sort: TemplatesSort.transactionType,
              sortDir: TemplatesSortDir.asc,
            )
            .map((t) => t.id),
        ['1', '2', '3', '4'],
      );
      expect(
        state
            .filtered(
              tpls,
              sort: TemplatesSort.transactionType,
              sortDir: TemplatesSortDir.desc,
            )
            .map((t) => t.id),
        ['3', '4', '1', '2'],
      );
    });

    test('sort nextRun ascending puts earlier timestamp first', () {
      const state = TemplatesPageState.initial();
      expect(
        state
            .filtered(
              tpls,
              sort: TemplatesSort.nextRun,
              sortDir: TemplatesSortDir.asc,
            )
            .map((t) => t.id),
        ['1', '2', '4', '3'],
      );
      expect(
        state
            .filtered(
              tpls,
              sort: TemplatesSort.nextRun,
              sortDir: TemplatesSortDir.desc,
            )
            .map((t) => t.id),
        ['3', '4', '1', '2'],
      );
    });
  });

  group('stats', () {
    test('counts include normal/scheduled totals', () {
      final tpls = [
        _tpl(id: '1', name: 'A', templateType: 'normal'),
        _tpl(id: '2', name: 'B', templateType: 'scheduled'),
        _tpl(id: '3', name: 'C', templateType: 'scheduled'),
      ];
      const state = TemplatesPageState.initial();
      final stats = state.stats(tpls);
      expect(stats.total, 3);
      expect(stats.normalCount, 1);
      expect(stats.scheduledCount, 2);
      expect(stats.pausedCount, 0);
      expect(stats.autoExecuteCount, 0);
    });

    test('paused and autoExecute counts use isActive/autoExecute', () {
      final tpls = [
        _tpl(id: '1', name: 'A'),
        _tpl(id: '2', name: 'B'),
        _tpl(id: '3', name: 'C'),
      ];
      // override the autoExecute/isActive via a copy
      final overrides = [
        tpls[0].copyWith(isActive: false),
        tpls[1].copyWith(autoExecute: true),
        tpls[2],
      ];
      const state = TemplatesPageState.initial();
      final stats = state.stats(overrides);
      expect(stats.pausedCount, 1);
      expect(stats.autoExecuteCount, 1);
    });
  });

  group('clear filters', () {
    test('clearFilters preserves the selected tab', () {
      final controller = make();
      controller.setTab(TemplatesPageTab.scheduled);
      controller.setQuery('Coffee');
      controller.setFilter(TemplatesFilter.expense);
      controller.setSort(TemplatesSort.amount, dir: TemplatesSortDir.desc);

      controller.clearFilters();

      expect(controller.state.query, isEmpty);
      expect(controller.state.filter, TemplatesFilter.none);
      expect(controller.state.sort, TemplatesSort.name);
      expect(controller.state.sortDir, TemplatesSortDir.asc);
      expect(controller.state.tab, TemplatesPageTab.scheduled);
    });

    test('transfer filter stores and clears its primary account', () {
      final controller = make();

      controller.setFilter(
        TemplatesFilter.transferOut,
        primaryAccountId: 'account-1',
      );
      expect(controller.state.primaryAccountId, 'account-1');

      controller.setFilter(TemplatesFilter.none);
      expect(controller.state.primaryAccountId, isNull);
    });
  });

  group('validation', () {
    test('name is required', () {
      expect(
        validateTemplateForm(
          const TemplateForm(
            name: '',
            transactionType: TransactionType.expense,
            amount: '10',
            accountId: 'a',
            scheduleType: ScheduleType.monthly,
            scheduleInterval: 1,
            scheduleNextTime: '1700000000000',
          ),
        ),
        contains('name'),
      );
    });

    test('amount must be numeric', () {
      expect(
        validateTemplateForm(
          const TemplateForm(
            name: 'A',
            transactionType: TransactionType.expense,
            amount: 'abc',
            accountId: 'a',
            scheduleType: ScheduleType.monthly,
            scheduleInterval: 1,
            scheduleNextTime: '1700000000000',
          ),
        ),
        contains('amountNumeric'),
      );
    });

    test('comma decimal amount is valid (de/ar keyboards)', () {
      expect(
        validateTemplateForm(
          const TemplateForm(
            name: 'A',
            transactionType: TransactionType.expense,
            amount: '12,50',
            accountId: 'a',
            scheduleType: ScheduleType.monthly,
            scheduleInterval: 1,
            scheduleNextTime: '1700000000000',
          ),
        ),
        isNot(contains('amountNumeric')),
      );
    });

    test('amount must be non-negative', () {
      expect(
        validateTemplateForm(
          const TemplateForm(
            name: 'A',
            transactionType: TransactionType.expense,
            amount: '-1',
            accountId: 'a',
            scheduleType: ScheduleType.monthly,
            scheduleInterval: 1,
            scheduleNextTime: '1700000000000',
          ),
        ),
        contains('amountNegative'),
      );
    });

    test('transfer requires source and destination different', () {
      // missing destination
      expect(
        validateTemplateForm(
          const TemplateForm(
            name: 'A',
            transactionType: TransactionType.transfer,
            amount: '10',
            accountId: 'a1',
            scheduleType: ScheduleType.monthly,
            scheduleInterval: 1,
            scheduleNextTime: '1700000000000',
          ),
        ),
        contains('transferDest'),
      );
      // same account
      expect(
        validateTemplateForm(
          const TemplateForm(
            name: 'A',
            transactionType: TransactionType.transfer,
            amount: '10',
            accountId: 'a1',
            relatedAccountId: 'a1',
            scheduleType: ScheduleType.monthly,
            scheduleInterval: 1,
            scheduleNextTime: '1700000000000',
          ),
        ),
        contains('transferSameAccount'),
      );
    });

    test(
      'scheduled templates require interval > 0 and non-empty next time',
      () {
        // interval 0
        expect(
          validateTemplateForm(
            const TemplateForm(
              name: 'A',
              transactionType: TransactionType.expense,
              amount: '10',
              accountId: 'a',
              scheduleType: ScheduleType.daily,
              scheduleInterval: 0,
              scheduleNextTime: '1700000000000',
            ),
          ),
          contains('scheduleInterval'),
        );
        // empty next time
        expect(
          validateTemplateForm(
            const TemplateForm(
              name: 'A',
              transactionType: TransactionType.expense,
              amount: '10',
              accountId: 'a',
              scheduleType: ScheduleType.daily,
              scheduleInterval: 1,
              scheduleNextTime: '',
            ),
          ),
          contains('scheduleNext'),
        );
      },
    );

    test('normal templates still require a valid schedule type (backend)', () {
      // Backend requires ScheduleType; we accept any value but still validate
      // that the schedule type is not null (already required by TemplateForm).
      final form = TemplateForm(
        name: 'A',
        transactionType: TransactionType.expense,
        amount: '10',
        accountId: 'a',
        scheduleType: ScheduleType.monthly,
        scheduleInterval: 1,
        scheduleNextTime: '1700000000000',
      );
      expect(validateTemplateForm(form), isNull);
    });
  });

  group('toCreateBody / toUpdateBody', () {
    test('normal template forces templateType=normal and zero schedule', () {
      const form = TemplateForm(
        name: 'Coffee',
        transactionType: TransactionType.expense,
        amount: '5',
        accountId: 'a1',
        categoryId: 'c1',
        comment: 'morning',
        scheduleType: ScheduleType.monthly,
        scheduleInterval: 1,
        scheduleNextTime: '1700000000000',
      );
      final body = form.toCreateBody(isScheduled: false);
      expect(body.templateType, 'normal');
      // Form edits major units; the wire is minor units (cents).
      expect(body.amount, '500');
      expect(body.scheduleInterval, 0);
      expect(body.scheduleType, ScheduleType.daily);
      expect(body.scheduleNextTime, '0');
    });

    test('scheduled template keeps user schedule', () {
      const form = TemplateForm(
        name: 'Rent',
        transactionType: TransactionType.expense,
        amount: '1200',
        accountId: 'a1',
        categoryId: 'c1',
        scheduleType: ScheduleType.monthly,
        scheduleInterval: 1,
        scheduleNextTime: '1700000000000',
      );
      final body = form.toCreateBody(isScheduled: true);
      expect(body.templateType, 'scheduled');
      expect(body.amount, '120000');
      expect(body.scheduleInterval, 1);
      expect(body.scheduleType, ScheduleType.monthly);
      expect(body.scheduleNextTime, '1700000000000');
    });

    test('transfer pulls relatedAccountId/relatedAccountAmount', () {
      const form = TemplateForm(
        name: 'Move',
        transactionType: TransactionType.transfer,
        amount: '100',
        accountId: 'a1',
        relatedAccountId: 'a2',
        relatedAccountAmount: '95',
        scheduleType: ScheduleType.daily,
        scheduleInterval: 0,
        scheduleNextTime: '0',
      );
      final body = form.toCreateBody(isScheduled: false);
      expect(body.relatedAccountId, 'a2');
      expect(body.amount, '10000');
      expect(body.relatedAccountAmount, '9500');
    });
  });

  group('controller load / refresh', () {
    test('load fetches templates and lookup data', () async {
      final tpls = [_tpl(id: '1', name: 'A')];
      when(
        () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => tpls);
      when(
        () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_acct('a1')]);
      when(
        () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_cat('c1')]);
      when(
        () => repo.fetchTagGroups(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_group('g1')]);
      when(
        () => repo.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_tag('t1', groupId: 'g1')]);
      when(
        () => repo.fetchImportRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_rule()]);

      final c = make();
      await c.load();

      expect(c.state.templates, hasLength(1));
      expect(c.state.accounts, hasLength(1));
      expect(c.state.categories, hasLength(1));
      expect(c.state.tagGroups, hasLength(1));
      expect(c.state.tags, hasLength(1));
      expect(c.state.importRules, hasLength(1));
      expect(c.state.error, isNull);
    });

    test('load sets error on failure without clearing loaded data', () async {
      when(
        () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('boom'));
      when(
        () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <AccountOut>[]);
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

      final c = make();
      await c.load();
      expect(c.state.error, isNotNull);
      expect(c.state.templates, isEmpty);
    });
  });

  group('create / update / delete / duplicate', () {
    setUp(() {
      when(
        () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => <TemplateOut>[]);
      when(
        () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <AccountOut>[]);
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
    });

    test(
      'create passes TemplateCreate body and refreshes on success',
      () async {
        when(
          () => repo.createTemplate(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _tpl(id: 'new', name: 'Created'));
        when(
          () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [_tpl(id: 'new', name: 'Created')]);

        final c = make();
        await c.load();
        final ok = await c.create(
          const TemplateForm(
            name: 'Created',
            transactionType: TransactionType.expense,
            amount: '10',
            accountId: 'a',
            scheduleType: ScheduleType.monthly,
            scheduleInterval: 1,
            scheduleNextTime: '1700000000000',
          ),
        );
        expect(ok, isTrue);
        expect(c.state.templates.first.id, 'new');
        expect(c.state.mutationError, isNull);
      },
    );

    test('failed create surfaces mutationError and does not refresh', () async {
      when(
        () =>
            repo.createTemplate(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('boom'));

      final c = make();
      await c.load();
      final ok = await c.create(
        const TemplateForm(
          name: 'X',
          transactionType: TransactionType.expense,
          amount: '10',
          accountId: 'a',
          scheduleType: ScheduleType.monthly,
          scheduleInterval: 1,
          scheduleNextTime: '1700000000000',
        ),
      );
      expect(ok, isFalse);
      expect(c.state.mutationError, isNotNull);
      expect(c.state.templates, isEmpty);
    });

    test('update passes TemplateUpdate and refreshes on success', () async {
      when(
        () => repo.updateTemplate(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (inv) async =>
            _tpl(id: inv.positionalArguments[0] as String, name: 'Renamed'),
      );
      when(
        () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_tpl(id: '1', name: 'Renamed')]);

      final c = make();
      await c.load();
      final ok = await c.update(
        '1',
        const TemplateForm(
          name: 'Renamed',
          transactionType: TransactionType.expense,
          amount: '10',
          accountId: 'a',
          scheduleType: ScheduleType.monthly,
          scheduleInterval: 1,
          scheduleNextTime: '1700000000000',
        ),
      );
      expect(ok, isTrue);
      expect(c.state.templates.first.name, 'Renamed');
    });

    test('delete removes from list and refreshes', () async {
      when(
        () =>
            repo.deleteTemplate(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      when(
        () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <TemplateOut>[]);

      final c = make();
      // Seed state directly via load bypass: instead set state and then delete
      // by overriding the templates before invoking delete.
      c.state = c.state.copyWith(
        templates: [_tpl(id: '1', name: 'A')],
        error: null,
      );
      await c.delete('1');
      expect(c.state.templates, isEmpty);
    });

    test(
      'duplicate creates new template with copy suffix and refreshes',
      () async {
        var calls = 0;
        when(
          () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async {
          calls++;
          if (calls == 1) return [_tpl(id: '1', name: 'A')];
          return [_tpl(id: '1', name: 'A'), _tpl(id: '2', name: 'A (copy)')];
        });
        when(
          () =>
              repo.fetchTemplate(any(), cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => _tpl(id: '1', name: 'A'));
        when(
          () => repo.createTemplate(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((inv) async {
          final body = inv.positionalArguments[0] as TemplateCreate;
          expect(body.name, 'A (copy)');
          return _tpl(id: '2', name: body.name);
        });

        final c = make();
        await c.load();
        final created = await c.duplicate('1');
        expect(created, isNotNull);
        expect(created!.id, '2');
        expect(c.state.templates.map((t) => t.id), ['1', '2']);
      },
    );
  });

  group('setTags', () {
    setUp(() {
      when(
        () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => <TemplateOut>[]);
      when(
        () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <AccountOut>[]);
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
    });

    test('setTags posts AssignTagsRequest with provided ids', () async {
      when(
        () => repo.setTemplateTags(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        final req = inv.positionalArguments[1] as AssignTagsRequest;
        expect(req.tagIds, ['t1', 't2']);
        return;
      });
      when(
        () => repo.fetchTemplate(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _tpl(id: '1', name: 'A', tagIds: ['t1', 't2']));

      final c = make();
      await c.load();
      final ok = await c.setTags('1', const ['t1', 't2']);
      expect(ok, isTrue);
    });

    test('failed setTags surfaces mutationError', () async {
      when(
        () => repo.setTemplateTags(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(Exception('boom'));

      final c = make();
      await c.load();
      final ok = await c.setTags('1', const ['t1']);
      expect(ok, isFalse);
      expect(c.state.mutationError, isNotNull);
    });
  });

  group('import / export', () {
    setUp(() {
      when(
        () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => <TemplateOut>[]);
      when(
        () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <AccountOut>[]);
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
    });

    test(
      'importFromJson parses and posts templates via createTemplate',
      () async {
        var created = 0;
        when(
          () => repo.createTemplate(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((inv) async {
          created++;
          final body = inv.positionalArguments[0] as TemplateCreate;
          return _tpl(id: 'c$created', name: body.name);
        });

        final c = make();
        await c.load();
        final json = '''
        [
          {"name":"X","transactionType":"expense","amount":"5","scheduleType":"daily","scheduleInterval":1,"scheduleNextTime":"1700000000000"},
          {"name":"Y","transactionType":"income","amount":"100","scheduleType":"monthly","scheduleInterval":1,"scheduleNextTime":"1700000000000"}
        ]
      ''';
        final result = await c.importFromJson(json);
        expect(result.imported, 2);
        expect(result.failed, 0);
        expect(created, 2);
      },
    );

    test('importFromJson reports parse failure on bad JSON', () async {
      final c = make();
      await c.load();
      final result = await c.importFromJson('not json');
      expect(result.failed, greaterThanOrEqualTo(1));
      expect(result.error, isNotNull);
      // The import dialog reports the failure; no second generic snackbar.
      expect(c.state.importResult?.error, isNotNull);
    });

    test('exportToJson serializes current templates', () async {
      final c = make();
      c.state = c.state.copyWith(
        templates: [_tpl(id: '1', name: 'A')],
      );
      final out = c.exportToJson();
      expect(out, contains('"name":"A"'));
    });

    test(
      'importFromJson maps every-n-days wire value to ScheduleType.everyNdays',
      () async {
        ScheduleType? capturedSchedule;
        when(
          () => repo.createTemplate(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((inv) async {
          final body = inv.positionalArguments[0] as TemplateCreate;
          capturedSchedule = body.scheduleType;
          return _tpl(id: 'c1', name: body.name);
        });

        final c = make();
        await c.load();
        final json =
            '[{"name":"X","transactionType":"expense","amount":"5",'
            '"scheduleType":"every-n-days","scheduleInterval":3,'
            '"scheduleNextTime":"1700000000000"}]';
        final result = await c.importFromJson(json);
        expect(result.imported, 1);
        expect(result.failed, 0);
        expect(capturedSchedule, ScheduleType.everyNdays);
      },
    );
  });

  group('rules', () {
    setUp(() {
      when(
        () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => <TemplateOut>[]);
      when(
        () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <AccountOut>[]);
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
      ).thenAnswer((_) async => <ImportRuleOut>[_rule()]);
    });

    test('addRule posts ImportRuleCreate and refreshes', () async {
      when(
        () => repo.createImportRule(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => const ImportRuleCreated(id: 'r99'));
      when(
        () => repo.fetchImportRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_rule(), _rule(id: 'r99', pattern: '*x*')]);

      final c = make();
      await c.load();
      await c.addRule(pattern: '*x*', categoryId: 'c1', priority: 7);
      expect(c.state.importRules, hasLength(2));
    });

    test('deleteRule removes and refreshes', () async {
      when(
        () => repo.deleteImportRule(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      when(
        () => repo.fetchImportRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <ImportRuleOut>[]);

      final c = make();
      await c.load();
      await c.deleteRule('r1');
      expect(c.state.importRules, isEmpty);
    });
  });

  group('tag presets', () {
    setUp(() {
      when(
        () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => <TemplateOut>[]);
      when(
        () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <AccountOut>[]);
      when(
        () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <CategoryOut>[]);
      when(
        () => repo.fetchTagGroups(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => <TagGroupOut>[_group('g-food')]);
      when(
        () => repo.fetchTags(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <TagOut>[]);
      when(
        () => repo.fetchImportRules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const <ImportRuleOut>[]);
    });

    test('createPreset skips tag names that already exist', () async {
      // Seed one tag already in the group: 'Coffee'.
      when(
        () => repo.fetchTags(
          tagGroupId: any(named: 'tagGroupId'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => [_tag('existing', name: 'Coffee')]);
      when(
        () => repo.createTag(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => _tag('new', name: 'Tea'));

      final c = make();
      await c.load();
      final created = await c.createPreset(
        groupId: 'g-food',
        names: const ['Coffee', 'Tea'],
      );
      // Only 'Tea' should be created.
      expect(created, 1);
    });
  });

  group('audit regressions', () {
    test('amount helpers convert between major and minor units', () {
      expect(templateAmountToMinor('12.5'), '1250');
      expect(templateAmountToMinor('12,50'), '1250');
      expect(templateAmountToMinor('1.234,56'), '123456');
      expect(templateAmountToMinor('0.1'), '10');
      expect(templateAmountToMinor(''), '0');
      expect(templateAmountFromMinor('1250'), '12.50');
      expect(templateAmountFromMinor('1200'), '12');
      expect(templateAmountFromMinor('0'), '');
      expect(templateAmountMajor('-1999'), closeTo(-19.99, 1e-9));
    });

    test('scheduled templates require an account (backend cannot post)', () {
      const form = TemplateForm(
        name: 'Rent',
        transactionType: TransactionType.expense,
        amount: '10',
        scheduleType: ScheduleType.monthly,
        scheduleInterval: 1,
        scheduleNextTime: '1700000000000',
      );
      expect(validateTemplateForm(form), contains('scheduleAccount'));
      expect(validateTemplateForm(form, isScheduled: false), isNull);
    });

    test('end date before start date is rejected', () {
      const form = TemplateForm(
        name: 'Rent',
        transactionType: TransactionType.expense,
        amount: '10',
        accountId: 'a',
        scheduleType: ScheduleType.monthly,
        scheduleInterval: 1,
        scheduleNextTime: '1700000000000',
        scheduleStartDate: 2000,
        scheduleEndDate: 1000,
      );
      expect(validateTemplateForm(form), contains('scheduleEndBeforeStart'));
    });

    test('setActive sends a partial update with only isActive', () async {
      TemplateUpdate? sent;
      when(
        () => repo.updateTemplate(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((inv) async {
        sent = inv.positionalArguments[1] as TemplateUpdate;
        return _tpl(id: '1', name: 'A').copyWith(isActive: false);
      });
      final c = make();
      c.state = c.state.copyWith(
        templates: [
          _tpl(id: '1', name: 'A', tagIds: const ['t1']),
        ],
      );
      final ok = await c.setActive('1', false);
      expect(ok, isTrue);
      expect(sent!.toJson()['isActive'], false);
      expect(sent!.amount, isNull);
      expect(sent!.scheduleInterval, isNull);
      expect(c.state.templates.single.isActive, isFalse);
      // Tags survive (update responses do not include tagIds).
      expect(c.state.templates.single.tagIds, ['t1']);
    });

    test(
      'delete reports success even when the follow-up refresh fails',
      () async {
        when(
          () => repo.deleteTemplate(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        when(
          () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
        ).thenThrow(Exception('offline'));
        final c = make();
        c.state = c.state.copyWith(
          templates: [_tpl(id: '1', name: 'A')],
        );
        expect(await c.delete('1'), isTrue);
        expect(c.state.templates, isEmpty);
        expect(c.state.mutationError, isNull);
      },
    );

    test(
      'import rejects scheduled rows with interval 0 (scheduler hang)',
      () async {
        when(
          () => repo.fetchTemplates(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => const <TemplateOut>[]);
        when(
          () => repo.createTemplate(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => _tpl(id: 'n', name: 'n'));
        final c = make();
        final result = await c.importFromJson('''
        [
          {"name":"Bad","templateType":"scheduled","scheduleType":"daily","scheduleInterval":0,"scheduleNextTime":"1700000000000"},
          {"name":"Plain","templateType":"normal","amount":1250}
        ]
      ''');
        expect(result.imported, 1);
        expect(result.failed, 1);
        final body =
            verify(
                  () => repo.createTemplate(
                    captureAny(),
                    cancelToken: any(named: 'cancelToken'),
                  ),
                ).captured.single
                as TemplateCreate;
        expect(body.name, 'Plain');
        expect(body.amount, '1250');
        expect(body.scheduleInterval, 0);
      },
    );
  });
}
