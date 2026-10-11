import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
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
  Future<void> refresh() async {}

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

  @override
  Future<void> load() async {}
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
      path: Routes.maintenance_,
      builder: (context, state) => const Text('MAINTENANCE SCREEN'),
    ),
  ],
);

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
    final collectionController = _FakeCollectionController(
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
            (ref) => collectionController,
          ),
          sharedPreferencesProvider.overrideWithValue(prefs),
          subscriptionStatusNotifierProvider.overrideWith(
            (ref) => _FreeSubscriptionStatusNotifier(),
          ),
          // Hermetic: the "upcoming" strip's own data isn't under test here.
          dashboardUpcomingProvider.overrideWith((ref) async => const []),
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
    );

    // Greeting uses first name only (see `_firstName` in dashboard_screen.dart).
    expect(find.text('Good morning, Test'), findsOneWidget);
    expect(find.text('Home inventory'), findsOneWidget);
    // SectionHeader uppercases its label.
    expect(find.text('INVENTORY SNAPSHOT'), findsOneWidget);
    expect(find.text('Total Items'), findsOneWidget);
    expect(find.text('Total Value'), findsOneWidget);
    expect(find.text('Locations'), findsOneWidget);
    expect(find.text('Maintenance Due'), findsWidgets);
    expect(find.text('RECENT ITEMS'), findsOneWidget);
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
      enabledModules: const {
        'inventory',
        'locations',
        'tags',
        'scanner',
        'maintenance',
      },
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

      // 4 real stat cards + 7 locked GatedStatsSection placeholders (hidden
      // while the app is free).
      expect(
        find.byType(StatCard),
        findsNWidgets(Env.paymentsEnabled ? 11 : 4),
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
    await pumpDashboard(tester, state: state);
    await tester.tap(find.text('Total Items'));
    await tester.pumpAndSettle();
    expect(find.text('ITEMS SCREEN'), findsOneWidget);

    // Locations stat → locations screen.
    await pumpDashboard(tester, state: state);
    await tester.tap(find.text('Locations'));
    await tester.pumpAndSettle();
    expect(find.text('LOCATIONS SCREEN'), findsOneWidget);

    // Maintenance Due stat → maintenance screen.
    await pumpDashboard(tester, state: state);
    await tester.tap(find.text('Maintenance Due').first);
    await tester.pumpAndSettle();
    expect(find.text('MAINTENANCE SCREEN'), findsOneWidget);

    // Reports isn't enabled by default, so Total Value / the pulse card
    // both fall back to the items list rather than a route that would
    // bounce off the disabled-module guard.
    await pumpDashboard(tester, state: state);
    await tester.tap(find.text('Total Value'));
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

    expect(find.text('INVENTORY SNAPSHOT'), findsOneWidget);
    expect(find.text('Discover more modules'), findsOneWidget);
    for (final header in const [
      'MAINTENANCE ALERTS',
      'SUBSCRIPTION TRACKER',
      '3D PRINTING',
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

    expect(find.text('INVENTORY SNAPSHOT'), findsOneWidget);
    expect(find.byType(MaintenanceAlertsSection), findsOneWidget);
    // Premium-gated sections render their header (+ an upgrade prompt when
    // payments are enabled; subscription is faked to free tier here).
    expect(find.text('PANTRY SNAPSHOT'), findsOneWidget);
    expect(find.text('3D PRINTING'), findsOneWidget);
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

    expect(find.text('INVENTORY SNAPSHOT'), findsOneWidget);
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
}
