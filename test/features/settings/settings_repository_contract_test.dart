import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

/// Answers by path and records every request. Bodies mirror the Go
/// handlers in Hoomi-Test/hoomi/backend (see the settings audit report).
class _RoutingAdapter implements HttpClientAdapter {
  final requests = <RequestOptions>[];
  final responses = <String, (int, Object?)>{};

  RequestOptions request(String path) =>
      requests.lastWhere((r) => r.path == path);

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final (status, body) = responses[options.path] ?? (204, null);
    return ResponseBody.fromString(
      body == null ? '' : jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

void main() {
  late _RoutingAdapter adapter;
  late SettingsRepository repo;

  setUp(() {
    adapter = _RoutingAdapter();
    repo = SettingsRepository(Dio()..httpClientAdapter = adapter);
  });

  test('fetchMembers merges each member role from /members/roles', () async {
    adapter.responses['/api/v1/groups/members'] = (
      200,
      [
        {'id': 'u1', 'name': 'Ana', 'email': 'ana@x.io', 'isOwner': true},
        {'id': 'u2', 'name': 'Bo', 'email': 'bo@x.io', 'isOwner': false},
      ],
    );
    adapter.responses['/api/v1/groups/members/roles'] = (
      200,
      [
        {
          'id': 'm1',
          'userId': 'u1',
          'groupId': 'g',
          'roleId': 'r-owner',
          'roleName': 'Owner',
          'permissions': <String>[],
        },
      ],
    );

    final members = await repo.fetchMembers();

    expect(members.map((m) => m.role), ['Owner', null]);
    expect(members.first.roleId, 'r-owner');
    expect(members.last.roleId, '');
  });

  test('updateMemberRole sends {roleId}', () async {
    adapter.responses['/api/v1/groups/members/u2/role'] = (200, {'id': 'm2'});
    await repo.updateMemberRole('u2', 'r-guest');
    expect(adapter.request('/api/v1/groups/members/u2/role').data, {
      'roleId': 'r-guest',
    });
  });

  test('testNotifier posts the notifier URL', () async {
    adapter.responses['/api/v1/notifiers/test'] = (200, null);
    await repo.testNotifier('discord://token@123');
    expect(adapter.request('/api/v1/notifiers/test').data, {
      'url': 'discord://token@123',
    });
  });

  test(
    'createShare without filters sends scope all and a UTC expiry',
    () async {
      adapter.responses['/api/v1/shares'] = (
        201,
        {
          'id': 's1',
          'shareToken': 'tok',
          'createdAt': '2026-10-13T10:00:00Z',
          'groupId': 'g',
          'tagIds': '[]',
          'itemIds': '',
          'scope': 'all',
        },
      );
      final share = await repo.createShare(
        CreateShareRequest(expiresAt: DateTime(2026, 11, 1, 23, 59)),
      );

      final body =
          adapter.request('/api/v1/shares').data as Map<String, dynamic>;
      expect(body['scope'], 'all');
      expect(body.containsKey('tagIds'), isFalse);
      expect((body['expiresAt'] as String).endsWith('Z'), isTrue);
      expect(share.tagIds, isEmpty);
      expect(share.itemIds, isEmpty);
      expect(share.scope, 'all');
    },
  );

  test('createShare with a tag filter omits scope', () async {
    adapter.responses['/api/v1/shares'] = (
      201,
      {
        'id': 's2',
        'shareToken': 'tok',
        'createdAt': '2026-10-13T10:00:00Z',
        'groupId': 'g',
        'tagIds': '["t1"]',
        'itemIds': '[]',
        'scope': 'filtered',
      },
    );
    final share = await repo.createShare(
      const CreateShareRequest(tagIds: ['t1']),
    );
    final body = adapter.request('/api/v1/shares').data as Map<String, dynamic>;
    expect(body.containsKey('scope'), isFalse);
    expect(share.tagIds, ['t1']);
  });

  test('fetchTrash reads itemType, location name and expiresAt', () async {
    adapter.responses['/api/v1/trash/items'] = (
      200,
      [
        {
          'id': 'i1',
          'name': 'Drill',
          'itemType': 'item',
          'location': {'id': 'l1', 'name': 'Garage'},
          'deletedAt': '2026-10-01T08:00:00Z',
          'expiresAt': '2026-10-31T08:00:00Z',
        },
      ],
    );
    final items = await repo.fetchTrash();
    expect(items.single.type, 'item');
    expect(items.single.locationName, 'Garage');
    expect(items.single.expiresAt, DateTime.utc(2026, 10, 31, 8));
  });

  test('deleteTrashItemPermanently calls the permanent endpoint', () async {
    await repo.deleteTrashItemPermanently('i1');
    final r = adapter.request('/api/v1/trash/items/i1/permanent');
    expect(r.method, 'DELETE');
  });

  test('actions return the server completed count', () async {
    adapter.responses['/api/v1/actions/ensure-asset-ids'] = (
      200,
      {'completed': 7},
    );
    expect(await repo.runEnsureAssetIds(), 7);
  });

  test('wipeInventory sends the optional wipe flags', () async {
    adapter.responses['/api/v1/actions/wipe-inventory'] = (
      200,
      {'completed': 3},
    );
    final n = await repo.wipeInventory(wipeTags: true);
    expect(n, 3);
    expect(adapter.request('/api/v1/actions/wipe-inventory').data, {
      'wipeTags': true,
      'wipeLocations': false,
      'wipeMaintenance': false,
    });
  });

  test('createApiKey always sends module permissions', () async {
    adapter.responses['/api/v1/api-keys'] = (
      201,
      {
        'id': 'k1',
        'name': 'CI',
        'created_at': '2026-10-13T10:00:00Z',
        'key_prefix': 'hk_1',
        'raw_key': 'hk_1secret',
      },
    );
    final key = await repo.createApiKey(
      'CI',
      permissions: {'inventory': 'read_write'},
    );
    expect(adapter.request('/api/v1/api-keys').data, {
      'name': 'CI',
      'permissions': {
        'inventory': {'access': 'read_write'},
      },
    });
    expect(key.value, 'hk_1secret');
  });

  test('fetchSubscriptionDetail maps 404 to no subscription', () async {
    adapter.responses['/api/v1/users/self/subscription'] = (
      404,
      {'error': 'not found'},
    );
    expect(await repo.fetchSubscriptionDetail(), isNull);
  });

  test('subscription and usage parse the backend shapes', () async {
    adapter.responses['/api/v1/users/self/subscription'] = (
      200,
      {
        'tierId': 't',
        'tierSlug': 'premium',
        'status': 'trial',
        'paymentStatus': null,
        'maxCollections': 5,
        'storageLimitMb': 2048,
        'currentPeriodEnd': '2026-11-01T00:00:00Z',
        'isInGracePeriod': false,
      },
    );
    adapter.responses['/api/v1/users/self/usage'] = (
      200,
      {'collectionCount': 2, 'storageUsedMb': 100, 'aiCallsThisPeriod': 4},
    );
    final sub = await repo.fetchSubscriptionDetail();
    final usage = await repo.fetchUsage();
    expect(sub!.tierSlug, 'premium');
    expect(sub.isActive, isTrue);
    expect(sub.maxCollections, 5);
    expect(usage.collectionCount, 2);
    expect(usage.storageUsedMb, 100);
  });

  test('a failed notifier test keeps the notifier_send_failed code', () async {
    adapter.responses['/api/v1/notifiers/test'] = (
      502,
      {'error': 'send failed', 'code': 'notifier_send_failed'},
    );
    await expectLater(
      repo.testNotifier('discord://token@123'),
      throwsA(
        isA<AppException>().having(
          (e) => e.code,
          'code',
          'notifier_send_failed',
        ),
      ),
    );
  });

  test('fetchBillingHistory parses the billing DTO', () async {
    adapter.responses['/api/v1/users/self/payments'] = (
      200,
      [
        {
          'id': 'b1',
          'eventType': 'invoice.paid',
          'description': 'Premium',
          'amount': 499,
          'currency': 'EUR',
          'status': 'paid',
          'paidAt': '2026-10-01T10:00:00Z',
        },
        {
          'id': 'b2',
          'eventType': 'invoice.payment_failed',
          'description': '',
          'amount': null,
          'currency': null,
          'status': 'failed',
          'paidAt': '2026-09-01T10:00:00Z',
        },
      ],
    );

    final history = await repo.fetchBillingHistory();

    expect(history.first.amount, 499);
    expect(history.first.currency, 'EUR');
    expect(history.first.paidAt, DateTime.utc(2026, 10, 1, 10));
    expect(history.last.status, 'failed');
    expect(history.last.amount, isNull);
  });

  test('notification log pages with ?before= and lists topics', () async {
    adapter.responses['/api/v1/notifications/log'] = (200, <Object>[]);
    adapter.responses['/api/v1/notifications/topics'] = (
      200,
      ['inventory.item.created', 'pantry.batch.expiring'],
    );

    await repo.fetchNotificationLog(limit: 50, before: '2026-10-01T10:00:00Z');

    expect(adapter.request('/api/v1/notifications/log').queryParameters, {
      'limit': 50,
      'before': '2026-10-01T10:00:00Z',
    });
    expect(await repo.fetchNotificationLogTopics(), [
      'inventory.item.created',
      'pantry.batch.expiring',
    ]);
  });

  test('retryNotificationLog returns retried and succeeded', () async {
    adapter.responses['/api/v1/notifications/log/retry'] = (
      200,
      {'retried': 3, 'succeeded': 2},
    );
    final result = await repo.retryNotificationLog();
    expect(result.retried, 3);
    expect(result.succeeded, 2);
  });

  test('GroupInfo tolerates a missing currency', () {
    final g = GroupInfo.fromJson({'id': 'g', 'name': 'Home'});
    expect(g.currency, '');
  });
}
