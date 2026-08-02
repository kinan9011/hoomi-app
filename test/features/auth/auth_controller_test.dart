import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/offline/offline_database_provider.dart';
import 'package:hoomi_app/features/_shared/enabled_modules_store.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/onboarding/data/onboarding_draft_store.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:mocktail/mocktail.dart';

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
  late ProviderContainer container;
  late _MockAuthRepository repository;
  late _MockAuthTokenStore tokenStore;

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

  setUpAll(() {
    registerFallbackValue(
      const RegisterRequest(
        token: null,
        name: 'Fallback',
        email: 'fallback@example.com',
        password: 'password',
      ),
    );
  });

  setUp(() {
    repository = _MockAuthRepository();
    tokenStore = _MockAuthTokenStore();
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
        appDatabaseProvider.overrideWith(
          (ref) => throw UnimplementedError(
            'appDatabaseProvider must be overridden in tests that need '
            'purge; not all AuthController tests need the real DB.',
          ),
        ),
      ],
    );
  });

  tearDown(() {
    container.dispose();
  });

  AuthController createController() {
    return AuthController(read: container.read, tokenStore: tokenStore);
  }

  test('missing stored token leads to unauthenticated', () async {
    when(() => tokenStore.readToken()).thenAnswer((_) async => null);

    final controller = createController();
    await controller.checkSession();

    expect(controller.state.status, AuthStatus.unauthenticated);
    verifyNever(
      () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
    );
  });

  test('stored final token plus current user leads to authenticated', () async {
    when(() => tokenStore.readToken()).thenAnswer((_) async => 'Bearer final');
    when(
      () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => user);

    final controller = createController();
    await controller.checkSession();

    expect(controller.state.status, AuthStatus.authenticated);
    expect(controller.state.user?.email, user.email);
  });

  test(
    'SessionExpiredException during session check clears token and resets auth',
    () async {
      when(
        () => tokenStore.readToken(),
      ).thenAnswer((_) async => 'Bearer stale');
      when(
        () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const SessionExpiredException(message: 'expired'));
      when(() => tokenStore.clearToken()).thenAnswer((_) async {});

      final controller = createController();
      await controller.checkSession();

      expect(controller.state.status, AuthStatus.unauthenticated);
      verify(() => tokenStore.clearToken()).called(1);
    },
  );

  test(
    'login without 2FA and keep-signed-in false does not persist token',
    () async {
      when(
        () => repository.login(
          email: any(named: 'email'),
          password: any(named: 'password'),
          stayLoggedIn: any(named: 'stayLoggedIn'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => TokenResponse(
          token: 'Bearer final',
          expiresAt: DateTime.parse('2026-05-09T12:34:56.000Z'),
        ),
      );
      when(
        () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => user);
      when(() => tokenStore.clearToken()).thenAnswer((_) async {});

      final controller = createController();
      await controller.login(
        email: 'user@example.com',
        password: 'secret',
        keepSignedIn: false,
      );

      expect(controller.state.status, AuthStatus.authenticated);
      verifyNever(() => tokenStore.writeToken(any()));
    },
  );

  test(
    'login without 2FA and keep-signed-in true writes final token exactly',
    () async {
      when(
        () => repository.login(
          email: any(named: 'email'),
          password: any(named: 'password'),
          stayLoggedIn: any(named: 'stayLoggedIn'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => TokenResponse(
          token: 'Bearer final',
          expiresAt: DateTime.parse('2026-05-09T12:34:56.000Z'),
        ),
      );
      when(
        () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => user);
      when(
        () => tokenStore.writeToken('Bearer final'),
      ).thenAnswer((_) async {});

      final controller = createController();
      await controller.login(
        email: 'user@example.com',
        password: 'secret',
        keepSignedIn: true,
      );

      verify(() => tokenStore.writeToken('Bearer final')).called(1);
      expect(controller.state.status, AuthStatus.authenticated);
    },
  );

  test(
    'login with 2FA does not write token and emits twoFactorRequired',
    () async {
      when(
        () => repository.login(
          email: any(named: 'email'),
          password: any(named: 'password'),
          stayLoggedIn: any(named: 'stayLoggedIn'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => TokenResponse(
          token: 'Bearer pending',
          expiresAt: DateTime.parse('2026-05-09T12:34:56.000Z'),
          twoFactorRequired: true,
        ),
      );

      final controller = createController();
      await controller.login(
        email: 'user@example.com',
        password: 'secret',
        keepSignedIn: true,
      );

      expect(controller.state.status, AuthStatus.twoFactorRequired);
      verifyNever(() => tokenStore.writeToken(any()));
    },
  );

  test(
    'successful 2FA writes final token only when keep-signed-in was true',
    () async {
      when(
        () => repository.login(
          email: any(named: 'email'),
          password: any(named: 'password'),
          stayLoggedIn: any(named: 'stayLoggedIn'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => TokenResponse(
          token: 'Bearer pending',
          expiresAt: DateTime.parse('2026-05-09T12:34:56.000Z'),
          twoFactorRequired: true,
        ),
      );
      when(
        () => repository.verifyTwoFactor(
          pendingToken: 'Bearer pending',
          method: 'totp',
          code: '123456',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => TokenResponse(
          token: 'Bearer verified',
          expiresAt: DateTime.parse('2026-05-09T12:34:56.000Z'),
        ),
      );
      when(
        () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => user);
      when(
        () => tokenStore.writeToken('Bearer verified'),
      ).thenAnswer((_) async {});

      final controller = createController();
      await controller.login(
        email: 'user@example.com',
        password: 'secret',
        keepSignedIn: true,
      );
      await controller.verifyTwoFactor(method: 'totp', code: '123456');

      verify(() => tokenStore.writeToken('Bearer verified')).called(1);
      expect(controller.state.status, AuthStatus.authenticated);
    },
  );

  test('logout clears token and emits unauthenticated', () async {
    when(
      () => repository.logout(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});
    when(() => tokenStore.clearToken()).thenAnswer((_) async {});

    final controller = createController();
    await controller.logout();

    expect(controller.state.status, AuthStatus.unauthenticated);
    verify(() => tokenStore.clearToken()).called(1);
  });
}
