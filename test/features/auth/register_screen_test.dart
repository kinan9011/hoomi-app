import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/auth/ui/register_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _RegisterTestController extends AuthController {
  _RegisterTestController({required super.read, required super.tokenStore});

  RegisterRequest? submittedRequest;
  bool shouldFail = false;

  @override
  Future<void> register(RegisterRequest request) async {
    submittedRequest = request;
    if (shouldFail) {
      state = const AuthState(
        status: AuthStatus.failure,
        errorMessage: 'register',
      );
      return;
    }

    state = AuthState(
      status: AuthStatus.unauthenticated,
      pendingEmail: request.email,
    );
  }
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

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(_InMemorySecureStorage());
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

Future<void> _fillValidForm(WidgetTester tester) async {
  await tester.enterText(find.byKey(const Key('register.name')), 'Test User');
  await tester.enterText(
    find.byKey(const Key('register.email')),
    'user@example.com',
  );
  await tester.enterText(
    find.byKey(const Key('register.password')),
    'secret-pass',
  );
  await tester.enterText(
    find.byKey(const Key('register.confirmPassword')),
    'secret-pass',
  );
  await tester.ensureVisible(find.byKey(const Key('register.terms')));
  await tester.tap(find.byKey(const Key('register.terms')));
  await tester.pump();
}

void _setLargeSurface(WidgetTester tester) {
  tester.view.physicalSize = const Size(1200, 2400);
  tester.view.devicePixelRatio = 1;
}

void main() {
  testWidgets('registration heading renders', (tester) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _RegisterTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const RegisterScreen(onSignIn: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
      ]),
    );
    await tester.pumpAndSettle();

    expect(find.text('Create your Hoomi account'), findsOneWidget);
  });

  testWidgets('name email and password are required', (tester) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _RegisterTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const RegisterScreen(onSignIn: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
      ]),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('register.submit')));
    await tester.pumpAndSettle();

    expect(find.text('Name is required'), findsOneWidget);
    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
    expect(controller.submittedRequest, isNull);
  });

  testWidgets('group token can be empty and request keeps token nullable', (
    tester,
  ) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _RegisterTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const RegisterScreen(onSignIn: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
      ]),
    );
    await tester.pumpAndSettle();

    await _fillValidForm(tester);
    await tester.tap(find.byKey(const Key('register.submit')));
    await tester.pumpAndSettle();

    expect(controller.submittedRequest, isNotNull);
    expect(controller.submittedRequest!.token, isNull);
    expect(controller.submittedRequest!.email, 'user@example.com');
  });

  testWidgets('backend failure shows registerBackendError', (tester) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _RegisterTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    )..shouldFail = true;

    await tester.pumpWidget(
      _wrap(const RegisterScreen(onSignIn: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
      ]),
    );
    await tester.pumpAndSettle();

    await _fillValidForm(tester);
    await tester.tap(find.byKey(const Key('register.submit')));
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Hoomi could not create the account. Review the highlighted fields and try again.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('password shorter than 8 runes is rejected locally', (
    tester,
  ) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _RegisterTestController(
      read: container.read,
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const RegisterScreen(onSignIn: _noop), [
        authControllerProvider.overrideWith((ref) => controller),
      ]),
    );
    await tester.pumpAndSettle();
    await _fillValidForm(tester);
    // Four emoji: 8 UTF-16 units but only 4 characters for the backend.
    const emoji = '\u{1F600}\u{1F600}\u{1F600}\u{1F600}';
    await tester.enterText(find.byKey(const Key('register.password')), emoji);
    await tester.enterText(
      find.byKey(const Key('register.confirmPassword')),
      emoji,
    );
    await tester.tap(find.byKey(const Key('register.submit')));
    await tester.pumpAndSettle();

    expect(find.text('Password must be at least 8 characters'), findsOneWidget);
    expect(controller.submittedRequest, isNull);
  });
}

void _noop() {}
