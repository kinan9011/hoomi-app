// test/features/group/group_compliance_test.dart
// Constant assertions pass GREEN immediately.
// Repo/integration tests are RED (skip) until Plans 01-03 implement them.

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/group_api_paths.dart';

void main() {
  group('GroupApiPaths constants', () {
    test('group members path matches backend spec', () {
      expect(GroupApiPaths.groupMembers, equals('/api/v1/groups/members'));
    });

    test('user sessions path matches backend spec', () {
      expect(GroupApiPaths.userSessions, equals('/api/v1/users/self/sessions'));
    });

    test('user security events path matches backend spec', () {
      expect(GroupApiPaths.userSecurityEvents,
          equals('/api/v1/users/self/security-events'));
    });

    test('group storage path matches backend spec', () {
      expect(GroupApiPaths.groupStorage, equals('/api/v1/groups/storage'));
    });

    test('shares path matches backend spec', () {
      expect(GroupApiPaths.shares, equals('/api/v1/shares'));
    });
  });

  group('SettingsRepository members path fix (RED until Plan-01)', () {
    test('fetchMembers calls GET /api/v1/groups/members (not /details)', () async {
      // TODO: MockAdapter assertion — replace skip when Plan-01 ships.
    }, skip: 'RED — implement in Plan-01');
  });

  group('SecurityRepository sessions (RED until Plan-02)', () {
    test('fetchSessions calls GET /api/v1/users/self/sessions', () async {
      // TODO: MockAdapter assertion.
    }, skip: 'RED — implement in Plan-02');

    test('revokeSession calls DELETE /api/v1/users/self/sessions/{id}', () async {
      // TODO: MockAdapter assertion.
    }, skip: 'RED — implement in Plan-02');
  });

  group('SettingsRepository storage (RED until Plan-01)', () {
    test('fetchGroupStorage calls GET /api/v1/groups/storage', () async {
      // TODO: MockAdapter assertion.
    }, skip: 'RED — implement in Plan-01');
  });
}
