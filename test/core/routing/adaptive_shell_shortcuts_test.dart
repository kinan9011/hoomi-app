import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import '../../helpers/test_database.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/app.dart';
import 'package:flutter/services.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/websocket/websocket_service.dart';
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
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/search/ui/global_search_overlay.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import '../../helpers/still_background.dart';

// --- Fakes (mirror adaptive_shell_test.dart patterns) ---

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(FlutterSecureStorage());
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
          name: 'Test Item',
          quantity: 1,
          purchasePrice: 100,
          insuranceValue: 100,
          createdAt: DateTime.parse('2026-05-01T00:00:00.000Z'),
          updatedAt: DateTime.parse('2026-05-01T00:00:00.000Z'),
        ),
      ]),
      maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded(
        const [],
      ),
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

/// A fake WebSocket service that does nothing but exposes a connectionState.
class _FakeWebSocketService extends WebSocketService {
  _FakeWebSocketService() : super(baseUrl: 'http://localhost', token: 'fake') {
    connectionState.value = WsConnectionState.connected;
  }

  @override
  void connect() {}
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
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    SharedPreferences.setMockInitialValues({
      'onboarding_complete': true,
      'privacy_consent_decided': true,
    });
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
    final fakeWsService = _FakeWebSocketService();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...await hoomiAppTestOverrides(),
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
          webSocketServiceProvider.overrideWithValue(fakeWsService),
          currenciesControllerProvider.overrideWith(
            (ref) => _StubCurrenciesController(prefs: prefs),
          ),
        ],
        child: const HoomiApp(),
      ),
    );
    await tester.pumpAndSettle();
  }

  group('AdaptiveShell search icon', () {
    testWidgets('KB-01: search icon is rendered in compact app bar', (
      tester,
    ) async {
      await pumpShellApp(tester, width: 390);

      expect(find.byIcon(Icons.search_rounded), findsOneWidget);
    });

    testWidgets('KB-01: search icon is rendered in medium app bar', (
      tester,
    ) async {
      await pumpShellApp(tester, width: 700);

      expect(find.byIcon(Icons.search_rounded), findsOneWidget);
    });

    testWidgets('KB-01: search icon is rendered in expanded sidebar', (
      tester,
    ) async {
      await pumpShellApp(tester, width: 1200);

      expect(find.byIcon(Icons.search_rounded), findsOneWidget);
    });
  });

  group('AdaptiveShell keyboard shortcut tooltips', () {
    testWidgets('KB-03: search pill shows the Ctrl K hint on Linux desktop', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;

      await pumpShellApp(tester, width: 1200);

      // On Linux desktop the search pill shows the "Ctrl K" hint.
      expect(find.text('Ctrl K'), findsOneWidget);
      expect(find.text('Search anything'), findsOneWidget);

      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('KB-04: search pill uses the ⌘K hint on macOS desktop', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;

      await pumpShellApp(tester, width: 1200);

      expect(find.text('⌘K'), findsOneWidget);

      debugDefaultTargetPlatformOverride = null;
    });
  });

  group('AdaptiveShell desktop keyboard shortcuts', () {
    Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(key);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pumpAndSettle();
    }

    testWidgets('Ctrl+N opens quick add on desktop', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      // Quick add needs at least one entry; Pantry gives "Food".
      SharedPreferences.setMockInitialValues({
        'onboarding_complete': true,
        'privacy_consent_decided': true,
        Env.keyEnabledModules: <String>['food'],
      });

      await pumpShellApp(tester, width: 1200);
      await press(tester, LogicalKeyboardKey.keyN);

      expect(find.text('What do you want to add?'), findsOneWidget);
      expect(find.text('Food'), findsWidgets);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Ctrl+K and Ctrl+F open search', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);

      await pumpShellApp(tester, width: 1200);
      for (final key in [LogicalKeyboardKey.keyK, LogicalKeyboardKey.keyF]) {
        await press(tester, key);
        expect(find.byType(GlobalSearchOverlay), findsOneWidget);
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        expect(find.byType(GlobalSearchOverlay), findsNothing);
      }
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Ctrl+/ opens the shortcuts help', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);

      await pumpShellApp(tester, width: 1200);
      await press(tester, LogicalKeyboardKey.slash);

      expect(find.text('Keyboard Shortcuts'), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });
  });
}
