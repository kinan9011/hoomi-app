import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/app.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/data/preferences_api.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _FakeRepository extends AuthRepository {
  _FakeRepository() : super(Dio());
}

class _FakeDashboardRepository extends DashboardRepository {
  _FakeDashboardRepository() : super(Dio());
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _FakePaymentRepository extends PaymentRepository {
  _FakePaymentRepository() : super(Dio());

  @override
  void initIAP(dynamic notifier) {}

  @override
  Future<SubscriptionStatus> fetchSubscriptionStatus({
    CancelToken? cancelToken,
  }) async {
    return const SubscriptionStatus(
      tier: SubscriptionTier.premium,
      isActive: true,
    );
  }

  @override
  void dispose() {}
}

class _FakeSettingsRepository extends SettingsRepository {
  _FakeSettingsRepository() : super(Dio());

  @override
  Future<AuthUser> fetchProfile({CancelToken? cancelToken}) async =>
      _authenticatedUser;

  @override
  Future<AuthUser> updateProfile(
    UserUpdateRequest request, {
    CancelToken? cancelToken,
  }) async {
    return _authenticatedUser;
  }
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
    : super(_FakeServerPreferencesStore(), '') {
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

class _ShellTestController extends AuthController {
  _ShellTestController({required super.read, required super.tokenStore}) {
    state = const AuthState(
      status: AuthStatus.authenticated,
      user: _authenticatedUser,
    );
  }

  @override
  Future<void> checkSession() async {}
}

class _ShellDashboardController extends DashboardController {
  _ShellDashboardController()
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

class _ShellItemsController extends ItemsController {
  _ShellItemsController()
    : super(repository: _FakeItemsRepository(), cancelToken: CancelToken()) {
    state = ItemsState(
      query: const ItemsQuery(),
      items: const <ItemSummary>[],
      total: 0,
      status: ItemsStatus.empty,
      isRefreshing: false,
      isLoadingMore: false,
      selectedItemIds: const <String>{},
      bulkEditStatus: BulkEditStatus.idle,
      viewMode: ItemsViewMode.grid,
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
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    SharedPreferences.setMockInitialValues({'onboarding_complete': true});
    prefs = await SharedPreferences.getInstance();
  });

  Future<void> pumpShellApp(
    WidgetTester tester, {
    required double width,
    String initialLocation = Routes.dashboard_,
  }) async {
    tester.view.physicalSize = Size(width, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _ShellTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );
    final dashboardController = _ShellDashboardController();
    final itemsController = _ShellItemsController();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith((ref) => controller),
          dashboardControllerProvider.overrideWith(
            (ref) => dashboardController,
          ),
          itemsControllerProvider.overrideWith((ref) => itemsController),
          paymentRepositoryProvider.overrideWith(
            (ref) => _FakePaymentRepository(),
          ),
          settingsRepositoryProvider.overrideWith(
            (ref) => _FakeSettingsRepository(),
          ),
          serverConfigControllerProvider.overrideWith(
            (ref) => _TestServerConfigController('http://localhost:7745'),
          ),
          appRouterInitialLocationProvider.overrideWith(
            (ref) => initialLocation,
          ),
          // ponytail: shell tests need every module visible so drawer/sidebar
          // assertions still cover all showInDrawer entries.
          preferencesControllerProvider.overrideWith(
            (ref) => _ShellAllModulesPrefs(),
          ),
          currenciesControllerProvider.overrideWith(
            (ref) => _StubCurrenciesController(prefs: prefs),
          ),
        ],
        child: const HoomiApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  String currentLocation(WidgetTester tester, Finder finder) {
    final context = tester.element(finder);
    return GoRouter.of(context).routeInformationProvider.value.uri.path;
  }

  testWidgets('390 width renders bottom bar and module drawer button', (
    tester,
  ) async {
    await pumpShellApp(tester, width: 390);

    expect(find.byType(InkWell), findsWidgets);
    expect(find.byTooltip('Open Module Drawer'), findsOneWidget);
  });

  testWidgets('700 width renders NavigationRail and module drawer button', (
    tester,
  ) async {
    await pumpShellApp(tester, width: 700);

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byTooltip('Open Module Drawer'), findsOneWidget);
  });

  testWidgets(
    '700 width on a primary route outside the 4-tab set does not throw',
    (tester) async {
      await pumpShellApp(tester, width: 700, initialLocation: Routes.settings_);

      expect(find.byType(NavigationRail), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('1200 width renders desktop sidebar without drawer button', (
    tester,
  ) async {
    await pumpShellApp(tester, width: 1200);

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Items'), findsOneWidget);
    expect(find.text('Pantry'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Sign Out'), findsOneWidget);
    expect(find.byTooltip('Open Module Drawer'), findsNothing);
  });

  testWidgets('tapping primary destinations switches route content', (
    tester,
  ) async {
    await pumpShellApp(tester, width: 390);

    await tester.tap(find.text('Items'));
    await tester.pumpAndSettle();

    expect(find.text('Inventory'), findsOneWidget);
    expect(currentLocation(tester, find.text('Inventory')), '/items');

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    final profileTitle = find.widgetWithText(AppBar, 'Profile');
    expect(profileTitle, findsOneWidget);
    expect(currentLocation(tester, profileTitle), '/profile');
  });

  testWidgets('compact /dashboard renders shell AppBar + bottom bar', (
    tester,
  ) async {
    await pumpShellApp(tester, width: 390);

    expect(find.byTooltip('Open Module Drawer'), findsOneWidget);
    expect(find.text('Scan'), findsOneWidget);
  });

  testWidgets('compact /items shows drawer button + keeps bottom bar', (
    tester,
  ) async {
    await pumpShellApp(tester, width: 390, initialLocation: Routes.items_);

    // Phase 140 fix: /items has fullscreen:true, showDrawer:true — drawer
    // button must render so the screen's own AppBar can call openDrawer().
    expect(find.byTooltip('Open Module Drawer'), findsOneWidget);
    expect(find.text('Scan'), findsOneWidget);
    expect(find.text('Inventory'), findsOneWidget);
  });

  testWidgets('compact /settings shows drawer button (no bottom bar)', (
    tester,
  ) async {
    await pumpShellApp(tester, width: 390, initialLocation: Routes.settings_);

    // Phase 140 fix: /settings has fullscreen:true, showDrawer:true.
    expect(find.byTooltip('Open Module Drawer'), findsOneWidget);
    expect(find.text('Scan'), findsNothing);
  });

  testWidgets('compact /profile hides shell AppBar and bottom bar', (
    tester,
  ) async {
    await pumpShellApp(
      tester,
      width: 390,
      initialLocation: Routes.profileRoot_,
    );

    expect(find.byTooltip('Open Module Drawer'), findsNothing);
    expect(find.text('Scan'), findsNothing);
  });

  testWidgets('compact /locations hides shell AppBar but keeps bottom bar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _ShellTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith((ref) => controller),
          dashboardControllerProvider.overrideWith(
            (ref) => _ShellDashboardController(),
          ),
          itemsControllerProvider.overrideWith(
            (ref) => _ShellItemsController(),
          ),
          paymentRepositoryProvider.overrideWith(
            (ref) => _FakePaymentRepository(),
          ),
          settingsRepositoryProvider.overrideWith(
            (ref) => _FakeSettingsRepository(),
          ),
          serverConfigControllerProvider.overrideWith(
            (ref) => _TestServerConfigController('http://localhost:7745'),
          ),
          appRouterInitialLocationProvider.overrideWith(
            (ref) => Routes.locations_,
          ),
          currenciesControllerProvider.overrideWith(
            (ref) => _StubCurrenciesController(prefs: prefs),
          ),
        ],
        child: const HoomiApp(),
      ),
    );
    // Locations screen keeps loading — only pump enough frames to lay out
    // chrome, do not settle (which would wait for the in-flight network).
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));

    // Phase 140 fix: /locations has fullscreen:true, showDrawer:true.
    expect(find.byTooltip('Open Module Drawer'), findsOneWidget);
    expect(find.text('Scan'), findsOneWidget);
  });
}

/// Preferences stub that flags every HoomiModule as opted-in, so the
/// drawer/sidebar renders the full set of showInDrawer entries.
class _ShellAllModulesPrefs extends PreferencesController {
  _ShellAllModulesPrefs() : super(_ShellAllModulesRepo()) {
    state = const UserPreferences(
      locale: 'en',
      currency: 'USD',
      enabledModules: <String>[
        'printing',
        'utilities',
        'expenses',
        'subscriptionTracker',
        'maintenance',
        'reports',
        'calendar',
        'templates',
        'food',
        'supplies',
        'shopping',
        'recipes',
      ],
    );
  }
}

class _ShellAllModulesRepo extends PreferencesRepository {
  _ShellAllModulesRepo() : super(_ShellAllModulesApi());
}

class _ShellAllModulesApi extends PreferencesApi {
  _ShellAllModulesApi() : super(Dio());
}
