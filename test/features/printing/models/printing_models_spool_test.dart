import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

void main() {
  group('SpoolCreate round-trip', () {
    test('required materialId + weightTotal; defaults weightUsed=0', () {
      final sc = SpoolCreate(materialId: 'mat-1', weightTotal: 1000.0);
      expect(sc.weightUsed, 0);
      expect(sc.price, 0);
      expect(sc.notes, '');
      expect(sc.visibility, 'home');
      expect(sc.extraFields, isEmpty);
    });

    test('serialises all backend-accepted fields when provided', () {
      final sc = SpoolCreate(
        materialId: 'mat-1',
        weightTotal: 1000.0,
        weightUsed: 250.0,
        price: 24.99,
        emptySpoolWeight: 230.0,
        volumeTotal: 330.0,
        lotNumber: 'LOT-2024-001',
        notes: 'Carbon fibre blend',
        purchaseDate: DateTime.utc(2024, 1, 15),
      );
      final json = sc.toJson();
      expect(json['materialId'], 'mat-1');
      expect(json['weightTotal'], 1000.0);
      expect(json['weightUsed'], 250.0);
      expect(json['price'], 24.99);
      expect(json['emptySpoolWeight'], 230.0);
      expect(json['volumeTotal'], 330.0);
      expect(json['lotNumber'], 'LOT-2024-001');
      expect(json['notes'], 'Carbon fibre blend');
      expect(json['purchaseDate'], isNotNull);
    });

    test('parse from backend JSON', () {
      final sc = SpoolCreate.fromJson(<String, dynamic>{
        'materialId': 'mat-1',
        'weightTotal': 1000.0,
        'weightUsed': 250.0,
        'price': 24.99,
        'emptySpoolWeight': 230.0,
        'volumeTotal': 330.0,
        'lotNumber': 'LOT-2024-001',
        'notes': '',
        'visibility': 'home',
        'extraFields': <String, dynamic>{'finish': 'matte'},
      });
      expect(sc.materialId, 'mat-1');
      expect(sc.emptySpoolWeight, 230.0);
      expect(sc.extraFields['finish'], 'matte');
    });
  });

  group('SpoolUpdate triple-state serialisation', () {
    test('all-null fields omit (do not touch)', () {
      final su = SpoolUpdate();
      final json = spoolUpdateToJson(su);
      expect(json, isEmpty);
    });

    test('explicit values serialise with non-null fields only', () {
      final su = SpoolUpdate(
        weightTotal: 1000.0,
        archived: true,
        notes: 'Updated',
      );
      final json = spoolUpdateToJson(su);
      expect(json['weightTotal'], 1000.0);
      expect(json['archived'], true);
      expect(json['notes'], 'Updated');
      expect(json.containsKey('price'), isFalse);
      expect(json.containsKey('locationId'), isFalse);
      expect(json.containsKey('extraFields'), isFalse);
    });

    test('clearLocationId emits locationId: null (PRT3)', () {
      final su = SpoolUpdate(clearLocationId: true);
      final json = spoolUpdateToJson(su);
      expect(json.containsKey('locationId'), isTrue);
      expect(json['locationId'], isNull);
      expect(json.containsKey('clearLocationId'), isFalse);
    });

    test('locationId set emits only the id (no clear flag)', () {
      final su = SpoolUpdate(locationId: 'loc-7');
      final json = spoolUpdateToJson(su);
      expect(json['locationId'], 'loc-7');
      expect(json.containsKey('clearLocationId'), isFalse);
    });

    test('clearExtraFields emits an empty map (null is a backend no-op)', () {
      final su = SpoolUpdate(clearExtraFields: true);
      final json = spoolUpdateToJson(su);
      expect(json['extraFields'], <String, dynamic>{});
    });

    test('purchaseDate / openedAt are RFC 3339 strings (Go time.Time)', () {
      final su = SpoolUpdate(
        purchaseDate: DateTime(2026, 3, 9),
        openedAt: DateTime.utc(2026, 3, 10, 8, 30),
      );
      final json = spoolUpdateToJson(su);
      expect(json['purchaseDate'], '2026-03-09T00:00:00Z');
      expect(json['openedAt'], '2026-03-10T08:30:00.000Z');
      // The body must survive JSON encoding (raw DateTime used to throw).
      expect(() => jsonEncode(json), returnsNormally);
    });

    test('SpoolCreate / batch purchaseDate is midnight UTC', () {
      final create = SpoolCreate(
        materialId: 'm-1',
        purchaseDate: DateTime(2026, 3, 9),
      );
      expect(create.toJson()['purchaseDate'], '2026-03-09T00:00:00Z');
      expect(
        create.withCount(2).toJson()['purchaseDate'],
        '2026-03-09T00:00:00Z',
      );
    });

    test('extraFields set emits the map', () {
      final su = SpoolUpdate(extraFields: <String, dynamic>{'color': 'red'});
      final json = spoolUpdateToJson(su);
      expect(json['extraFields'], <String, dynamic>{'color': 'red'});
    });

    test('extraFields=null + clearExtraFields=false → omit', () {
      final su = SpoolUpdate(weightTotal: 100.0);
      final json = spoolUpdateToJson(su);
      expect(json.containsKey('extraFields'), isFalse);
      expect(json.containsKey('clearExtraFields'), isFalse);
    });
  });

  group('SpoolOut', () {
    test('parses full backend payload', () {
      final json = <String, dynamic>{
        'id': 'spool-1',
        'materialId': 'mat-1',
        'weightTotal': 1000.0,
        'weightUsed': 250.0,
        'weightRemaining': 750.0,
        'percentRemaining': 75.0,
        'price': 24.99,
        'archived': false,
        'volumeTotal': 330.0,
        'volumeUsed': 80.0,
        'volumeRemaining': 250.0,
        'emptySpoolWeight': 230.0,
        'lastUsedAt': '2024-01-15T12:00:00Z',
        'extraFields': <String, dynamic>{'batch': 'B-2024'},
        'createdAt': '2024-01-01T00:00:00Z',
        'updatedAt': '2024-01-15T12:00:00Z',
      };
      final out = SpoolOut.fromJson(json);
      expect(out.id, 'spool-1');
      expect(out.emptySpoolWeight, 230.0);
      expect(out.volumeRemaining, 250.0);
      expect(out.lastUsedAt, isNotNull);
      expect(out.extraFields['batch'], 'B-2024');
    });
  });

  group('SpoolBatchCreate', () {
    test('SpoolCreate.withCount(3) yields count=3 batch item', () {
      final sc = SpoolCreate(materialId: 'mat-1', weightTotal: 1000.0);
      final sbc = sc.withCount(3);
      expect(sbc.materialId, 'mat-1');
      expect(sbc.weightTotal, 1000.0);
      expect(sbc.count, 3);
    });

    test('count default 1; serialises count field', () {
      final sbc = SpoolBatchCreate(materialId: 'mat-1', weightTotal: 500.0);
      expect(sbc.count, 1);
      final json = sbc.toJson();
      expect(json['count'], 1);
    });
  });
}
