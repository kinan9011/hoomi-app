import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

/// Asserts that per-field date format decisions from Phase 141 are honored
/// in the generated `toJson` output of representative Freezed models.
void main() {
  group('ItemSummary — warrantyExpires (date-only)', () {
    ItemSummary makeItem({DateTime? warrantyExpires}) => ItemSummary(
      id: 'item-1',
      assetId: 'asset-1',
      name: 'Refrigerator',
      quantity: 1,
      createdAt: DateTime.utc(2024, 1, 1),
      updatedAt: DateTime.utc(2024, 1, 1),
      warrantyExpires: warrantyExpires,
    );

    test('emits YYYY-MM-DD, not full timestamp', () {
      final item = makeItem(warrantyExpires: DateTime(2025, 1, 15));
      final json = item.toJson();
      expect(
        json['warrantyExpires'],
        '2025-01-15',
        reason: 'warrantyExpires must be date-only, not full timestamp',
      );
    });

    test('omitted when null (includeIfNull behavior)', () {
      final item = makeItem();
      final json = item.toJson();
      expect(
        json['warrantyExpires'] == null || !json.containsKey('warrantyExpires'),
        isTrue,
      );
    });
  });

  group('ItemDetail — purchaseTime / insuranceStartDate (date-only)', () {
    test('purchaseTime emits YYYY-MM-DD', () {
      final item = ItemDetail(
        id: 'item-1',
        assetId: 'asset-1',
        name: 'Microwave',
        quantity: 1,
        createdAt: DateTime.utc(2024, 1, 1),
        updatedAt: DateTime.utc(2024, 1, 1),
        purchaseTime: DateTime(2024, 6, 15),
      );
      final json = item.toJson();
      expect(json['purchaseTime'], '2024-06-15');
    });

    test('insuranceEndDate emits YYYY-MM-DD', () {
      final item = ItemDetail(
        id: 'item-1',
        assetId: 'asset-1',
        name: 'Camera',
        quantity: 1,
        createdAt: DateTime.utc(2024, 1, 1),
        updatedAt: DateTime.utc(2024, 1, 1),
        insuranceEndDate: DateTime(2024, 12, 31),
      );
      final json = item.toJson();
      expect(json['insuranceEndDate'], '2024-12-31');
    });

    test('createdAt emits full ISO-8601 UTC timestamp (not date-only)', () {
      final item = ItemDetail(
        id: 'item-1',
        assetId: 'asset-1',
        name: 'Camera',
        quantity: 1,
        createdAt: DateTime.utc(2025, 1, 15, 12, 0, 0),
        updatedAt: DateTime.utc(2025, 1, 15, 12, 0, 0),
      );
      final json = item.toJson();
      expect(
        json['createdAt'],
        '2025-01-15T12:00:00.000Z',
        reason: 'createdAt must be timestamp, not date-only',
      );
    });
  });

  group('AccountOut — createdAt (timestamp)', () {
    test('createdAt emits full ISO-8601 UTC timestamp', () {
      final acc = AccountOut(
        id: 'acc-1',
        name: 'Checking',
        createdAt: DateTime.utc(2025, 3, 15, 10, 30, 0),
      );
      final json = acc.toJson();
      expect(json['createdAt'], '2025-03-15T10:30:00.000Z');
    });
  });

  group('Regression — no day-shift under UTC conversion', () {
    test('DateTime(2025, 1, 15) emitted as 2025-01-15, not 2025-01-14', () {
      final item = ItemSummary(
        id: 'item-1',
        assetId: 'asset-1',
        name: 'Refrigerator',
        quantity: 1,
        createdAt: DateTime.utc(2024, 1, 1),
        updatedAt: DateTime.utc(2024, 1, 1),
        warrantyExpires: DateTime(2025, 1, 15),
      );
      final json = item.toJson();
      expect(
        json['warrantyExpires'],
        '2025-01-15',
        reason:
            'the old _utcDateOnlyToJson did .toUtc() which shifted '
            'the calendar day for east-of-UTC users; the new apiDateOnly '
            'helper must not',
      );
    });
  });
}
