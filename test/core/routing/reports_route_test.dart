import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import '../../helpers/test_database.dart';
import 'package:hoomi_app/app.dart';
import 'package:hoomi_app/core/api/dio_provider.dart';
import 'package:hoomi_app/core/env.dart';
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
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/reports/ui/reports_screen.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:dio/dio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/still_background.dart';

// ---------------------------------------------------------------------------
// Mocktail fakes — avoid FlutterSecureStorage construction
// ---------------------------------------------------------------------------

class _MockAuthTokenStore extends Mock implements AuthTokenStore {}

// ---------------------------------------------------------------------------
// Stub controllers
// ---------------------------------------------------------------------------

class _StubCurrenciesController extends CurrenciesController {
  _StubCurrenciesController({required super.prefs})
    : super(repository: _StubCurrenciesSettingsRepository()) {
    state = const [CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$')];
  }
}

class _StubCurrenciesSettingsRepository extends Mock
    implements SettingsRepository {}

class _StubAuthController extends AuthController {
  _StubAuthController({required super.read, required AuthState initialState})
    : super(tokenStore: _MockAuthTokenStore()) {
    state = initialState;
  }

  @override
  Future<void> checkSession() async {}
}

class _StubDashboardController extends DashboardController {
  _StubDashboardController()
    : super(
        repository: _NullDashboardRepository(),
        cancelToken: CancelToken(),
      ) {
    state = DashboardState(
      stats: DashboardSection<GroupStatistics>.loaded(
        GroupStatistics(
          totalUsers: 0,
          totalItems: 0,
          totalLocations: 0,
          totalTags: 0,
          totalItemPrice: 0,
          totalWithWarranty: 0,
        ),
      ),
      recentItems: DashboardSection<List<RecentDashboardItem>>.loaded(const []),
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

class _NullDashboardRepository extends DashboardRepository {
  _NullDashboardRepository() : super(Dio());
}

class _NullItemsRepositoryImpl extends ItemsRepository {
  _NullItemsRepositoryImpl() : super(Dio());
}

class _StubItemsController extends ItemsController {
  _StubItemsController()
    : super(
        repository: _NullItemsRepositoryImpl(),
        cancelToken: CancelToken(),
      ) {
    state = const ItemsState.initial();
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _StubTaxonomyController extends TaxonomyController {
  _StubTaxonomyController()
    : super(
        locationsRepository: _NullLocationsRepository(),
        tagsRepository: _NullTagsRepository(),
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

class _NullLocationsRepository extends LocationsRepository {
  _NullLocationsRepository() : super(Dio());
}

class _NullTagsRepository extends TagsRepository {
  _NullTagsRepository() : super(Dio());
}

// ---------------------------------------------------------------------------
// Authenticated user fixture
// ---------------------------------------------------------------------------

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
  permissions: <String>['reports:view'],
  groupRole: '',
);

// ---------------------------------------------------------------------------
// RPT-05
// ---------------------------------------------------------------------------

void main() {
  late SharedPreferences prefs;

  setUp(() async {
    stillGlassBackground();
    SharedPreferences.setMockInitialValues({
      'onboarding_complete': true, 'privacy_consent_decided': true,
      // Reports is an optional, device-local module.
      Env.keyEnabledModules: <String>['reports'],
    });
    prefs = await SharedPreferences.getInstance();
  });

  testWidgets('RPT-05: /reports route resolves to ReportsScreen', (
    tester,
  ) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();

    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    final authController = _StubAuthController(
      read: container.read,
      initialState: const AuthState(
        status: AuthStatus.authenticated,
        user: _authenticatedUser,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          ...await hoomiAppTestOverrides(),
          // The screen loads analytics; keep it off the auth interceptor.
          dioProvider.overrideWith((ref) => Dio()),
          authControllerProvider.overrideWith((ref) => authController),
          dashboardControllerProvider.overrideWith(
            (ref) => _StubDashboardController(),
          ),
          itemsRepositoryProvider.overrideWith(
            (ref) => _NullItemsRepositoryImpl(),
          ),
          itemsControllerProvider.overrideWith((ref) => _StubItemsController()),
          taxonomyControllerProvider.overrideWith(
            (ref) => _StubTaxonomyController(),
          ),
          appRouterInitialLocationProvider.overrideWith(
            (ref) => Routes.reports_,
          ),
          currenciesControllerProvider.overrideWith(
            (ref) => _StubCurrenciesController(prefs: prefs),
          ),
        ],
        child: const KeyedSubtree(key: ValueKey('/reports'), child: HoomiApp()),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(ReportsScreen), findsOneWidget);
  });
}
