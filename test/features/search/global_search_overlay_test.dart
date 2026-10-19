import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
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
  String? maintenanceItem;

  /// Answers this query only after [slowFor].
  String? slowQuery;
  Duration slowFor = const Duration(seconds: 1);

  @override
  Future<List<SearchHit>> search(
    String q, {
    int limit = 40,
    CancelToken? cancelToken,
  }) async {
    queries.add(q);
    if (q == slowQuery) await Future<void>.delayed(slowFor);
    if (error != null) throw error!;
    return hits;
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

  List<Override> overrides(Set<String> usableModules) => [
    searchRepositoryProvider.overrideWithValue(repo),
    usableModulesProvider.overrideWithValue(usableModules),
    recentSearchesStoreProvider.overrideWithValue(RecentSearchesStore()),
  ];

  Future<void> pumpOverlay(
    WidgetTester tester, {
    Set<String> usableModules = _allUsableModules,
    Locale? locale,
    Brightness brightness = Brightness.light,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: overrides(usableModules),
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
          path: '/utilities',
          builder: (_, _) => const Text('utilities home'),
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
    for (final text in [
      'Inventory',
      'Desk lamp',
      'Office',
      'Locations',
      'Lamp shelf',
      'Tags',
      'Lamps',
      'Food',
      'Lamb chops',
    ]) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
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

    expect(find.text('Screens'), findsOneWidget);
    expect(find.text('Maintenance'), findsOneWidget);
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

  testWidgets('SRCH-10: non-pantry results carry no "Pantry" header', (
    tester,
  ) async {
    repo.hits = [_hit('wardrobe.item', 'w-1', 'Denim Jacket')];
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'denim');
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Denim Jacket'), findsOneWidget);
    expect(find.text('Pantry'), findsNothing);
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
    expect(find.text('No results'), findsNothing);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('No results'), findsOneWidget);
  });

  testWidgets('SRCH-13: an offline search shows offline + Retry', (
    tester,
  ) async {
    repo.error = const NetworkException(message: 'no route to host');

    await pumpOverlay(tester, usableModules: const {});
    await tester.enterText(find.byType(TextField), 'lamp');
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.textContaining("You're offline"), findsOneWidget);
    expect(find.text('No results'), findsNothing);

    // Back online: Retry re-runs the search.
    repo
      ..error = null
      ..hits = [_hit('item', 'i-1', 'Desk lamp')];
    await tester.tap(find.text('Retry'));
    await tester.pump(const Duration(milliseconds: 50));

    expect(repo.queries, ['lamp', 'lamp']);
    expect(find.textContaining("You're offline"), findsNothing);
    expect(find.text('Inventory'), findsOneWidget); // section header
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
    expect(find.text('المخزون'), findsOneWidget); // "Inventory" header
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
    });
  });
}
