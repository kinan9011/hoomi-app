import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_upcoming_provider.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/dashboard/ui/dashboard_screen.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';
import 'package:hoomi_app/features/settings/controllers/collection_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

import '../helpers/screen_matrix.dart';

/// Free tier, never touches the network — every [SubscriptionGuard]'d
/// section then renders its upgrade prompt instead of building the real
/// (network-backed) child, keeping this test hermetic. Copied verbatim from
/// test/features/dashboard/dashboard_screen_test.dart.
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

/// Exercises the upcoming strip's chips (long title, Today label) across
/// the whole width/RTL/text-scale matrix.
List<UpcomingEvent> _upcoming() => [
  UpcomingEvent(
    date: DateTime.now(),
    title: 'Annual boiler service with a long descriptive title',
    icon: Icons.build_outlined,
    route: Routes.maintenance_,
  ),
  UpcomingEvent(
    date: DateTime.now().add(const Duration(days: 2)),
    title: 'Streaming renewal',
    icon: Icons.subscriptions_outlined,
    route: Routes.items_,
  ),
];

final _loadedState = DashboardState(
  stats: DashboardSection<GroupStatistics>.loaded(_stats),
  recentItems: DashboardSection<List<RecentDashboardItem>>.loaded(_recentItems),
  maintenanceAlerts: DashboardSection<List<MaintenanceAlert>>.loaded(_alerts),
);

void main() {
  testWidgets(
    'DashboardScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      SharedPreferences.setMockInitialValues(const {});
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

      final overrides = <Override>[
        authControllerProvider.overrideWith((ref) => authController),
        dashboardControllerProvider.overrideWith(
          (ref) => _ScreenDashboardController(initialState: _loadedState),
        ),
        collectionControllerProvider.overrideWith(
          (ref) => _FakeCollectionController(
            initialState: const CollectionState(
              groupInfo: AsyncData(
                GroupInfo(id: 'group-1', name: 'Test Group', currency: 'USD'),
              ),
              isSaving: false,
            ),
          ),
        ),
        sharedPreferencesProvider.overrideWithValue(prefs),
        subscriptionStatusNotifierProvider.overrideWith(
          (ref) => _FreeSubscriptionStatusNotifier(),
        ),
        dashboardUpcomingProvider.overrideWith((ref) async => _upcoming()),
        enabledModulesProvider.overrideWithValue(
          HoomiModule.values.map((m) => m.id).toSet(),
        ),
      ];

      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const DashboardScreen(),
        overrides: overrides,
        settle: false,
        // Plus the two-column desktop layout (and the 3-column gate).
        widths: const [...kMatrixWidths, 1200, 1600],
      );
    },
  );

  testWidgets(
    'DashboardScreen meets tap-target and label guidelines at 390 and 1200/en',
    (tester) async {
      SharedPreferences.setMockInitialValues(const {});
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

      final overrides = <Override>[
        authControllerProvider.overrideWith((ref) => authController),
        dashboardControllerProvider.overrideWith(
          (ref) => _ScreenDashboardController(initialState: _loadedState),
        ),
        collectionControllerProvider.overrideWith(
          (ref) => _FakeCollectionController(
            initialState: const CollectionState(
              groupInfo: AsyncData(
                GroupInfo(id: 'group-1', name: 'Test Group', currency: 'USD'),
              ),
              isSaving: false,
            ),
          ),
        ),
        sharedPreferencesProvider.overrideWithValue(prefs),
        subscriptionStatusNotifierProvider.overrideWith(
          (ref) => _FreeSubscriptionStatusNotifier(),
        ),
        dashboardUpcomingProvider.overrideWith((ref) async => _upcoming()),
        enabledModulesProvider.overrideWithValue(
          HoomiModule.values.map((m) => m.id).toSet(),
        ),
      ];

      await pumpScreenAt(
        tester,
        screenBuilder: () => const DashboardScreen(),
        overrides: overrides,
        settle: false,
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));

      // Same checks in the two-column layout.
      await pumpScreenAt(
        tester,
        screenBuilder: () => const DashboardScreen(),
        overrides: overrides,
        settle: false,
        width: 1200,
        locale: kMatrixLocaleEn,
      );
      expect(find.byKey(const ValueKey('dashboard-masonry')), findsOneWidget);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
