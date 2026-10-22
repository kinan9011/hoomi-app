import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hoomi_app/app.dart';
import 'package:hoomi_app/features/dashboard/ui/dashboard_screen.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:dio/dio.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/features/notifications/controllers/notifications_controller.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/settings/controllers/collection_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart'
    show sharedPreferencesProvider;
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/_shared/enabled_modules_store.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_draft_store.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:mocktail/mocktail.dart';

import 'helpers/test_database.dart';
import 'helpers/still_background.dart';

class _StubCurrenciesController extends CurrenciesController {
  _StubCurrenciesController({required SharedPreferences prefs})
    : super(repository: _FakeSettingsRepository(), prefs: prefs) {
    state = const [CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$')];
  }
}

class _FakeSettingsRepository extends Mock implements SettingsRepository {}

class _StubPreferencesController extends PreferencesController {
  _StubPreferencesController() : super(_MockPreferencesRepository());

  @override
  Future<void> load() async {}
}

class _MockPreferencesRepository extends Mock
    implements PreferencesRepository {}

class _StubEnabledModulesController extends EnabledModulesController {
  _StubEnabledModulesController() : super(const EnabledModulesStore());

  @override
  Future<void> backfillFromServerPrefs(Iterable<String> fromServer) async {}
}

class _StubOnboardingDraftStore extends OnboardingDraftStore {
  const _StubOnboardingDraftStore();

  @override
  Future<UserPreferences?> read() async => null;
}

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _FakeDashboardRepository extends DashboardRepository {
  _FakeDashboardRepository() : super(Dio());
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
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
    : super(_FakeServerPreferencesStore(), url);
}

class _SmokeAuthController extends AuthController {
  _SmokeAuthController({
    required super.read,
    required super.tokenStore,
    required AuthState initialState,
  }) {
    state = initialState;
  }

  @override
  Future<void> checkSession() async {}
}

class _SmokeDashboardController extends DashboardController {
  _SmokeDashboardController()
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

class _SmokeItemsController extends ItemsController {
  _SmokeItemsController()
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

class _SmokeCollectionController extends CollectionController {
  _SmokeCollectionController()
    : super(repository: SettingsRepository(Dio()), cancelToken: CancelToken()) {
    state = const CollectionState(
      groupInfo: AsyncData(
        GroupInfo(id: 'g-1', name: 'Test Group', currency: 'USD'),
      ),
      isSaving: false,
    );
  }

  @override
  Future<void> load() async {}
}

class _SmokeNotificationsController extends NotificationsController {
  _SmokeNotificationsController()
    : super(
        repository: NotificationsRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = const NotificationsState(
      notifications: AsyncData([]),
      currentPage: 1,
      hasMore: false,
      isLoadingMore: false,
      unreadCount: 0,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> fetchUnreadCount() async {}
}

const _authenticatedUser = AuthUser(
  id: 'user-1',
  name: 'Test User',
  email: 'user@example.com',
  isSuperuser: false,
  isBlocked: false,
  defaultGroupId: 'group-1',
  groupIds: <String>[],
  isOwner: false,
  oidcIssuer: null,
  oidcSubject: null,
  permissions: <String>[],
  groupRole: '',
);

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'privacy_consent_decided': true});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  Future<void> pumpApp(
    WidgetTester tester, {
    required AuthState initialState,
    Size size = const Size(390, 844),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _SmokeAuthController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
      initialState: initialState,
    );
    final dashboardController = _SmokeDashboardController();
    final itemsController = _SmokeItemsController();
    final collectionController = _SmokeCollectionController();
    final notificationsController = _SmokeNotificationsController();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...await hoomiAppTestOverrides(),
          authControllerProvider.overrideWith((ref) => controller),
          dashboardControllerProvider.overrideWith(
            (ref) => dashboardController,
          ),
          itemsControllerProvider.overrideWith((ref) => itemsController),
          serverConfigControllerProvider.overrideWith(
            (ref) => _TestServerConfigController('http://localhost:7745'),
          ),
          appRouterInitialLocationProvider.overrideWith(
            (ref) => Routes.dashboard_,
          ),
          dioProvider.overrideWith((ref) => Dio()),
          collectionControllerProvider.overrideWith(
            (ref) => collectionController,
          ),
          notificationsControllerProvider.overrideWith(
            (ref) => notificationsController,
          ),
          currenciesControllerProvider.overrideWith(
            (ref) => _StubCurrenciesController(prefs: prefs),
          ),
          preferencesControllerProvider.overrideWith(
            (_) => _StubPreferencesController(),
          ),
          enabledModulesControllerProvider.overrideWith(
            (_) => _StubEnabledModulesController(),
          ),
          onboardingDraftStoreProvider.overrideWithValue(
            const _StubOnboardingDraftStore(),
          ),
          sharedPreferencesProvider.overrideWithValue(prefs),
        ],
        child: const HoomiApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('renders localized login screen', (tester) async {
    await pumpApp(
      tester,
      initialState: const AuthState(status: AuthStatus.unauthenticated),
    );

    expect(find.text('Welcome back'), findsWidgets);
    expect(find.text('Sign In to Hoomi'), findsWidgets);
  });

  testWidgets('authenticated boot renders dashboard content', (tester) async {
    SharedPreferences.setMockInitialValues({'privacy_consent_decided': true});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    await pumpApp(
      tester,
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: _authenticatedUser,
      ),
    );

    expect(find.byType(DashboardScreen), findsOneWidget);
  });

  testWidgets('authenticated app navigates to Items from primary navigation', (
    tester,
  ) async {
    stillGlassBackground();
    SharedPreferences.setMockInitialValues({'privacy_consent_decided': true});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    await pumpApp(
      tester,
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: _authenticatedUser,
      ),
    );

    // Items is a fixed drawer row (D2: the bar holds the user's shortcuts,
    // Rooms / Pantry / Shopping by default).
    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    // Home also has an Items app tile; tap the drawer row.
    await tester.tap(
      find.descendant(of: find.byType(Drawer), matching: find.text('Items')),
    );
    await tester.pumpAndSettle();

    final router = ProviderScope.containerOf(
      tester.element(find.byType(HoomiApp)),
    ).read(goRouterProvider);
    expect(router.routeInformationProvider.value.uri.path, Routes.items_);
  });
}
