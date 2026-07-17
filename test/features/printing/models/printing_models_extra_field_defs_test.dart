import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

void main() {
  group('ExtraFieldDefCreate', () {
    test('serialises all fields when set', () {
      final c = ExtraFieldDefCreate(
        entityType: 'spool',
        name: 'bin',
        fieldType: 'text',
        unit: 'mm',
        defaultValue: 'A1',
        choices: const <String>['fresh', 'used'],
        multiChoice: true,
        sortOrder: 2,
      );
      final json = c.toJson();
      expect(json['entityType'], 'spool');
      expect(json['name'], 'bin');
      expect(json['fieldType'], 'text');
      expect(json['unit'], 'mm');
      expect(json['defaultValue'], 'A1');
      expect(json['choices'], <String>['fresh', 'used']);
      expect(json['multiChoice'], true);
      expect(json['sortOrder'], 2);
    });

    test('defaults: choices [] multiChoice false sortOrder 0', () {
      final c = ExtraFieldDefCreate(
        entityType: 'filament',
        name: 'drying_status',
        fieldType: 'choice',
      );
      expect(c.choices, isEmpty);
      expect(c.multiChoice, false);
      expect(c.sortOrder, 0);
      expect(c.unit, isNull);
      expect(c.defaultValue, isNull);
    });

    test(
      'entityType preserved across strings (spool/filament/manufacturer)',
      () {
        for (final et in <String>['spool', 'filament', 'manufacturer']) {
          final c = ExtraFieldDefCreate(
            entityType: et,
            name: 'x',
            fieldType: 'text',
          );
          expect(c.toJson()['entityType'], et);
        }
      },
    );
  });

  group('ExtraFieldDefUpdate', () {
    test('does NOT include entityType (backend rejects it on update)', () {
      final u = ExtraFieldDefUpdate(name: 'bin_label', fieldType: 'text');
      final json = u.toJson();
      expect(json.containsKey('entityType'), isFalse);
      expect(json['name'], 'bin_label');
      expect(json['fieldType'], 'text');
    });

    test('serialises all optional fields when set', () {
      final u = ExtraFieldDefUpdate(
        name: 'bin_label',
        fieldType: 'choice',
        unit: null,
        defaultValue: 'fresh',
        choices: const <String>['fresh', 'used'],
        multiChoice: false,
        sortOrder: 1,
      );
      final json = u.toJson();
      expect(json['choices'], <String>['fresh', 'used']);
      expect(json['multiChoice'], false);
      expect(json['sortOrder'], 1);
      expect(json['defaultValue'], 'fresh');
    });
  });

  group('ExtraFieldDefOut', () {
    test('parses full payload + choices defaults', () {
      final json = <String, dynamic>{
        'id': 'def-1',
        'entityType': 'spool',
        'name': 'bin',
        'fieldType': 'text',
        'unit': null,
        'defaultValue': null,
        'choices': <String>[],
        'multiChoice': false,
        'sortOrder': 0,
        'createdAt': '2024-01-01T00:00:00Z',
        'updatedAt': '2024-01-15T00:00:00Z',
      };
      final out = ExtraFieldDefOut.fromJson(json);
      expect(out.id, 'def-1');
      expect(out.entityType, 'spool');
      expect(out.fieldType, 'text');
      expect(out.choices, isEmpty);
      expect(out.createdAt.toIso8601String(), '2024-01-01T00:00:00.000Z');
      expect(out.updatedAt.toIso8601String(), '2024-01-15T00:00:00.000Z');
    });

    test('missing choices field defaults to [] (divergence #22)', () {
      final json = <String, dynamic>{
        'id': 'def-2',
        'entityType': 'spool',
        'name': 'bin',
        'fieldType': 'text',
        'multiChoice': false,
        'sortOrder': 0,
        'createdAt': '2024-01-01T00:00:00Z',
        'updatedAt': '2024-01-01T00:00:00Z',
      };
      final out = ExtraFieldDefOut.fromJson(json);
      expect(out.choices, isEmpty);
    });

    test('parses non-empty choices list', () {
      final json = <String, dynamic>{
        'id': 'def-3',
        'entityType': 'spool',
        'name': 'drying',
        'fieldType': 'choice',
        'choices': <String>['fresh', 'in-use', 'needs-drying'],
        'multiChoice': true,
        'sortOrder': 1,
        'createdAt': '2024-01-01T00:00:00Z',
        'updatedAt': '2024-01-01T00:00:00Z',
      };
      final out = ExtraFieldDefOut.fromJson(json);
      expect(out.choices, hasLength(3));
      expect(out.multiChoice, true);
    });

    test('entityType preserves spool/filament/manufacturer', () {
      for (final et in <String>['spool', 'filament', 'manufacturer']) {
        final json = <String, dynamic>{
          'id': 'x',
          'entityType': et,
          'name': 'n',
          'fieldType': 'text',
          'createdAt': '2024-01-01T00:00:00Z',
          'updatedAt': '2024-01-01T00:00:00Z',
        };
        expect(ExtraFieldDefOut.fromJson(json).entityType, et);
      }
    });
  });
}
