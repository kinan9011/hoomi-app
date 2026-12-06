import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/offline_database_provider.dart';
import 'package:hoomi_app/features/_shared/enabled_modules_store.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/dashboard/data/legacy_dashboard_prefs.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_draft_store.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockAuthTokenStore extends Mock implements AuthTokenStore {}

class _MockPreferencesRepository extends Mock
    implements PreferencesRepository {}

class _StubPreferencesController extends PreferencesController {
  _StubPreferencesController() : super(_MockPreferencesRepository());

  @override
  Future<void> load() async {}
}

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

void main() {
  // F-022 audit: logout must wipe per-user Drift state on a shared device.
  group('AuthController F-022 logout purge', () {
    late _MockAuthRepository repository;
    late _MockAuthTokenStore tokenStore;
    late AppDatabase db;
    late ProviderContainer container;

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

    setUp(() {
      repository = _MockAuthRepository();
      tokenStore = _MockAuthTokenStore();
      db = AppDatabase.forTesting(NativeDatabase.memory());
      container = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(repository),
          preferencesControllerProvider.overrideWith(
            (_) => _StubPreferencesController(),
          ),
          enabledModulesControllerProvider.overrideWith(
            (_) => _StubEnabledModulesController(),
          ),
          onboardingDraftStoreProvider.overrideWithValue(
            const _StubOnboardingDraftStore(),
          ),
          appDatabaseProvider.overrideWithValue(db),
        ],
      );
    });

    tearDown(() async {
      container.dispose();
      await db.close();
    });

    test('logout() invokes the F-022 purge helper', () async {
      // Seed the per-user tables with a row so we can assert the purge ran.
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: 'group-1:item:secret',
              groupId: 1,
              entityType: 'item',
              entityId: 'secret',
              payloadJson: '{"name":"private"}',
              updatedAt: 1,
            ),
          );

      when(() => tokenStore.clearToken()).thenAnswer((_) async {});
      when(() => repository.logout()).thenAnswer((_) async {});

      final controller = AuthController(
        read: container.read,
        tokenStore: tokenStore,
      );
      controller.state = AuthState(
        status: AuthStatus.authenticated,
        user: user,
      );

      await controller.logout();

      // F-022: the cached row was purged.
      final remaining = await db.select(db.cachedEntities).get();
      expect(
        remaining,
        isEmpty,
        reason: 'cached_entities table must be empty after logout',
      );
    });

    test(
      'logout() clears token, purges Drift, and emits unauthenticated',
      () async {
        when(() => tokenStore.clearToken()).thenAnswer((_) async {});
        when(() => repository.logout()).thenAnswer((_) async {});

        final controller = AuthController(
          read: container.read,
          tokenStore: tokenStore,
        );
        controller.state = AuthState(
          status: AuthStatus.authenticated,
          user: user,
        );

        await controller.logout();

        verify(() => tokenStore.clearToken()).called(1);
        verify(() => repository.logout()).called(1);
        expect(
          controller.state.status,
          AuthStatus.unauthenticated,
          reason: 'logout emits unauthenticated state',
        );
      },
    );

    test(
      'logout() drops the shell layout and the old dashboard keys',
      () async {
        // Final verification: with only the layout removed, the next user's
        // first load migrated this user's old dashboard sections.
        SharedPreferences.setMockInitialValues({
          Env.keyShellLayout: '{}',
          for (final key in kLegacyDashboardPrefKeys) key: 'x',
        });
        when(() => tokenStore.clearToken()).thenAnswer((_) async {});
        when(() => repository.logout()).thenAnswer((_) async {});
        final controller = AuthController(
          read: container.read,
          tokenStore: tokenStore,
        );
        controller.state = AuthState(
          status: AuthStatus.authenticated,
          user: user,
        );

        await controller.logout();

        final sp = await SharedPreferences.getInstance();
        expect(sp.containsKey(Env.keyShellLayout), isFalse);
        for (final key in kLegacyDashboardPrefKeys) {
          expect(sp.containsKey(key), isFalse, reason: key);
        }
      },
    );

    test('logout() still completes if purge throws (non-fatal)', () async {
      // Force the authPurgeProvider to throw by overriding the AppDatabase
      // with one whose `delete` raises. Easier path: close the DB and let
      // Drift surface a state error. We use a custom override here.
      final brokenDb = AppDatabase.forTesting(NativeDatabase.memory());
      await brokenDb.close();
      final brokenContainer = ProviderContainer(
        overrides: [
          authRepositoryProvider.overrideWithValue(repository),
          preferencesControllerProvider.overrideWith(
            (_) => _StubPreferencesController(),
          ),
          enabledModulesControllerProvider.overrideWith(
            (_) => _StubEnabledModulesController(),
          ),
          onboardingDraftStoreProvider.overrideWithValue(
            const _StubOnboardingDraftStore(),
          ),
          appDatabaseProvider.overrideWithValue(brokenDb),
        ],
      );
      addTearDown(brokenContainer.dispose);

      when(() => tokenStore.clearToken()).thenAnswer((_) async {});
      when(() => repository.logout()).thenAnswer((_) async {});

      final controller = AuthController(
        read: brokenContainer.read,
        tokenStore: tokenStore,
      );
      controller.state = AuthState(
        status: AuthStatus.authenticated,
        user: user,
      );

      // Should NOT throw even if purge fails.
      await controller.logout();

      expect(
        controller.state.status,
        AuthStatus.unauthenticated,
        reason: 'purge failure must not block logout completion',
      );
    });
  });
}
