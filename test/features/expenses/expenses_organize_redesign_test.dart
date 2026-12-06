// Wave 09 S4 — keep-list + redesign tests for the "organize" expenses
// screens: categories (list / form / reorder), tags, tag groups, envelopes,
// templates and the settings hub. The keep-list groups were written against
// the pre-redesign screens (one expectation per user action) and must keep
// passing after the glass restyle.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/expenses_v23_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_category_form_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_category_list_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_category_reorder_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_envelopes_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_settings_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_tag_groups_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_tags_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_template_form_screen.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_templates_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

// ─── Fake repository ─────────────────────────────────────────────────────────

class _Repo extends ExpensesRepository {
  _Repo() : super(Dio());

  List<CategoryOut> categories = const [];
  List<TagOut> tags = const [];
  List<TagGroupOut> tagGroups = const [];
  List<EnvelopeOutV2> envelopes = const [];
  List<TemplateOut> templates = const [];
  List<AccountOut> accounts = const [
    AccountOut(id: 'acc-1', name: 'Checking', currency: 'EUR'),
  ];

  final deletedCategories = <String>[];
  final createdCategories = <CategoryCreate>[];
  int reorderCalls = 0;
  int resetCalls = 0;
  final createdTags = <TagCreate>[];
  final deletedTags = <String>[];
  final createdGroups = <TagGroupCreate>[];
  final deletedGroups = <String>[];
  final envelopeFilters = <String?>[];
  final archivedEnvelopes = <String>[];
  final deletedTemplates = <String>[];

  @override
  Future<List<CategoryOut>> fetchCategories({CancelToken? cancelToken}) async =>
      categories;

  @override
  Future<CategoryOut> createCategory(
    CategoryCreate request, {
    CancelToken? cancelToken,
  }) async {
    createdCategories.add(request);
    return CategoryOut(id: 'new', name: request.name);
  }

  @override
  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) async =>
      deletedCategories.add(id);

  @override
  Future<void> reorderCategories(
    ReorderRequest request, {
    CancelToken? cancelToken,
  }) async => reorderCalls++;

  @override
  Future<List<CategoryOut>> resetCategoryDefaults({
    CancelToken? cancelToken,
  }) async {
    resetCalls++;
    return categories;
  }

  @override
  Future<List<TagOut>> fetchTags({
    String? tagGroupId,
    CancelToken? cancelToken,
  }) async => tagGroupId == null
      ? tags
      : tags.where((t) => t.tagGroupId == tagGroupId).toList();

  @override
  Future<TagOut> createTag(
    TagCreate request, {
    CancelToken? cancelToken,
  }) async {
    createdTags.add(request);
    return TagOut(id: 'tag-new', name: request.name);
  }

  @override
  Future<void> deleteTag(String id, {CancelToken? cancelToken}) async =>
      deletedTags.add(id);

  @override
  Future<List<TagGroupOut>> fetchTagGroups({CancelToken? cancelToken}) async =>
      tagGroups;

  @override
  Future<TagGroupOut> createTagGroup(
    TagGroupCreate request, {
    CancelToken? cancelToken,
  }) async {
    createdGroups.add(request);
    return TagGroupOut(id: 'grp-new', name: request.name);
  }

  @override
  Future<void> deleteTagGroup(String id, {CancelToken? cancelToken}) async =>
      deletedGroups.add(id);

  @override
  Future<List<AccountOut>> fetchAccounts({CancelToken? cancelToken}) async =>
      accounts;

  @override
  Future<List<EnvelopeOutV2>> fetchEnvelopes({
    String? status,
    CancelToken? cancelToken,
  }) async {
    envelopeFilters.add(status);
    return envelopes;
  }

  @override
  Future<EnvelopeOutV2> fetchEnvelope(
    String id, {
    CancelToken? cancelToken,
  }) async => envelopes.firstWhere((e) => e.id == id);

  @override
  Future<EnvelopeForecastOutV2> fetchEnvelopeForecast(
    String id, {
    CancelToken? cancelToken,
  }) async => EnvelopeForecastOutV2(envelopeId: id);

  @override
  Future<List<FundingEventOutV2>> fetchFundingEvents(
    String id, {
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<EnvelopeOutV2> archiveEnvelope(
    String id, {
    CancelToken? cancelToken,
  }) async {
    archivedEnvelopes.add(id);
    return EnvelopeOutV2(id: id, status: 'archived');
  }

  @override
  Future<List<TemplateOut>> fetchTemplates({
    String? templateType,
    CancelToken? cancelToken,
  }) async => templates;

  @override
  Future<void> deleteTemplate(String id, {CancelToken? cancelToken}) async =>
      deletedTemplates.add(id);

  @override
  Future<List<ImportRuleOut>> fetchImportRules({
    CancelToken? cancelToken,
  }) async => const [];
}

// ─── Harness ─────────────────────────────────────────────────────────────────

const _routeStubs = <String>[
  '/expenses/categories/create',
  '/expenses/categories/:id/edit',
  '/expenses/budgets/categories/reorder',
  '/expenses/tags/groups/:groupId',
];

/// [home] at `/`; with [pushed] it is opened from a launcher page so that
/// its own pops have somewhere to go back to.
Widget _app(
  Widget home,
  _Repo repo, {
  Locale locale = const Locale('en'),
  double textScale = 1,
  bool pushed = false,
}) {
  final router = GoRouter(
    initialLocation: pushed ? '/screen' : '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (c, s) =>
            pushed ? const Scaffold(body: Text('launcher')) : home,
        routes: [if (pushed) GoRoute(path: 'screen', builder: (c, s) => home)],
      ),
      for (final path in _routeStubs)
        GoRoute(
          path: path,
          builder: (c, s) => Scaffold(body: Text('route:${s.uri.path}')),
        ),
      GoRoute(
        path: '/form',
        builder: (c, s) => const ExpensesCategoryFormScreen(),
      ),
    ],
  );
  return ProviderScope(
    overrides: [expensesRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp.router(
      theme: ThemeData(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
      routerConfig: router,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
    ),
  );
}

void _size(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// An action by its accessible name: the tooltip of an icon-only control,
/// otherwise its visible label.
Finder _action(String label) {
  final tip = find.byTooltip(label);
  return tip.evaluate().isNotEmpty ? tip.first : find.text(label).first;
}

TemplateOut _tpl(
  String id,
  String name, {
  String templateType = 'normal',
  TransactionType type = TransactionType.expense,
  String amount = '1250',
}) => TemplateOut(
  id: id,
  groupId: 'g1',
  templateType: templateType,
  name: name,
  transactionType: type,
  amount: amount,
  accountId: 'acc-1',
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

const _food = CategoryOut(
  id: 'c1',
  name: 'Food',
  categoryType: 'expense',
  icon: 'restaurant_outlined',
);
const _zoo = CategoryOut(id: 'c2', name: 'Zoo', categoryType: 'expense');
const _salary = CategoryOut(id: 'c3', name: 'Salary', categoryType: 'income');
const _snacks = CategoryOut(
  id: 'c4',
  name: 'Snacks',
  parentId: 'c1',
  categoryType: 'expense',
);

void main() {
  // ─── Categories list ──────────────────────────────────────────────────────
  group('categories list keep-list', () {
    late _Repo repo;
    setUp(() {
      repo = _Repo()..categories = const [_food, _snacks, _zoo, _salary];
    });

    testWidgets('search filters the categories', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesCategoryListScreen(), repo));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'Zo');
      await tester.pumpAndSettle();
      expect(find.text('Zoo'), findsOneWidget);
      expect(find.text('Salary'), findsNothing);
    });

    testWidgets('type chips filter by income / expense', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesCategoryListScreen(), repo));
      await tester.pumpAndSettle();
      expect(find.text('All (4)'), findsOneWidget);
      await tester.tap(find.text('Expense only (3)'));
      await tester.pumpAndSettle();
      expect(find.text('Salary'), findsNothing);
      expect(find.text('Zoo'), findsOneWidget);
    });

    testWidgets('reorder action opens the reorder screen', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesCategoryListScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(_action('Reorder Categories'));
      await tester.pumpAndSettle();
      expect(
        find.text('route:/expenses/budgets/categories/reorder'),
        findsOneWidget,
      );
    });

    testWidgets('add category opens the create form', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesCategoryListScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(_action('Add Category'));
      await tester.pumpAndSettle();
      expect(find.text('route:/expenses/categories/create'), findsOneWidget);
    });

    testWidgets('desktop keeps an Add Category button', (tester) async {
      _size(tester, const Size(1200, 1600));
      await tester.pumpWidget(_app(const ExpensesCategoryListScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add Category'));
      await tester.pumpAndSettle();
      expect(find.text('route:/expenses/categories/create'), findsOneWidget);
    });

    testWidgets('tapping a category opens its edit form', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesCategoryListScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Zoo'));
      await tester.pumpAndSettle();
      expect(find.text('route:/expenses/categories/c2/edit'), findsOneWidget);
    });

    testWidgets('subcategories are listed with their parent', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesCategoryListScreen(), repo));
      await tester.pumpAndSettle();
      expect(find.text('Snacks'), findsOneWidget);
      expect(find.text('1 subcategory'), findsOneWidget);
    });

    testWidgets('swipe asks to delete, then deletes', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesCategoryListScreen(), repo));
      await tester.pumpAndSettle();
      await tester.drag(find.text('Zoo'), const Offset(-600, 0));
      await tester.pumpAndSettle();
      expect(find.text('Delete category?'), findsWidgets);
      await tester.tap(find.text('Delete Category').last);
      await tester.pumpAndSettle();
      expect(repo.deletedCategories, ['c2']);
    });

    testWidgets('empty state offers Add Category', (tester) async {
      _size(tester, const Size(800, 1600));
      repo.categories = const [];
      await tester.pumpWidget(_app(const ExpensesCategoryListScreen(), repo));
      await tester.pumpAndSettle();
      expect(find.text('No categories yet'), findsOneWidget);
      await tester.tap(find.text('Add Category').last);
      await tester.pumpAndSettle();
      expect(find.text('route:/expenses/categories/create'), findsOneWidget);
    });
  });

  // ─── Category form ────────────────────────────────────────────────────────
  group('category form keep-list', () {
    Future<_Repo> openForm(WidgetTester tester) async {
      _size(tester, const Size(800, 2400));
      final repo = _Repo()..categories = const [_food];
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => context.push('/form'),
                child: const Text('open'),
              ),
            ),
          ),
          repo,
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      return repo;
    }

    testWidgets('shows name, applies-to, parent, colour and icon', (
      tester,
    ) async {
      await openForm(tester);
      expect(find.text('Add Category'), findsWidgets);
      expect(find.text('Applies to'), findsWidgets);
      expect(find.text('Expense only'), findsWidgets);
      expect(find.text('Income only'), findsWidgets);
      expect(find.text('Transfer'), findsWidgets);
      expect(find.text('Parent category'), findsWidgets);
      expect(find.text('Color'), findsWidgets);
      expect(find.text('Icon'), findsWidgets);
      expect(find.text('Save Category'), findsOneWidget);
      expect(find.text('Cancel'), findsOneWidget);
    });

    testWidgets('save without a name shows the required error', (tester) async {
      final repo = await openForm(tester);
      await tester.tap(find.text('Save Category'));
      await tester.pumpAndSettle();
      expect(find.text('Name is required'), findsOneWidget);
      expect(repo.createdCategories, isEmpty);
    });

    testWidgets('income type + name saves and pops', (tester) async {
      final repo = await openForm(tester);
      await tester.enterText(find.byType(TextFormField).first, 'Bonus');
      await tester.tap(find.text('Income only').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save Category'));
      await tester.pumpAndSettle();
      expect(repo.createdCategories.single.name, 'Bonus');
      expect(repo.createdCategories.single.categoryType, 'income');
      expect(find.text('open'), findsOneWidget);
    });

    testWidgets('cancel closes the form', (tester) async {
      await openForm(tester);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('open'), findsOneWidget);
    });
  });

  // ─── Reorder ──────────────────────────────────────────────────────────────
  group('category reorder keep-list', () {
    testWidgets('reset to defaults asks for confirmation first', (
      tester,
    ) async {
      _size(tester, const Size(800, 1600));
      final repo = _Repo()..categories = const [_food, _zoo];
      await tester.pumpWidget(
        _app(const ExpensesCategoryReorderScreen(), repo, pushed: true),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Reset to defaults'));
      await tester.pumpAndSettle();
      expect(find.textContaining('restores the default set'), findsOneWidget);
      expect(repo.resetCalls, 0);
      await tester.tap(find.text('Reset to defaults').last);
      await tester.pumpAndSettle();
      expect(repo.resetCalls, 1);
    });

    testWidgets('save changes saves the order', (tester) async {
      _size(tester, const Size(800, 1600));
      final repo = _Repo()..categories = const [_food, _zoo];
      await tester.pumpWidget(
        _app(const ExpensesCategoryReorderScreen(), repo, pushed: true),
      );
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.drag_handle), findsNWidgets(2));
      await tester.tap(find.byTooltip('Save Changes'));
      await tester.pumpAndSettle();
      expect(repo.reorderCalls, 1);
    });
  });

  // ─── Tags ─────────────────────────────────────────────────────────────────
  group('tags keep-list', () {
    late _Repo repo;
    setUp(() {
      repo = _Repo()
        ..tags = const [
          TagOut(id: 't1', name: 'Coffee', color: '#795548'),
          TagOut(id: 't2', name: 'Lunch', color: '#FF9800'),
        ];
    });

    testWidgets('add tag opens the sheet and creates', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagsScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(_action('Add Tag'));
      await tester.pumpAndSettle();
      expect(find.text('Tag name'), findsOneWidget);
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Tag name'),
        'Rent',
      );
      await tester.tap(find.text('Add Tag').last);
      await tester.pumpAndSettle();
      expect(repo.createdTags.single.name, 'Rent');
    });

    testWidgets('tapping a tag opens the edit sheet', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagsScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Coffee'));
      await tester.pumpAndSettle();
      expect(find.text('Edit Tag'), findsWidgets);
    });

    testWidgets('delete asks for confirmation, then deletes', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagsScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Delete Tag').first);
      await tester.pumpAndSettle();
      expect(find.text('Delete tag?'), findsWidgets);
      await tester.tap(find.text('Delete Tag').last);
      await tester.pumpAndSettle();
      expect(repo.deletedTags, ['t1']);
    });

    testWidgets('grid view keeps the delete action', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagsScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Grid view'));
      await tester.pumpAndSettle();
      expect(find.text('Coffee'), findsOneWidget);
      expect(find.byTooltip('Delete Tag'), findsNWidgets(2));
      await tester.tap(find.byTooltip('List view'));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.drag_handle), findsNWidgets(2));
    });

    testWidgets('search filters the tags', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagsScreen(), repo));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'Lu');
      await tester.pumpAndSettle();
      expect(find.text('Lunch'), findsOneWidget);
      expect(find.text('Coffee'), findsNothing);
    });

    testWidgets('header shows the tag count', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagsScreen(), repo));
      await tester.pumpAndSettle();
      expect(find.text('2 tags'), findsOneWidget);
    });
  });

  // ─── Tag groups ───────────────────────────────────────────────────────────
  group('tag groups keep-list', () {
    late _Repo repo;
    setUp(() {
      repo = _Repo()
        ..tagGroups = const [TagGroupOut(id: 'g1', name: 'Food')]
        ..tags = const [TagOut(id: 't1', name: 'Coffee', tagGroupId: 'g1')];
    });

    testWidgets('row keeps tags, rename and delete actions', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagGroupsScreen(), repo));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Tags'), findsOneWidget);
      expect(find.byTooltip('Rename group'), findsOneWidget);
      expect(find.byTooltip('Delete Group'), findsOneWidget);
    });

    testWidgets('tags action opens the group tags screen', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagGroupsScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Tags'));
      await tester.pumpAndSettle();
      expect(find.text('route:/expenses/tags/groups/g1'), findsOneWidget);
    });

    testWidgets('rename opens the group sheet', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagGroupsScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Rename group'));
      await tester.pumpAndSettle();
      expect(find.text('Group name'), findsOneWidget);
    });

    testWidgets('delete asks for confirmation, then deletes', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagGroupsScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Delete Group'));
      await tester.pumpAndSettle();
      expect(find.text('Delete tag group?'), findsWidgets);
      await tester.tap(find.text('Delete Group').last);
      await tester.pumpAndSettle();
      expect(repo.deletedGroups, ['g1']);
    });

    testWidgets('expanding a group lists its tags', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagGroupsScreen(), repo));
      await tester.pumpAndSettle();
      expect(find.text('Coffee'), findsNothing);
      await tester.tap(find.text('Food'));
      await tester.pumpAndSettle();
      expect(find.text('Coffee'), findsOneWidget);
    });

    testWidgets('add group opens the sheet and creates', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTagGroupsScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(_action('Add Group'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Group name'),
        'Travel',
      );
      await tester.tap(find.text('Add Group').last);
      await tester.pumpAndSettle();
      expect(repo.createdGroups.single.name, 'Travel');
    });
  });

  // ─── Envelopes ────────────────────────────────────────────────────────────
  group('envelopes keep-list', () {
    late _Repo repo;
    setUp(() {
      repo = _Repo()
        ..envelopes = const [
          EnvelopeOutV2(
            id: 'e1',
            name: 'Vacation',
            kind: 'goal',
            currency: 'EUR',
            currentBalance: '12550',
            targetAmount: '50000',
          ),
        ];
    });

    testWidgets('view archived switches the list filter', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(
        _app(const ExpensesEnvelopesScreen(showAppBar: true), repo),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('View archived'));
      await tester.pumpAndSettle();
      expect(repo.envelopeFilters.last, 'archived');
    });

    testWidgets('new envelope opens the form', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(
        _app(const ExpensesEnvelopesScreen(showAppBar: true), repo),
      );
      await tester.pumpAndSettle();
      await tester.tap(_action('New envelope'));
      await tester.pumpAndSettle();
      expect(find.text('Envelope type'), findsOneWidget);
      expect(find.text('Save'), findsOneWidget);
    });

    testWidgets('detail keeps edit and archive (with confirmation)', (
      tester,
    ) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(
        _app(const ExpensesEnvelopesScreen(showAppBar: true), repo),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Vacation'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Edit envelope'), findsOneWidget);
      expect(find.text('Current balance'), findsOneWidget);
      await tester.tap(find.byTooltip('Archive envelope'));
      await tester.pumpAndSettle();
      expect(find.textContaining('one-way soft archive'), findsOneWidget);
      await tester.tap(find.text('Archive').last);
      await tester.pumpAndSettle();
      expect(repo.archivedEnvelopes, ['e1']);
    });
  });

  // ─── Templates ────────────────────────────────────────────────────────────
  group('templates keep-list', () {
    late _Repo repo;
    setUp(() {
      repo = _Repo()
        ..templates = [
          _tpl('t1', 'Rent'),
          _tpl('t2', 'Gym', templateType: 'scheduled'),
        ];
    });

    testWidgets('top actions: import, export, create', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTemplatesScreen(), repo));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Import'), findsOneWidget);
      expect(find.byTooltip('Export'), findsOneWidget);
      await tester.tap(find.byTooltip('Create template'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('templateForm.name')), findsOneWidget);
    });

    testWidgets('card menu keeps edit / duplicate / delete', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTemplatesScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('templateCard.menu.t1')));
      await tester.pumpAndSettle();
      expect(find.text('Edit template'), findsOneWidget);
      expect(find.text('Duplicate template'), findsOneWidget);
      await tester.tap(find.text('Delete template'));
      await tester.pumpAndSettle();
      expect(find.text('Delete template?'), findsWidgets);
      await tester.tap(find.text('Delete template').last);
      await tester.pumpAndSettle();
      expect(repo.deletedTemplates, ['t1']);
    });

    testWidgets('scheduled tab lists scheduled templates with pause', (
      tester,
    ) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTemplatesScreen(), repo));
      await tester.pumpAndSettle();
      expect(find.text('Gym'), findsNothing);
      await tester.tap(find.textContaining('Scheduled · '));
      await tester.pumpAndSettle();
      expect(find.text('Gym'), findsOneWidget);
      await tester.tap(find.byKey(const Key('templateCard.menu.t2')));
      await tester.pumpAndSettle();
      expect(find.text('Pause'), findsOneWidget);
    });

    testWidgets('sort sheet lists the sort options', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTemplatesScreen(), repo));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sort'));
      await tester.pumpAndSettle();
      expect(find.text('Amount'), findsOneWidget);
      expect(find.text('Next run'), findsOneWidget);
      expect(find.widgetWithText(HButton, 'Close'), findsOneWidget);
      expect(find.text('Keep template'), findsNothing);
    });

    testWidgets('search narrows the list', (tester) async {
      _size(tester, const Size(800, 1600));
      await tester.pumpWidget(_app(const ExpensesTemplatesScreen(), repo));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'zzz');
      await tester.pumpAndSettle();
      expect(find.text('Rent'), findsNothing);
      expect(find.text('Clear filters'), findsWidgets);
    });
  });

  // ─── Settings hub ─────────────────────────────────────────────────────────
  group('settings hub keep-list', () {
    testWidgets('lists the six sections and switches between them', (
      tester,
    ) async {
      _size(tester, const Size(1000, 1600));
      final repo = _Repo();
      await tester.pumpWidget(_app(const ExpensesSettingsScreen(), repo));
      await tester.pumpAndSettle();
      for (final label in const [
        'Tags',
        'Templates',
        'Exchange Rates',
        'Explorers',
        'Import',
        'Format preferences',
      ]) {
        expect(find.text(label), findsWidgets, reason: label);
      }
      expect(find.byType(ExpensesTagsScreen), findsOneWidget);
      await tester.tap(find.text('Templates').first);
      await tester.pumpAndSettle();
      expect(find.byType(ExpensesTemplatesScreen), findsOneWidget);
    });

    testWidgets('initial tab index opens that section', (tester) async {
      _size(tester, const Size(1000, 1600));
      final repo = _Repo();
      await tester.pumpWidget(
        _app(const ExpensesSettingsScreen(initialTabIndex: 1), repo),
      );
      await tester.pumpAndSettle();
      expect(find.byType(ExpensesTemplatesScreen), findsOneWidget);
    });
  });

  // ─── Redesign ─────────────────────────────────────────────────────────────
  group('organize redesign', () {
    testWidgets('template amounts: + for income (ok tone), − for expense', (
      tester,
    ) async {
      _size(tester, const Size(800, 1600));
      final repo = _Repo()
        ..templates = [
          _tpl('t1', 'Salary', type: TransactionType.income),
          _tpl('t2', 'Rent'),
        ];
      await tester.pumpWidget(_app(const ExpensesTemplatesScreen(), repo));
      await tester.pumpAndSettle();
      final income = find.textContaining('+€12.50');
      expect(income, findsOneWidget);
      expect(find.textContaining('\u2212€12.50'), findsOneWidget);
      expect(find.textContaining('-€12.50'), findsNothing);
      final g = tester.element(income).glass;
      expect(tester.widget<Text>(income).style?.color, g.ok.fg);
    });

    testWidgets('category type shows as a glass pill in a glass list', (
      tester,
    ) async {
      _size(tester, const Size(800, 1600));
      final repo = _Repo()..categories = const [_food, _salary];
      await tester.pumpWidget(_app(const ExpensesCategoryListScreen(), repo));
      await tester.pumpAndSettle();
      expect(
        find.ancestor(
          of: find.text('Income only'),
          matching: find.byType(HPill),
        ),
        findsOneWidget,
      );
      expect(find.byType(GlassList), findsNWidgets(2));
      expect(find.text('2 categories'), findsOneWidget);
      expect(find.byType(HFab), findsOneWidget);
    });

    testWidgets('envelope card shows a target bar and the HFab', (
      tester,
    ) async {
      _size(tester, const Size(800, 1600));
      final repo = _Repo()
        ..envelopes = const [
          EnvelopeOutV2(
            id: 'e1',
            name: 'Vacation',
            currentBalance: '12550',
            targetAmount: '50000',
          ),
        ];
      await tester.pumpWidget(
        _app(const ExpensesEnvelopesScreen(showAppBar: true), repo),
      );
      await tester.pumpAndSettle();
      expect(find.byType(HBar), findsOneWidget);
      expect(find.byType(HToggle), findsOneWidget);
      expect(find.text('1 envelope'), findsOneWidget);
    });

    for (final (width, scale) in const [
      (800.0, 1.0),
      (1200.0, 1.0),
      (800.0, 2.0),
      (1200.0, 2.0),
    ]) {
      testWidgets(
        'a full scheduled card fits the grid at $width px, ${scale}x',
        (tester) async {
          _size(tester, Size(width, 1600));
          final repo = _Repo()
            ..categories = const [_food]
            ..tags = const [
              TagOut(id: 'a', name: 'Groceries'),
              TagOut(id: 'b', name: 'Household'),
              TagOut(id: 'c', name: 'Monthly'),
            ]
            ..templates = [
              for (final id in const ['s1', 's2', 's3', 's4'])
                _tpl(
                  id,
                  'Weekly groceries for the whole family',
                  templateType: 'scheduled',
                ).copyWith(
                  isActive: id != 's2',
                  autoExecute: true,
                  comment: 'Supermarket run with the long receipt',
                  categoryId: 'c1',
                  tagIds: const ['a', 'b', 'c'],
                ),
            ];
          await tester.pumpWidget(
            _app(const ExpensesTemplatesScreen(), repo, textScale: scale),
          );
          await tester.pumpAndSettle();
          await tester.tap(find.textContaining('Scheduled · '));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
          expect(find.widgetWithText(HPill, 'Paused'), findsOneWidget);
          expect(find.widgetWithText(HPill, 'Auto'), findsNWidgets(4));
        },
      );
    }

    for (final locale in const [Locale('de'), Locale('ar')]) {
      testWidgets(
        'no overflow at 320 px and 2x text (${locale.languageCode})',
        (tester) async {
          _size(tester, const Size(320, 640));
          final repo = _Repo()
            ..categories = const [_food, _snacks, _zoo, _salary]
            ..tags = const [
              TagOut(id: 't1', name: 'Coffee and long tag name'),
              TagOut(id: 't2', name: 'Lunch', tagGroupId: 'g1'),
            ]
            ..tagGroups = const [TagGroupOut(id: 'g1', name: 'Food')]
            ..envelopes = const [
              EnvelopeOutV2(
                id: 'e1',
                name: 'Vacation fund for the summer',
                currentBalance: '1255000',
                targetAmount: '5000000',
              ),
            ]
            ..templates = [_tpl('t1', 'Monthly rent payment')];
          for (final screen in <Widget>[
            const ExpensesCategoryListScreen(),
            const ExpensesCategoryFormScreen(),
            const ExpensesCategoryReorderScreen(),
            const ExpensesTagsScreen(),
            const ExpensesTagGroupsScreen(),
            const ExpensesEnvelopesScreen(showAppBar: true),
            const ExpensesEnvelopeFormScreen(),
            const ExpensesEnvelopeDetailScreen(envelopeId: 'e1'),
            const ExpensesTemplateFormScreen(),
            const ExpensesTemplatesScreen(),
            const ExpensesSettingsScreen(),
          ]) {
            await tester.pumpWidget(
              _app(screen, repo, locale: locale, textScale: 2),
            );
            await tester.pumpAndSettle();
            expect(tester.takeException(), isNull, reason: '$screen');
            await tester.pumpWidget(const SizedBox());
          }
        },
      );
    }
  });
}
