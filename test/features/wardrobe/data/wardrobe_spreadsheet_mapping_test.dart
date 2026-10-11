import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_spreadsheet_mapping.dart';

void main() {
  group('autoMapImportColumn', () {
    test('maps the HB.field.<key> convention directly', () {
      expect(autoMapImportColumn('HB.field.price'), 'price');
      expect(autoMapImportColumn('  HB.field.Size_System  '), 'size_system');
    });

    test('an unknown HB.field.<key> maps to nothing', () {
      expect(autoMapImportColumn('HB.field.nonsense'), '');
    });

    test('matches a plain header case/whitespace-insensitively', () {
      expect(autoMapImportColumn('Name'), 'name');
      expect(autoMapImportColumn('  Purchase Date '), 'purchase_date');
      expect(autoMapImportColumn('Size-System'), 'size_system');
    });

    test('an unrecognized header maps to nothing', () {
      expect(autoMapImportColumn('Random Column'), '');
      expect(autoMapImportColumn(''), '');
    });

    test('column-letter headers (no header row) never match', () {
      expect(autoMapImportColumn('A'), '');
      expect(autoMapImportColumn('B'), '');
    });
  });
}
