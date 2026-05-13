import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/data/auth_repository.dart';
import 'package:hoomi_app/features/auth/ui/two_factor_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _MemoryStorage {
  String? token;
  Future<String?> read({required String key}) async => token;
  Future<void> write({required String key, required String value}) async {
    token = value;
  }

  Future<void> delete({required String key}) async {
    token = null;
  }
}

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(_MemoryStorage());
}

class _FakeRepository extends AuthRepository {
  _FakeRepository() : super(Dio());
}

class _TwoFactorController extends AuthController {
  _TwoFactorController({
    required super.read,
    required super.repository,
    required super.tokenStore,
  }) {
    state = const AuthState(
      status: AuthStatus.twoFactorRequired,
      errorMessage: null,
    );
  }

  String? method;
  String? code;
  bool shouldFail = false;

  @override
  Future<void> verifyTwoFactor({
    required String method,
    required String code,
  }) async {
    this.method = method;
    this.code = code;
    if (shouldFail) {
      state = const AuthState(
        status: AuthStatus.twoFactorRequired,
        errorMessage: 'twoFactor',
      );
    }
  }
}

Widget _wrap(Widget child, List<Override> overrides) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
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
  testWidgets('authenticator mode submits totp', (tester) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _TwoFactorController(
      read: container.read,
      repository: _FakeRepository(),
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const TwoFactorScreen(), [
        authControllerProvider.overrideWith((ref) => controller),
      ]),
    );
    await tester.pumpAndSettle();

    expect(find.text('Authentication Code'), findsOneWidget);
    await tester.enterText(find.byType(EditableText).first, '123456');
    await tester.tap(find.text('Verify Login Code'));
    await tester.pumpAndSettle();

    expect(controller.method, 'totp');
  });

  testWidgets('recovery toggle submits recovery', (tester) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _TwoFactorController(
      read: container.read,
      repository: _FakeRepository(),
      tokenStore: _FakeTokenStore(),
    );

    await tester.pumpWidget(
      _wrap(const TwoFactorScreen(), [
        authControllerProvider.overrideWith((ref) => controller),
      ]),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Use Recovery Code'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'ABCD-EFGH');
    await tester.tap(find.text('Verify Login Code'));
    await tester.pumpAndSettle();

    expect(controller.method, 'recovery');
    expect(controller.code, 'ABCD-EFGH');
  });

  testWidgets('backend failure shows twoFactorBackendError and stays visible', (
    tester,
  ) async {
    _setLargeSurface(tester);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final controller = _TwoFactorController(
      read: container.read,
      repository: _FakeRepository(),
      tokenStore: _FakeTokenStore(),
    )..shouldFail = true;

    await tester.pumpWidget(
      _wrap(const TwoFactorScreen(), [
        authControllerProvider.overrideWith((ref) => controller),
      ]),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText).first, '123456');
    await tester.tap(find.text('Verify Login Code'));
    await tester.pumpAndSettle();

    expect(
      find.text('Hoomi could not verify that code. Check it and try again.'),
      findsOneWidget,
    );
    expect(find.text('Two-Factor Verification'), findsOneWidget);
  });
}
