import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/recipes/ui/widgets/recipe_form_kit.dart';

void main() {
  const en = Locale('en');
  const de = Locale('de');
  const ar = Locale('ar');

  group('parseRecipeNumber', () {
    test('German decimal comma and dot both stay decimals', () {
      expect(parseRecipeNumber('1,5', de), 1.5);
      // A pre-filled server value ("0.5") must not become 5.
      expect(parseRecipeNumber('0.5', de), 0.5);
      expect(parseRecipeNumber('1.234,5', de), 1234.5);
    });

    test('English decimals and grouping', () {
      expect(parseRecipeNumber('1.5', en), 1.5);
      expect(parseRecipeNumber('1,234.5', en), 1234.5);
      // A lone comma typed on a comma-only keypad is a decimal.
      expect(parseRecipeNumber('1,5', en), 1.5);
      expect(parseRecipeNumber('1,500', en), 1500);
    });

    test('fractions and mixed numbers', () {
      expect(parseRecipeNumber('1/2', en), 0.5);
      expect(parseRecipeNumber('1 1/2', de), 1.5);
      expect(parseRecipeNumber('½', en), 0.5);
      expect(parseRecipeNumber('1½', en), 1.5);
      expect(parseRecipeNumber('1/3', en), 0.333);
      expect(parseRecipeNumber('1/0', en), isNull);
    });

    test('Arabic-Indic digits and separator', () {
      expect(parseRecipeNumber('١٫٥', ar), 1.5);
      expect(parseRecipeNumber('٢', ar), 2);
    });

    test('rejects garbage and empty input', () {
      expect(parseRecipeNumber('', en), isNull);
      expect(parseRecipeNumber('abc', en), isNull);
      expect(parseRecipeNumber('1.2.3x', en), isNull);
    });

    test('whole values come back as int', () {
      expect(parseRecipeNumber('2', en), isA<int>());
      expect(parseRecipeInteger('2,5', de), isNull);
      expect(parseRecipeInteger('15', de), 15);
    });
  });

  group('formatRecipeNumber', () {
    test('uses the locale decimal separator without grouping', () {
      expect(formatRecipeNumber(0.5, de), '0,5');
      expect(formatRecipeNumber(1234.5, de), '1234,5');
      expect(formatRecipeNumber(0.5, en), '0.5');
      expect(formatRecipeNumber(2, de), '2');
      expect(formatRecipeNumber(2.0, en), '2');
      expect(formatRecipeNumber(null, en), '');
    });

    test('round-trips through parseRecipeNumber', () {
      for (final value in [0.25, 1.5, 12.125, 3]) {
        for (final locale in [en, de, ar]) {
          expect(
            parseRecipeNumber(formatRecipeNumber(value, locale), locale),
            value,
          );
        }
      }
    });
  });

  test('isQuillDeltaBlank treats an emptied editor as blank', () {
    expect(isQuillDeltaBlank(const []), isTrue);
    expect(
      isQuillDeltaBlank(const [
        {'insert': '\n'},
      ]),
      isTrue,
    );
    expect(
      isQuillDeltaBlank(const [
        {'insert': 'Boil water\n'},
      ]),
      isFalse,
    );
    expect(
      isQuillDeltaBlank(const [
        {
          'insert': {'image': 'x.png'},
        },
      ]),
      isFalse,
    );
  });
}
