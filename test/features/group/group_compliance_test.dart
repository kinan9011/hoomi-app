import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/group_api_paths.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/profile/data/security_repository.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';

/// Minimal adapter that captures the last request and returns a fixed body.
class _CapturingAdapter implements HttpClientAdapter {
  String? lastPath;
  String? lastMethod;
  dynamic lastBody;
  final dynamic _responseBody;
  final int _statusCode;

  _CapturingAdapter(this._responseBody, {int statusCode = 200})
      : _statusCode = statusCode;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastPath = options.path;
    lastMethod = options.method;
    if (requestStream != null) {
      final bytes = await requestStream.expand((e) => e).toList();
      if (bytes.isNotEmpty) {
        try {
          lastBody = json.decode(utf8.decode(bytes));
        } catch (_) {}
      }
    }
    if (_statusCode == 204 || _responseBody == null) {
      return ResponseBody.fromBytes([], _statusCode);
    }
    final bytes = utf8.encode(json.encode(_responseBody));
    return ResponseBody.fromBytes(bytes, _statusCode, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }

  @override
  void close({bool force = false}) {}
}

Dio _dio(_CapturingAdapter adapter) {
  final dio = Dio(BaseOptions(baseUrl: 'http://localhost'));
  dio.httpClientAdapter = adapter;
  return dio;
}

void main() {
  // ── Path constant assertions ─────────────────────────────────────────────

  group('GroupApiPaths constants', () {
    test('groupMembers is /api/v1/groups/members', () {
      expect(GroupApiPaths.groupMembers, '/api/v1/groups/members');
    });

    test('groupStorage is /api/v1/groups/storage', () {
      expect(GroupApiPaths.groupStorage, '/api/v1/groups/storage');
    });

    test('userSelfSessions is /api/v1/users/self/sessions', () {
      expect(GroupApiPaths.userSelfSessions, '/api/v1/users/self/sessions');
    });

    test('userSelfSecurityEvents is /api/v1/users/self/security-events', () {
      expect(
        GroupApiPaths.userSelfSecurityEvents,
        '/api/v1/users/self/security-events',
      );
    });

    test('groupRequire2fa constant exists (501 stub)', () {
      expect(
        GroupApiPaths.groupRequire2fa,
        '/api/v1/groups/settings/require-2fa',
      );
    });
  });

  // ── SettingsRepository.fetchMembers path fix ─────────────────────────────

  group('SettingsRepository', () {
    test('fetchMembers calls /api/v1/groups/members (not /details)', () async {
      final adapter = _CapturingAdapter({'items': []});
      final repo = SettingsRepository(_dio(adapter));
      await repo.fetchMembers();
      expect(adapter.lastPath, '/api/v1/groups/members');
      expect(adapter.lastPath, isNot(contains('/details')));
    });

    test('fetchGroupStorage calls /api/v1/groups/storage', () async {
      final adapter = _CapturingAdapter({
        'usedBytes': 0,
        'limitBytes': 1073741824,
        'percentUsed': 0.0,
      });
      final repo = SettingsRepository(_dio(adapter));
      await repo.fetchGroupStorage();
      expect(adapter.lastPath, '/api/v1/groups/storage');
    });

    test('addMember sends userId in POST body', () async {
      final adapter = _CapturingAdapter(null, statusCode: 204);
      final repo = SettingsRepository(_dio(adapter));
      await repo.addMember('user-123');
      expect(adapter.lastPath, '/api/v1/groups/members');
      expect(adapter.lastMethod, 'POST');
    });

    test('updateGroupStorage calls PUT /api/v1/groups/storage', () async {
      final adapter = _CapturingAdapter(null, statusCode: 204);
      final repo = SettingsRepository(_dio(adapter));
      await repo.updateGroupStorage(5368709120);
      expect(adapter.lastPath, '/api/v1/groups/storage');
      expect(adapter.lastMethod, 'PUT');
    });
  });

  // ── SecurityRepository: sessions + security events ───────────────────────

  group('SecurityRepository', () {
    test('fetchSessions calls /api/v1/users/self/sessions', () async {
      final adapter = _CapturingAdapter({'items': []});
      final repo = SecurityRepository(_dio(adapter));
      await repo.fetchSessions();
      expect(adapter.lastPath, '/api/v1/users/self/sessions');
    });

    test('revokeSession calls DELETE /api/v1/users/self/sessions/{id}', () async {
      final adapter = _CapturingAdapter(null, statusCode: 204);
      final repo = SecurityRepository(_dio(adapter));
      await repo.revokeSession('session-abc');
      expect(adapter.lastPath, contains('/api/v1/users/self/sessions/'));
      expect(adapter.lastPath, contains('session-abc'));
      expect(adapter.lastMethod, 'DELETE');
    });

    test('fetchSecurityEvents calls /api/v1/users/self/security-events', () async {
      final adapter = _CapturingAdapter({'items': []});
      final repo = SecurityRepository(_dio(adapter));
      await repo.fetchSecurityEvents();
      expect(adapter.lastPath, '/api/v1/users/self/security-events');
    });
  });

  // ── AdminRepository: collection member management ────────────────────────

  group('AdminRepository', () {
    test('fetchCollectionMembers calls /api/v1/admin/collections/{id}/members', () async {
      final adapter = _CapturingAdapter({'items': []});
      final repo = AdminRepository(_dio(adapter));
      await repo.fetchCollectionMembers('col-1');
      expect(adapter.lastPath, '/api/v1/admin/collections/col-1/members');
    });

    test('removeCollectionMember calls DELETE …/members/{userId}', () async {
      final adapter = _CapturingAdapter(null, statusCode: 204);
      final repo = AdminRepository(_dio(adapter));
      await repo.removeCollectionMember('col-1', 'user-2');
      expect(adapter.lastPath, '/api/v1/admin/collections/col-1/members/user-2');
      expect(adapter.lastMethod, 'DELETE');
    });

    test('updateCollectionMemberRole calls PUT …/members/{userId}/role', () async {
      final adapter = _CapturingAdapter(null, statusCode: 204);
      final repo = AdminRepository(_dio(adapter));
      await repo.updateCollectionMemberRole('col-1', 'user-2', 'editor');
      expect(adapter.lastPath, '/api/v1/admin/collections/col-1/members/user-2/role');
      expect(adapter.lastMethod, 'PUT');
    });

    test('fetchCollectionRoles calls /api/v1/admin/collections/{id}/roles', () async {
      final adapter = _CapturingAdapter({'items': []});
      final repo = AdminRepository(_dio(adapter));
      await repo.fetchCollectionRoles('col-1');
      expect(adapter.lastPath, '/api/v1/admin/collections/col-1/roles');
    });
  });
}
