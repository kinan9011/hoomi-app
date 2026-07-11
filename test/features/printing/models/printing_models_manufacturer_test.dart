import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

void main() {
  group('ManufacturerCreate', () {
    test('required name; defaults comment/extraFields empty', () {
      final c = ManufacturerCreate(name: 'Polymaker');
      expect(c.comment, '');
      expect(c.emptySpoolWeight, isNull);
      expect(c.extraFields, isEmpty);
    });

    test('serialises all fields when set', () {
      final c = ManufacturerCreate(
        name: 'Polymaker',
        comment: 'Carbon blends',
        emptySpoolWeight: 230.0,
        extraFields: <String, dynamic>{'region': 'EU'},
      );
      final json = c.toJson();
      expect(json['name'], 'Polymaker');
      expect(json['comment'], 'Carbon blends');
      expect(json['emptySpoolWeight'], 230.0);
      expect(json['extraFields'], <String, dynamic>{'region': 'EU'});
    });
  });

  group('ManufacturerUpdate triple-state serialisation', () {
    test('all-empty: name only, no extras', () {
      final u = ManufacturerUpdate(name: 'X');
      final json = manufacturerUpdateToJson(u);
      expect(json['name'], 'X');
      expect(json['comment'], '');
      expect(json.containsKey('emptySpoolWeight'), isFalse);
      expect(json.containsKey('extraFields'), isFalse);
    });

    test('set emptySpoolWeight emits value', () {
      final u = ManufacturerUpdate(
        name: 'X',
        emptySpoolWeight: 240.0,
      );
      final json = manufacturerUpdateToJson(u);
      expect(json['emptySpoolWeight'], 240.0);
    });

    test('clearEmptySpoolWeight emits null in body', () {
      final u = ManufacturerUpdate(
        name: 'X',
        clearEmptySpoolWeight: true,
      );
      final json = manufacturerUpdateToJson(u);
      expect(json['emptySpoolWeight'], isNull);
    });

    test('clearExtraFields emits null in body', () {
      final u = ManufacturerUpdate(name: 'X', clearExtraFields: true);
      final json = manufacturerUpdateToJson(u);
      expect(json['extraFields'], isNull);
    });

    test('extraFields set emits the map', () {
      final u = ManufacturerUpdate(
        name: 'X',
        extraFields: <String, dynamic>{'country': 'DE'},
      );
      final json = manufacturerUpdateToJson(u);
      expect(json['extraFields'], <String, dynamic>{'country': 'DE'});
    });
  });

  group('ManufacturerOut', () {
    test('parses full payload', () {
      final json = <String, dynamic>{
        'id': 'mfr-1',
        'name': 'Polymaker',
        'comment': '',
        'emptySpoolWeight': 230.0,
        'extraFields': <String, dynamic>{},
        'createdAt': '2024-01-01T00:00:00Z',
        'updatedAt': '2024-01-15T00:00:00Z',
      };
      final out = ManufacturerOut.fromJson(json);
      expect(out.id, 'mfr-1');
      expect(out.emptySpoolWeight, 230.0);
    });
  });
}