// Contract checks against the Go backend (Hoomi-Test/hoomi):
// - PUT /admin/users/{id}/block decodes {"blocked": bool}; there is no /unblock.
// - There is no per-tier bulk route; bulk assign is one PUT per user, and
//   the assign body is snake_case (`tier_id`, `expires_at`, `notes`).
// - GET /admin/users returns one MemberDetail row per membership.
// - GET /admin/subscription/users is a plain list with a nullable
//   `subscription`; tiers are repo.SubscriptionTierOut (priceCents, limits).
// - Unblock requests carry `message` and `status`; role change sends roleId.
// - There is no /templates/{id}/duplicate; the copy is GET + POST /templates.
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/templates/data/templates_repository.dart';

class _Recorder implements HttpClientAdapter {
  _Recorder([this.response = const {}]);

  final Object? response;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromBytes(
      utf8.encode(json.encode(response)),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Answers 500 for [failPath], 200 otherwise.
class _FailFor implements HttpClientAdapter {
  _FailFor(this.failPath);

  final String failPath;
  final paths = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    paths.add(options.path);
    return ResponseBody.fromBytes(
      utf8.encode('{}'),
      options.path == failPath ? 500 : 200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Dio _dio(_Recorder r) =>
    Dio(BaseOptions(baseUrl: 'https://test.local'))..httpClientAdapter = r;

void main() {
  test('block and unblock both PUT /block with the blocked flag', () async {
    final rec = _Recorder();
    final repo = AdminRepository(_dio(rec));

    await repo.blockUser('u1');
    await repo.unblockUser('u1');

    expect(rec.requests.map((r) => r.method), ['PUT', 'PUT']);
    expect(
      rec.requests.map((r) => r.path),
      everyElement('/api/v1/admin/users/u1/block'),
    );
    expect(rec.requests[0].data, {'blocked': true});
    expect(rec.requests[1].data, {'blocked': false});
  });

  test(
    'bulk tier assign sends one per-user PUT with the chosen tier',
    () async {
      final rec = _Recorder();
      await AdminRepository(_dio(rec)).bulkAssignTier(['a', 'b'], 't1');

      expect(rec.requests.map((r) => '${r.method} ${r.path}'), [
        'PUT /api/v1/admin/subscription/users/a',
        'PUT /api/v1/admin/subscription/users/b',
      ]);
      expect(
        rec.requests.map((r) => r.data),
        everyElement({'tier_id': 't1', 'expires_at': null}),
      );
    },
  );

  test(
    'bulk tier assign keeps going and returns the users that failed',
    () async {
      final rec = _FailFor('/api/v1/admin/subscription/users/b');
      final failed = await AdminRepository(
        Dio(BaseOptions(baseUrl: 'https://test.local'))
          ..httpClientAdapter = rec,
      ).bulkAssignTier(['a', 'b', 'c'], 't1');

      expect(failed, ['b']);
      expect(rec.paths, hasLength(3));
    },
  );

  test('assignUserTier sends snake_case expiry and notes', () async {
    final rec = _Recorder();
    await AdminRepository(_dio(rec)).assignUserTier(
      'u1',
      't1',
      expiresAt: DateTime.utc(2027, 1, 31, 12),
      notes: ' comp ',
    );

    expect(rec.requests.single.data, {
      'tier_id': 't1',
      'expires_at': '2027-01-31T12:00:00.000Z',
      'notes': 'comp',
    });
  });

  test('fetchUsers folds membership rows into one user each', () async {
    Map<String, dynamic> row(String user, String group, String joined) => {
      'id': 'm-$user-$group',
      'userId': user,
      'userName': 'User $user',
      'userEmail': '$user@test.com',
      'groupId': group,
      'groupName': 'Group $group',
      'roleId': 'r-$group',
      'roleName': 'Owner',
      'isSuperuser': false,
      'isBlocked': user == 'b',
      'has2fa': true,
      'joinedAt': joined,
    };
    final rec = _Recorder([
      row('a', 'g1', '2026-02-01T00:00:00Z'),
      row('b', 'g1', '2026-03-01T00:00:00Z'),
      row('a', 'g2', '2026-01-01T00:00:00Z'),
    ]);

    final users = await AdminRepository(_dio(rec)).fetchUsers();

    expect(rec.requests.single.queryParameters, isEmpty);
    expect(users.map((u) => u.id), ['a', 'b']);
    expect(users.first.memberships.map((m) => m.groupName), [
      'Group g1',
      'Group g2',
    ]);
    expect(users.first.joinedAt, DateTime.utc(2026));
    expect(users.last.isBlocked, isTrue);
  });

  test('fetchUserSubscriptions reads the plain list shape', () async {
    final rec = _Recorder([
      {
        'userId': 'u1',
        'userName': 'Alice',
        'userEmail': 'a@test.com',
        'subscription': {
          'id': 's1',
          'userId': 'u1',
          'tierId': 't1',
          'status': 'active',
          'startedAt': '2026-01-01T00:00:00Z',
          'expiresAt': '2027-01-01T00:00:00Z',
          'assignedBy': 'stripe',
          'tier': {'id': 't1', 'name': 'Pro'},
        },
      },
      {
        'userId': 'u2',
        'userName': 'Bob',
        'userEmail': 'b@test.com',
        'subscription': null,
      },
    ]);

    final users = await AdminRepository(_dio(rec)).fetchUserSubscriptions();

    expect(rec.requests.single.queryParameters, isEmpty);
    expect(users.first.tierId, 't1');
    expect(users.first.subscription!.assignedBy, 'stripe');
    expect(users.first.subscription!.tier!.name, 'Pro');
    expect(users.last.subscription, isNull);
  });

  test('createTier sends the SubscriptionTierCreate keys', () async {
    final rec = _Recorder({'id': 't1', 'name': 'Pro'});
    await AdminRepository(_dio(rec)).createTier(
      const AdminSubscriptionTierInput(
        name: 'Pro',
        slug: 'pro',
        maxCollections: 3,
        priceCents: 999,
      ),
    );

    final body = rec.requests.single.data as Map<String, dynamic>;
    expect(body['slug'], 'pro');
    expect(body['isActive'], isTrue);
    expect(body['priceCents'], 999);
    expect(body['currency'], 'usd');
    expect(body['storageLimitMb'], 0);
    expect(body['billingInterval'], isNull);
    expect(body, isNot(contains('price')));
    expect(body, isNot(contains('limits')));
  });

  test('unblock requests: status filter and the message field', () async {
    final rec = _Recorder([
      {
        'id': 'r1',
        'createdAt': '2026-01-01T00:00:00Z',
        'userId': 'u1',
        'userName': 'Alice',
        'userEmail': 'a@test.com',
        'message': 'Please',
        'status': 'denied',
        'adminReason': null,
      },
    ]);
    final repo = AdminRepository(_dio(rec));

    final requests = await repo.fetchUnblockRequests(status: 'pending');
    await repo.fetchUnblockRequests();

    expect(rec.requests.first.queryParameters, {'status': 'pending'});
    expect(rec.requests.last.queryParameters, isEmpty);
    expect(requests.single.message, 'Please');
    expect(requests.single.status, 'denied');
  });

  test('pending unblock count reads {"count": n}', () async {
    final rec = _Recorder({'count': 4});
    expect(await AdminRepository(_dio(rec)).fetchPendingUnblockCount(), 4);
    expect(rec.requests.single.path, '/api/v1/admin/unblock-requests/count');
  });

  test('member role change sends roleId', () async {
    final rec = _Recorder();
    await AdminRepository(
      _dio(rec),
    ).updateCollectionMemberRole('c1', 'u1', 'role-uuid');

    expect(rec.requests.single.method, 'PUT');
    expect(rec.requests.single.data, {'roleId': 'role-uuid'});
  });

  test('collection roles tolerate null permissions', () async {
    final rec = _Recorder([
      {
        'id': 'r1',
        'name': 'Viewer',
        'description': 'Read only',
        'permissions': null,
        'isSystem': true,
        'groupId': 'c1',
        'userCount': 2,
      },
    ]);
    final roles = await AdminRepository(_dio(rec)).fetchCollectionRoles('c1');
    expect(roles.single.permissions, isEmpty);
  });

  test('template copy maps nested defaults to ids and drops field ids', () {
    final source = ItemTemplateOut.fromJson({
      'id': 'tpl',
      'name': 'Laptop',
      'notes': 'n',
      'defaultQuantity': 2,
      'createdAt': '2026-01-01T00:00:00Z',
      'updatedAt': '2026-01-01T00:00:00Z',
      'defaultLocation': {'id': 'loc', 'name': 'Office'},
      'defaultTags': [
        {'id': 't1', 'name': 'IT'},
      ],
      'fields': [
        {'id': 'f1', 'type': 'text', 'name': 'Serial', 'textValue': 'x'},
      ],
    });
    final body = TemplateCreateBody.fromTemplate(
      source,
      name: 'Laptop (copy)',
      keepFieldIds: false,
    ).toJson();

    expect(body['name'], 'Laptop (copy)');
    expect(body['notes'], 'n');
    expect(body['defaultQuantity'], 2);
    expect(body['defaultLocationId'], 'loc');
    expect(body['defaultTagIds'], ['t1']);
    expect(body['fields'], [
      {'type': 'text', 'name': 'Serial', 'textValue': 'x'},
    ]);
  });

  test('duplicateTemplate GETs the source then POSTs the copy', () async {
    final rec = _Recorder({
      'id': 'tpl',
      'name': 'Laptop',
      'createdAt': '2026-01-01T00:00:00Z',
      'updatedAt': '2026-01-01T00:00:00Z',
    });
    await TemplatesRepository(_dio(rec)).duplicateTemplate('tpl', name: 'C');

    expect(rec.requests.map((r) => '${r.method} ${r.path}'), [
      'GET /api/v1/templates/tpl',
      'POST /api/v1/templates',
    ]);
    expect((rec.requests.last.data as Map)['name'], 'C');
  });
}
