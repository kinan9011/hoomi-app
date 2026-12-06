import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart'
    as server_config;
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/data/social_login.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/auth/ui/login_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeAuthRepository extends AuthRepository {
  _FakeAuthRepository(this._connected) : super(Dio());

  final bool _connected;

  @override
  Future<bool> checkServerStatus({CancelToken? cancelToken}) async =>
      _connected;
}

class _TestAuthController extends AuthController {
  _TestAuthController({required super.read, required super.tokenStore});

  @override
  Future<void> login({
    required String email,
    required String password,
    required bool keepSignedIn,
  }) async {
    state = AuthState(
      status: AuthStatus.failure,
      errorMessage: 'login',
      keepSignedIn: keepSignedIn,
      pendingEmail: email,
    );
  }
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

  @override
  Future<void> saveServerUrl(String value) async {
    state = AsyncData(
      ServerConfigState(
        currentBaseUrl: value,
        validation: validateServerUrl(value),
        usesCustomUrl: true,
      ),
    );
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

Widget _wrap(Widget child, List<Override> overrides) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

void _setLargeSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(1200, 2400);
  tester.view.devicePixelRatio = 1;
}

void main() {
  // Without mock values SharedPreferences.getInstance() never completes
  // inside testWidgets' fake-async zone and the first test hangs.
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('login heading and server field render', (tester) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _TestAuthController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const LoginScreen(onCreateAccount: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository(true)),
        serverConfigControllerProvider.overrideWith(
          (ref) => _TestServerConfigController('http://localhost:7745'),
        ),
        server_config.sharedPreferencesProvider.overrideWithValue(
          await SharedPreferences.getInstance(),
        ),
      ]),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    // Wave 11: the server URL is collapsed into a "Server: … · Change" row.
    expect(find.text('Server: localhost:7745'), findsOneWidget);
    await tester.tap(find.byKey(const Key('login.serverRow')));
    await tester.pumpAndSettle();
    expect(find.text('Server URL'), findsOneWidget);
  });

  testWidgets('invalid server url shows invalidServerUrlError', (tester) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _TestAuthController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const LoginScreen(onCreateAccount: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository(true)),
        serverConfigControllerProvider.overrideWith(
          (ref) => _TestServerConfigController('http://localhost:7745'),
        ),
      ]),
    );

    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('login.serverRow')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('login.server')),
      'ftp://example.com',
    );
    await tester.tap(find.text('Check Server Connection'));
    await tester.pumpAndSettle();

    expect(
      find.text('Enter a valid server URL starting with http:// or https://.'),
      findsOneWidget,
    );
  });

  testWidgets('http url shows insecureHttpWarning', (tester) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _TestAuthController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const LoginScreen(onCreateAccount: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository(true)),
        serverConfigControllerProvider.overrideWith(
          (ref) => _TestServerConfigController('http://localhost:8080'),
        ),
      ]),
    );
    await tester.pumpAndSettle();

    expect(
      find.text(
        'This server uses HTTP. Use it only for local or trusted development servers.',
      ),
      findsOneWidget,
    );
  });

  Future<void> pumpWithServer(WidgetTester tester, String url) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _TestAuthController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );
    await tester.pumpWidget(
      _wrap(const LoginScreen(onCreateAccount: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository(true)),
        serverConfigControllerProvider.overrideWith(
          (ref) => _TestServerConfigController(url),
        ),
      ]),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('public http url warns about unencrypted connection', (
    tester,
  ) async {
    await pumpWithServer(tester, 'http://hoomi.example.com');
    expect(
      find.textContaining('Unencrypted connection. Only use on trusted'),
      findsOneWidget,
    );
  });

  testWidgets('public http url is rejected on iOS', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    try {
      await pumpWithServer(tester, 'http://hoomi.example.com');
      // The server field opens by itself, with the blocking message.
      expect(find.byKey(const Key('login.server')), findsOneWidget);
      expect(
        find.textContaining('iOS blocks unencrypted http'),
        findsAtLeastNWidgets(1),
      );
    } finally {
      debugDefaultTargetPlatformOverride = null;
    }
  });

  testWidgets('footer links to privacy policy and terms', (tester) async {
    await pumpWithServer(tester, 'http://localhost:8080');
    expect(find.byKey(const Key('login.privacyLink')), findsOneWidget);
    expect(find.byKey(const Key('login.termsLink')), findsOneWidget);
  });

  testWidgets('password toggle changes obscure state', (tester) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _TestAuthController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const LoginScreen(onCreateAccount: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository(true)),
        serverConfigControllerProvider.overrideWith(
          (ref) => _TestServerConfigController('http://localhost:7745'),
        ),
      ]),
    );
    await tester.pumpAndSettle();

    expect(
      tester.widget<EditableText>(find.byType(EditableText).last).obscureText,
      isTrue,
    );

    await tester.ensureVisible(find.byTooltip('Show Password'));
    await tester.tap(find.byTooltip('Show Password'));
    await tester.pumpAndSettle();

    expect(
      tester.widget<EditableText>(find.byType(EditableText).last).obscureText,
      isFalse,
    );
  });

  testWidgets('submit with empty fields shows validation', (tester) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _TestAuthController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const LoginScreen(onCreateAccount: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository(true)),
        serverConfigControllerProvider.overrideWith(
          (ref) => _TestServerConfigController('http://localhost:7745'),
        ),
      ]),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sign In to Hoomi'));
    await tester.pumpAndSettle();

    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('auth failure shows backend error and preserves inputs', (
    tester,
  ) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _TestAuthController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const LoginScreen(onCreateAccount: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository(true)),
        serverConfigControllerProvider.overrideWith(
          (ref) => _TestServerConfigController('http://localhost:7745'),
        ),
      ]),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('login.serverRow')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('login.server')),
      'https://demo.hoomi.app',
    );
    await tester.enterText(
      find.byKey(const Key('login.email')),
      'user@example.com',
    );
    await tester.enterText(find.byKey(const Key('login.password')), 'secret');
    await tester.tap(find.text('Sign In to Hoomi'));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Hoomi could not sign you in. Check your details and try again.',
      ),
      findsOneWidget,
    );
    expect(find.text('https://demo.hoomi.app'), findsOneWidget);
    expect(find.text('user@example.com'), findsOneWidget);
  });

  testWidgets('provider buttons open the PKCE sign-in in the browser (A1)', (
    tester,
  ) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _TestAuthController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );
    final opened = <Uri>[];

    await tester.pumpWidget(
      _wrap(const LoginScreen(onCreateAccount: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
        authRepositoryProvider.overrideWithValue(_FakeAuthRepository(true)),
        serverConfigControllerProvider.overrideWith(
          (ref) => _TestServerConfigController('https://hoomi.test'),
        ),
        server_config.sharedPreferencesProvider.overrideWithValue(
          await SharedPreferences.getInstance(),
        ),
        socialAuthProvidersProvider.overrideWith(
          (ref) async => const [
            AuthProviderInfo(slug: 'oidc', buttonText: 'Company SSO'),
            AuthProviderInfo(slug: 'google', displayName: 'Google'),
          ],
        ),
        externalUrlLauncherProvider.overrideWithValue((uri) async {
          opened.add(uri);
          return true;
        }),
      ]),
    );
    await tester.pumpAndSettle();

    expect(find.text('Company SSO'), findsOneWidget);
    await tester.tap(find.text('Continue with Google'));
    await tester.pumpAndSettle();

    final uri = opened.single;
    expect(uri.path, endsWith('/api/v1/users/login/google'));
    expect(uri.queryParameters['redirect_uri'], 'hoomi://auth/callback');
    expect(uri.queryParameters['code_challenge_method'], 'S256');
    expect(uri.queryParameters['code_challenge'], hasLength(43));
  });
}

void _noop() {}
