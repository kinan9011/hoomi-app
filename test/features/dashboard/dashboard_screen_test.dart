import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_upcoming_provider.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/dashboard/ui/dashboard_screen.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/dashboard_stats_grid.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/maintenance_alerts_section.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/stat_card.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/ui/widgets/subscription_guard.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/settings/controllers/collection_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:hoomi_app/features/dashboard/ui/cached_staleness_pill.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/upcoming_strip.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_layout_controller.dart';

/// Free tier, never touches the network — every [SubscriptionGuard]'d
/// section (expenses/wardrobe/pantry/printing/subscriptions/utilities) then
/// renders its upgrade prompt instead of building the real (network-backed)
/// child, keeping these widget tests hermetic.
class _FreeSubscriptionStatusNotifier extends SubscriptionStatusNotifier {
  _FreeSubscriptionStatusNotifier() : super(PaymentRepository(Dio())) {
    state = AsyncData(SubscriptionStatus.free());
  }

  @override
  Future<void> load() async {}
}

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(_InMemorySecureStorage());
}

class _InMemorySecureStorage extends FlutterSecureStorage {
  final Map<String, String> _store = {};

  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async => _store[key];

  @override
  Future<void> write({
    required String key,
    required String? value,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    if (value == null) {
      _store.remove(key);
    } else {
      _store[key] = value;
    }
  }

  @override
  Future<void> delete({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    _store.remove(key);
  }
}

class _FakeDashboardRepository extends DashboardRepository {
  _FakeDashboardRepository() : super(Dio());
}

class _ScreenAuthController extends AuthController {
  _ScreenAuthController({
    required super.read,
    required super.tokenStore,
    required AuthState initialState,
  }) {
    state = initialState;
  }
  @override
  Future<void> checkSession() async {}
}

/// Pull-to-refresh calls seen by [_ScreenDashboardController.refresh].
int _refreshCount = 0;

class _ScreenDashboardController extends DashboardController {
  _ScreenDashboardController({required DashboardState initialState})
    : super(
        repository: _FakeDashboardRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initialState;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async => _refreshCount++;

  @override
  Future<void> reloadStats() async {}

  @override
  Future<void> reloadRecentItems() async {}

  @override
  Future<void> reloadMaintenanceAlerts() async {}
}

class _FakeCollectionController extends CollectionController {
  _FakeCollectionController({required CollectionState initialState})
    : super(repository: SettingsRepository(Dio()), cancelToken: CancelToken()) {
    state = initialState;
  }

  int loadCalls = 0;

  @override
  Future<void> load() async => loadCalls++;
}

const _user = AuthUser(
  id: 'user-1',
  name: 'Test User',
  email: 'user@example.com',
  isSuperuser: false,
  isBlocked: false,
  defaultGroupId: "group-1",
  groupIds: <String>[],
  isOwner: false,
  oidcIssuer: null,
  oidcSubject: null,
  permissions: <String>[],
  groupRole: '',
);

const _stats = GroupStatistics(
  totalUsers: 2,
  totalItems: 48,
  totalLocations: 6,
  totalTags: 10,
  totalItemPrice: 13499,
  totalWithWarranty: 12,
);

final _recentItems = [
  RecentDashboardItem(
    id: 'item-1',
    assetId: 'A-100',
    name: 'Espresso Machine',
    quantity: 1,
    purchasePrice: 799,
    insuranceValue: 900,
    createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    location: const DashboardLocationSummary(id: 'location-1', name: 'Kitchen'),
    thumbnailId: 'thumb-1',
    imageId: 'image-1',
  ),
];

final _alerts = [
  MaintenanceAlert(
    id: 'maintenance-1',
    itemId: 'item-9',
    itemName: 'Boiler',
    name: 'Annual service',
    scheduledDate: DateTime.parse('2026-06-10T00:00:00.000Z'),
    completedDate: null,
    description: 'Inspect valves.',
    cost: 149.5,
    recurringIntervalDays: 365,
  ),
];

/// Minimal router so `context.push(...)` from stat cards / pulse card /
/// recent items works — each destination is a plain [Text] identifying the
/// route, so tests can assert navigation by matching its content.
GoRouter _stubRouter() => GoRouter(
  initialLocation: Routes.dashboard_,
  routes: [
    GoRoute(
      path: Routes.dashboard_,
      builder: (context, state) => const DashboardScreen(),
    ),
    GoRoute(
      path: Routes.items_,
      builder: (context, state) => const Text('ITEMS SCREEN'),
    ),
    GoRoute(
      path: '/items/:id',
      builder: (context, state) => Text('/items/${state.pathParameters['id']}'),
    ),
    GoRoute(
      path: Routes.reports_,
      builder: (context, state) => const Text('REPORTS SCREEN'),
    ),
    GoRoute(
      path: Routes.locations_,
      builder: (context, state) => const Text('LOCATIONS SCREEN'),
    ),
    GoRoute(
      path: Routes.tags_,
      builder: (context, state) => const Text('TAGS SCREEN'),
    ),
    GoRoute(
      path: Routes.maintenance_,
      builder: (context, state) => const Text('MAINTENANCE SCREEN'),
    ),
    GoRoute(
      path: Routes.settingsModules_,
      builder: (context, state) => const Text('MODULES SCREEN'),
    ),
    GoRoute(
      path: Routes.calendar_,
      builder: (context, state) => const Text('CALENDAR SCREEN'),
    ),
  ],
);

/// Core modules + maintenance, so the "Maintenance Due" tile is shown.
const _withMaintenance = {
  'inventory',
  'locations',
  'tags',
  'scanner',
  'maintenance',
};

void main() {
  Future<void> pumpDashboard(
    WidgetTester tester, {
    required DashboardState state,
    Size size = const Size(390, 844),
    CollectionState collectionState = const CollectionState(
      groupInfo: AsyncData(
        GroupInfo(id: 'group-1', name: 'Test Group', currency: 'USD'),
      ),
      isSaving: false,
    ),
    Set<String>? enabledModules,
    Locale locale = const Locale('en'),
    double textScale = 1.0,
    Map<String, Object> prefsSeed = const {},
    List<UpcomingEvent> upcoming = const [],
    _FakeCollectionController? collectionController,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues(prefsSeed);
    final prefs = await SharedPreferences.getInstance();

    final container = ProviderContainer();
    addTearDown(container.dispose);

    final authController = _ScreenAuthController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: _user,
      ),
    );
    final dashboardController = _ScreenDashboardController(initialState: state);
    collectionController ??= _FakeCollectionController(
      initialState: collectionState,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith((ref) => authController),
          dashboardControllerProvider.overrideWith(
            (ref) => dashboardController,
          ),
          collectionControllerProvider.overrideWith(
            (ref) => collectionController!,
          ),
          sharedPreferencesProvider.overrideWithValue(prefs),
          subscriptionStatusNotifierProvider.overrideWith(
            (ref) => _FreeSubscriptionStatusNotifier(),
          ),
          // Hermetic: the "upcoming" strip reads only the given events.
          dashboardUpcomingProvider.overrideWith((ref) async => upcoming),
          if (enabledModules != null)
            enabledModulesProvider.overrideWithValue(enabledModules),
        ],
        child: MaterialApp.router(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          routerConfig: _stubRouter(),
        ),
      ),
    );
    // Bounded pumps, not pumpAndSettle: unlocked premium widgets fetch over
    // Dio, which never resolves under fake async, so their spinners never
    // settle.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('loaded stats render core dashboard copy', (tester) async {
    await pumpDashboard(
      tester,
      state: DashboardState(
        stats: DashboardSection<GroupStatistics>.loaded(_stats),
        recentItems: DashboardSection<List<RecentDashboardItem>>.loaded(
          _recentItems,
        ),
        maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded(
          _alerts,
        ),
      ),
      enabledModules: _withMaintenance,
    );

    // Greeting uses the first name only and follows the time of day.
    final en = lookupAppLocalizations(const Locale('en'));
    expect(
      find.text(dashboardGreeting(en, 'Test', DateTime.now())),
      findsOneWidget,
    );
    expect(find.text('Home inventory'), findsOneWidget);
    // SectionHeader keeps its label in sentence case (glass SecTitle).
    expect(find.text('Inventory Snapshot'), findsOneWidget);
    expect(find.text('Total Items'), findsOneWidget);
    expect(find.text('Locations'), findsOneWidget);
    expect(
      find.descendant(of: find.byType(StatCard), matching: find.text('Tags')),
      findsOneWidget,
    );
    expect(find.text('Maintenance Due'), findsWidgets);
    expect(find.text('Recent Items'), findsOneWidget);
  });

  testWidgets('all failure with no data renders whole-screen error', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      state: DashboardState(
        stats: DashboardSection<GroupStatistics>.failure(
          NetworkException(message: 'offline'),
        ),
        recentItems: DashboardSection<List<RecentDashboardItem>>.failure(
          NetworkException(message: 'offline'),
        ),
        maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.failure(
          NetworkException(message: 'offline'),
        ),
      ),
    );

    expect(
      find.text(
        'Hoomi could not load your dashboard. Check the connection and try again.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('stats failure with data elsewhere renders inline error only', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      state: DashboardState(
        stats: DashboardSection<GroupStatistics>.failure(
          NetworkException(message: 'offline'),
        ),
        recentItems: DashboardSection<List<RecentDashboardItem>>.loaded(
          _recentItems,
        ),
        maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded(
          _alerts,
        ),
      ),
    );

    expect(
      find.text(
        'Inventory stats could not load. Try refreshing the dashboard.',
      ),
      findsOneWidget,
    );
    expect(
      find.text(
        'Hoomi could not load your dashboard. Check the connection and try again.',
      ),
      findsNothing,
    );
  });

  testWidgets('recent and maintenance empty states render explicit copy', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      state: DashboardState(
        stats: DashboardSection<GroupStatistics>.loaded(_stats),
        recentItems: DashboardSection<List<RecentDashboardItem>>.empty(
          data: [],
        ),
        maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.empty(
          data: [],
        ),
      ),
      // Maintenance is off by default (core-only); this test is about the
      // section's own empty copy, so turn it on explicitly.
      enabledModules: _withMaintenance,
    );

    expect(find.text('No recent inventory yet'), findsOneWidget);
    expect(find.text('No maintenance due'), findsOneWidget);
  });

  testWidgets('stat cards render stably across widths and stay tappable', (
    tester,
  ) async {
    final state = DashboardState(
      stats: DashboardSection<GroupStatistics>.loaded(_stats),
      recentItems: DashboardSection<List<RecentDashboardItem>>.loaded(
        _recentItems,
      ),
      maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded(
        _alerts,
      ),
    );

    for (final size in const [
      Size(390, 844),
      Size(700, 1024),
      Size(1200, 1200),
    ]) {
      await pumpDashboard(tester, state: state, size: size);

      // 3 real stat cards (maintenance is off by default, so its tile is
      // hidden) + 7 locked GatedStatsSection placeholders (hidden while the
      // app is free).
      expect(
        find.byType(StatCard),
        findsNWidgets(Env.paymentsEnabled ? 10 : 3),
      );
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('stat card taps navigate to the expected route', (tester) async {
    final state = DashboardState(
      stats: DashboardSection<GroupStatistics>.loaded(_stats),
      recentItems: DashboardSection<List<RecentDashboardItem>>.loaded(
        _recentItems,
      ),
      maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded(
        _alerts,
      ),
    );

    // "Total Items" is the first StatCard in the grid → items list.
    await pumpDashboard(tester, state: state, enabledModules: _withMaintenance);
    await tester.tap(find.text('Total Items'));
    await tester.pumpAndSettle();
    expect(find.text('ITEMS SCREEN'), findsOneWidget);

    // Locations stat → locations screen.
    await pumpDashboard(tester, state: state, enabledModules: _withMaintenance);
    await tester.tap(find.text('Locations'));
    await tester.pumpAndSettle();
    expect(find.text('LOCATIONS SCREEN'), findsOneWidget);

    // Maintenance Due stat → maintenance screen.
    await pumpDashboard(tester, state: state, enabledModules: _withMaintenance);
    await tester.tap(find.text('Maintenance Due').first);
    await tester.pumpAndSettle();
    expect(find.text('MAINTENANCE SCREEN'), findsOneWidget);

    // Tags stat → tags screen.
    await pumpDashboard(tester, state: state, enabledModules: _withMaintenance);
    await tester.tap(
      find.descendant(of: find.byType(StatCard), matching: find.text('Tags')),
    );
    await tester.pumpAndSettle();
    expect(find.text('TAGS SCREEN'), findsOneWidget);

    // Reports isn't enabled by default, so the hero (total value) card
    // falls back to the items list rather than a route that would bounce
    // off the disabled-module guard.
    await pumpDashboard(tester, state: state, enabledModules: _withMaintenance);
    await tester.tap(find.text('Total value'));
    await tester.pumpAndSettle();
    expect(find.text('ITEMS SCREEN'), findsOneWidget);
  });

  testWidgets('recent items rows navigate to canonical item detail route', (
    tester,
  ) async {
    // Tall viewport so "Recent Items" (now below the Wave 3 upcoming strip
    // and discover-modules card) needs no scrolling to become tappable.
    tester.view.physicalSize = const Size(390, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final container = ProviderContainer();
    addTearDown(container.dispose);

    final authController = _ScreenAuthController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: _user,
      ),
    );
    final dashboardController = _ScreenDashboardController(
      initialState: DashboardState(
        stats: DashboardSection<GroupStatistics>.loaded(_stats),
        recentItems: DashboardSection<List<RecentDashboardItem>>.loaded(
          _recentItems,
        ),
        maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded(
          _alerts,
        ),
      ),
    );
    final collectionController = _FakeCollectionController(
      initialState: const CollectionState(
        groupInfo: AsyncData(
          GroupInfo(id: 'group-1', name: 'Test Group', currency: 'USD'),
        ),
        isSaving: false,
      ),
    );
    final router = GoRouter(
      initialLocation: Routes.dashboard_,
      routes: [
        GoRoute(
          path: Routes.dashboard_,
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/items/:id',
          builder: (context, state) =>
              Text('/items/${state.pathParameters['id']}'),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith((ref) => authController),
          dashboardControllerProvider.overrideWith(
            (ref) => dashboardController,
          ),
          collectionControllerProvider.overrideWith(
            (ref) => collectionController,
          ),
          sharedPreferencesProvider.overrideWithValue(prefs),
          subscriptionStatusNotifierProvider.overrideWith(
            (ref) => _FreeSubscriptionStatusNotifier(),
          ),
          dashboardUpcomingProvider.overrideWith((ref) async => const []),
        ],
        child: MaterialApp.router(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Espresso Machine'));
    await tester.tap(find.text('Espresso Machine'));
    await tester.pumpAndSettle();

    expect(find.text('/items/item-1'), findsOneWidget);
  });

  final loadedState = DashboardState(
    stats: DashboardSection<GroupStatistics>.loaded(_stats),
    recentItems: DashboardSection<List<RecentDashboardItem>>.loaded(
      _recentItems,
    ),
    maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded(_alerts),
  );

  testWidgets('core-only enabled modules render just inventory + discover', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      enabledModules: const {'inventory', 'locations', 'tags', 'scanner'},
    );

    expect(find.text('Inventory Snapshot'), findsOneWidget);
    expect(find.text('Discover more modules'), findsOneWidget);
    for (final header in const [
      'Maintenance Alerts',
      'Subscription Tracker',
      '3D Printing',
    ]) {
      expect(find.text(header), findsNothing);
    }
  });

  testWidgets('every enabled module gets a dashboard section header', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      enabledModules: HoomiModule.values.map((m) => m.id).toSet(),
    );

    expect(find.text('Inventory Snapshot'), findsOneWidget);
    expect(find.byType(MaintenanceAlertsSection), findsOneWidget);
    // Premium-gated sections render their header (+ an upgrade prompt when
    // payments are enabled; subscription is faked to free tier here).
    expect(find.text('Pantry Snapshot'), findsOneWidget);
    expect(find.text('3D Printing'), findsOneWidget);
    expect(find.byType(SubscriptionGuard), findsWidgets);
    expect(find.text('Discover more modules'), findsNothing);
  });

  testWidgets('a hidden section is not rendered even when enabled', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      enabledModules: const {
        'inventory',
        'locations',
        'tags',
        'scanner',
        'maintenance',
      },
      prefsSeed: const {
        'dashboard_hidden_sections': ['maintenance'],
      },
    );

    expect(find.text('Inventory Snapshot'), findsOneWidget);
    expect(find.byType(MaintenanceAlertsSection), findsNothing);
  });

  testWidgets('200% text scale + RTL locale renders without exceptions', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      enabledModules: HoomiModule.values.map((m) => m.id).toSet(),
      locale: const Locale('ar'),
      textScale: 2.0,
    );

    expect(tester.takeException(), isNull);
  });

  // ── Agent B audit additions ────────────────────────────────────────────

  /// Fails when any multi-character text has collapsed to a sliver — the
  /// classic "one letter per line" bug from an unconstrained Row child.
  void expectNoCollapsedText(WidgetTester tester, {required String reason}) {
    for (final rp in tester.allRenderObjects.whereType<RenderParagraph>()) {
      final text = rp.text.toPlainText().trim();
      if (text.length < 4 || !rp.hasSize || !rp.attached) continue;
      final fontSize = rp.textScaler.scale(rp.text.style?.fontSize ?? 14);
      expect(
        rp.size.width,
        greaterThanOrEqualTo(fontSize * 2),
        reason: '"$text" is ${rp.size.width}px wide ($reason)',
      );
    }
  }

  final upcomingToday = [
    UpcomingEvent(
      date: DateTime.now(),
      title: 'Boiler check with a deliberately long title',
      icon: Icons.build_outlined,
      route: Routes.maintenance_,
    ),
    UpcomingEvent(
      date: DateTime.now().add(const Duration(days: 3)),
      title: 'Netflix',
      icon: Icons.subscriptions_outlined,
      route: Routes.items_,
    ),
  ];

  testWidgets(
    '320px at 200% text (en/de/ar): tiles stack, nothing overflows or collapses',
    (tester) async {
      for (final locale in const [Locale('en'), Locale('de'), Locale('ar')]) {
        await pumpDashboard(
          tester,
          state: loadedState,
          size: const Size(320, 2400),
          locale: locale,
          textScale: 2.0,
          enabledModules: {..._withMaintenance, 'calendar'},
          upcoming: upcomingToday,
        );

        expect(tester.takeException(), isNull, reason: '$locale');
        // One column: every tile spans (nearly) the full content width.
        final tiles = find.byType(StatCard);
        expect(tiles, findsNWidgets(4));
        for (var i = 0; i < 4; i++) {
          expect(
            tester.getSize(tiles.at(i)).width,
            greaterThan(240),
            reason: '$locale tile $i',
          );
        }
        expectNoCollapsedText(tester, reason: '$locale');
      }
    },
  );

  testWidgets('RTL lays the stat grid out right-to-left', (tester) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      locale: const Locale('ar'),
      enabledModules: _withMaintenance,
    );

    expect(tester.takeException(), isNull);
    final tiles = find.byType(StatCard);
    // Two columns at 390px; the first tile sits on the right in RTL.
    expect(
      tester.getTopLeft(tiles.at(0)).dx,
      greaterThan(tester.getTopLeft(tiles.at(1)).dx),
    );
    expectNoCollapsedText(tester, reason: 'ar@390');
  });

  test('StatCardGrid picks columns from width and text scale', () {
    int cols(double w, double scale, [int n = 4]) => StatCardGrid.columnsFor(
      maxWidth: w,
      gap: 8,
      textScale: scale,
      count: n,
    );
    expect(cols(272, 1), 2, reason: '320dp phone');
    expect(cols(342, 1), 2, reason: '390dp phone');
    expect(cols(272, 2), 1, reason: '320dp phone, 200% text');
    expect(cols(630, 1), 4, reason: 'tablet');
    expect(cols(1100, 1), 4, reason: 'desktop is capped');
    // 3 columns would leave one orphan of 4 tiles → 2.
    expect(cols(430, 1), 2);
    expect(cols(430, 1, 3), 3);
  });

  testWidgets('stats failure without data shows "—", never a fake 0', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      state: DashboardState(
        stats: DashboardSection<GroupStatistics>.failure(
          NetworkException(message: 'offline'),
        ),
        recentItems: DashboardSection<List<RecentDashboardItem>>.loaded(
          _recentItems,
        ),
        maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded(
          _alerts,
        ),
      ),
    );

    expect(find.text('—'), findsWidgets);
    expect(find.text('0'), findsNothing);
    expect(find.text(r'$0'), findsNothing);
  });

  testWidgets('upcoming chips label today and open their route', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      enabledModules: {..._withMaintenance, 'calendar'},
      upcoming: upcomingToday,
    );

    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Upcoming'), findsOneWidget);
    await tester.tap(find.text('Boiler check with a deliberately long title'));
    await tester.pumpAndSettle();
    expect(find.text('MAINTENANCE SCREEN'), findsOneWidget);
  });

  testWidgets('customize sheet hides, reorders, persists and resets', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      enabledModules: _withMaintenance,
    );
    final prefs = await SharedPreferences.getInstance();

    await tester.tap(find.byTooltip('Customize dashboard'));
    await tester.pumpAndSettle();
    expect(
      find.text("Drag to reorder. Switch off the sections you don't need."),
      findsOneWidget,
    );

    // Hide inventory.
    await tester.tap(find.widgetWithText(ListTile, 'Inventory Snapshot'));
    await tester.pumpAndSettle();
    expect(prefs.getStringList('dashboard_hidden_sections'), ['inventory']);

    // Move maintenance (3rd listed: upcoming, inventory, maintenance) first.
    tester
        .widget<ReorderableListView>(find.byType(ReorderableListView))
        .onReorder(2, 0);
    await tester.pumpAndSettle();
    expect(
      prefs.getStringList('dashboard_section_order')!.first,
      DashboardSectionId.maintenance.name,
    );

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Inventory Snapshot'), findsNothing);
    expect(find.byType(MaintenanceAlertsSection), findsOneWidget);

    await tester.tap(find.byTooltip('Customize dashboard'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset to default'));
    await tester.pumpAndSettle();
    expect(prefs.getStringList('dashboard_hidden_sections'), isEmpty);
    expect(
      prefs.getStringList('dashboard_section_order')!.first,
      DashboardSectionId.upcoming.name,
    );
  });

  testWidgets(
    'every section hidden shows an empty state that opens customize',
    (tester) async {
      await pumpDashboard(
        tester,
        state: loadedState,
        enabledModules: _withMaintenance,
        prefsSeed: const {
          'dashboard_hidden_sections': ['inventory', 'maintenance'],
        },
      );

      expect(find.text('Your dashboard is empty'), findsOneWidget);
      await tester.tap(
        find.widgetWithText(FilledButton, 'Customize dashboard'),
      );
      await tester.pumpAndSettle();
      expect(find.byType(ReorderableListView), findsOneWidget);
    },
  );

  testWidgets('no home (404) offers retry and sign out', (tester) async {
    final collection = _FakeCollectionController(
      initialState: CollectionState(
        groupInfo: AsyncError(
          const NotFoundException(message: 'no group'),
          StackTrace.empty,
        ),
        isSaving: false,
      ),
    );
    await pumpDashboard(
      tester,
      state: loadedState,
      collectionController: collection,
    );

    expect(find.text('No home found'), findsOneWidget);
    expect(find.text('Sign out'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pump();
    expect(collection.loadCalls, 1);
  });

  testWidgets('failed home load says so instead of "no home"', (tester) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      collectionController: _FakeCollectionController(
        initialState: CollectionState(
          groupInfo: AsyncError(
            const NetworkException(message: 'offline'),
            StackTrace.empty,
          ),
          isSaving: false,
        ),
      ),
      textScale: 2.0,
      size: const Size(320, 640),
    );

    expect(find.text("Couldn't load your home"), findsOneWidget);
    expect(find.text('No home found'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('discover chips open the modules screen', (tester) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      size: const Size(390, 2400),
    );

    final chip = find.byType(ActionChip).first;
    await tester.ensureVisible(chip);
    await tester.tap(chip);
    await tester.pumpAndSettle();
    expect(find.text('MODULES SCREEN'), findsOneWidget);
  });

  // ── Hero card + wide-screen layout ─────────────────────────────────────

  testWidgets('hero shows the purchase-price total, not an insured value, '
      'and the grid has no duplicate Total Value tile', (tester) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      enabledModules: _withMaintenance,
      collectionState: const CollectionState(
        groupInfo: AsyncData(
          GroupInfo(id: 'group-1', name: 'Test Group', currency: 'EUR'),
        ),
        isSaving: false,
      ),
    );

    expect(find.text('Total value'), findsOneWidget);
    expect(find.text('Sum of purchase prices · EUR'), findsOneWidget);
    expect(find.textContaining('€'), findsWidgets);
    expect(find.textContaining('insured', findRichText: true), findsNothing);
    // The old grid tile is gone; the grid shows non-duplicate stats.
    expect(find.text('Total Value'), findsNothing);
    final tileLabels = [
      for (final card in tester.widgetList<StatCard>(
        find.descendant(
          of: find.byType(DashboardStatsGrid),
          matching: find.byType(StatCard),
        ),
      ))
        card.label,
    ];
    expect(tileLabels, ['Total Items', 'Locations', 'Tags', 'Maintenance Due']);
    expect(
      find.descendant(
        of: find.byType(DashboardStatsGrid),
        matching: find.text('10'),
      ),
      findsOneWidget,
      reason: 'tag count',
    );
  });

  /// Core + maintenance + three premium-gated sections, so the masonry has
  /// enough sections to split.
  const wideModules = {
    ..._withMaintenance,
    'wardrobe',
    'printing',
    'subscriptionTracker',
  };

  Finder section(DashboardSectionId id) => find.byKey(ValueKey(id));

  testWidgets('two columns at 1200px, one column at 400px', (tester) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      size: const Size(1200, 2000),
      enabledModules: wideModules,
    );
    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('dashboard-masonry')), findsOneWidget);

    final ids = [
      DashboardSectionId.inventory,
      DashboardSectionId.wardrobe,
      DashboardSectionId.printing,
      DashboardSectionId.subscriptions,
      DashboardSectionId.maintenance,
    ];
    final wideXs = {for (final id in ids) tester.getTopLeft(section(id)).dx};
    expect(wideXs, hasLength(2), reason: 'sections sit in two columns');
    final colWidth = tester.getSize(section(DashboardSectionId.wardrobe)).width;
    // Hero + stats span the full content width, above the columns.
    final summary = find.byKey(const ValueKey(kDashboardInventorySummaryKey));
    expect(tester.getSize(summary).width, greaterThan(colWidth * 2));
    expect(
      tester.getBottomLeft(summary).dy,
      lessThanOrEqualTo(tester.getTopLeft(section(ids.first)).dy),
    );
    expect(
      find.descendant(of: summary, matching: find.byType(DashboardStatsGrid)),
      findsOneWidget,
    );

    await pumpDashboard(
      tester,
      state: loadedState,
      size: const Size(400, 2000),
      enabledModules: wideModules,
    );
    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('dashboard-masonry')), findsNothing);
    expect(
      find.byKey(const ValueKey(kDashboardInventorySummaryKey)),
      findsNothing,
    );
    final narrowXs = {for (final id in ids) tester.getTopLeft(section(id)).dx};
    expect(narrowXs, hasLength(1), reason: 'one stacked column');
  });

  testWidgets('wide layout keeps the custom order and drops hidden sections', (
    tester,
  ) async {
    Future<List<DashboardSectionId>> readingOrder(List<String> order) async {
      await pumpDashboard(
        tester,
        state: loadedState,
        size: const Size(1200, 2400),
        enabledModules: wideModules,
        prefsSeed: {
          Env.keyDashboardSectionOrder: order,
          Env.keyDashboardHiddenSections: const ['printing'],
        },
      );
      expect(tester.takeException(), isNull);
      expect(section(DashboardSectionId.printing), findsNothing);
      final shown = [
        for (final id in DashboardSectionId.values)
          if (id != DashboardSectionId.upcoming &&
              section(id).evaluate().isNotEmpty)
            id,
      ];
      // Within each column, top-to-bottom follows the user's order.
      final byColumn = <double, List<DashboardSectionId>>{};
      for (final id in shown) {
        byColumn
            .putIfAbsent(tester.getTopLeft(section(id)).dx, () => [])
            .add(id);
      }
      expect(byColumn, hasLength(2));
      for (final column in byColumn.values) {
        column.sort(
          (a, b) => tester
              .getTopLeft(section(a))
              .dy
              .compareTo(tester.getTopLeft(section(b)).dy),
        );
        final userOrder = [
          for (final name in order)
            if (column.any((id) => id.name == name)) name,
        ];
        expect([for (final id in column) id.name], userOrder);
      }
      // Reading order: rows top-to-bottom, then start-to-end.
      shown.sort((a, b) {
        final pa = tester.getTopLeft(section(a));
        final pb = tester.getTopLeft(section(b));
        final dy = pa.dy.compareTo(pb.dy);
        return dy != 0 ? dy : pa.dx.compareTo(pb.dx);
      });
      return shown;
    }

    final first = await readingOrder(const [
      'upcoming',
      'inventory',
      'maintenance',
      'wardrobe',
      'printing',
      'subscriptions',
    ]);
    expect(first.take(2), [
      DashboardSectionId.inventory,
      DashboardSectionId.maintenance,
    ]);
    expect(first, hasLength(4));

    final reordered = await readingOrder(const [
      'subscriptions',
      'wardrobe',
      'printing',
      'maintenance',
      'upcoming',
      'inventory',
    ]);
    expect(reordered.take(2), [
      DashboardSectionId.subscriptions,
      DashboardSectionId.wardrobe,
    ]);
    // `inventory` comes after the full-width hero, so it starts below the
    // sections the user put before it.
    final hero = find.byKey(const ValueKey(kDashboardInventorySummaryKey));
    expect(
      tester.getTopLeft(hero).dy,
      greaterThan(tester.getTopLeft(section(DashboardSectionId.wardrobe)).dy),
    );
    expect(
      tester.getTopLeft(section(DashboardSectionId.inventory)).dy,
      greaterThan(tester.getBottomLeft(hero).dy - 1),
    );
  });

  testWidgets('wide layout mirrors in RTL', (tester) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      size: const Size(1200, 2000),
      locale: const Locale('ar'),
      enabledModules: wideModules,
    );
    expect(tester.takeException(), isNull);
    // First section (inventory's recent items) sits on the right.
    expect(
      tester.getTopLeft(section(DashboardSectionId.inventory)).dx,
      greaterThan(tester.getTopLeft(section(DashboardSectionId.wardrobe)).dx),
    );
  });

  testWidgets('1200px at 200% text in Arabic: no overflow or collapse', (
    tester,
  ) async {
    await pumpDashboard(
      tester,
      state: loadedState,
      size: const Size(1200, 3000),
      locale: const Locale('ar'),
      textScale: 2.0,
      enabledModules: HoomiModule.values.map((m) => m.id).toSet(),
      upcoming: upcomingToday,
    );
    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('dashboard-masonry')), findsOneWidget);
    expectNoCollapsedText(tester, reason: 'ar@1200 x2');
  });

  testWidgets('pull-to-refresh still works in the wide layout', (tester) async {
    _refreshCount = 0;
    await pumpDashboard(
      tester,
      state: loadedState,
      size: const Size(1200, 1000),
      enabledModules: wideModules,
    );
    await tester.fling(
      find.byType(CustomScrollView),
      const Offset(0, 400),
      1000,
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
    expect(_refreshCount, greaterThan(0));
    // The refresh also kicks off real (offline) loads; let them fail while
    // the tree is still mounted, then unmount so no timer is left pending.
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 10));
  });

  test('dashboardColumnCount gates on window and content width', () {
    int cols(double window, double content, [double scale = 1]) =>
        dashboardColumnCount(
          windowWidth: window,
          contentWidth: content,
          textScale: scale,
        );
    expect(cols(400, 352), 1);
    expect(cols(839, 791), 1, reason: 'below the breakpoint');
    expect(cols(840, 712), 2, reason: '840dp window with a rail');
    expect(cols(1000, 600), 1, reason: 'sidebar leaves too little room');
    expect(cols(1200, 1152), 2);
    expect(cols(1200, 1152, 2), 2, reason: '200% text still fits two');
    expect(cols(1400, 1048), 2, reason: 'three would be cramped');
    expect(cols(1700, 1272), 3);
    expect(cols(1700, 1272, 2), 2);
  });

  test('distributeDashboardColumns balances height, keeps order', () {
    expect(distributeDashboardColumns([1, 2, 3, 4, 5], 2, (_) => 1), [
      [1, 3, 5],
      [2, 4],
    ]);
    final weights = {'a': 4.0, 'b': 1.0, 'c': 1.0, 'd': 1.0};
    expect(
      distributeDashboardColumns(['a', 'b', 'c', 'd'], 2, (k) => weights[k]!),
      [
        ['a'],
        ['b', 'c', 'd'],
      ],
    );
    expect(distributeDashboardColumns(<int>[], 3, (_) => 1), [
      <int>[],
      <int>[],
      <int>[],
    ]);
  });

  test('greeting follows the time of day', () {
    final en = lookupAppLocalizations(const Locale('en'));
    String at(int hour, [String? name = 'Ana']) =>
        dashboardGreeting(en, name, DateTime(2026, 1, 1, hour));
    expect(at(8), 'Good morning, Ana');
    expect(at(14), 'Good afternoon, Ana');
    expect(at(21), 'Good evening, Ana');
    expect(at(2, null), 'Good evening');
    expect(dashboardFirstName('  Ana  Maria '), 'Ana');
    expect(dashboardFirstName('  '), isNull);
  });

  test('staleness reads as relative time, then a date', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final now = DateTime.utc(2026, 10, 12, 12);
    String ago(Duration d) =>
        formatStaleness(now.subtract(d), l10n: en, locale: 'en', now: now);
    expect(ago(const Duration(seconds: 20)), 'just now');
    expect(ago(const Duration(minutes: 5)), '5 minutes ago');
    expect(ago(const Duration(hours: 3)), '3 hours ago');
    expect(ago(const Duration(days: 3)), 'Oct 9, 2026');
  });

  test('upcoming date label uses Today / Tomorrow', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final now = DateTime(2026, 10, 12, 18);
    expect(
      upcomingDateLabel(en, 'en', DateTime(2026, 10, 12, 9), now),
      'Today',
    );
    expect(
      upcomingDateLabel(en, 'en', DateTime(2026, 10, 13), now),
      'Tomorrow',
    );
    expect(
      upcomingDateLabel(en, 'en', DateTime(2026, 10, 15), now),
      'Thu, Oct 15',
    );
  });
}
