import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import '../../helpers/test_database.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/app.dart';
import 'package:hoomi_app/features/dashboard/ui/dashboard_screen.dart';
import 'package:hoomi_app/features/onboarding/ui/splash_screen.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/locations_screen.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/still_background.dart';

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _FakeDashboardRepository extends DashboardRepository {
  _FakeDashboardRepository() : super(Dio());
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());

  @override
  Future<ItemDetail> fetchItem(String id, {CancelToken? cancelToken}) async {
    return ItemDetail(
      id: id,
      assetId: 'A-100',
      name: 'Espresso Machine',
      quantity: 1,
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
      location: const ItemLocationSummary(id: 'location-1', name: 'Kitchen'),
    );
  }

  @override
  Future<List<ItemPathEntry>> fetchItemPath(
    String id, {
    CancelToken? cancelToken,
  }) async {
    return [
      const ItemPathEntry(
        type: ItemPathEntryType.location,
        id: 'location-1',
        name: 'Kitchen',
      ),
      ItemPathEntry(
        type: ItemPathEntryType.item,
        id: id,
        name: 'Espresso Machine',
      ),
    ];
  }

  @override
  Future<List<MaintenanceEntrySummary>> fetchItemMaintenance(
    String id, {
    CancelToken? cancelToken,
  }) async {
    return const [
      MaintenanceEntrySummary(
        id: 'maint-1',
        itemId: 'item-1',
        name: 'Annual descale',
      ),
    ];
  }
}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _FakeServerPreferencesStore implements ServerPreferencesStore {
  final Map<String, String> _values = {};

  @override
  Future<String?> getString(String key) async => _values[key];

  @override
  Future<void> remove(String key) async {
    _values.remove(key);
  }

  @override
  Future<void> setString(String key, String value) async {
    _values[key] = value;
  }
}

class _TestServerConfigController extends ServerConfigController {
  _TestServerConfigController(String url)
    : super(_FakeServerPreferencesStore(), null) {
    state = AsyncData(
      ServerConfigState(
        currentBaseUrl: url,
        validation: validateServerUrl(url),
        usesCustomUrl: false,
      ),
    );
  }
}

class _StubCurrenciesController extends CurrenciesController {
  _StubCurrenciesController({required super.prefs})
    : super(repository: _FakeSettingsRepository()) {
    state = const [CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$')];
  }
}

class _FakeSettingsRepository extends SettingsRepository {
  _FakeSettingsRepository() : super(Dio());
}

class _RouterTestController extends AuthController {
  _RouterTestController({
    required super.read,
    required super.tokenStore,
    required AuthState initialState,
  }) {
    state = initialState;
  }

  @override
  Future<void> checkSession() async {}
}

class _RouterDashboardController extends DashboardController {
  _RouterDashboardController()
    : super(
        repository: _FakeDashboardRepository(),
        cancelToken: CancelToken(),
      ) {
    state = DashboardState(
      stats: DashboardSection<GroupStatistics>.loaded(
        GroupStatistics(
          totalUsers: 2,
          totalItems: 48,
          totalLocations: 6,
          totalTags: 10,
          totalItemPrice: 13499,
          totalWithWarranty: 12,
        ),
      ),
      recentItems: DashboardSection<List<RecentDashboardItem>>.loaded([
        RecentDashboardItem(
          id: 'item-1',
          assetId: 'A-100',
          name: 'Espresso Machine',
          quantity: 1,
          purchasePrice: 799,
          insuranceValue: 900,
          createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
        ),
      ]),
      maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded([
        MaintenanceAlert(
          id: 'maintenance-1',
          itemId: 'item-9',
          itemName: 'Boiler',
          name: 'Annual service',
          scheduledDate: DateTime.parse('2026-06-10T00:00:00.000Z'),
          completedDate: null,
        ),
      ]),
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _RouterItemsController extends ItemsController {
  _RouterItemsController()
    : super(repository: _FakeItemsRepository(), cancelToken: CancelToken()) {
    state = const ItemsState.initial();
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _RouterTaxonomyController extends TaxonomyController {
  _RouterTaxonomyController()
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = TaxonomyState(
      locationTree: const <LocationTreeNode>[],
      tags: <InventoryTag>[],
      locationsStatus: TaxonomyLoadStatus.empty,
      tagsStatus: TaxonomyLoadStatus.empty,
      isRefreshing: false,
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: const <String>{},
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

const _authenticatedUser = AuthUser(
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

void main() {
  late SharedPreferences prefs;

  setUp(() async {
    stillGlassBackground();
    SharedPreferences.setMockInitialValues({
      'onboarding_complete': true,
      'privacy_consent_decided': true,
    });
    prefs = await SharedPreferences.getInstance();
  });

  Future<void> pumpRouterApp(
    WidgetTester tester, {
    required AuthState initialState,
    required String initialLocation,
    Size size = const Size(1200, 2400),
  }) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();

    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _RouterTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
      initialState: initialState,
    );
    final dashboardController = _RouterDashboardController();
    final itemsController = _RouterItemsController();
    final taxonomyController = _RouterTaxonomyController();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...await hoomiAppTestOverrides(),
          authControllerProvider.overrideWith((ref) => controller),
          dashboardControllerProvider.overrideWith(
            (ref) => dashboardController,
          ),
          itemsRepositoryProvider.overrideWithValue(_FakeItemsRepository()),
          itemsControllerProvider.overrideWith((ref) => itemsController),
          taxonomyControllerProvider.overrideWith((ref) => taxonomyController),
          serverConfigControllerProvider.overrideWith(
            (ref) => _TestServerConfigController('http://localhost:7745'),
          ),
          appRouterInitialLocationProvider.overrideWith(
            (ref) => initialLocation,
          ),
          currenciesControllerProvider.overrideWith(
            (ref) => _StubCurrenciesController(prefs: prefs),
          ),
        ],
        child: KeyedSubtree(
          key: ValueKey(initialLocation),
          child: const HoomiApp(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }

  String routerLocation(WidgetTester tester) {
    final container = ProviderScope.containerOf(
      tester.element(find.byType(HoomiApp)),
    );
    return container
        .read(goRouterProvider)
        .routeInformationProvider
        .value
        .uri
        .toString();
  }

  String currentLocation(WidgetTester tester, Finder finder) {
    final context = tester.element(finder);
    return GoRouter.of(context).routeInformationProvider.value.uri.toString();
  }

  testWidgets('unauthenticated direct /dashboard shows login', (tester) async {
    await pumpRouterApp(
      tester,
      initialState: const AuthState(status: AuthStatus.unauthenticated),
      initialLocation: Routes.dashboard_,
    );

    expect(find.text('Welcome back'), findsOneWidget);
    expect(
      currentLocation(tester, find.text('Welcome back')),
      contains('/login'),
    );
  });

  testWidgets('unauthenticated direct /pantry preserves from query', (
    tester,
  ) async {
    await pumpRouterApp(
      tester,
      initialState: const AuthState(status: AuthStatus.unauthenticated),
      initialLocation: Routes.pantryRoot_,
    );

    expect(find.text('Welcome back'), findsOneWidget);
    expect(
      currentLocation(tester, find.text('Welcome back')),
      contains('from=%2Fpantry'),
    );
  });

  testWidgets('unauthenticated direct /items/new preserves from query', (
    tester,
  ) async {
    await pumpRouterApp(
      tester,
      initialState: const AuthState(status: AuthStatus.unauthenticated),
      initialLocation: Routes.itemsNew_,
    );

    expect(find.text('Welcome back'), findsOneWidget);
    expect(
      currentLocation(tester, find.text('Welcome back')),
      contains('from=%2Fitems%2Fnew'),
    );
  });

  testWidgets('authenticated direct /login redirects to dashboard', (
    tester,
  ) async {
    await pumpRouterApp(
      tester,
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: _authenticatedUser,
      ),
      initialLocation: Routes.login_,
    );

    expect(find.byType(DashboardScreen), findsOneWidget);
    expect(routerLocation(tester), Routes.dashboard_);
  });

  testWidgets('checking session direct /dashboard renders loading', (
    tester,
  ) async {
    await pumpRouterApp(
      tester,
      initialState: const AuthState(status: AuthStatus.checkingSession),
      initialLocation: Routes.dashboard_,
    );

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(routerLocation(tester), startsWith(Routes.loading_));
  });

  testWidgets('checking session resolving to unauthenticated leaves loading', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _RouterTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
      initialState: const AuthState(status: AuthStatus.checkingSession),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...await hoomiAppTestOverrides(),
          authControllerProvider.overrideWith((ref) => controller),
          itemsControllerProvider.overrideWith(
            (ref) => _RouterItemsController(),
          ),
          serverConfigControllerProvider.overrideWith(
            (ref) => _TestServerConfigController('http://localhost:7745'),
          ),
          appRouterInitialLocationProvider.overrideWith(
            (ref) => Routes.dashboard_,
          ),
        ],
        child: const HoomiApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(SplashScreen), findsOneWidget);

    controller.state = const AuthState(status: AuthStatus.unauthenticated);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('two-factor-required direct /dashboard renders 2FA', (
    tester,
  ) async {
    await pumpRouterApp(
      tester,
      initialState: const AuthState(status: AuthStatus.twoFactorRequired),
      initialLocation: Routes.dashboard_,
    );

    expect(find.text('Two-Factor Verification'), findsOneWidget);
  });

  // Cancelling 2FA or signing out of the blocked screen leaves the user
  // unauthenticated on a public auth route; it must fall back to login.
  for (final path in [Routes.verifyTwoFactor_, Routes.blocked_]) {
    testWidgets('unauthenticated direct $path falls back to login', (
      tester,
    ) async {
      await pumpRouterApp(
        tester,
        initialState: const AuthState(status: AuthStatus.unauthenticated),
        initialLocation: path,
      );

      expect(find.text('Welcome back'), findsOneWidget);
    });
  }

  testWidgets('authenticated direct module roots stay put', (tester) async {
    for (final route in [
      Routes.dashboard_,
      Routes.items_,
      Routes.locations_,
      Routes.tags_,
      Routes.trash_,
    ]) {
      await pumpRouterApp(
        tester,
        initialState: const AuthState(
          status: AuthStatus.authenticated,
          user: _authenticatedUser,
        ),
        initialLocation: route,
      );

      expect(routerLocation(tester), route);
    }
  });

  testWidgets('authenticated direct disabled module root explains why', (
    tester,
  ) async {
    await pumpRouterApp(
      tester,
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: _authenticatedUser,
      ),
      initialLocation: Routes.pantryRoot_,
    );

    expect(routerLocation(tester), '${Routes.dashboard_}?moduleOff=pantry');
  });

  testWidgets('unauthenticated direct /expenses/wallets preserves from query', (
    tester,
  ) async {
    // Regression: /expenses/* was missing from the old protected allowlist,
    // so it rendered without a session and never reached login.
    await pumpRouterApp(
      tester,
      initialState: const AuthState(status: AuthStatus.unauthenticated),
      initialLocation: Routes.expensesWallets_,
    );

    expect(find.text('Welcome back'), findsOneWidget);
    expect(routerLocation(tester), contains('from=%2Fexpenses%2Fwallets'));
  });

  testWidgets('authenticated login restores a /trash deep link', (
    tester,
  ) async {
    // /trash was not in the old allowlist, so the restore target was dropped
    // and the user landed on the dashboard instead.
    await pumpRouterApp(
      tester,
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: _authenticatedUser,
      ),
      initialLocation: '${Routes.login_}?from=%2Ftrash',
    );

    expect(routerLocation(tester), Routes.trash_);
  });

  testWidgets(
    'authenticated direct /scan renders scanner screen',
    (tester) async {
      await pumpRouterApp(
        tester,
        initialState: const AuthState(
          status: AuthStatus.authenticated,
          user: _authenticatedUser,
        ),
        initialLocation: Routes.scan_,
      );

      // Glass redesign: the desk scanner (type the code / phone QR).
      expect(find.text('Scan or look up a code'), findsOneWidget);
      expect(currentLocation(tester, find.text('Look Up')), Routes.scan_);
      // Camera scanning follows defaultTargetPlatform (Android in tests); the
      // desk scanner is what desktop/web render.
    },
    variant: TargetPlatformVariant.only(TargetPlatform.linux),
  );

  testWidgets('authenticated direct /locations renders locations screen', (
    tester,
  ) async {
    await pumpRouterApp(
      tester,
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: _authenticatedUser,
      ),
      initialLocation: Routes.locations_,
    );

    expect(find.byType(LocationsScreen), findsOneWidget);
    expect(
      currentLocation(tester, find.byType(LocationsScreen)),
      Routes.locations_,
    );
  });

  testWidgets('authenticated direct /items/new renders create form', (
    tester,
  ) async {
    await pumpRouterApp(
      tester,
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: _authenticatedUser,
      ),
      initialLocation: Routes.itemsNew_,
    );

    expect(find.text('New item'), findsWidgets);
    expect(
      currentLocation(tester, find.text('New item').first),
      Routes.itemsNew_,
    );
  });

  testWidgets('authenticated direct /items/:id renders detail screen', (
    tester,
  ) async {
    await pumpRouterApp(
      tester,
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: _authenticatedUser,
      ),
      initialLocation: Routes.itemsDetail_(id: 'item-1'),
    );

    expect(find.text('Espresso Machine'), findsWidgets);
    expect(
      currentLocation(tester, find.text('Espresso Machine').first),
      Routes.itemsDetail_(id: 'item-1'),
    );
  });
}
