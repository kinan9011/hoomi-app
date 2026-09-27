import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/dashboard/ui/dashboard_screen.dart';
import 'package:hoomi_app/features/dashboard/ui/widgets/stat_card.dart';
import 'package:hoomi_app/features/settings/controllers/collection_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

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
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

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
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const DashboardScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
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

    expect(find.text('Good morning, Test User'), findsOneWidget);
    expect(find.text('Home inventory'), findsOneWidget);
    expect(find.text('Inventory Snapshot'), findsOneWidget);
    expect(find.text('Total Items'), findsOneWidget);
    expect(find.text('Total Value'), findsOneWidget);
    expect(find.text('Locations'), findsOneWidget);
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
    );

    expect(find.text('No recent inventory yet'), findsOneWidget);
    expect(find.text('No maintenance due'), findsOneWidget);
  });

  testWidgets(
    'stat cards are read-only and dashboard stays stable across widths',
    (tester) async {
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

        expect(find.byType(StatCard), findsNWidgets(4));
        await tester.tapAt(tester.getCenter(find.byType(StatCard).first));
        await tester.pump();
        expect(find.byType(DashboardScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    },
  );

  testWidgets('recent items rows navigate to canonical item detail route', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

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
}
