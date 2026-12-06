// test/features/settings/group_compliance_test.dart
// Phase 115 compliance tests — Group, User, Sharing, Permissions paths.

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/group_api_paths.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/profile/models/security_models.dart';

void main() {
  group('GroupApiPaths constants', () {
    test('groupMembers is the correct backend path', () {
      expect(GroupApiPaths.groupMembers, '/api/v1/groups/members');
    });

    test('groupStorage is defined', () {
      expect(GroupApiPaths.groupStorage, '/api/v1/groups/storage');
    });

    test('userSelfSessions is defined', () {
      expect(GroupApiPaths.userSelfSessions, '/api/v1/users/self/sessions');
    });

    test('userSelfSecurityEvents is defined', () {
      expect(
        GroupApiPaths.userSelfSecurityEvents,
        '/api/v1/users/self/security-events',
      );
    });

    test(
      'userSelfAuthLinks is defined (false-positive gap audit coverage)',
      () {
        expect(
          GroupApiPaths.userSelfAuthLinks,
          '/api/v1/users/self/auth-links',
        );
      },
    );

    test(
      'groupRequire2fa is defined (501 backend stub, path constant only)',
      () {
        expect(
          GroupApiPaths.groupRequire2fa,
          '/api/v1/groups/settings/require-2fa',
        );
      },
    );
  });

  group('GroupMember schema (GAP-044 fix)', () {
    test('GroupMember deserialises UserSummary with isOwner and no role', () {
      final json = {
        'id': 'user-1',
        'name': 'Alice',
        'email': 'alice@example.com',
        'isOwner': true,
      };
      final member = GroupMember.fromJson(json);
      expect(member.id, 'user-1');
      expect(member.isOwner, isTrue);
      expect(member.role, isNull);
      expect(member.joinedAt, isNull);
    });

    test('GroupMember accepts optional role and joinedAt when present', () {
      final json = {
        'id': 'user-2',
        'name': 'Bob',
        'email': 'bob@example.com',
        'isOwner': false,
        'role': 'editor',
        'joinedAt': '2024-01-01T00:00:00Z',
      };
      final member = GroupMember.fromJson(json);
      expect(member.role, 'editor');
      expect(member.joinedAt, isNotNull);
    });
  });

  group('GroupStorageInfo model (GAP-040)', () {
    test('GroupStorageInfo deserialises correctly', () {
      final json = {
        'usedBytes': 1024,
        'limitBytes': 10240,
        'percentUsed': 10.0,
      };
      final info = GroupStorageInfo.fromJson(json);
      expect(info.usedBytes, 1024);
      expect(info.limitBytes, 10240);
      expect(info.percentUsed, 10.0);
    });
  });

  group('UserSession model (GAP-082)', () {
    test('UserSession deserialises SessionOut fields', () {
      final json = {
        'id': 'sess-1',
        'createdAt': '2024-01-01T00:00:00Z',
        'deviceLabel': 'iPhone 15',
        'expiresAt': '2024-02-01T00:00:00Z',
        'ipAddress': '1.2.3.4',
        'isCurrent': true,
        'userAgent': 'Mozilla/5.0',
      };
      final session = UserSession.fromJson(json);
      expect(session.id, 'sess-1');
      expect(session.isCurrent, isTrue);
      expect(session.deviceLabel, 'iPhone 15');
    });

    test('UserSession works with missing optional fields', () {
      final json = {
        'id': 'sess-2',
        'createdAt': '2024-01-01T00:00:00Z',
        'isCurrent': false,
      };
      final session = UserSession.fromJson(json);
      expect(session.isCurrent, isFalse);
    });
  });

  group('SecurityEvent model (GAP-081)', () {
    test('SecurityEvent deserialises SecurityEventOut fields', () {
      final json = {
        'id': 'evt-1',
        'createdAt': '2024-01-01T00:00:00Z',
        'eventType': 'login_success',
        'ipAddress': '1.2.3.4',
        'metadata': {'provider': 'totp'},
      };
      final event = SecurityEvent.fromJson(json);
      expect(event.id, 'evt-1');
      expect(event.eventType, 'login_success');
      expect(event.metadata, isNotNull);
    });
  });
}
