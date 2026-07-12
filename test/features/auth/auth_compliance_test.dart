import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/auth_api_paths.dart';

void main() {
  group('AuthApiPaths constants', () {
    test('refresh path matches backend spec', () {
      expect(AuthApiPaths.refresh, equals('/api/v1/users/refresh'));
    });

    test('webauthn begin path matches backend spec', () {
      expect(AuthApiPaths.webauthnBegin,
          equals('/api/v1/users/self/webauthn/register/begin'));
    });

    test('public tiers path matches backend spec', () {
      expect(AuthApiPaths.publicTiers, equals('/api/v1/tiers'));
    });

    test('landing page path matches backend spec', () {
      expect(AuthApiPaths.landingPage, equals('/api/v1/landing-page'));
    });
  });

  group('AuthRepository refresh path (RED until Plan-01)', () {
    test('refreshToken calls POST /api/v1/users/refresh', () async {
      // TODO: set up MockAdapter, call refreshToken(), assert intercepted path.
    }, skip: 'RED — implement in Plan-01');
  });

  group('SecurityRepository WebAuthn stubs (RED until Plan-02)', () {
    test('beginWebAuthnRegistration exists and calls correct path', () async {
      // TODO: stub Dio, call beginWebAuthnRegistration(), assert path.
    }, skip: 'RED — implement in Plan-02');

    test('deleteWebAuthnCredential calls DELETE with credential id', () async {
      // TODO: stub Dio, call deleteWebAuthnCredential(id), assert path.
    }, skip: 'RED — implement in Plan-02');
  });
}
