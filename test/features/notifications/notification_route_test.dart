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

  test('print usage review opens Needs attention, other printing -> root', () {
    expect(
      notificationRoute(parse({'eventTopic': 'printing.usage.review'})),
      '/3d-printing/attention',
    );
    // The review payload carries printer/job names, never an entry id.
    expect(
      notificationRoute(
        parse({
          'eventTopic': 'printing.usage.review',
          'payload': {'printerId': 'p1', 'jobName': 'benchy'},
        }),
      ),
      '/3d-printing/attention',
    );
    expect(
      notificationRoute(parse({'eventTopic': 'printing.spool.low'})),
      '/3d-printing',
    );
  });

  test('every payload id key maps to its detail screen', () {
    const expected = {
      'item_id': '/items/x1',
      'food_id': '/pantry/food/x1',
      'food_item_id': '/pantry/food/x1',
      'recipe_id': '/recipes/x1',
      'wardrobe_item_id': '/wardrobe/items/x1',
    };
    for (final MapEntry(:key, :value) in expected.entries) {
      expect(
        notificationRoute(
          parse({
            'payload': {key: 'x1'},
          }),
        ),
        value,
        reason: key,
      );
    }
    for (final key in const [
      'supply_id',
      'supply_item_id',
      'shopping_list_id',
      'subscription_id',
      'spool_id',
      'meter_id',
      'location_id',
    ]) {
      final route = notificationRoute(
        parse({
          'payload': {key: 'x1'},
        }),
      );
      expect(route, isNotNull, reason: key);
      expect(route, endsWith('/x1'), reason: key);
    }
  });

  test('an empty or non-string payload id falls back to the topic', () {
    expect(
      notificationRoute(
        parse({
          'payload': {'item_id': ''},
        }),
      ),
      '/items',
    );
    expect(
      notificationRoute(
        parse({
          'eventTopic': 'food.expiring',
          'payload': {'food_id': 42},
        }),
      ),
      '/pantry',
    );
  });

  test('every known topic prefix maps to a module root', () {
    for (final topic in const [
      'inventory.item.created',
      'warranty_expiration',
      'maintenance_due',
      'location.mutation',
      'pantry.low',
      'food.expiring',
      'supplies.low_stock',
      'shopping.list.updated',
      'recipe.created',
      'subscription.renewal_due',
      'printing.spool.low',
      'utilities.reading',
      'meter.reading_due',
      'expenses.budget_exceeded',
      'wardrobe.lending_due',
    ]) {
      final route = notificationRoute(parse({'eventTopic': topic}));
      expect(route, isNotNull, reason: topic);
      expect(route, startsWith('/'), reason: topic);
    }
    expect(
      notificationRoute(parse({'eventTopic': 'supplies.low_stock'})),
      '/pantry/supplies',
    );
    expect(notificationRoute(parse({'eventTopic': 'low_stock'})), '/items');
  });

  test('unknown or missing topic has no target', () {
    expect(notificationRoute(parse({'eventTopic': 'mystery.topic'})), isNull);
    expect(notificationRoute(parse({'eventTopic': null})), isNull);
  });
}
