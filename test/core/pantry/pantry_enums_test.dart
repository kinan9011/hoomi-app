import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';

void main() {
  group('PantryUnit.fromJson', () {
    test('round-trips every wire value', () {
      for (final unit in PantryUnit.values) {
        expect(PantryUnit.fromJson(unit.toJson()), unit);
      }
    });

    // Regression: an unknown unit threw ArgumentError and failed the whole
    // food/supplies list parse.
    test('unknown or differently-cased values never throw', () {
      expect(PantryUnit.fromJson('dozen'), PantryUnit.piece);
      expect(PantryUnit.fromJson('KG'), PantryUnit.kilogram);
      expect(PantryUnit.fromJson('gram'), PantryUnit.gram);
    });
  });
}
