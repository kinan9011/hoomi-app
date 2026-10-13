import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/time/device_time_zone.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/notifications/models/notification_models.dart';

/// Records requests and answers each with [respond]'s JSON.
class _FakeBackend implements HttpClientAdapter {
  _FakeBackend(this.respond);

  final Object? Function(RequestOptions options) respond;
  final requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    return ResponseBody.fromString(
      jsonEncode(respond(options)),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  late _FakeBackend backend;
  late NotificationsRepository repo;

  void serve(Object? Function(RequestOptions) respond) {
    backend = _FakeBackend(respond);
    repo = NotificationsRepository(
      Dio(BaseOptions(baseUrl: 'https://example.test'))
        ..httpClientAdapter = backend,
    );
  }

  test('list sends page + limit (the backend ignores pageSize)', () async {
    serve(
      (_) => [
        {
          'id': 'n1',
          'eventTopic': 'food.expiring',
          'title': 'Milk',
          'body': 'Expires tomorrow',
          'read': false,
          'createdAt': '2026-10-01T08:00:00Z',
        },
      ],
    );

    final page = await repo.fetchNotifications(page: 2, pageSize: 20);

    final query = backend.requests.single.queryParameters;
    expect(query['page'], 2);
    expect(query['limit'], 20);
    expect(page.items.single.type, 'food.expiring');
    expect(page.items.single.isRead, isFalse);
  });

  test('unread count tolerates a numeric count', () async {
    serve((_) => {'count': 4});
    expect(await repo.fetchUnreadCount(), 4);
  });

  test('clearing quiet hours sends null and the device time zone', () async {
    serve((options) {
      if (options.method == 'PUT') {
        return {'pushEnabled': true, 'emailDigestEnabled': false};
      }
      return null;
    });

    final saved = await repo.updateChannelSettings(
      const NotificationChannelSettings(quietHoursStart: '22:00'),
      now: DateTime(2026, 10, 13),
    );

    final body = backend.requests.single.data as Map<String, dynamic>;
    expect(body['quietHoursStart'], '22:00');
    expect(body.containsKey('quietHoursEnd'), isTrue);
    expect(body['quietHoursEnd'], isNull);
    expect(
      body['timeZone'],
      deviceQuietHoursTimeZone(DateTime(2026, 10, 13).timeZoneOffset),
    );
    expect(saved.quietHoursEnd, isNull);
  });

  test('a real IANA zone set elsewhere is kept', () async {
    serve((_) => const <String, dynamic>{});
    await repo.updateChannelSettings(
      const NotificationChannelSettings(timeZone: 'Europe/Berlin'),
    );
    final body = backend.requests.single.data as Map<String, dynamic>;
    expect(body['timeZone'], 'Europe/Berlin');
  });

  test('the device IANA zone wins, so DST and +05:30 work', () async {
    DeviceTimeZone.debugName = 'Asia/Kolkata';
    addTearDown(() => DeviceTimeZone.debugName = null);
    serve((_) => const <String, dynamic>{});
    await repo.updateChannelSettings(
      const NotificationChannelSettings(timeZone: 'Europe/Berlin'),
    );
    final body = backend.requests.single.data as Map<String, dynamic>;
    expect(body['timeZone'], 'Asia/Kolkata');
  });

  test('deviceQuietHoursTimeZone maps whole-hour offsets to Etc zones', () {
    expect(deviceQuietHoursTimeZone(Duration.zero), 'Etc/UTC');
    expect(deviceQuietHoursTimeZone(const Duration(hours: 2)), 'Etc/GMT-2');
    expect(deviceQuietHoursTimeZone(const Duration(hours: -5)), 'Etc/GMT+5');
    expect(
      deviceQuietHoursTimeZone(const Duration(hours: 5, minutes: 30)),
      isNull,
    );
  });

  test('markRead posts to /notifications/{id}/read; list sends read', () async {
    serve((options) => options.method == 'GET' ? <Object>[] : null);
    await repo.markRead('n1');
    await repo.fetchNotifications(page: 1, pageSize: 20, read: false);
    await repo.fetchNotifications(page: 1, pageSize: 20);

    expect(backend.requests[0].method, 'POST');
    expect(backend.requests[0].path, '/api/v1/notifications/n1/read');
    expect(backend.requests[1].queryParameters['read'], false);
    expect(backend.requests[2].queryParameters.containsKey('read'), isFalse);
  });

  test('an empty stored quiet-hours value reads back as off', () async {
    serve(
      (_) => {
        'pushEnabled': false,
        'emailDigestEnabled': true,
        'quietHoursStart': '',
        'quietHoursEnd': '07:00',
      },
    );

    final settings = await repo.fetchChannelSettings();

    expect(settings.pushEnabled, isFalse);
    expect(settings.quietHoursStart, isNull);
    expect(settings.quietHoursEnd, '07:00');
  });
}
