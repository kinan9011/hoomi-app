import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

void main() {
  group('BulkSpoolRequest shape', () {
    test('serialises {action, ids} — NOT {spoolIds}', () {
      final r = BulkSpoolRequest(
        action: 'delete',
        ids: const ['spool-1', 'spool-2'],
      );
      final json = r.toJson();
      expect(json['action'], 'delete');
      expect(json['ids'], ['spool-1', 'spool-2']);
      expect(json.containsKey('spoolIds'), isFalse);
    });

    test('all actions accepted: delete, archive, unarchive', () {
      for (final action in ['delete', 'archive', 'unarchive']) {
        final r = BulkSpoolRequest(action: action, ids: const ['spool-1']);
        expect(r.toJson()['action'], action);
      }
    });

    test('parses from backend JSON', () {
      final r = BulkSpoolRequest.fromJson(<String, dynamic>{
        'action': 'delete',
        'ids': ['spool-1', 'spool-2'],
      });
      expect(r.action, 'delete');
      expect(r.ids, ['spool-1', 'spool-2']);
    });
  });

  group('BulkOperationResult', () {
    test('parses {affected, requested}', () {
      final r = BulkOperationResult.fromJson(<String, dynamic>{
        'affected': 3,
        'requested': 5,
      });
      expect(r.affected, 3);
      expect(r.requested, 5);
    });

    test('defaults: affected=0, requested=0', () {
      final r = BulkOperationResult.fromJson(const {});
      expect(r.affected, 0);
      expect(r.requested, 0);
    });
  });

  group('SpoolBatchCreate batch array', () {
    test('each row carries count 1..50 (server hard-limit)', () {
      final batch = [
        SpoolBatchCreate(materialId: 'mat-1', weightTotal: 1000.0, count: 1),
        SpoolBatchCreate(materialId: 'mat-1', weightTotal: 1000.0, count: 50),
      ];
      final json = batch.map((b) => b.toJson()).toList();
      expect((json[0] as Map)['count'], 1);
      expect((json[1] as Map)['count'], 50);
    });

    test('flat array of items, not wrapped object', () {
      final batch = [
        SpoolBatchCreate(materialId: 'mat-1', weightTotal: 1000.0),
      ];
      final list = batch.map((b) => b.toJson()).toList();
      expect(list, isA<List<dynamic>>());
      expect(list.first, isA<Map<String, dynamic>>());
      expect((list.first as Map).containsKey('materialId'), isTrue);
      expect((list.first as Map).containsKey('count'), isTrue);
    });
  });
}
