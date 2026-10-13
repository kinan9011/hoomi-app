import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/api/server_url.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/auth/ui/blocked_screen.dart';
import 'package:hoomi_app/features/auth/ui/forgot_password_screen.dart';
import 'package:hoomi_app/features/auth/ui/login_screen.dart';
import 'package:hoomi_app/features/auth/ui/register_screen.dart';
import 'package:hoomi_app/features/auth/ui/two_factor_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Every auth screen must lay out on a 320dp phone at 1.3x text, in every
/// shipped locale and both themes, without overflow and without squeezing a
/// label so narrow it wraps letter by letter.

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

class _StaticAuthController extends AuthController {
  _StaticAuthController(AuthState initial, {required super.read})
    : super(tokenStore: AuthTokenStore(_NoopStorage())) {
    state = initial;
  }

  bool cancelled = false;

  @override
  void cancelTwoFactor() => cancelled = true;
}

class _FakeRepository extends AuthRepository {
  _FakeRepository() : super(Dio());

  @override
  Future<UnblockRequest?> fetchUnblockRequest({
    CancelToken? cancelToken,
  }) async => const UnblockRequest(
    status: UnblockStatus.denied,
    reason: 'Repeated policy violations on shared collections',
  );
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
  _TestServerConfigController() : super(_FakeServerPreferencesStore(), null) {
    const url = 'https://hoomi.example.com';
    state = AsyncData(
      ServerConfigState(
        currentBaseUrl: url,
        validation: validateServerUrl(url),
        usesCustomUrl: false,
      ),
    );
  }
}

enum _Screen { login, register, twoFactor, blocked, forgot }

Widget _screen(_Screen s) => switch (s) {
  _Screen.login => LoginScreen(onCreateAccount: () {}, onResetPassword: () {}),
  _Screen.register => RegisterScreen(onSignIn: () {}),
  _Screen.twoFactor => const TwoFactorScreen(),
  _Screen.blocked => const BlockedScreen(),
  _Screen.forgot => const ForgotPasswordScreen(),
};

AuthState _stateFor(_Screen s) => switch (s) {
  // Show the error banners too: they are the longest copy on each screen.
  _Screen.login => const AuthState(
    status: AuthStatus.failure,
    errorMessage: 'login',
    errorKind: AuthErrorKind.network,
  ),
  _Screen.register => const AuthState(
    status: AuthStatus.failure,
    errorMessage: 'register',
    errorKind: AuthErrorKind.registrationDisabled,
  ),
  _Screen.twoFactor => const AuthState(
    status: AuthStatus.twoFactorRequired,
    errorMessage: 'twoFactor',
    errorKind: AuthErrorKind.invalidCode,
  ),
  _Screen.blocked => const AuthState(status: AuthStatus.blocked),
  _Screen.forgot => const AuthState(status: AuthStatus.unauthenticated),
};

Future<_StaticAuthController> _pump(
  WidgetTester tester,
  _Screen screen, {
  required Locale locale,
  Brightness brightness = Brightness.light,
  Size size = const Size(320, 640),
  double textScale = 1.3,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  final container = ProviderContainer();
  addTearDown(container.dispose);
  final controller = _StaticAuthController(
    _stateFor(screen),
    read: container.read,
  );

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith((ref) => controller),
        authRepositoryProvider.overrideWithValue(_FakeRepository()),
        serverConfigControllerProvider.overrideWith(
          (ref) => _TestServerConfigController(),
        ),
      ],
      child: MaterialApp(
        locale: locale,
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: brightness,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: _screen(screen),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

/// Fails when a multi-word label was laid out narrower than a few glyphs —
/// the "one letter per line" symptom of a Text squeezed in a Row.
void _expectNoSqueezedText(WidgetTester tester) {
  for (final element in find.byType(RichText).evaluate()) {
    final paragraph = element.renderObject! as RenderParagraph;
    final text = paragraph.text.toPlainText().trim();
    if (text.length < 8 || !paragraph.hasSize) continue;
    expect(
      paragraph.size.width,
      greaterThanOrEqualTo(56),
      reason: '"$text" is only ${paragraph.size.width}px wide',
    );
  }
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  const locales = [Locale('en'), Locale('de'), Locale('ar')];

  for (final screen in _Screen.values) {
    for (final locale in locales) {
      testWidgets(
        '${screen.name} fits 320dp at 1.3x in ${locale.languageCode}',
        (tester) async {
          await _pump(tester, screen, locale: locale);

          expect(tester.takeException(), isNull);
          _expectNoSqueezedText(tester);
        },
      );
    }

    testWidgets('${screen.name} renders in dark theme', (tester) async {
      await _pump(
        tester,
        screen,
        locale: const Locale('de'),
        brightness: Brightness.dark,
        textScale: 1.0,
      );

      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('login sits in a centered card no wider than 520 on tablets', (
    tester,
  ) async {
    await _pump(
      tester,
      _Screen.login,
      locale: const Locale('en'),
      size: const Size(1024, 768),
      textScale: 1.0,
    );

    final submit = tester.getRect(find.byKey(const Key('login.submit')));
    expect(submit.width, lessThanOrEqualTo(420));
    expect(submit.center.dx, closeTo(512, 1));
  });

  testWidgets('login uses German copy, not English fallbacks', (tester) async {
    await _pump(tester, _Screen.login, locale: const Locale('de'));

    expect(find.text('Willkommen zurück'), findsOneWidget);
    expect(find.text('Passwort vergessen?'), findsOneWidget);
    expect(
      find.text(
        'Der Server ist nicht erreichbar. Prüfe die Server-URL und deine Verbindung.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('blocked screen shows the admin reason and a sign-out', (
    tester,
  ) async {
    await _pump(tester, _Screen.blocked, locale: const Locale('en'));

    expect(
      find.textContaining('Repeated policy violations on shared collections'),
      findsOneWidget,
    );
    expect(find.byKey(const Key('blocked.signOut')), findsOneWidget);
    expect(find.byKey(const Key('blocked.refresh')), findsOneWidget);
  });

  testWidgets('2FA screen offers a way back to sign-in', (tester) async {
    final controller = await _pump(
      tester,
      _Screen.twoFactor,
      locale: const Locale('en'),
      textScale: 1.0,
    );

    await tester.ensureVisible(find.byKey(const Key('twoFactor.cancel')));
    await tester.tap(find.byKey(const Key('twoFactor.cancel')));
    await tester.pump();

    expect(controller.cancelled, isTrue);
  });
}
