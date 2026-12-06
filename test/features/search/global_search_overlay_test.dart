import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/search/data/recent_searches_store.dart';
import 'package:hoomi_app/features/search/data/search_repository.dart';
import 'package:hoomi_app/features/search/ui/global_search_overlay.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Every optional module usable — most tests don't care about gating.
const _allUsableModules = {
  'food',
  'supplies',
  'recipes',
  'shopping',
  'wardrobe',
  'expenses',
  'subscriptionTracker',
  'maintenance',
  'printing',
  'utilities',
};

/// Stands in for `GET /api/v1/search` (SN7).
class _FakeSearchRepository extends SearchRepository {
  _FakeSearchRepository() : super(Dio());

  List<SearchHit> hits = const [];
  Object? error;
  final queries = <String>[];

  /// The `kinds` of each call, in order (empty = all).
  final kindsCalls = <Set<String>>[];
  String? maintenanceItem;

  /// Answers this query only after [slowFor].
  String? slowQuery;
  Duration slowFor = const Duration(seconds: 1);

  @override
  Future<List<SearchHit>> search(
    String q, {
    int limit = 100,
    Set<String> kinds = const {},
    CancelToken? cancelToken,
  }) async {
    queries.add(q);
    kindsCalls.add(kinds);
    if (q == slowQuery) await Future<void>.delayed(slowFor);
    if (error != null) throw error!;
    // Like the server: only the requested kinds are searched.
    return kinds.isEmpty
        ? hits
        : [
            for (final h in hits)
              if (kinds.contains(h.kind)) h,
          ];
  }

  int maintenanceLookups = 0;

  @override
  Future<String?> maintenanceItemId(String entryId) async {
    maintenanceLookups++;
    return maintenanceItem;
  }
}

SearchHit _hit(
  String kind,
  String id,
  String title, [
  String subtitle = '',
  String? parentId,
]) => SearchHit(
  kind: kind,
  id: id,
  title: title,
  subtitle: subtitle,
  parentId: parentId,
);

void main() {
  late _FakeSearchRepository repo;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    repo = _FakeSearchRepository();
  });

  List<Override> overrides(Set<String> usableModules, {Set<String>? shell}) => [
    searchRepositoryProvider.overrideWithValue(repo),
    usableModulesProvider.overrideWithValue(usableModules),
    shellModulesProvider.overrideWithValue(shell ?? usableModules),
    recentSearchesStoreProvider.overrideWithValue(RecentSearchesStore()),
  ];

  Future<void> pumpOverlay(
    WidgetTester tester, {
    Set<String> usableModules = _allUsableModules,
    Set<String>? shell,
    Locale? locale,
    Brightness brightness = Brightness.light,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides(usableModules, shell: shell),
        child: MaterialApp(
          theme: AppTheme.buildTheme(
            state: AppearanceState(),
            brightness: brightness,
          ),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const GlobalSearchOverlay(),
        ),
      ),
    );
    await tester.pump();
  }

  /// A result group card/section by its section id (`item`, `food`, `apps`,
  /// `screens` …). The chips row repeats the group names, so tests look
  /// inside the group instead of at bare text.
  Finder grp(String id) => find.byKey(ValueKey('search-group-$id'));

  Finder inGroup(String id, String text) =>
      find.descendant(of: grp(id), matching: find.text(text));

  Finder chip(String label) => find.descendant(
    of: find.byKey(const ValueKey('search-chips')),
    matching: find.text(label),
  );

  /// Hosts a launcher under a real GoRouter so [GlobalSearchOverlay.show]
  /// and result taps run the production navigation path.
  Future<GoRouter> pumpRouted(WidgetTester tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => GlobalSearchOverlay.show(context),
                child: const Text('open'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/items/:id',
          builder: (_, state) =>
              Text('item page ${state.pathParameters['id']}'),
        ),
        GoRoute(
          path: '/shopping/:id',
          builder: (_, state) =>
              Text('list page ${state.pathParameters['id']}'),
        ),
        GoRoute(
          path: '/utilities',
          builder: (_, _) => const Text('utilities home'),
        ),
        GoRoute(
          path: '/maintenance',
          builder: (_, _) => const Text('maintenance home'),
        ),
        GoRoute(
          path: '/utilities/meters/:id',
          builder: (_, state) =>
              Text('meter page ${state.pathParameters['id']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides(_allUsableModules),
        child: MaterialApp.router(
          theme: AppTheme.buildTheme(
            state: AppearanceState(),
            brightness: Brightness.light,
          ),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return router;
  }

  testWidgets('SRCH-01: overlay renders with autofocused TextField', (
    tester,
  ) async {
    await pumpOverlay(tester);

    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.autofocus, isTrue);
  });

  testWidgets('SRCH-02: 1 char never searches; 2+ chars after the debounce', (
    tester,
  ) async {
    await pumpOverlay(tester);

    await tester.enterText(find.byType(TextField), 'a');
    await tester.pump(const Duration(milliseconds: 400));
    expect(repo.queries, isEmpty);

    await tester.enterText(find.byType(TextField), 'ab');
    await tester.pump(const Duration(milliseconds: 100));
    expect(repo.queries, isEmpty, reason: 'before the 300ms debounce');

    await tester.pump(const Duration(milliseconds: 250));
    expect(repo.queries, ['ab']);
  });

  testWidgets('SRCH-03: one server search fills a section per kind (SN7)', (
    tester,
  ) async {
    repo.hits = [
      _hit('item', 'i-1', 'Desk lamp', 'Office'),
      _hit('location', 'l-1', 'Lamp shelf'),
      _hit('tag', 't-1', 'Lamps'),
      _hit('pantry.food', 'f-1', 'Lamb chops'),
    ];
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'lam');
    await tester.pump(const Duration(milliseconds: 400));

    expect(repo.queries, ['lam']);
    for (final (id, header, title) in [
      ('item', 'Items', 'Desk lamp'),
      ('location', 'Rooms', 'Lamp shelf'),
      ('tag', 'Tags', 'Lamps'),
      ('food', 'Food', 'Lamb chops'),
    ]) {
      expect(inGroup(id, header), findsOneWidget, reason: header);
      expect(inGroup(id, title), findsOneWidget, reason: title);
    }
    expect(find.text('Office'), findsOneWidget);
  });

  testWidgets('SRCH-06: hits of an unusable module are not shown', (
    tester,
  ) async {
    repo.hits = [
      _hit('item', 'i-1', 'Core item'),
      _hit('pantry.food', 'f-1', 'Hidden food'),
      _hit('pantry.shopping_list', 's-1', 'Visible list', 'active'),
    ];
    await pumpOverlay(tester, usableModules: const {'shopping'});
    await tester.enterText(find.byType(TextField), 'ab');
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Core item'), findsOneWidget);
    expect(find.text('Visible list'), findsOneWidget);
    expect(find.text('active'), findsNothing, reason: 'raw status enum');
    expect(find.text('Hidden food'), findsNothing);
  });

  testWidgets('SRCH-07: module kinds render under their own sections', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    repo.hits = [
      _hit('maintenance', 'm-1', 'Cabinet filter check', 'Fridge'),
      _hit('wardrobe.item', 'w-1', 'Denim Jacket'),
      _hit('expenses.transaction', 'tx-1', 'Grocery run'),
      _hit('subscriptions.subscription', 'sub-1', 'Streaming Plus'),
      _hit('printing.spool', 'sp-1', 'Fabric PLA'),
      _hit('pantry.store', 'st-1', 'Corner shop', 'Main St 1'),
      _hit('utilities.meter', 'mt-1', 'Water meter', 'water'),
      _hit('some.future_kind', 'x-1', 'Unknown kind'),
    ];
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'ab');
    await tester.pump(const Duration(milliseconds: 400));

    for (final text in [
      'Cabinet filter check',
      'Fridge',
      'Denim Jacket',
      'Grocery run',
      'Streaming Plus',
      'Fabric PLA',
      'Corner shop',
      'Main St 1',
      'Water meter',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(find.text('Unknown kind'), findsNothing);
  });

  testWidgets('SRCH-08: a matching screen name shows under Screens', (
    tester,
  ) async {
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'maint');
    await tester.pump(const Duration(milliseconds: 400));

    expect(inGroup('screens', 'Screens'), findsOneWidget);
    expect(inGroup('screens', 'Maintenance'), findsOneWidget);
  });

  testWidgets('SRCH-09: a slow older query never overwrites newer results', (
    tester,
  ) async {
    repo.slowQuery = 'ab';
    await pumpOverlay(tester);

    await tester.enterText(find.byType(TextField), 'ab');
    await tester.pump(const Duration(milliseconds: 400)); // 'ab' in flight
    repo.hits = [_hit('item', 'i-new', 'Fresh abc')];
    await tester.enterText(find.byType(TextField), 'abc');
    await tester.pump(const Duration(milliseconds: 400)); // 'abc' resolves
    expect(find.text('Fresh abc'), findsOneWidget);

    repo.hits = [_hit('item', 'i-old', 'Stale abacus')];
    await tester.pump(const Duration(seconds: 2)); // stale 'ab' resolves
    expect(find.text('Fresh abc'), findsOneWidget);
    expect(find.text('Stale abacus'), findsNothing);
  });

  testWidgets('SRCH-10: non-food results carry no "Food" header', (
    tester,
  ) async {
    repo.hits = [_hit('wardrobe.item', 'w-1', 'Denim Jacket')];
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'denim');
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Denim Jacket'), findsOneWidget);
    expect(grp('food'), findsNothing, reason: 'no Food group');
    expect(inGroup('wardrobe', 'Food'), findsNothing);
  });

  testWidgets('SRCH-11: 320w at 2x text scale lays out without overflow', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await RecentSearchesStore().add('a very long previous search query');
    repo.hits = [
      _hit(
        'wardrobe.item',
        'w-1',
        'Denim jacket with an unusually long descriptive name',
      ),
    ];

    await pumpOverlay(tester);
    await tester.pump();
    expect(tester.takeException(), isNull); // recent searches view

    await tester.enterText(find.byType(TextField), 'denim');
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.takeException(), isNull); // results view
    expect(find.textContaining('Denim jacket'), findsOneWidget);
  });

  testWidgets('SRCH-12: the debounce window shows progress, not "No results"', (
    tester,
  ) async {
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'zz');
    await tester.pump(const Duration(milliseconds: 100)); // debounce pending

    expect(repo.queries, isEmpty);
    expect(find.textContaining('Nothing found'), findsNothing);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Nothing found for “zz”'), findsOneWidget);
  });

  testWidgets('SRCH-13: an offline search shows offline + Retry', (
    tester,
  ) async {
    repo.error = const NetworkException(message: 'no route to host');

    await pumpOverlay(tester, usableModules: const {});
    await tester.enterText(find.byType(TextField), 'lamp');
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.textContaining("You're offline"), findsOneWidget);
    expect(find.textContaining('Nothing found'), findsNothing);

    // Back online: Retry re-runs the search.
    repo
      ..error = null
      ..hits = [_hit('item', 'i-1', 'Desk lamp')];
    await tester.tap(find.text('Retry'));
    await tester.pump(const Duration(milliseconds: 50));

    expect(repo.queries, ['lamp', 'lamp']);
    expect(find.textContaining("You're offline"), findsNothing);
    expect(inGroup('item', 'Items'), findsOneWidget); // section header
    expect(find.text('Desk lamp'), findsOneWidget);
  });

  testWidgets('SRCH-14: only committed queries are saved to recents', (
    tester,
  ) async {
    await pumpOverlay(tester);
    // Pausing mid-typing runs debounced searches for each prefix…
    await tester.enterText(find.byType(TextField), 'mi');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.enterText(find.byType(TextField), 'milk');
    await tester.pump(const Duration(milliseconds: 400));
    expect(await RecentSearchesStore().load(), isEmpty);

    // …but only pressing search remembers the query.
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump(const Duration(milliseconds: 50));
    expect(await RecentSearchesStore().load(), ['milk']);
  });

  testWidgets('SRCH-15: each section shows at most five hits', (tester) async {
    repo.hits = [for (var i = 0; i < 8; i++) _hit('tag', 't-$i', 'Tag $i')];
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'tag');
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.textContaining(RegExp(r'^Tag \d$')), findsNWidgets(5));
  });

  testWidgets('SRCH-16: a source chip re-queries that source and shows all '
      'its hits', (tester) async {
    repo.hits = [
      for (var i = 0; i < 8; i++) _hit('pantry.food', 'f-$i', 'Milk $i'),
      _hit('item', 'i-1', 'Milk frother'),
    ];
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'milk');
    await tester.pump(const Duration(milliseconds: 400));
    expect(repo.kindsCalls, [isEmpty], reason: 'All searches every kind');
    expect(find.textContaining(RegExp(r'^Milk \d$')), findsNWidgets(5));

    await tester.tap(chip('Food'));
    await tester.pump();
    await tester.pump();
    expect(repo.kindsCalls.last, {'pantry.food'});
    expect(find.textContaining(RegExp(r'^Milk \d$')), findsNWidgets(8));
    expect(grp('item'), findsNothing);

    // Apps / Screens chips are matched on the device: no new call.
    final calls = repo.queries.length;
    await tester.tap(chip('Apps'));
    await tester.pump();
    expect(repo.queries.length, calls);
  });

  testWidgets('SRCH-16b: a shopping-list entry shows under its section and '
      'opens its list', (tester) async {
    repo.hits = [
      _hit('pantry.shopping_item', 'si-1', 'Oat milk', 'Weekly', 'l-9'),
    ];
    final router = await pumpRouted(tester);
    await tester.enterText(find.byType(TextField), 'oat');
    await tester.pump(const Duration(milliseconds: 400));

    expect(inGroup('shopping_item', 'Oat milk'), findsOneWidget);
    expect(find.text('On shopping lists'), findsWidgets);

    await tester.tap(find.text('Oat milk'));
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.path, '/shopping/l-9');
  });

  testWidgets('SRCH-17: tapping an item closes search and opens its page', (
    tester,
  ) async {
    repo.hits = [_hit('item', 'i-7', 'Desk lamp')];
    final router = await pumpRouted(tester);
    await tester.enterText(find.byType(TextField), 'lamp');
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(find.text('Desk lamp'));
    await tester.pumpAndSettle();

    expect(find.byType(GlobalSearchOverlay), findsNothing);
    expect(find.text('item page i-7'), findsOneWidget);
    expect(router.routeInformationProvider.value.uri.path, '/items/i-7');
    expect(await RecentSearchesStore().load(), ['lamp']);
  });

  testWidgets('SRCH-17b: a maintenance hit opens the item it belongs to', (
    tester,
  ) async {
    repo
      ..hits = [_hit('maintenance', 'm-1', 'Filter check', 'Fridge')]
      ..maintenanceItem = 'i-9';
    final router = await pumpRouted(tester);
    await tester.enterText(find.byType(TextField), 'filter');
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(find.text('Filter check'));
    await tester.pumpAndSettle();

    expect(find.byType(GlobalSearchOverlay), findsNothing);
    expect(router.routeInformationProvider.value.uri.path, '/items/i-9');
    expect(repo.maintenanceLookups, 1);
  });

  testWidgets('SRCH-17c: a maintenance hit with parentId opens its item '
      'without a lookup', (tester) async {
    repo.hits = [_hit('maintenance', 'm-1', 'Filter check', 'Fridge', 'i-4')];
    final router = await pumpRouted(tester);
    await tester.enterText(find.byType(TextField), 'filter');
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(find.text('Filter check'));
    await tester.pumpAndSettle();

    expect(router.routeInformationProvider.value.uri.path, '/items/i-4');
    expect(repo.maintenanceLookups, 0);
  });

  testWidgets('SRCH-17d: a contract hit opens its meter, or utilities home '
      'without parentId', (tester) async {
    repo.hits = [
      _hit('utilities.contract', 'c-1', 'Grid power', '', 'mt-2'),
      _hit('utilities.contract', 'c-2', 'Old water'),
    ];
    final router = await pumpRouted(tester);
    await tester.enterText(find.byType(TextField), 'contract');
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(find.text('Grid power'));
    await tester.pumpAndSettle();
    expect(
      router.routeInformationProvider.value.uri.path,
      '/utilities/meters/mt-2',
    );

    router.go('/');
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'contract');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('Old water'));
    await tester.pumpAndSettle();
    expect(router.routeInformationProvider.value.uri.path, '/utilities');
  });

  // ---- Wave 06 (glass redesign) -------------------------------------------

  testWidgets('typing 2 chars shows grouped results', (tester) async {
    repo.hits = [
      _hit('item', 'i-1', 'Lamp', 'Office'),
      _hit('location', 'l-1', 'Laundry'),
    ];
    await pumpOverlay(tester);
    expect(find.text('Find anything in your home'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'la');
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Find anything in your home'), findsNothing);
    for (final id in ['item', 'location']) {
      expect(grp(id), findsOneWidget, reason: id);
      expect(
        find.descendant(
          of: grp(id),
          matching: find.byIcon(Icons.chevron_right),
        ),
        findsOneWidget,
        reason: '$id row chevron',
      );
    }
    expect(inGroup('item', 'Items'), findsOneWidget);
    expect(inGroup('location', 'Rooms'), findsOneWidget);
    expect(find.text('Office'), findsOneWidget);
  });

  testWidgets('Apps group matches module description', (tester) async {
    await pumpOverlay(tester, shell: const {'food', 'maintenance'});
    await tester.enterText(find.byType(TextField), 'expires');
    await tester.pump(const Duration(milliseconds: 400));

    expect(grp('apps'), findsOneWidget);
    expect(inGroup('apps', 'Apps'), findsOneWidget);
    expect(inGroup('apps', 'Pantry'), findsOneWidget);
    expect(inGroup('apps', 'Open app'), findsOneWidget);
    expect(inGroup('apps', 'Maintenance'), findsNothing);
  });

  testWidgets('Apps group omits modules outside the shell set', (tester) async {
    await pumpOverlay(tester, shell: const {'maintenance'});
    await tester.enterText(find.byType(TextField), 'expires');
    await tester.pump(const Duration(milliseconds: 400));

    expect(grp('apps'), findsNothing);
  });

  testWidgets('tapping an app closes search and opens its root route', (
    tester,
  ) async {
    final router = await pumpRouted(tester);
    await tester.enterText(find.byType(TextField), 'meter readings');
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(inGroup('apps', 'Utilities'));
    await tester.pumpAndSettle();

    expect(find.byType(GlobalSearchOverlay), findsNothing);
    expect(router.routeInformationProvider.value.uri.path, '/utilities');
  });

  testWidgets('chip filters to one group', (tester) async {
    repo.hits = [
      _hit('item', 'i-1', 'Tape measure'),
      _hit('tag', 't-1', 'Tape'),
    ];
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'tape');
    await tester.pump(const Duration(milliseconds: 400));
    expect(grp('item'), findsOneWidget);
    expect(grp('tag'), findsOneWidget);

    await tester.tap(chip('Tags'));
    await tester.pump();
    expect(grp('tag'), findsOneWidget);
    expect(grp('item'), findsNothing);

    await tester.tap(chip('All'));
    await tester.pump();
    expect(grp('item'), findsOneWidget);
    expect(grp('tag'), findsOneWidget);

    // A chip whose group has no hits shows the empty result.
    await tester.tap(chip('Rooms'));
    await tester.pump();
    expect(find.text('Nothing found for “tape”'), findsOneWidget);
  });

  testWidgets('chips row: spec chips plus one per extra source', (
    tester,
  ) async {
    await pumpOverlay(tester);
    for (final label in [
      'All',
      'Apps',
      'Items',
      'Food',
      'Rooms',
      'Money',
      // Sources the repository returns beyond the design's six.
      'Tags',
      'Maintenance',
      'Supplies',
      'Recipes',
      'Shopping',
      'Wardrobe',
      'Subscriptions',
      '3D printing',
      'Utilities',
      'Screens',
    ]) {
      expect(chip(label), findsOneWidget, reason: label);
    }
  });

  testWidgets('chips of unusable modules are hidden', (tester) async {
    await pumpOverlay(tester, usableModules: const {});
    expect(chip('Items'), findsOneWidget);
    expect(chip('Rooms'), findsOneWidget);
    expect(chip('Tags'), findsOneWidget);
    expect(chip('Food'), findsNothing);
    expect(chip('Money'), findsNothing);
    expect(chip('Utilities'), findsNothing);
  });

  testWidgets('recent chip fills query', (tester) async {
    await RecentSearchesStore().add('drill');
    repo.hits = [_hit('item', 'i-1', 'Power drill')];
    await pumpOverlay(tester);
    await tester.pump();
    expect(find.text('Recent'), findsOneWidget);

    await tester.tap(find.text('drill'));
    await tester.pump(const Duration(milliseconds: 50));

    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      'drill',
    );
    expect(repo.queries, ['drill']);
    expect(find.text('Power drill'), findsOneWidget);
  });

  testWidgets('Clear recent empties the recent chips', (tester) async {
    await RecentSearchesStore().add('drill');
    await pumpOverlay(tester);
    await tester.pump();
    expect(find.text('drill'), findsOneWidget);

    await tester.tap(find.text('Clear recent'));
    await tester.pump();
    await tester.pump();
    expect(find.text('drill'), findsNothing);
    expect(await RecentSearchesStore().load(), isEmpty);
  });

  testWidgets('no results message', (tester) async {
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'zzqq');
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Nothing found for “zzqq”'), findsOneWidget);
    expect(
      find.text('Check the spelling or try another word.'),
      findsOneWidget,
    );
    expect(find.text('Find anything in your home'), findsNothing);
  });

  testWidgets('one typed character shows the minimum-length hint', (
    tester,
  ) async {
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'a');
    await tester.pump();

    expect(find.text('Type at least 2 characters to search'), findsOneWidget);
    expect(find.textContaining('Nothing found'), findsNothing);
  });

  testWidgets('field hint and clear button reset to the idle state', (
    tester,
  ) async {
    repo.hits = [_hit('item', 'i-1', 'Desk lamp')];
    await pumpOverlay(tester);
    expect(find.text('Search items, food, rooms…'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'lamp');
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Desk lamp'), findsOneWidget);

    await tester.tap(find.byTooltip('Clear'));
    await tester.pump();
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller!.text,
      isEmpty,
    );
    expect(find.text('Desk lamp'), findsNothing);
    expect(find.text('Find anything in your home'), findsOneWidget);
  });

  testWidgets('Cancel closes the overlay on a phone', (tester) async {
    await pumpRouted(tester);
    expect(find.text('Esc'), findsNothing);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(GlobalSearchOverlay), findsNothing);
  });

  testWidgets('a Screens row opens its screen', (tester) async {
    final router = await pumpRouted(tester);
    await tester.enterText(find.byType(TextField), 'maint');
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(inGroup('screens', 'Maintenance'));
    await tester.pumpAndSettle();

    expect(find.byType(GlobalSearchOverlay), findsNothing);
    expect(router.routeInformationProvider.value.uri.path, '/maintenance');
  });

  testWidgets('desktop shows the Ctrl+K tip in the idle state', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    try {
      await pumpOverlay(tester);
      expect(
        find.text('Tip: press Ctrl+K anywhere to open search'),
        findsOneWidget,
      );
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('desktop renders centred panel at 1440', (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpOverlay(tester);

    final panel = find.byKey(const ValueKey('search-panel'));
    expect(panel, findsOneWidget);
    final rect = tester.getRect(panel);
    expect(rect.width, 680);
    expect(rect.height, 600);
    expect(rect.top, 70);
    expect(rect.center.dx, closeTo(720, 0.5));
    expect(find.text('Esc'), findsOneWidget);
    expect(find.text('Cancel'), findsNothing);
  });

  testWidgets('desktop: clicking outside the panel or Esc closes', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpRouted(tester);
    expect(find.byKey(const ValueKey('search-panel')), findsOneWidget);

    // Inside the panel's empty area: stays open.
    await tester.tapAt(const Offset(720, 500));
    await tester.pumpAndSettle();
    expect(find.byType(GlobalSearchOverlay), findsOneWidget);

    await tester.tapAt(const Offset(100, 400));
    await tester.pumpAndSettle();
    expect(find.byType(GlobalSearchOverlay), findsNothing);

    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Esc'));
    await tester.pumpAndSettle();
    expect(find.byType(GlobalSearchOverlay), findsNothing);
  });

  testWidgets('phone renders a full-screen sheet, no panel', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpOverlay(tester);

    expect(find.byKey(const ValueKey('search-panel')), findsNothing);
    expect(
      tester.getSize(find.byKey(const ValueKey('search-sheet'))),
      const Size(390, 844),
    );
    expect(find.text('Cancel'), findsOneWidget);
  });

  testWidgets('German Food chip matches the scanner wording', (tester) async {
    await pumpOverlay(tester, locale: const Locale('de'));
    // Same term as the scanner's Food mode (`scanModeFood`).
    expect(find.text('Lebensmittel'), findsWidgets);
    expect(find.text('Essen'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tablet sheet caps its content at 720 px, centred', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(860, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpOverlay(tester);

    expect(find.byKey(const ValueKey('search-panel')), findsNothing);
    expect(
      tester.getSize(find.byKey(const ValueKey('search-sheet'))),
      const Size(860, 1000),
    );
    // The field row spans the capped column, not the whole sheet.
    final field = tester.getRect(find.byType(TextField));
    expect(field.left, greaterThanOrEqualTo((860 - 720) / 2));
    expect(field.right, lessThanOrEqualTo(860 - (860 - 720) / 2));
  });

  testWidgets('desktop panel shrinks on a short window', (tester) async {
    tester.view.physicalSize = const Size(1200, 500);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    repo.hits = [for (var i = 0; i < 5; i++) _hit('tag', 't-$i', 'Tag $i')];
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'tag');
    await tester.pump(const Duration(milliseconds: 400));

    expect(tester.takeException(), isNull);
    final rect = tester.getRect(find.byKey(const ValueKey('search-panel')));
    expect(rect.bottom, lessThanOrEqualTo(500));
  });

  testWidgets('result chevrons mirror in Arabic', (tester) async {
    repo.hits = [_hit('item', 'i-1', 'مصباح')];
    await pumpOverlay(tester, locale: const Locale('ar'));
    await tester.enterText(find.byType(TextField), 'مصباح');
    await tester.pump(const Duration(milliseconds: 400));

    final icon = tester.widget<Icon>(
      find.descendant(
        of: grp('item'),
        matching: find.byIcon(Icons.chevron_right),
      ),
    );
    expect(icon.icon!.matchTextDirection, isTrue);
    expect(Directionality.of(tester.element(grp('item'))), TextDirection.rtl);
    // The field's clear button sits at the end (left in RTL) of the pill.
    final field = tester.getRect(find.byType(TextField));
    final clear = tester.getRect(find.byTooltip('مسح'));
    expect(clear.right, lessThan(field.left));
  });

  testWidgets('320w at 2x text with the Apps group lays out cleanly', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    repo.hits = [_hit('item', 'i-1', 'Meter reading binder with long name')];

    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'meter');
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.takeException(), isNull);
    expect(grp('apps'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'zzqq');
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.takeException(), isNull);
  });

  test('SearchHit.fromJson reads parentId; empty or missing is null', () {
    SearchHit parse(Object? parentId) => SearchHit.fromJson({
      'kind': 'maintenance',
      'id': 'm-1',
      'title': 't',
      'parentId': ?parentId,
    });
    expect(parse('i-1').parentId, 'i-1');
    expect(parse('').parentId, isNull);
    expect(parse(null).parentId, isNull);
  });

  testWidgets('SRCH-18: Escape closes the overlay', (tester) async {
    await pumpRouted(tester);
    expect(find.byType(GlobalSearchOverlay), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(GlobalSearchOverlay), findsNothing);
  });

  testWidgets('SRCH-19: 280w RTL at 2x text renders results without crushed '
      'text', (tester) async {
    tester.view.physicalSize = const Size(280, 640);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await RecentSearchesStore().add('مصباح المكتب الكبير في غرفة المعيشة');
    repo.hits = [
      _hit('item', 'i-1', 'مصباح مكتب قابل للتعديل بذراع طويلة'),
      _hit('tag', 't-1', 'مصباح'),
    ];

    await pumpOverlay(
      tester,
      locale: const Locale('ar'),
      brightness: Brightness.dark,
    );
    expect(tester.takeException(), isNull); // recent searches view
    expect(
      Directionality.of(tester.element(find.byType(TextField))),
      TextDirection.rtl,
    );

    await tester.enterText(find.byType(TextField), 'مصباح');
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.takeException(), isNull);

    // Every title keeps a usable width (no one-glyph-per-line columns).
    final title = find.textContaining('قابل للتعديل', findRichText: true);
    expect(title, findsOneWidget);
    expect(tester.getSize(title).width, greaterThan(100));
    expect(inGroup('item', 'العناصر'), findsOneWidget); // "Items" header
  });

  group('SearchRepository', () {
    test('sends q and limit, drops hits without an id', () async {
      final dio = Dio();
      RequestOptions? seen;
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            seen = options;
            handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: [
                  {'kind': 'item', 'id': 'i-1', 'title': 'Lamp'},
                  {'kind': 'tag', 'id': '', 'title': 'Broken'},
                ],
              ),
            );
          },
        ),
      );
      final hits = await SearchRepository(dio).search('lam', limit: 7);

      expect(seen!.path, '/api/v1/search');
      expect(seen!.queryParameters, {'q': 'lam', 'limit': 7});
      expect(hits.map((h) => h.title), ['Lamp']);
      expect(hits.single.subtitle, '');

      await SearchRepository(
        dio,
      ).search('lam', kinds: {'pantry.food', 'pantry.supplies'});
      expect(seen!.queryParameters, {
        'q': 'lam',
        'limit': 100,
        'kinds': 'pantry.food,pantry.supplies',
      });
    });
  });
}
