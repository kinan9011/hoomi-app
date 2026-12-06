import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import '../../helpers/test_database.dart';
import 'package:hoomi_app/app.dart';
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
import 'package:hoomi_app/features/settings/controllers/roles_controller.dart';
import 'package:hoomi_app/features/settings/controllers/notifiers_controller.dart';
import 'package:hoomi_app/features/settings/controllers/shares_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/ui/roles_screen.dart';
import 'package:hoomi_app/features/settings/ui/notifiers_screen.dart';
import 'package:hoomi_app/features/settings/ui/shares_screen.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:dio/dio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../helpers/still_background.dart';

class _MockAuthTokenStore extends Mock implements AuthTokenStore {}

class _MockSettingsRepository extends Mock implements SettingsRepository {}

class _StubCurrenciesController extends CurrenciesController {
  _StubCurrenciesController({required super.prefs})
    : super(repository: _MockSettingsRepository()) {
    state = const [CurrencyDto(code: 'USD', name: 'US Dollar', symbol: r'$')];
  }
}

class _StubAuthController extends AuthController {
  _StubAuthController({required super.read, required AuthState initialState})
    : super(tokenStore: _MockAuthTokenStore()) {
    state = initialState;
  }

  @override
  Future<void> checkSession() async {}
}

class _NullDashboardRepository extends DashboardRepository {
  _NullDashboardRepository() : super(Dio());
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

class _NullLocationsRepository extends LocationsRepository {
  _NullLocationsRepository() : super(Dio());
}

class _NullTagsRepository extends TagsRepository {
  _NullTagsRepository() : super(Dio());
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

  group('Settings Roles Routes', () {
    testWidgets('RTE-02: navigating to /settings/roles renders RolesScreen', (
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
      final mockSettingsRepo = _MockSettingsRepository();
      when(
        () =>
            mockSettingsRepo.fetchRoles(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => []);
      when(
        () => mockSettingsRepo.fetchPermissions(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => []);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...await hoomiAppTestOverrides(),
            authControllerProvider.overrideWith((ref) => authController),
            dashboardControllerProvider.overrideWith(
              (ref) => _StubDashboardController(),
            ),
            itemsRepositoryProvider.overrideWith(
              (ref) => _NullItemsRepositoryImpl(),
            ),
            itemsControllerProvider.overrideWith(
              (ref) => _StubItemsController(),
            ),
            taxonomyControllerProvider.overrideWith(
              (ref) => _StubTaxonomyController(),
            ),
            appRouterInitialLocationProvider.overrideWith(
              (ref) => Routes.settingsRoles_,
            ),
            rolesControllerProvider.overrideWith(
              (ref) => RolesController(
                repository: mockSettingsRepo,
                cancelToken: CancelToken(),
              ),
            ),
            currenciesControllerProvider.overrideWith(
              (ref) => _StubCurrenciesController(prefs: prefs),
            ),
          ],
          child: const KeyedSubtree(
            key: ValueKey('/settings/roles'),
            child: HoomiApp(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(RolesScreen), findsOneWidget);
    });

    testWidgets(
      'RTE-03: navigating to /settings/notifiers renders NotifiersScreen',
      (tester) async {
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
        final mockSettingsRepo = _MockSettingsRepository();
        when(
          () => mockSettingsRepo.fetchNotifiers(
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => []);

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              ...await hoomiAppTestOverrides(),
              authControllerProvider.overrideWith((ref) => authController),
              dashboardControllerProvider.overrideWith(
                (ref) => _StubDashboardController(),
              ),
              itemsRepositoryProvider.overrideWith(
                (ref) => _NullItemsRepositoryImpl(),
              ),
              itemsControllerProvider.overrideWith(
                (ref) => _StubItemsController(),
              ),
              taxonomyControllerProvider.overrideWith(
                (ref) => _StubTaxonomyController(),
              ),
              appRouterInitialLocationProvider.overrideWith(
                (ref) => Routes.settingsNotifiers_,
              ),
              notifiersControllerProvider.overrideWith(
                (ref) => NotifiersController(
                  repository: mockSettingsRepo,
                  cancelToken: CancelToken(),
                ),
              ),
              currenciesControllerProvider.overrideWith(
                (ref) => _StubCurrenciesController(prefs: prefs),
              ),
            ],
            child: const KeyedSubtree(
              key: ValueKey('/settings/notifiers'),
              child: HoomiApp(),
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));

        expect(find.byType(NotifiersScreen), findsOneWidget);
      },
    );

    testWidgets('RTE-04: navigating to /settings/shares renders SharesScreen', (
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
      final mockSettingsRepo = _MockSettingsRepository();
      when(
        () => mockSettingsRepo.fetchShares(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => []);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ...await hoomiAppTestOverrides(),
            authControllerProvider.overrideWith((ref) => authController),
            dashboardControllerProvider.overrideWith(
              (ref) => _StubDashboardController(),
            ),
            itemsRepositoryProvider.overrideWith(
              (ref) => _NullItemsRepositoryImpl(),
            ),
            itemsControllerProvider.overrideWith(
              (ref) => _StubItemsController(),
            ),
            taxonomyControllerProvider.overrideWith(
              (ref) => _StubTaxonomyController(),
            ),
            appRouterInitialLocationProvider.overrideWith(
              (ref) => Routes.settingsShares_,
            ),
            sharesControllerProvider.overrideWith(
              (ref) => SharesController(
                repository: mockSettingsRepo,
                cancelToken: CancelToken(),
              ),
            ),
            currenciesControllerProvider.overrideWith(
              (ref) => _StubCurrenciesController(prefs: prefs),
            ),
          ],
          child: const KeyedSubtree(
            key: ValueKey('/settings/shares'),
            child: HoomiApp(),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.byType(SharesScreen), findsOneWidget);
    });
  });
}
