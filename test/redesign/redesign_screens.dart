// Wave 12 (12.2 / 12.3): the key redesign screens, each pumped with
// network-free fakes (copied from the per-feature redesign tests), plus one
// harness that pumps any of them at a size / locale / text scale / Look &
// feel text size. Used by rtl_layout_test.dart and a11y_test.dart.

import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/network/connectivity_service.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/theme/glass_options.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/home/today_attention_provider.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/dashboard/ui/dashboard_screen.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/expenses/ui/money_hub_screen.dart';
import 'package:hoomi_app/features/food/data/food_expiry_stats_provider.dart';
import 'package:hoomi_app/features/food/data/food_overview_data.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/data/food_stats_provider.dart';
import 'package:hoomi_app/features/food/data/food_warnings_refresh_provider.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/food/ui/food_dashboard_screen.dart';
import 'package:hoomi_app/features/items/data/item_detail_controller.dart';
import 'package:hoomi_app/features/items/data/item_tab_permissions.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/item_detail_screen.dart';
import 'package:hoomi_app/features/items/ui/items_list_screen.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_detail_sections.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/controllers/collection_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/scanner/data/scanner_controller.dart';
import 'package:hoomi_app/features/scanner/ui/scanner_screen.dart';
import 'package:hoomi_app/features/settings/ui/appearance_screen.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_controller.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:hoomi_app/features/shell/widgets/desk_sidebar.dart';
import 'package:hoomi_app/features/shell/widgets/glass_bottom_bar.dart';
import 'package:hoomi_app/features/shell/widgets/glass_drawer.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/supplies/data/supplies_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_items_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_looks_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_capabilities_provider.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_planning_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_planning_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/wardrobe_home_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/food/food_browse_test_utils.dart' show foodFixture;
import '../features/scanner/support/fake_scanner_controller.dart';
import '../helpers/shell_route_harness.dart'
    show HarnessAuthController, OfflineAdapter, harnessUser;

/// One screen to pump: [build] at `/root`, behind [overrides].
class RedesignScreen {
  const RedesignScreen(this.name, this.build, this.overrides);

  final String name;
  final Widget Function() build;
  final Future<List<Override>> Function() overrides;

  @override
  String toString() => name;
}

/// The Look & feel "Largest" text size (`HoomiTextSize.xl`, ×1.25).
const kLargest = HoomiTextSize.xl;

/// 12.2 sizes: phone and desktop.
const kPhone = Size(360, 780);
const kDesk = Size(1440, 900);

/// Pumps [screen] at [size] with [locale], the system [textScale] and the
/// Look & feel [look] (its text size scales every glass type size). The
/// app background ([GlassBackground]) is painted under the screen as in
/// `HoomiApp`. A few frames are pumped, not `pumpAndSettle` (loaders).
Future<void> pumpRedesign(
  WidgetTester tester,
  RedesignScreen screen, {
  Size size = kPhone,
  Locale locale = const Locale('en'),
  double textScale = 1,
  AppearanceState look = const AppearanceState(),
  bool disableAnimations = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final overrides = await screen.overrides();
  final router = GoRouter(
    initialLocation: '/root',
    routes: [
      GoRoute(path: '/root', builder: (_, _) => screen.build()),
      GoRoute(
        path: '/:rest(.*)',
        builder: (_, s) => Scaffold(body: Text('route ${s.uri}')),
      ),
    ],
  );
  addTearDown(router.dispose);
  final dio = Dio()..httpClientAdapter = OfflineAdapter();
  await tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [
        dioProvider.overrideWithValue(dio),
        currentBaseUrlProvider.overrideWithValue('https://hoomi.test'),
        wsEventStreamProvider.overrideWith(
          (ref) => const Stream<WsEvent>.empty(),
        ),
        onlineStatusProvider.overrideWith((ref) => Stream.value(true)),
        ...overrides,
      ],
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(state: look, brightness: Brightness.light),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(textScale),
            disableAnimations: disableAnimations,
          ),
          child: GlassBackground(child: child!),
        ),
      ),
    ),
  );
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

/// Calls [check], then scrolls the screen's main (tallest vertical)
/// scrollable through its whole extent most of a viewport at a time and
/// calls [check] after each step, so lazily built rows are laid out too.
Future<void> scrollThrough(
  WidgetTester tester,
  Future<void> Function() check,
) async {
  await check();
  final vertical = tester
      .stateList<ScrollableState>(find.byType(Scrollable))
      .where(
        (s) =>
            axisDirectionToAxis(s.position.axisDirection) == Axis.vertical &&
            s.position.hasContentDimensions,
      )
      .toList();
  if (vertical.isEmpty) return;
  final position = vertical
      .reduce(
        (a, b) => a.position.viewportDimension >= b.position.viewportDimension
            ? a
            : b,
      )
      .position;
  for (var i = 0; i < 40 && position.pixels < position.maxScrollExtent; i++) {
    position.jumpTo(
      math.min(
        position.pixels + position.viewportDimension * 0.8,
        position.maxScrollExtent,
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await check();
  }
}

/// Unmounts the app so tickers and toast timers are disposed in-test.
Future<void> unmountRedesign(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(seconds: 5));
}

// ─── Shared fakes ───────────────────────────────────────────────────────────

class _LayoutStore implements ShellLayoutStore {
  _LayoutStore(this.saved);

  ShellLayout? saved;

  @override
  Future<ShellLayout?> read() async => saved;

  @override
  Future<void> write(ShellLayout l) async => saved = l;

  @override
  Future<({List<String> order, Set<String> hidden})?>
  readLegacyDashboard() async => null;
}

Future<SharedPreferences> _prefs([Map<String, Object> values = const {}]) {
  SharedPreferences.setMockInitialValues(values);
  return SharedPreferences.getInstance();
}

/// Every module the default Home shows, plus the bar/drawer ones.
const _allModules = {
  'inventory',
  'locations',
  'tags',
  'scanner',
  'food',
  'supplies',
  'shopping',
  'recipes',
  'printing',
  'utilities',
  'subscriptionTracker',
  'expenses',
  'calendar',
  'maintenance',
  'wardrobe',
  'reports',
  'templates',
};

Override _group() => activeGroupNotifierProvider.overrideWith(
  (_) => ActiveGroupNotifier()
    ..state = const GroupInfo(id: 'g', name: 'Becker home', currency: 'EUR'),
);

// ─── Home ───────────────────────────────────────────────────────────────────

class _Dashboard extends DashboardController {
  _Dashboard()
    : super(
        repository: DashboardRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = DashboardState(
      stats: DashboardSection<GroupStatistics>.loaded(
        const GroupStatistics(
          totalUsers: 1,
          totalItems: 48,
          totalLocations: 6,
          totalTags: 10,
          totalItemPrice: 100,
          totalWithWarranty: 0,
        ),
      ),
      recentItems: DashboardSection<List<RecentDashboardItem>>.empty(
        data: const [],
      ),
      maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.empty(
        data: const [],
      ),
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _Collection extends CollectionController {
  _Collection()
    : super(repository: SettingsRepository(Dio()), cancelToken: CancelToken()) {
    state = const CollectionState(
      groupInfo: AsyncData(
        GroupInfo(id: 'g', name: 'Becker home', currency: 'EUR'),
      ),
      isSaving: false,
    );
  }

  @override
  Future<void> load() async {}
}

/// Default (icons preset) Home: Today + 13 module icons. A long user name
/// stresses the greeting.
Future<List<Override>> homeOverrides({List<HomeBlock>? home}) async {
  final prefs = await _prefs();
  final controller = ShellLayoutController(
    _LayoutStore(
      home == null
          ? defaultShellLayout()
          : defaultShellLayout().copyWith(home: home),
    ),
  );
  await controller.load();
  return [
    shellLayoutControllerProvider.overrideWith((ref) => controller),
    shellModulesProvider.overrideWithValue(_allModules),
    usableModulesProvider.overrideWithValue(_allModules),
    sharedPreferencesProvider.overrideWithValue(prefs),
    authControllerProvider.overrideWith(
      (ref) => HarnessAuthController(
        read: ref.read,
        user: harnessUser.copyWith(name: 'Anna-Maria Hohenzollern'),
      ),
    ),
    dashboardControllerProvider.overrideWith((ref) => _Dashboard()),
    collectionControllerProvider.overrideWith((ref) => _Collection()),
    todayAttentionProvider.overrideWith(
      (ref) async => [
        AttentionItem(
          id: 'a1',
          module: HoomiModule.food,
          title: 'Vollmilch läuft ab',
          subtitle: 'Kühlschrank',
          actionLabel: 'Got it',
          kind: AttentionKind.acknowledge,
          due: DateTime.now(),
          overdue: false,
        ),
      ],
    ),
    _group(),
  ];
}

final homeScreen = RedesignScreen(
  'Home',
  () => const DashboardScreen(),
  homeOverrides,
);

// ─── Items list ─────────────────────────────────────────────────────────────

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _ItemsController extends ItemsController {
  _ItemsController(ItemsState initial)
    : super(repository: _MockItemsRepository(), cancelToken: CancelToken()) {
    state = initial;
  }

  @override
  Future<void> load() async {}
  @override
  Future<void> refresh() async {}
  @override
  Future<void> retry() async {}
  @override
  Future<void> loadMore() async {}
}

class _Taxonomy extends TaxonomyController {
  _Taxonomy([TaxonomyState? initial])
    : super(
        locationsRepository: LocationsRepository(Dio()),
        tagsRepository: TagsRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    if (initial != null) state = initial;
  }

  @override
  Future<void> load() async {}
  @override
  Future<void> refresh() async {}
}

LocationTreeNode _room(
  String id,
  String name,
  int count, [
  List<LocationTreeNode> children = const [],
]) => LocationTreeNode(
  id: id,
  name: name,
  recursiveItemCount: count,
  children: children,
);

final _rooms = [
  _room('r-garage', 'Garage', 3),
  _room('r-kitchen', 'Küche und Speisekammer', 40, [
    _room('s-pantry', 'Vorratsregal', 5),
  ]),
  _room('r-living', 'Wohnzimmer', 20),
  _room('r-bath', 'Badezimmer', 8),
  _room('r-office', 'Arbeitszimmer', 12),
];

ItemSummary _summary(String id, String name) => ItemSummary(
  id: id,
  assetId: 'A-$id',
  name: name,
  quantity: 1,
  createdAt: DateTime.utc(2026, 5),
  updatedAt: DateTime.utc(2026, 5),
  location: const ItemLocationSummary(id: 's-pantry', name: 'Vorratsregal'),
);

const _allowAll = (view: true, create: true, edit: true, delete: true);

Future<List<Override>> itemsListOverrides() async {
  final items = [
    _summary('1', 'Werkstattlampe mit Schwanenhals und Klemmfuß'),
    _summary('2', 'Kaffeemaschine'),
    _summary('3', 'Akku-Bohrschrauber'),
  ];
  return [
    itemsControllerProvider.overrideWith(
      (ref) => _ItemsController(
        ItemsState(
          query: const ItemsQuery(),
          items: items,
          total: items.length,
          status: ItemsStatus.loaded,
          isRefreshing: false,
          isLoadingMore: false,
          selectedItemIds: const <String>{},
          bulkEditStatus: BulkEditStatus.idle,
          viewMode: ItemsViewMode.grid,
        ),
      ),
    ),
    taxonomyControllerProvider.overrideWith(
      (ref) => _Taxonomy(
        TaxonomyState(
          locationTree: _rooms,
          tags: const <InventoryTag>[],
          locationsStatus: TaxonomyLoadStatus.loaded,
          tagsStatus: TaxonomyLoadStatus.loaded,
          isRefreshing: false,
          mutationStatus: TaxonomyMutationStatus.idle,
          expandedLocationIds: const <String>{},
          parentOfId: const {'s-pantry': 'r-kitchen'},
        ),
      ),
    ),
    itemTabPermissionsProvider.overrideWith((ref, _) => _allowAll),
    authControllerProvider.overrideWith(
      (ref) => HarnessAuthController(read: ref.read),
    ),
  ];
}

final itemsListScreen = RedesignScreen(
  'Items list',
  () => const ItemsListScreen(),
  itemsListOverrides,
);

// ─── Item detail ────────────────────────────────────────────────────────────

class _DetailController extends ItemDetailController {
  _DetailController(ItemDetailState initial, ItemsRepository repository)
    : super(
        itemId: initial.itemId,
        repository: repository,
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  @override
  Future<void> load() async {}
  @override
  Future<void> refresh() async {}
  @override
  Future<void> retry() async {}
}

final _detail = ItemDetail(
  id: 'item-1',
  assetId: '000-123',
  name: 'Siebträger-Espressomaschine mit Milchaufschäumer',
  quantity: 2,
  createdAt: DateTime.utc(2026, 5, 1),
  updatedAt: DateTime.utc(2026, 5, 2),
  location: const ItemLocationSummary(id: 'loc-2', name: 'Arbeitsplatte'),
  tags: const [ItemTagSummary(id: 't1', name: 'Küchengeräte')],
);

const _path = [
  ItemPathEntry(
    type: ItemPathEntryType.location,
    id: 'loc-1',
    name: 'Küche und Speisekammer',
  ),
  ItemPathEntry(
    type: ItemPathEntryType.location,
    id: 'loc-2',
    name: 'Arbeitsplatte',
  ),
  ItemPathEntry(type: ItemPathEntryType.item, id: 'item-1', name: 'Espresso'),
];

Future<List<Override>> itemDetailOverrides() async {
  final repo = _MockItemsRepository();
  when(
    () =>
        repo.fetchLendingRecords(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => const []);
  when(
    () => repo.fetchItemMaintenance(
      any(),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async => const []);
  when(
    () => repo.fetchActivity(
      any(),
      page: any(named: 'page'),
      pageSize: any(named: 'pageSize'),
      eventType: any(named: 'eventType'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer(
    (_) async => const ActivityLogPage(items: [], total: 0, pageSize: 25),
  );
  when(
    () => repo.fetchConditionEntries(
      any(),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async => const []);
  return [
    itemsRepositoryProvider.overrideWithValue(repo),
    itemDetailControllerProvider('item-1').overrideWith(
      (ref) => _DetailController(
        ItemDetailState.initial('item-1').copyWith(
          status: ItemDetailStatus.loaded,
          detail: _detail,
          path: _path,
        ),
        repo,
      ),
    ),
    itemSubItemsProvider.overrideWith(
      (ref, itemId) async => const <ItemSummary>[],
    ),
    itemTabPermissionsProvider.overrideWith((ref, _) => _allowAll),
    taxonomyControllerProvider.overrideWith((ref) => _Taxonomy()),
    authControllerProvider.overrideWith(
      (ref) => HarnessAuthController(read: ref.read),
    ),
  ];
}

final itemDetailScreen = RedesignScreen(
  'Item detail',
  () => const ItemDetailScreen(itemId: 'item-1'),
  itemDetailOverrides,
);

// ─── Pantry ─────────────────────────────────────────────────────────────────

class _StubSupplies extends SuppliesController {
  _StubSupplies(List<SupplyItemOut> items)
    : super(repository: SuppliesRepository(Dio()), cancelToken: CancelToken()) {
    state = const SuppliesState.initial().copyWith(
      items: items,
      total: items.length,
      status: SuppliesStatus.loaded,
    );
  }

  @override
  Future<void> load() async {}
  @override
  Future<void> refresh() async {}
  @override
  Future<void> search(String value) async {}
  @override
  Future<void> loadMore() async {}
}

class _NoPrefs implements ServerPreferencesStore {
  @override
  Future<String?> getString(String key) async => null;
  @override
  Future<void> setString(String key, String value) async {}
  @override
  Future<void> remove(String key) async {}
}

SupplyItemOut _supply(String id, String name, num quantity, int threshold) =>
    SupplyItemOut(
      id: id,
      name: name,
      description: '',
      quantity: quantity,
      unit: PantryUnit.piece,
      lowStockThreshold: threshold,
      barcode: '',
      notes: '',
      icon: '',
    );

Future<List<Override>> pantryOverrides() async {
  final foods = <FoodItemOut>[
    foodFixture(
      id: 'f-milk',
      name: 'Vollmilch',
      expiresInDays: 2,
      location: 'Kühlschrank',
    ),
    foodFixture(id: 'f-yog', name: 'Joghurt', expiresInDays: 0),
    foodFixture(
      id: 'f-ham',
      name: 'Rindfleischetikettierungsüberwachung',
      expiresInDays: -1,
      quantity: 1,
    ),
    foodFixture(
      id: 'f-peas',
      name: 'Erbsen',
      expiresInDays: 6,
      location: 'Gefrierschrankschublade',
    ),
    foodFixture(id: 'f-salt', name: 'Salz', location: null),
  ];
  final shopping =
      ShoppingListsController(
          repository: ShoppingRepository(Dio()),
          cancelToken: CancelToken(),
        )
        ..state = const ShoppingListsState.initial().copyWith(
          status: ShoppingListsStatus.empty,
        );
  return [
    foodRepositoryProvider.overrideWithValue(FoodRepository(Dio())),
    foodOverviewProvider.overrideWith(
      (ref) async => FoodOverview.fromItems(foods),
    ),
    foodStatsProvider.overrideWith(
      (ref) async => const FoodStats(totalItems: 5, expiringSoon: 3),
    ),
    foodExpiryStatsProvider.overrideWith(
      (ref) async => const FoodExpiryStats(expiredCount: 1),
    ),
    foodWarningsRefreshProvider.overrideWith(
      (ref) async => const <FoodWarningOut>[],
    ),
    suppliesControllerProvider.overrideWith(
      (ref) => _StubSupplies([
        _supply('s-bat', 'Batterien AA (Mignon)', 2, 5),
        _supply('s-soap', 'Geschirrspülmittel', 9, 3),
      ]),
    ),
    serverPreferencesStoreProvider.overrideWithValue(_NoPrefs()),
    usableModulesProvider.overrideWithValue(const {
      'food',
      'supplies',
      'shopping',
    }),
    shoppingListsControllerProvider.overrideWith((ref) => shopping),
    authControllerProvider.overrideWith(
      (ref) => HarnessAuthController(read: ref.read),
    ),
  ];
}

final pantryScreen = RedesignScreen(
  'Pantry',
  () => const FoodDashboardScreen(initialTab: PantryTab.food),
  pantryOverrides,
);

// ─── Money hub ──────────────────────────────────────────────────────────────

class _MockExpensesRepo extends Mock implements ExpensesRepository {}

Future<List<Override>> moneyHubOverrides() async {
  final repo = _MockExpensesRepo();
  const wallets = [
    AccountOut(
      id: 'w1',
      name: 'Gemeinschaftskonto Haushalt',
      currency: 'EUR',
      category: 'cash',
    ),
    AccountOut(
      id: 'w2',
      name: 'Kreditkarte',
      currency: 'EUR',
      category: 'cash',
    ),
  ];
  when(
    () => repo.fetchAccounts(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => wallets);
  when(
    () =>
        repo.fetchAccountBalance(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((inv) async {
    final id = inv.positionalArguments.first as String;
    return AccountBalanceOut(
      accountId: id,
      balance: id == 'w1' ? '123456789' : '-500',
    );
  });
  when(
    () => repo.fetchTransactions(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((inv) async {
    final q = inv.positionalArguments.first as TransactionQuery;
    return q.startTime != null
        ? const TransactionListOut(
            totalCount: 3,
            totals: [
              TransactionCurrencyTotal(currency: 'EUR', expense: '4200000'),
            ],
          )
        : TransactionListOut(
            transactions: [
              TransactionOut(
                id: 't1',
                type: TransactionType.expense,
                accountId: 'w1',
                categoryId: 'c1',
                amount: '1250',
                merchant: 'Bäckerei und Konditorei Schmidt',
                transactionTime: DateTime.now().millisecondsSinceEpoch
                    .toString(),
              ),
            ],
            totalCount: 1,
          );
  });
  when(
    () => repo.fetchBudgets(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => const []);
  when(
    () =>
        repo.fetchBudgetProgress(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => throw StateError('no progress'));
  when(
    () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer(
    (_) async => const [
      CategoryOut(
        id: 'c1',
        name: 'Lebensmittel',
        categoryType: 'expense',
        icon: 'shopping_cart_outlined',
      ),
    ],
  );
  return [
    expensesRepositoryProvider.overrideWithValue(repo),
    _group(),
    authControllerProvider.overrideWith(
      (ref) => HarnessAuthController(read: ref.read),
    ),
  ];
}

final moneyHubScreen = RedesignScreen(
  'Money hub',
  () => const MoneyHubScreen(),
  moneyHubOverrides,
);

// ─── Look & feel ────────────────────────────────────────────────────────────

class _FakePrefsRepo implements PreferencesRepository {
  UserPreferences server = const UserPreferences(locale: 'en', currency: 'EUR');

  @override
  Future<UserPreferences> get() async => server;

  @override
  Future<UserPreferences> patch(UserPreferences prefs) async => server = prefs;

  @override
  Future<UserPreferences> patchDashboardLayout(
    Map<String, dynamic> layout,
  ) async => server = server.copyWith(dashboardLayout: layout);
}

Future<List<Override>> lookAndFeelOverrides() async {
  final prefs = await _prefs({
    Env.keyEnabledModules: const ['food', 'shopping', 'expenses', 'calendar'],
  });
  return [
    sharedPreferencesProvider.overrideWithValue(prefs),
    preferencesRepositoryProvider.overrideWithValue(_FakePrefsRepo()),
    shellLayoutStoreProvider.overrideWithValue(_LayoutStore(null)),
    authControllerProvider.overrideWith(
      (ref) => HarnessAuthController(read: ref.read),
    ),
    usableModulesProvider.overrideWith(
      (ref) => ref.watch(enabledModulesProvider),
    ),
  ];
}

final lookAndFeelScreen = RedesignScreen(
  'Look & feel',
  () => const AppearanceScreen(),
  lookAndFeelOverrides,
);

// ─── Shell: bottom bar + drawer (phone), desk sidebar (desktop) ──────────────

/// The shell's chrome around an empty Home page, the way `AdaptiveShell`
/// lays it out: phone = drawer + bottom bar, ≥ 900 = expanded sidebar.
class ShellChrome extends StatelessWidget {
  const ShellChrome({super.key});

  static const route = '/dashboard';

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.sizeOf(context).width >= 900) {
      return const Scaffold(
        backgroundColor: Colors.transparent,
        body: Row(
          children: [
            DeskSidebar(currentRoute: route, showActions: true),
            Expanded(child: SizedBox.expand()),
          ],
        ),
      );
    }
    return Scaffold(
      backgroundColor: Colors.transparent,
      drawer: const GlassDrawer(currentRoute: route),
      body: Center(
        child: Builder(
          builder: (context) => HButton(
            label: 'open drawer',
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      bottomNavigationBar: const GlassBottomBar(currentRoute: route),
    );
  }
}

class _FakeSettingsRepo extends SettingsRepository {
  _FakeSettingsRepo() : super(Dio());

  @override
  Future<List<GroupInfo>> fetchAllGroups({CancelToken? cancelToken}) async =>
      const [GroupInfo(id: 'g', name: 'Becker home')];
}

/// Longest module names in the bar slots (Arabic/German stress).
const kStressBarSlots = ['subscriptionTracker', 'maintenance', 'utilities'];

Future<List<Override>> shellOverrides() async {
  final prefs = await _prefs();
  final controller = ShellLayoutController(
    _LayoutStore(
      defaultShellLayout().copyWith(
        barSlots: kStressBarSlots,
        sidebarPins: kStressBarSlots,
      ),
    ),
  );
  await controller.load();
  return [
    shellLayoutControllerProvider.overrideWith((ref) => controller),
    shellModulesProvider.overrideWithValue(_allModules),
    enabledModulesProvider.overrideWithValue(_allModules),
    usableModulesProvider.overrideWithValue(_allModules),
    sharedPreferencesProvider.overrideWithValue(prefs),
    authControllerProvider.overrideWith(
      (ref) => HarnessAuthController(read: ref.read),
    ),
    _group(),
    activeGroupIdProvider.overrideWith((ref) => 'g'),
    settingsRepositoryProvider.overrideWithValue(_FakeSettingsRepo()),
  ];
}

final shellScreen = RedesignScreen(
  'Shell (bottom bar, drawer, sidebar)',
  () => const ShellChrome(),
  shellOverrides,
);

// ─── Wardrobe (reduce-motion only) ──────────────────────────────────────────

class _MockWardrobeRepo extends Mock implements WardrobeItemsRepository {}

class _FakePlanningRepository extends WardrobePlanningRepository {
  _FakePlanningRepository() : super(Dio());

  @override
  Future<WardrobeRulesListResponse> fetchRules({
    CancelToken? cancelToken,
  }) async => const WardrobeRulesListResponse();
}

class _WardrobeItems extends WardrobeItemsController {
  _WardrobeItems(WardrobeItemsRepository repository, List<WardrobeItem> items)
    : super(repository: repository, cancelToken: CancelToken()) {
    state = WardrobeItemsState(
      status: WardrobeItemsStatus.loaded,
      items: items,
      typeFilter: null,
      isRefreshing: false,
      pendingDeleteIds: const {},
      createStatus: WardrobeMutationStatus.idle,
      searchQuery: '',
      searchStatus: WardrobeSearchStatus.idle,
      searchHits: const [],
      isSearchingMore: false,
      savedViews: const [],
      savedViewsLoading: false,
      savedViewMutationStatus: WardrobeMutationStatus.idle,
    );
  }

  @override
  Future<void> load() async {}
  @override
  Future<void> refresh() async {}
  @override
  Future<void> loadSavedViews() async {}
  @override
  void scheduleQuietReload({Duration delay = Duration.zero}) {}
}

class _WardrobeLooks extends WardrobeLooksController {
  _WardrobeLooks()
    : super(repository: _FakePlanningRepository(), cancelToken: CancelToken()) {
    state = const WardrobeLooksState.initial().copyWith(
      status: WardrobeLooksListStatus.empty,
    );
  }

  @override
  Future<void> load() async {}
  @override
  Future<void> refresh() async {}
}

Future<List<Override>> wardrobeOverrides() async {
  final items = [
    for (final (id, name, type) in const [
      ('i1', 'Oxford shirt', 'clothing'),
      ('i2', 'Blue jeans', 'clothing'),
      ('i3', 'Running shoes', 'shoes'),
    ])
      WardrobeItem(
        id: id,
        groupId: 'g',
        name: name,
        attributes: WardrobeItemAttributes(wardrobeType: type),
      ),
  ];
  final repo = _MockWardrobeRepo();
  when(
    () => repo.fetchUnknownLocations(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => const WardrobeUnknownLocationsResponse());
  when(
    () => repo.fetchToday(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer(
    (_) async => WardrobeTodayResponse(
      items: [
        for (final i in items)
          WardrobeTodayItem(
            profileId: 'p-${i.id}',
            itemId: i.id,
            name: i.name,
            timesWorn: 2,
            wornTodayCount: 0,
          ),
      ],
      itemsTotal: items.length,
      wornToday: 0,
    ),
  );
  return [
    wardrobeItemsRepositoryProvider.overrideWithValue(repo),
    wardrobePlanningRepositoryProvider.overrideWithValue(
      _FakePlanningRepository(),
    ),
    wardrobeItemsControllerProvider.overrideWith(
      (ref) => _WardrobeItems(repo, items),
    ),
    wardrobeLooksControllerProvider.overrideWith((ref) => _WardrobeLooks()),
    authControllerProvider.overrideWith(
      (ref) => HarnessAuthController(read: ref.read),
    ),
    wardrobeCapabilitiesProvider.overrideWithValue(
      const WardrobeCapabilities(
        canRead: true,
        canManageItems: true,
        canManageLifecycle: true,
        canManagePlanning: true,
        canManageSharing: true,
        canManageAI: true,
      ),
    ),
  ];
}

final wardrobeScreen = RedesignScreen(
  'Wardrobe',
  () => const WardrobeHomeScreen(),
  wardrobeOverrides,
);

// ─── Scanner (reduce-motion only) ───────────────────────────────────────────

class _MockScannerController extends Mock implements ScannerController {}

class _MockSettingsRepository extends Mock implements SettingsRepository {}

Future<List<Override>> scannerOverrides() async {
  await _prefs();
  return [
    scannerControllerProvider.overrideWithValue(_MockScannerController()),
    settingsRepositoryProvider.overrideWithValue(_MockSettingsRepository()),
    shellModulesProvider.overrideWithValue(const {
      'inventory',
      'locations',
      'food',
    }),
    foodRepositoryProvider.overrideWithValue(FoodRepository(Dio())),
    authControllerProvider.overrideWith(
      (ref) => HarnessAuthController(read: ref.read),
    ),
  ];
}

/// The phone scanner with a camera double (no platform channel).
final scannerScreen = RedesignScreen(
  'Scanner',
  () => ScannerScreen(controllerFactory: FakeScannerController.new),
  scannerOverrides,
);

/// The 12.2 / 12.3 screen list (wave doc order).
final kRedesignScreens = <RedesignScreen>[
  homeScreen,
  itemsListScreen,
  itemDetailScreen,
  pantryScreen,
  moneyHubScreen,
  lookAndFeelScreen,
  shellScreen,
];

/// Registers mocktail fallbacks the fakes above need.
void registerRedesignFallbacks() {
  registerFallbackValue(CancelToken());
  registerFallbackValue(TransactionQuery.empty());
}
