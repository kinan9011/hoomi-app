import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/data/social_login.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/auth/ui/blocked_screen.dart';
import 'package:hoomi_app/features/auth/ui/forgot_password_screen.dart';
import 'package:hoomi_app/features/auth/ui/login_screen.dart';
import 'package:hoomi_app/features/auth/ui/register_screen.dart';
import 'package:hoomi_app/features/auth/ui/two_factor_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Wave 11 auth redesign: keep-list (one expectation per action the screens
/// had before the rewrite, `DESIGN_HANDOFF.md:377-404`) plus the new
/// collapsed server row.

final l10n = lookupAppLocalizations(const Locale('en'));

class _NoopStorage extends FlutterSecureStorage {
  @override
  Future<String?> read({
    required String key,
    AppleOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    AppleOptions? mOptions,
    WindowsOptions? wOptions,
  }) async => null;
}

class _FakeAuthController extends AuthController {
  _FakeAuthController(AuthState initial, {required super.read})
    : super(tokenStore: AuthTokenStore(_NoopStorage())) {
    state = initial;
  }

  int logins = 0;
  bool cancelled = false;

  @override
  Future<void> login({
    required String email,
    required String password,
    required bool keepSignedIn,
  }) async {
    logins++;
    state = AuthState(
      status: AuthStatus.failure,
      errorMessage: 'login',
      errorKind: AuthErrorKind.invalidCredentials,
      pendingEmail: email,
    );
  }

  @override
  void cancelTwoFactor() => cancelled = true;
}

class _FakeRepository extends AuthRepository {
  _FakeRepository() : super(Dio());

  int checks = 0;

  @override
  Future<bool> checkServerStatus({CancelToken? cancelToken}) async {
    checks++;
    return true;
  }

  @override
  Future<UnblockRequest?> fetchUnblockRequest({
    CancelToken? cancelToken,
  }) async => null;
}

class _FakeServerPreferencesStore implements ServerPreferencesStore {
  @override
  Future<String?> getString(String key) async => null;

  @override
  Future<void> remove(String key) async {}

  @override
  Future<void> setString(String key, String value) async {}
}

class _TestServerConfigController extends ServerConfigController {
  _TestServerConfigController(String url)
    : super(_FakeServerPreferencesStore(), null) {
    _set(url);
  }

  void _set(String url) => state = AsyncData(
    ServerConfigState(
      currentBaseUrl: url,
      validation: validateServerUrl(url),
      usesCustomUrl: false,
    ),
  );

  @override
  Future<void> saveServerUrl(String value) async => _set(value);
}

class _Harness {
  _Harness(this.controller, this.repository);
  final _FakeAuthController controller;
  final _FakeRepository repository;
}

Future<_Harness> _pump(
  WidgetTester tester,
  Widget screen, {
  AuthState state = const AuthState(status: AuthStatus.unauthenticated),
  String serverUrl = 'https://hoomi.example.com',
  List<AuthProviderInfo> socialProviders = const [],
}) async {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final container = ProviderContainer();
  addTearDown(container.dispose);
  final controller = _FakeAuthController(state, read: container.read);
  final repository = _FakeRepository();

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => controller),
        authRepositoryProvider.overrideWithValue(repository),
        serverConfigControllerProvider.overrideWith(
          (ref) => _TestServerConfigController(serverUrl),
        ),
        socialAuthProvidersProvider.overrideWith(
          (ref) async => socialProviders,
        ),
      ],
      child: MaterialApp(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: screen,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return _Harness(controller, repository);
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('keep-list: login', () {
    testWidgets('credentials, keep signed in, forgot, submit, create account', (
      tester,
    ) async {
      var created = 0;
      var reset = 0;
      await _pump(
        tester,
        LoginScreen(
          onCreateAccount: () => created++,
          onResetPassword: () => reset++,
        ),
      );

      expect(find.byKey(const Key('login.email')), findsOneWidget);
      expect(find.byKey(const Key('login.password')), findsOneWidget);
      expect(find.byTooltip(l10n.showPassword), findsOneWidget);
      expect(find.text(l10n.keepMeSignedIn), findsOneWidget);
      expect(find.byKey(const Key('login.submit')), findsOneWidget);
      expect(find.text(l10n.signInToHoomi), findsOneWidget);
      expect(find.text(l10n.newToHoomi), findsOneWidget);

      await _tap(tester, find.text(l10n.keepMeSignedIn));
      expect(
        tester.widget<Checkbox>(find.byType(Checkbox)).value,
        isTrue,
        reason: 'the label is part of the checkbox tap target',
      );

      await _tap(tester, find.text(l10n.forgotPassword));
      expect(reset, 1);
      await _tap(tester, find.text(l10n.createAccount));
      expect(created, 1);
    });

    testWidgets('credentials come before the server URL', (tester) async {
      await _pump(tester, LoginScreen(onCreateAccount: () {}));

      final email = tester.getTopLeft(find.byKey(const Key('login.email')));
      final server = tester.getTopLeft(
        find.byKey(const Key('login.serverRow')),
      );
      expect(email.dy, lessThan(server.dy));
    });

    testWidgets('server connection check + result pill', (tester) async {
      final h = await _pump(tester, LoginScreen(onCreateAccount: () {}));

      await _tap(tester, find.byKey(const Key('login.serverRow')));
      final before = h.repository.checks;
      await _tap(tester, find.text(l10n.checkServerConnection));

      expect(h.repository.checks, greaterThan(before));
      expect(find.text(l10n.connected), findsOneWidget);
    });

    testWidgets('SSO divider and provider buttons', (tester) async {
      await _pump(
        tester,
        LoginScreen(onCreateAccount: () {}),
        socialProviders: const [
          AuthProviderInfo(slug: 'google', displayName: 'Google'),
          AuthProviderInfo(slug: 'oidc'),
        ],
      );

      expect(find.text(l10n.authSocialDivider), findsOneWidget);
      expect(find.text(l10n.authSocialContinueWith('Google')), findsOneWidget);
      expect(find.text(l10n.authSocialSso), findsOneWidget);
    });

    testWidgets('backend error shows in a live-region banner', (tester) async {
      await _pump(
        tester,
        LoginScreen(onCreateAccount: () {}),
        state: const AuthState(
          status: AuthStatus.failure,
          errorMessage: 'login',
          errorKind: AuthErrorKind.invalidCredentials,
        ),
      );

      final banner = find.text(l10n.authErrorInvalidCredentials);
      expect(banner, findsOneWidget);
      expect(
        tester
            .widgetList<Semantics>(
              find.ancestor(of: banner, matching: find.byType(Semantics)),
            )
            .any((s) => s.properties.liveRegion == true),
        isTrue,
      );
    });
  });

  group('keep-list: register', () {
    testWidgets('fields, terms, submit, sign in instead', (tester) async {
      var signIn = 0;
      await _pump(tester, RegisterScreen(onSignIn: () => signIn++));

      for (final key in [
        'register.name',
        'register.email',
        'register.groupToken',
        'register.password',
        'register.confirmPassword',
        'register.terms',
        'register.submit',
      ]) {
        expect(find.byKey(Key(key)), findsOneWidget, reason: key);
      }
      expect(find.text(l10n.authGroupTokenHelper), findsOneWidget);
      expect(
        find.textContaining(l10n.termsOfServiceLabel, findRichText: true),
        findsOneWidget,
      );
      expect(find.text(l10n.createAccountCta), findsOneWidget);
      expect(find.text(l10n.alreadyHaveAccountPrompt), findsOneWidget);

      await _tap(tester, find.byKey(const Key('register.submit')));
      expect(find.text(l10n.registerTermsRequired), findsOneWidget);

      await _tap(tester, find.text(l10n.signInInstead));
      expect(signIn, 1);
    });
  });

  group('keep-list: two-factor', () {
    testWidgets('code boxes, verify, recovery toggle, back', (tester) async {
      final h = await _pump(
        tester,
        const TwoFactorScreen(),
        state: const AuthState(status: AuthStatus.twoFactorRequired),
      );

      expect(find.byKey(const Key('twoFactor.totp')), findsOneWidget);
      expect(find.text(l10n.twoFactorCodeLabel), findsOneWidget);
      expect(find.text(l10n.verifyLoginCode), findsOneWidget);

      await _tap(tester, find.text(l10n.verifyLoginCode));
      expect(find.text(l10n.twoFactorCodeRequired), findsOneWidget);

      await _tap(tester, find.text(l10n.authTwoFactorUseRecovery));
      expect(find.byKey(const Key('twoFactor.recovery')), findsOneWidget);
      expect(find.text(l10n.recoveryCodeLabel), findsOneWidget);
      await _tap(tester, find.text(l10n.authTwoFactorUseAuthenticator));
      expect(find.byKey(const Key('twoFactor.totp')), findsOneWidget);

      await _tap(tester, find.text(l10n.authBackToSignIn));
      expect(h.controller.cancelled, isTrue);
    });
  });

  group('keep-list: forgot password + blocked', () {
    testWidgets('forgot password has a way back to sign in', (tester) async {
      await _pump(tester, const ForgotPasswordScreen());

      expect(find.text(l10n.forgotPasswordHeading), findsOneWidget);
      expect(find.text(l10n.authBackToSignIn), findsOneWidget);
      expect(find.byTooltip('Back'), findsOneWidget);
    });

    testWidgets('blocked: reason, submit, check status, sign out', (
      tester,
    ) async {
      await _pump(
        tester,
        const BlockedScreen(),
        state: const AuthState(status: AuthStatus.blocked),
      );

      expect(find.text(l10n.blockedHeading), findsOneWidget);
      expect(find.byKey(const Key('blocked.reason')), findsOneWidget);
      expect(find.text(l10n.blockedReasonLabel), findsOneWidget);
      expect(find.text(l10n.blockedSubmit), findsOneWidget);
      expect(find.text(l10n.authBlockedCheckStatus), findsOneWidget);
      expect(find.text(l10n.signOut), findsOneWidget);

      await _tap(tester, find.byKey(const Key('blocked.submit')));
      expect(find.text(l10n.blockedReasonRequired), findsOneWidget);
    });
  });

  group('redesign', () {
    testWidgets('server row expands to URL field', (tester) async {
      final h = await _pump(tester, LoginScreen(onCreateAccount: () {}));

      expect(find.byKey(const Key('login.server')), findsNothing);
      expect(
        find.text(l10n.loginServerRow('hoomi.example.com')),
        findsOneWidget,
      );
      expect(find.text(l10n.loginServerChange), findsOneWidget);

      await _tap(tester, find.byKey(const Key('login.serverRow')));

      expect(find.byKey(const Key('login.server')), findsOneWidget);
      expect(find.text(l10n.serverUrl), findsOneWidget);
      // Opening the field checks the connection on its own.
      expect(h.repository.checks, 1);
      expect(find.text(l10n.connected), findsOneWidget);
    });

    testWidgets('insecure http warning still shown', (tester) async {
      await _pump(
        tester,
        LoginScreen(onCreateAccount: () {}),
        serverUrl: 'http://localhost:7745',
      );

      // Visible while the server row is still collapsed…
      expect(find.text(l10n.insecureHttpWarning), findsOneWidget);
      expect(find.text(l10n.loginServerRow('localhost:7745')), findsOneWidget);

      // …and under the field once it is open.
      await _tap(tester, find.byKey(const Key('login.serverRow')));
      expect(find.text(l10n.insecureHttpWarning), findsOneWidget);
    });

    testWidgets('cooldown label shown after 3 failures', (tester) async {
      final h = await _pump(tester, LoginScreen(onCreateAccount: () {}));

      await tester.enterText(
        find.byKey(const Key('login.email')),
        'user@example.com',
      );
      await tester.enterText(find.byKey(const Key('login.password')), 'nope');
      for (var i = 0; i < 3; i++) {
        await _tap(tester, find.byKey(const Key('login.submit')));
      }

      expect(h.controller.logins, 3);
      expect(find.text(l10n.authRetryInSeconds(5)), findsOneWidget);
      // Disabled while cooling down.
      await _tap(tester, find.byKey(const Key('login.submit')));
      expect(h.controller.logins, 3);

      await tester.pump(const Duration(seconds: 6));
      await tester.pumpAndSettle();
      expect(find.text(l10n.signInToHoomi), findsOneWidget);
    });

    testWidgets('passkey button only on supported platform', (tester) async {
      // flutter_test runs as Android: passkeys are supported.
      await _pump(tester, LoginScreen(onCreateAccount: () {}));
      expect(find.byKey(const Key('login.passkey')), findsOneWidget);
      expect(find.text(l10n.authPasskeySignIn), findsOneWidget);

      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      try {
        await tester.pumpWidget(const SizedBox());
        await _pump(tester, LoginScreen(onCreateAccount: () {}));
        expect(find.byKey(const Key('login.passkey')), findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('typing in the server field does not re-check or keep a '
        'stale result', (tester) async {
      final h = await _pump(tester, LoginScreen(onCreateAccount: () {}));
      await _tap(tester, find.byKey(const Key('login.serverRow')));
      expect(h.repository.checks, 1);
      expect(find.text(l10n.connected), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('login.server')),
        'https://other.example.com',
      );
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      expect(h.repository.checks, 1);
      expect(find.text(l10n.connected), findsNothing);
    });

    testWidgets('text buttons keep a 44 px tap target', (tester) async {
      await _pump(
        tester,
        LoginScreen(onCreateAccount: () {}, onResetPassword: () {}),
      );
      await _tap(tester, find.byKey(const Key('login.serverRow')));
      for (final label in [
        l10n.forgotPassword,
        l10n.createAccount,
        l10n.checkServerConnection,
      ]) {
        final size = tester.getSize(
          find.ancestor(of: find.text(label), matching: find.byType(HButton)),
        );
        expect(size.height, greaterThanOrEqualTo(44), reason: label);
      }

      await _pump(tester, RegisterScreen(onSignIn: () {}));
      expect(
        tester
            .getSize(
              find.ancestor(
                of: find.text(l10n.signInInstead),
                matching: find.byType(HButton),
              ),
            )
            .height,
        greaterThanOrEqualTo(44),
      );

      await _pump(
        tester,
        const BlockedScreen(),
        state: const AuthState(status: AuthStatus.blocked),
      );
      for (final key in ['blocked.refresh', 'blocked.signOut']) {
        expect(
          tester.getSize(find.byKey(Key(key))).height,
          greaterThanOrEqualTo(44),
          reason: key,
        );
      }
    });

    testWidgets('a network failure opens the server field', (tester) async {
      await _pump(
        tester,
        LoginScreen(onCreateAccount: () {}),
        state: const AuthState(
          status: AuthStatus.failure,
          errorMessage: 'login',
          errorKind: AuthErrorKind.network,
        ),
      );

      expect(find.byKey(const Key('login.server')), findsOneWidget);
    });

    testWidgets('login fits 320 px at 2x text in German', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final container = ProviderContainer();
      addTearDown(container.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            authControllerProvider.overrideWith(
              (ref) => _FakeAuthController(
                const AuthState(
                  status: AuthStatus.failure,
                  errorMessage: 'login',
                  errorKind: AuthErrorKind.network,
                ),
                read: container.read,
              ),
            ),
            authRepositoryProvider.overrideWithValue(_FakeRepository()),
            serverConfigControllerProvider.overrideWith(
              (ref) => _TestServerConfigController('http://localhost:7745'),
            ),
            socialAuthProvidersProvider.overrideWith(
              (ref) async => const [
                AuthProviderInfo(slug: 'google', displayName: 'Google'),
              ],
            ),
          ],
          child: MaterialApp(
            locale: const Locale('de'),
            theme: AppTheme.buildTheme(
              state: AppearanceState(),
              brightness: Brightness.light,
            ),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(2)),
              child: child!,
            ),
            home: LoginScreen(onCreateAccount: () {}, onResetPassword: () {}),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
    });
  });
}
