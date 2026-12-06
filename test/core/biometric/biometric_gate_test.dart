import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/biometric/biometric_gate.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:local_auth/local_auth.dart';
import 'package:local_auth_platform_interface/local_auth_platform_interface.dart'
    show AuthMessages;

class _FakeAuth extends LocalAuthentication {
  _FakeAuth(this.onAuthenticate);

  final Future<bool> Function() onAuthenticate;
  int calls = 0;

  @override
  Future<bool> get canCheckBiometrics async => true;

  @override
  Future<bool> isDeviceSupported() async => true;

  @override
  Future<bool> authenticate({
    required String localizedReason,
    Iterable<AuthMessages> authMessages = const <AuthMessages>[],
    bool biometricOnly = false,
    bool sensitiveTransaction = true,
    bool persistAcrossBackgrounding = false,
  }) {
    calls++;
    return onAuthenticate();
  }
}

Widget _app(LocalAuthentication auth) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(
    body: BiometricGate(localAuth: auth, child: const Text('secret')),
  ),
);

void main() {
  // Regression: every PlatformException used to "degrade gracefully" and
  // show the content, so five wrong fingerprints (LockedOut) unlocked it.
  testWidgets('biometric lockout keeps the content locked', (tester) async {
    final auth = _FakeAuth(
      () async => throw PlatformException(code: 'LockedOut'),
    );
    await tester.pumpWidget(_app(auth));
    await tester.pumpAndSettle();

    expect(find.text('secret'), findsNothing);
    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
  });

  testWidgets('a device with no credentials shows the content', (tester) async {
    final auth = _FakeAuth(
      () async => throw PlatformException(code: 'NotEnrolled'),
    );
    await tester.pumpWidget(_app(auth));
    await tester.pumpAndSettle();

    expect(find.text('secret'), findsOneWidget);
  });

  // local_auth 3 reports most failures as typed LocalAuthExceptions.
  testWidgets('a typed biometric lockout keeps the content locked', (
    tester,
  ) async {
    final auth = _FakeAuth(
      () async => throw const LocalAuthException(
        code: LocalAuthExceptionCode.biometricLockout,
      ),
    );
    await tester.pumpWidget(_app(auth));
    await tester.pumpAndSettle();

    expect(find.text('secret'), findsNothing);
    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
  });

  testWidgets('a typed no-credentials error shows the content', (tester) async {
    final auth = _FakeAuth(
      () async => throw const LocalAuthException(
        code: LocalAuthExceptionCode.noCredentialsSet,
      ),
    );
    await tester.pumpWidget(_app(auth));
    await tester.pumpAndSettle();

    expect(find.text('secret'), findsOneWidget);
  });

  testWidgets('returning from background asks again', (tester) async {
    final auth = _FakeAuth(() async => true);
    await tester.pumpWidget(_app(auth));
    await tester.pumpAndSettle();
    expect(find.text('secret'), findsOneWidget);
    expect(auth.calls, 1);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();

    expect(auth.calls, 2);
    expect(find.text('secret'), findsOneWidget);
  });
}
