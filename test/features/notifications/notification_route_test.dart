import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/notifications/data/notification_route.dart';
import 'package:hoomi_app/features/notifications/models/notification_models.dart';

void main() {
  AppNotification parse(Map<String, dynamic> extra) =>
      AppNotification.fromJson({
        'id': 'n1',
        'eventTopic': 'item.updated',
        'title': 't',
        'body': 'b',
        'read': true,
        'createdAt': '2026-09-27T10:00:00Z',
        ...extra,
      });

  test('parses backend UserNotificationOut shape', () {
    final n = parse({});
    expect(n.message, 'b');
    expect(n.isRead, isTrue);
    expect(n.payload, isEmpty);
  });

  test('payload id wins over topic', () {
    expect(
      notificationRoute(
        parse({
          'payload': {'food_id': 'f1'},
        }),
      ),
      '/pantry/food/f1',
    );
  });

  test('falls back to topic module root, else null', () {
    expect(notificationRoute(parse({})), '/items');
    expect(notificationRoute(parse({'eventTopic': 'system.backup'})), isNull);
  });
}
