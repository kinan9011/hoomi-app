import 'dart:async';
import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/auth/passkeys.dart';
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
import 'package:passkeys/types.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockAuthRepository extends Mock implements AuthRepository {}

class _MockAuthTokenStore extends Mock implements AuthTokenStore {}

class _FakePasskeyAuthenticator extends Fake
    implements PasskeyAuthenticatorInterface {
  _FakePasskeyAuthenticator(this.onAuthenticate);

  final Future<AuthenticateResponseType> Function(AuthenticateRequestType)
  onAuthenticate;

  @override
  Future<AuthenticateResponseType> authenticate(
    AuthenticateRequestType request,
  ) => onAuthenticate(request);
}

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
  late Future<AuthenticateResponseType> Function(AuthenticateRequestType)
  onPasskey;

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
        passkeyAuthenticatorProvider.overrideWith(
          (_) => _FakePasskeyAuthenticator((r) => onPasskey(r)),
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

  group('audit fixes', () {
    test(
      'a malformed login reply fails instead of hanging in authenticating',
      () async {
        when(
          () => repository.login(
            email: any(named: 'email'),
            password: any(named: 'password'),
            stayLoggedIn: any(named: 'stayLoggedIn'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(TypeError());

        final controller = createController();
        await controller.login(
          email: 'user@example.com',
          password: 'secret',
          keepSignedIn: false,
        );

        expect(controller.state.status, AuthStatus.failure);
        expect(controller.state.errorMessage, 'login');
        expect(controller.state.errorKind, AuthErrorKind.server);
      },
    );

    test('wrong password is reported as invalid credentials', () async {
      when(
        () => repository.login(
          email: any(named: 'email'),
          password: any(named: 'password'),
          stayLoggedIn: any(named: 'stayLoggedIn'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const SessionExpiredException(message: ''));

      final controller = createController();
      await controller.login(
        email: 'user@example.com',
        password: 'wrong',
        keepSignedIn: false,
      );

      expect(controller.state.errorKind, AuthErrorKind.invalidCredentials);
      expect(controller.state.pendingEmail, 'user@example.com');
    });

    test('rate limiting keeps the server wait', () async {
      when(
        () => repository.login(
          email: any(named: 'email'),
          password: any(named: 'password'),
          stayLoggedIn: any(named: 'stayLoggedIn'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        const AuthRateLimitedException(retryAfter: Duration(seconds: 12)),
      );

      final controller = createController();
      await controller.login(
        email: 'user@example.com',
        password: 'x',
        keepSignedIn: false,
      );

      expect(controller.state.errorKind, AuthErrorKind.rateLimited);
      expect(controller.state.retryAfter, const Duration(seconds: 12));
    });

    test('a second login while one is in flight is ignored', () async {
      var calls = 0;
      when(
        () => repository.login(
          email: any(named: 'email'),
          password: any(named: 'password'),
          stayLoggedIn: any(named: 'stayLoggedIn'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {
        calls++;
        throw const SessionExpiredException(message: '');
      });

      final controller = createController();
      await Future.wait([
        controller.login(email: 'a@b.co', password: 'x', keepSignedIn: false),
        controller.login(email: 'a@b.co', password: 'x', keepSignedIn: false),
      ]);

      expect(calls, 1);
    });

    test('cancelTwoFactor returns to sign-in and keeps the email', () async {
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
        keepSignedIn: false,
      );
      expect(controller.state.status, AuthStatus.twoFactorRequired);

      controller.cancelTwoFactor();

      expect(controller.state.status, AuthStatus.unauthenticated);
      expect(controller.state.pendingEmail, 'user@example.com');
      // The partial token is gone: verifying now cannot reuse it.
      await controller.verifyTwoFactor(method: 'totp', code: '123456');
      verifyNever(
        () => repository.verifyTwoFactor(
          pendingToken: any(named: 'pendingToken'),
          method: any(named: 'method'),
          code: any(named: 'code'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
      expect(controller.state.status, AuthStatus.unauthenticated);
    });

    test('a wrong 2FA code stays on 2FA with invalidCode', () async {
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
          pendingToken: any(named: 'pendingToken'),
          method: any(named: 'method'),
          code: any(named: 'code'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const SessionExpiredException(message: ''));

      final controller = createController();
      await controller.login(
        email: 'user@example.com',
        password: 'secret',
        keepSignedIn: false,
      );
      await controller.verifyTwoFactor(method: 'totp', code: '000000');

      expect(controller.state.status, AuthStatus.twoFactorRequired);
      expect(controller.state.errorMessage, 'twoFactor');
      expect(controller.state.errorKind, AuthErrorKind.invalidCode);
    });

    test('register 403 is reported as registration disabled', () async {
      when(
        () =>
            repository.register(any(), cancelToken: any(named: 'cancelToken')),
      ).thenThrow(
        const ForbiddenException(message: 'user registration disabled'),
      );

      final controller = createController();
      await controller.register(
        const RegisterRequest(
          name: 'New',
          email: 'new@example.com',
          password: 'password1',
        ),
      );

      expect(controller.state.status, AuthStatus.failure);
      expect(controller.state.errorMessage, 'register');
      expect(controller.state.errorKind, AuthErrorKind.registrationDisabled);
    });
  });

  group('social login (A1)', () {
    String? challenge;

    void stubStart() {
      when(
        () => repository.socialLoginUri(
          any(),
          codeChallenge: any(named: 'codeChallenge'),
        ),
      ).thenAnswer((inv) {
        challenge = inv.namedArguments[#codeChallenge] as String;
        return Uri.parse(
          'https://hoomi.test/login/${inv.positionalArguments[0]}',
        );
      });
    }

    void stubExchange(TokenResponse response) {
      when(
        () => repository.exchangeLoginCode(
          code: any(named: 'code'),
          codeVerifier: any(named: 'codeVerifier'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => response);
    }

    test('callback redeems the code with the PKCE verifier', () async {
      stubStart();
      stubExchange(
        TokenResponse(
          token: 'Bearer social',
          expiresAt: DateTime.parse('2026-05-09T12:34:56.000Z'),
        ),
      );
      when(
        () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => user);
      when(() => tokenStore.clearToken()).thenAnswer((_) async {});

      final controller = createController();
      controller.beginSocialLogin('google', keepSignedIn: false);
      await controller.completeSocialLogin(
        Uri.parse('hoomi://auth/callback?code=one-time'),
      );

      final verifier =
          verify(
                () => repository.exchangeLoginCode(
                  code: 'one-time',
                  codeVerifier: captureAny(named: 'codeVerifier'),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as String;
      expect(
        base64UrlEncode(
          sha256.convert(ascii.encode(verifier)).bytes,
        ).replaceAll('=', ''),
        challenge,
      );
      expect(controller.state.status, AuthStatus.authenticated);
    });

    test('a 2FA account continues on the 2FA step', () async {
      stubStart();
      stubExchange(
        TokenResponse(
          token: 'Bearer pending',
          expiresAt: DateTime.parse('2026-05-09T12:34:56.000Z'),
          twoFactorRequired: true,
        ),
      );

      final controller = createController();
      controller.beginSocialLogin('google', keepSignedIn: true);
      await controller.completeSocialLogin(
        Uri.parse('hoomi://auth/callback?code=one-time'),
      );

      expect(controller.state.status, AuthStatus.twoFactorRequired);
    });

    test('provider error or no started flow fails without a request', () async {
      stubStart();
      final controller = createController();

      await controller.completeSocialLogin(
        Uri.parse('hoomi://auth/callback?code=stray'),
      );
      expect(controller.state.errorKind, AuthErrorKind.socialLoginFailed);

      controller.beginSocialLogin('google', keepSignedIn: false);
      await controller.completeSocialLogin(
        Uri.parse('hoomi://auth/callback?error=auth_failed'),
      );
      expect(controller.state.status, AuthStatus.failure);
      expect(controller.state.errorKind, AuthErrorKind.socialLoginFailed);
      verifyNever(
        () => repository.exchangeLoginCode(
          code: any(named: 'code'),
          codeVerifier: any(named: 'codeVerifier'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('a rejected code (401) is a social sign-in failure', () async {
      stubStart();
      when(
        () => repository.exchangeLoginCode(
          code: any(named: 'code'),
          codeVerifier: any(named: 'codeVerifier'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const SessionExpiredException(message: ''));

      final controller = createController();
      controller.beginSocialLogin('google', keepSignedIn: false);
      await controller.completeSocialLogin(
        Uri.parse('hoomi://auth/callback?code=burned'),
      );

      expect(controller.state.status, AuthStatus.failure);
      expect(controller.state.errorKind, AuthErrorKind.socialLoginFailed);
    });
  });

  group('passkey sign-in', () {
    final assertion = AuthenticateResponseType(
      id: 'cred',
      rawId: 'cred',
      clientDataJSON: 'cdj',
      authenticatorData: 'ad',
      signature: 'sig',
      userHandle: 'uh',
    );

    void stubBegin() {
      when(
        () => repository.beginPasskeyLogin(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => {
          'publicKey': {
            'challenge': 'Y2hhbGxlbmdl',
            'rpId': 'hoomi.test',
            'userVerification': 'required',
          },
        },
      );
    }

    test('signs the server challenge and opens a session', () async {
      stubBegin();
      AuthenticateRequestType? sent;
      onPasskey = (request) async {
        sent = request;
        return assertion;
      };
      when(
        () => repository.finishPasskeyLogin(
          credential: any(named: 'credential'),
          stayLoggedIn: any(named: 'stayLoggedIn'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => TokenResponse(
          token: 'Bearer passkey',
          expiresAt: DateTime.parse('2026-05-09T12:34:56.000Z'),
        ),
      );
      when(
        () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => user);
      when(() => tokenStore.writeToken(any())).thenAnswer((_) async {});

      final controller = createController();
      await controller.loginWithPasskey(keepSignedIn: true);

      expect(sent?.challenge, 'Y2hhbGxlbmdl');
      expect(sent?.relyingPartyId, 'hoomi.test');
      final credential =
          verify(
                () => repository.finishPasskeyLogin(
                  credential: captureAny(named: 'credential'),
                  stayLoggedIn: true,
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as Map<String, dynamic>;
      expect(credential['id'], 'cred');
      expect((credential['response'] as Map)['signature'], 'sig');
      expect(controller.state.status, AuthStatus.authenticated);
      verify(() => tokenStore.writeToken('Bearer passkey')).called(1);
    });

    test('closing the passkey sheet returns to the form quietly', () async {
      stubBegin();
      onPasskey = (_) async => throw PasskeyAuthCancelledException();

      final controller = createController();
      await controller.loginWithPasskey(keepSignedIn: false);

      expect(controller.state.status, AuthStatus.unauthenticated);
      expect(controller.state.errorKind, isNull);
    });

    test('a server without passkeys reports them unavailable', () async {
      when(
        () => repository.beginPasskeyLogin(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        const ServerException(message: '', code: 'webauthn_not_configured'),
      );

      final controller = createController();
      await controller.loginWithPasskey(keepSignedIn: false);

      expect(controller.state.status, AuthStatus.failure);
      expect(controller.state.errorKind, AuthErrorKind.passkeyUnavailable);
    });

    test('a rejected assertion is a passkey failure', () async {
      stubBegin();
      onPasskey = (_) async => assertion;
      when(
        () => repository.finishPasskeyLogin(
          credential: any(named: 'credential'),
          stayLoggedIn: any(named: 'stayLoggedIn'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const SessionExpiredException(message: ''));

      final controller = createController();
      await controller.loginWithPasskey(keepSignedIn: false);

      expect(controller.state.errorKind, AuthErrorKind.passkeyFailed);
    });
  });

  group('offline-first start (cached profile)', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({
        'auth_user_cache_v1': jsonEncode(user.toJson()),
      });
      when(
        () => tokenStore.readToken(),
      ).thenAnswer((_) async => 'Bearer final');
    });

    test(
      'opens from the cached profile without waiting for the server',
      () async {
        final pending = Completer<AuthUser>();
        when(
          () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) => pending.future);

        final controller = createController();
        await controller.checkSession();

        expect(controller.state.status, AuthStatus.authenticated);
        expect(controller.state.user?.email, user.email);
        pending.complete(user);
        // Let the background revalidation finish before the container goes.
        await Future<void>.delayed(const Duration(milliseconds: 50));
      },
    );

    test('background revalidation signs out an expired session', () async {
      final pending = Completer<AuthUser>();
      when(
        () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) => pending.future);
      when(() => tokenStore.clearToken()).thenAnswer((_) async {});

      final controller = createController();
      await controller.checkSession();
      pending.completeError(const SessionExpiredException(message: 'expired'));
      await Future<void>.delayed(const Duration(milliseconds: 50));

      expect(controller.state.status, AuthStatus.unauthenticated);
    });

    test('an unreachable server keeps the cached profile', () async {
      when(
        () => repository.currentUser(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const NetworkException(message: 'offline'));

      final controller = createController();
      await controller.checkSession();
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(controller.state.status, AuthStatus.authenticated);
      expect(controller.state.user?.email, user.email);
      controller.dispose(); // cancels the retry timer
    });

    test('a throwing token store does not hang the session check', () async {
      when(() => tokenStore.readToken()).thenThrow(StateError('keystore'));

      final controller = createController();
      await controller.checkSession();

      expect(controller.state.status, AuthStatus.unauthenticated);
    });
  });
}
