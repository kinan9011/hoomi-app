import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shell/widgets/desk_sidebar.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hoomi_app/app.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/test_database.dart';
import '../../helpers/still_background.dart';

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

class _FakePaymentRepository extends PaymentRepository {
  _FakePaymentRepository() : super(Dio());

  @override
  void initIAP(dynamic notifier) {}

  @override
  Future<SubscriptionStatus> fetchSubscriptionStatus({
    CancelToken? cancelToken,
  }) async {
    return const SubscriptionStatus(
      tier: SubscriptionTier.free,
      isActive: true,
    );
  }

  @override
  void dispose() {}
}

class _AppTestController extends AuthController {
  _AppTestController({
    required super.read,
    required super.tokenStore,
    required AuthState initialState,
  }) {
    state = initialState;
  }

  bool didLogout = false;

  @override
  Future<void> checkSession() async {}

  @override
  Future<void> logout() async {
    didLogout = true;
    state = const AuthState(status: AuthStatus.unauthenticated);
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

class _AuthFlowDashboardController extends DashboardController {
  _AuthFlowDashboardController()
    : super(
        repository: _FakeDashboardRepository(),
        cancelToken: CancelToken(),
      ) {
    state = DashboardState(
      stats: DashboardSection<GroupStatistics>.loaded(
        const GroupStatistics(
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

/// Pre-seeded currencies so the post-auth currencies gate lets the app
/// through to the dashboard without a network fetch.
class _StubCurrenciesController extends CurrenciesController {
  _StubCurrenciesController({required super.prefs})
    : super(repository: SettingsRepository(Dio())) {
    state = const [CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$')];
  }
}

void main() {
  // Without mock values SharedPreferences.getInstance() never completes
  // inside testWidgets' fake-async zone and the first test hangs.
  // Onboarding done, so unauthenticated users land on login, not first-run.
  setUp(() {
    SharedPreferences.setMockInitialValues({
      'onboarding_complete': true,
      'privacy_consent_decided': true,
    });
    stillGlassBackground();
  });

  testWidgets('checking state renders sessionLoading', (tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _AppTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
      initialState: const AuthState(status: AuthStatus.checkingSession),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith((ref) => controller),
          paymentRepositoryProvider.overrideWith(
            (ref) => _FakePaymentRepository(),
          ),
          serverConfigControllerProvider.overrideWith(
            (ref) => _TestServerConfigController('http://localhost:7745'),
          ),
          ...await hoomiAppTestOverrides(),
        ],
        child: const HoomiApp(),
      ),
    );
    await tester.pump();

    expect(find.text('hoomi'), findsOneWidget);

    // Fast-forward fake time to allow the splash timer to complete
    // so the test runner doesn't hang at teardown.
    await tester.pump(const Duration(milliseconds: 1500));
  });

  testWidgets(
    'unauthenticated state renders login and register can be reached',
    (tester) async {
      tester.view.physicalSize = const Size(1200, 2400);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final controller = _AppTestController(
        read: container.read,
        tokenStore: _FakeTokenStore(),
        initialState: const AuthState(status: AuthStatus.unauthenticated),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authControllerProvider.overrideWith((ref) => controller),
            paymentRepositoryProvider.overrideWith(
              (ref) => _FakePaymentRepository(),
            ),
            serverConfigControllerProvider.overrideWith(
              (ref) => _TestServerConfigController('http://localhost:7745'),
            ),
            ...await hoomiAppTestOverrides(),
          ],
          child: const HoomiApp(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Welcome back'), findsOneWidget);
      await tester.tap(find.text('Create Account'));
      await tester.pumpAndSettle();
      expect(find.text('Create your Hoomi account'), findsOneWidget);
    },
  );

  testWidgets('2FA state renders TwoFactorScreen', (tester) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _AppTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
      initialState: const AuthState(status: AuthStatus.twoFactorRequired),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith((ref) => controller),
          paymentRepositoryProvider.overrideWith(
            (ref) => _FakePaymentRepository(),
          ),
          serverConfigControllerProvider.overrideWith(
            (ref) => _TestServerConfigController('http://localhost:7745'),
          ),
          ...await hoomiAppTestOverrides(),
        ],
        child: const HoomiApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Two-Factor Verification'), findsOneWidget);
  });

  testWidgets('authenticated state renders user summary and logout', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    const user = AuthUser(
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
    final controller = _AppTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: user,
      ),
    );
    final dashboardController = _AuthFlowDashboardController();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith((ref) => controller),
          dashboardControllerProvider.overrideWith(
            (ref) => dashboardController,
          ),
          currenciesControllerProvider.overrideWith(
            (ref) => _StubCurrenciesController(
              prefs: ref.watch(sharedPreferencesProvider),
            ),
          ),
          paymentRepositoryProvider.overrideWith(
            (ref) => _FakePaymentRepository(),
          ),
          serverConfigControllerProvider.overrideWith(
            (ref) => _TestServerConfigController('http://localhost:7745'),
          ),
          ...await hoomiAppTestOverrides(),
        ],
        child: const HoomiApp(),
      ),
    );
    // The dashboard keeps ambient animations running, so it never settles;
    // pump a bounded amount of time instead.
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    // The authenticated shell is up (the desktop sidebar is visible).
    expect(find.text('Items'), findsWidgets);

    // Sign Out lives in More (the sidebar's "Settings" row) and asks for
    // confirmation.
    await tester.tap(
      find.descendant(
        of: find.byType(DeskSidebar),
        matching: find.text('Settings'),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    // Scroll the tile clear of the bottom navigation bar before tapping.
    // The More list, not the sidebar's.
    // Pinned by widget: lazily built rows scroll 'Members' out of the tree.
    final moreList = find.byWidget(
      tester.widget<Scrollable>(
        find
            .ancestor(
              of: find.text('Members'),
              matching: find.byType(Scrollable),
            )
            .first,
      ),
    );
    await tester.scrollUntilVisible(
      find.text('Sign Out'),
      200,
      scrollable: moreList,
    );
    await tester.drag(moreList, const Offset(0, -300));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(find.text('Sign Out'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    // Confirm in the sheet: its destructive button reuses the 'Sign Out' label.
    await tester.tap(find.text('Sign Out').last);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    expect(controller.didLogout, isTrue);
    expect(find.text('Welcome back'), findsOneWidget);
  });
}
