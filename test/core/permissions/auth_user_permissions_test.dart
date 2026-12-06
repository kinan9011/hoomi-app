import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/core/permissions/auth_user_permissions.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';

void main() {
  group('AuthUserPermissions', () {
    test('PERM-01: can() returns true when permission present in list', () {
      const user = AuthUser(
        id: 'u1',
        name: 'Test',
        email: 't@t.com',
        isSuperuser: false,
        isBlocked: false,
        defaultGroupId: 'group-1',
        isOwner: false,
        permissions: ['items:write'],
      );

      expect(user.can('items:write'), isTrue);
    });

    test('PERM-02: canAny() returns true when any permission matches', () {
      const user = AuthUser(
        id: 'u1',
        name: 'Test',
        email: 't@t.com',
        isSuperuser: false,
        isBlocked: false,
        defaultGroupId: 'group-1',
        isOwner: false,
        permissions: ['items:read', 'items:write'],
      );

      expect(user.canAny(['admin:all', 'items:write']), isTrue);
    });
  });
}
