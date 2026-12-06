import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';

void main() {
  group('auth models', () {
    test('LoginRequest serializes email as backend username', () {
      final request = LoginRequest(
        email: 'a@b.com',
        password: 'p',
        stayLoggedIn: true,
      );

      expect(request.toJson(), {
        'username': 'a@b.com',
        'password': 'p',
        'stayLoggedIn': true,
      });
    });

    test('RegisterRequest serializes optional group token as token', () {
      final request = RegisterRequest(
        token: 'invite-token',
        name: 'Test User',
        email: 'a@b.com',
        password: 'password',
      );

      expect(request.toJson(), {
        'token': 'invite-token',
        'name': 'Test User',
        'email': 'a@b.com',
        'password': 'password',
      });
    });

    test(
      'TokenResponse parses explicit and default twoFactorRequired values',
      () {
        final requiresTwoFactor = TokenResponse.fromJson({
          'token': 'Bearer token',
          'expiresAt': '2026-05-09T12:34:56.000Z',
          'attachmentToken': 'attachment',
          'twoFactorRequired': true,
        });

        final noTwoFactorField = TokenResponse.fromJson({
          'token': 'Bearer token',
          'expiresAt': '2026-05-09T12:34:56.000Z',
        });

        expect(requiresTwoFactor.twoFactorRequired, isTrue);
        expect(noTwoFactorField.twoFactorRequired, isFalse);
        expect(noTwoFactorField.attachmentToken, isNull);
      },
    );

    test('WrappedAuthUser unwraps item payload', () {
      final wrapped = WrappedAuthUser.fromJson({
        'item': {
          'id': 'user-1',
          'name': 'Test User',
          'email': 'a@b.com',
          'isSuperuser': false,
          'isBlocked': false,
          'defaultGroupId': 'group-1',
          'groupIds': ['group-1', 'group-2'],
          'isOwner': true,
          'oidcIssuer': null,
          'oidcSubject': null,
          'permissions': ['inventory.read'],
          'groupRole': '',
        },
      });

      expect(wrapped.item.id, 'user-1');
      expect(wrapped.item.groupIds, ['group-1', 'group-2']);
      expect(wrapped.item.permissions, ['inventory.read']);
    });

    test('TwoFactorVerifyRequest serializes recovery method and code', () {
      const request = TwoFactorVerifyRequest(
        method: 'recovery',
        code: 'ABCD-EFGH',
      );

      expect(request.toJson(), {'method': 'recovery', 'code': 'ABCD-EFGH'});
    });

    // F-002 audit: backend `DefaultGroupID uuid.UUID` is non-nullable.
    group('AuthUser.defaultGroupId', () {
      test('round-trips through fromJson/toJson', () {
        const user = AuthUser(
          id: 'u-1',
          name: 'Alice',
          email: 'a@example.com',
          isSuperuser: false,
          isBlocked: false,
          defaultGroupId: 'group-1',
          isOwner: false,
        );
        final json = user.toJson();
        expect(json['defaultGroupId'], 'group-1');
        final parsed = AuthUser.fromJson(json);
        expect(parsed.defaultGroupId, 'group-1');
        expect(parsed, equals(user));
      });

      test('fromJson throws when defaultGroupId is missing', () {
        const json = <String, dynamic>{
          'id': 'u-1',
          'name': 'Alice',
          'email': 'a@example.com',
          'isSuperuser': false,
          'isBlocked': false,
          'groupIds': <String>[],
          'isOwner': false,
        };
        expect(() => AuthUser.fromJson(json), throwsA(isA<TypeError>()));
      });
    });
  });
}
