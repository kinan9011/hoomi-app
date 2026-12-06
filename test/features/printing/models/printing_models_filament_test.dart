import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';

void main() {
  group('FilamentCreate round-trip', () {
    test(
      'serialises colors array + manufacturerId, no colorHex/manufacturer',
      () {
        final fc = FilamentCreate(
          name: 'PLA Pro',
          material: 'PLA',
          manufacturerId: 'mfr-1',
          colors: ['#FF0000', '#00FF00'],
          density: 1.24,
          type: 'filament',
          price: 24.99,
          netWeight: 1000.0,
        );
        final json = fc.toJson();
        expect(json['name'], 'PLA Pro');
        expect(json['material'], 'PLA');
        expect(json['manufacturerId'], 'mfr-1');
        expect(json['colors'], ['#FF0000', '#00FF00']);
        expect(json['density'], 1.24);
        expect(json['type'], 'filament');
        expect(json['price'], 24.99);
        expect(json['netWeight'], 1000.0);
        expect(json.containsKey('manufacturer'), isFalse);
        expect(json.containsKey('colorHex'), isFalse);
      },
    );

    test(
      'defaults: empty colors, empty comment, density 1.24, type filament',
      () {
        final fc = FilamentCreate(name: 'X', material: 'PLA');
        expect(fc.colors, isEmpty);
        expect(fc.comment, '');
        expect(fc.density, 1.24);
        expect(fc.type, 'filament');
        expect(fc.manufacturerId, isNull);
      },
    );

    test('parse from backend JSON', () {
      final fc = FilamentCreate.fromJson(<String, dynamic>{
        'id': 'mat-1',
        'name': 'PETG',
        'material': 'PETG',
        'manufacturerId': 'mfr-7',
        'colors': ['#0000FF'],
        'density': 1.27,
        'type': 'filament',
        'price': 19.99,
        'netWeight': 500.0,
        'spoolWeight': 250.0,
      });
      expect(fc.name, 'PETG');
      expect(fc.manufacturerId, 'mfr-7');
      expect(fc.colors, ['#0000FF']);
      expect(fc.density, 1.27);
      expect(fc.spoolWeight, 250.0);
    });
  });

  group('FilamentUpdate round-trip', () {
    test('nullable density / manufacturerId pass-through', () {
      final fu = FilamentUpdate(
        name: 'PLA',
        material: 'PLA',
        manufacturerId: null,
      );
      final json = fu.toJson();
      expect(json['manufacturerId'], isNull);
      expect(json['density'], isNull);
    });

    test('manufacturerId = null survives round-trip (omit/clear)', () {
      final original = FilamentUpdate(
        name: 'PLA',
        material: 'PLA',
        manufacturerId: null,
        colors: ['#ABCDEF'],
      );
      final json = original.toJson();
      final restored = FilamentUpdate.fromJson(<String, dynamic>{
        'name': json['name'],
        'material': json['material'],
        'manufacturerId': json['manufacturerId'],
        'colors': json['colors'],
        'type': json['type'],
      });
      expect(restored.manufacturerId, isNull);
      expect(restored.colors, ['#ABCDEF']);
    });

    test('colors array serialised as array (not single hex)', () {
      final fu = FilamentUpdate(
        name: 'Resin',
        material: 'ABS-Like',
        colors: ['#112233', '#445566'],
        type: 'resin',
      );
      final json = fu.toJson();
      expect(json['colors'], isA<List<dynamic>>());
      expect((json['colors'] as List).length, 2);
    });
  });

  group('FilamentOut new metadata fields (Phase 149)', () {
    test('round-trips multiColorDirection coaxial', () {
      final json = {
        'id': '1',
        'name': 'F',
        'material': 'PLA',
        'multiColorDirection': 'coaxial',
      };
      final f = FilamentOut.fromJson(json);
      expect(f.multiColorDirection, MultiColorDirection.coaxial);
      expect(f.toJson()['multiColorDirection'], 'coaxial');
    });

    test('unknown multiColorDirection decodes as null', () {
      final json = {
        'id': '1',
        'name': 'F',
        'material': 'PLA',
        'multiColorDirection': 'diagonal',
      };
      final f = FilamentOut.fromJson(json);
      expect(f.multiColorDirection, isNull);
    });

    test('translucent null is distinct from false on wire', () {
      final withNull = FilamentOut(
        id: '1',
        name: 'F',
        material: 'PLA',
      ).toJson();
      final withFalse = FilamentOut(
        id: '1',
        name: 'F',
        material: 'PLA',
        translucent: false,
      ).toJson();
      final withTrue = FilamentOut(
        id: '1',
        name: 'F',
        material: 'PLA',
        translucent: true,
      ).toJson();
      expect(withNull['translucent'], isNull);
      expect(withFalse['translucent'], false);
      expect(withTrue['translucent'], true);
      expect(withNull['translucent'] == withFalse['translucent'], isFalse);
    });

    test('glow null is distinct from false on wire', () {
      final withNull = FilamentOut(
        id: '1',
        name: 'F',
        material: 'PLA',
      ).toJson();
      final withFalse = FilamentOut(
        id: '1',
        name: 'F',
        material: 'PLA',
        glow: false,
      ).toJson();
      expect(withNull['glow'], isNull);
      expect(withFalse['glow'], false);
      expect(withNull['glow'] == withFalse['glow'], isFalse);
    });

    test('externalId round-trips', () {
      final json = {
        'id': '1',
        'name': 'F',
        'material': 'PLA',
        'externalId': 'abc-123',
      };
      expect(FilamentOut.fromJson(json).externalId, 'abc-123');
    });

    test('Finish and Pattern enums encode to lowercase', () {
      final f = FilamentOut(
        id: '1',
        name: 'F',
        material: 'PLA',
        finish: Finish.glossy,
        pattern: Pattern.sparkle,
      );
      expect(f.toJson()['finish'], 'glossy');
      expect(f.toJson()['pattern'], 'sparkle');
    });
  });

  group('FilamentOut round-trip', () {
    test('parses full backend payload incl. nested manufacturer', () {
      final json = <String, dynamic>{
        'id': 'mat-1',
        'name': 'PLA Pro',
        'material': 'PLA',
        'manufacturerId': 'mfr-1',
        'manufacturer': <String, dynamic>{'id': 'mfr-1', 'name': 'Polymaker'},
        'colorName': 'Black',
        'colors': ['#000000'],
        'density': 1.24,
        'type': 'filament',
        'price': 24.99,
        'netWeight': 1000.0,
        'spoolWeight': 250.0,
        'wavelength': 405,
        'exposureTime': 4.5,
        'bottomExposureTime': 30.0,
        'viscosity': 250.0,
        'articleNumber': 'PA-CF-BLK-1KG',
        'comment': 'Carbon fibre blend',
        'extraFields': <String, dynamic>{'finish': 'matte'},
      };
      final out = FilamentOut.fromJson(json);
      expect(out.id, 'mat-1');
      expect(out.colors, ['#000000']);
      expect(out.manufacturer?.name, 'Polymaker');
      expect(out.wavelength, 405);
      expect(out.extraFields['finish'], 'matte');
    });

    test('toJson includes nested manufacturer', () {
      final out = FilamentOut(
        id: 'mat-1',
        name: 'PLA',
        material: 'PLA',
        manufacturer: ManufacturerOut(id: 'mfr-1', name: 'Polymaker'),
        colors: ['#000'],
      );
      final json = out.toJson();
      expect(json['manufacturer'], isA<Map<String, dynamic>>());
      expect((json['manufacturer'] as Map)['name'], 'Polymaker');
    });
  });
}
