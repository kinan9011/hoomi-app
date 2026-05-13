import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';

void main() {
  group('dashboard models', () {
    test('GroupStatistics.fromJson parses totalItemPrice', () {
      final stats = GroupStatistics.fromJson({
        'totalUsers': 2,
        'totalItems': 48,
        'totalLocations': 6,
        'totalTags': 9,
        'totalItemPrice': 13499.75,
        'totalWithWarranty': 12,
      });

      expect(stats.totalItemPrice, 13499.75);
    });

    test(
      'RecentItemsPage.fromJson parses location, thumbnailId, and createdAt',
      () {
        final page = RecentItemsPage.fromJson({
          'page': 1,
          'pageSize': 10,
          'total': 1,
          'items': [
            {
              'id': 'item-1',
              'assetId': 'A-100',
              'name': 'Espresso Machine',
              'description': 'Kitchen counter',
              'quantity': 1,
              'purchasePrice': 799.0,
              'insuranceValue': 900.0,
              'createdAt': '2026-05-01T08:30:00.000Z',
              'updatedAt': '2026-05-02T09:45:00.000Z',
              'location': {'id': 'location-1', 'name': 'Kitchen'},
              'thumbnailId': 'thumb-1',
              'imageId': 'image-1',
            },
          ],
        });

        expect(page.items.single.location?.name, 'Kitchen');
        expect(page.items.single.thumbnailId, 'thumb-1');
        expect(
          page.items.single.createdAt,
          DateTime.parse('2026-05-01T08:30:00.000Z'),
        );
      },
    );

    test(
      'MaintenanceAlert.fromJson parses itemName, scheduledDate, cost, and recurring interval',
      () {
        final alert = MaintenanceAlert.fromJson({
          'id': 'maintenance-1',
          'itemId': 'item-9',
          'itemName': 'Boiler',
          'name': 'Annual service',
          'scheduledDate': '2026-06-10T00:00:00.000Z',
          'completedDate': null,
          'description': 'Inspect valves and pressure.',
          'cost': 149.5,
          'recurringIntervalDays': 365,
        });

        expect(alert.itemName, 'Boiler');
        expect(alert.scheduledDate, DateTime.parse('2026-06-10T00:00:00.000Z'));
        expect(alert.cost, 149.5);
        expect(alert.recurringIntervalDays, 365);
      },
    );
  });
}
