import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_detail_actions.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_detail_inline_add.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_detail_share.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/shopping_ui_helpers.dart';
import 'package:hoomi_app/l10n/app_localizations_en.dart';

ShoppingItemOut _item(String id, String name, {bool checked = false}) =>
    ShoppingItemOut(
      id: id,
      name: name,
      quantity: 1,
      unit: 'pieces',
      checked: checked,
    );

void main() {
  group('parseShoppingQuantity', () {
    test('accepts ASCII and Arabic-Indic digits', () {
      expect(parseShoppingQuantity(' 12 '), 12);
      expect(parseShoppingQuantity('٣'), 3);
      expect(parseShoppingQuantity('۱۲'), 12);
    });

    test('rejects decimals and text', () {
      expect(parseShoppingQuantity('1.5'), isNull);
      expect(parseShoppingQuantity('two'), isNull);
      expect(parseShoppingQuantity(''), isNull);
    });
  });

  group('parseShoppingMajorAmountToMinorUnits', () {
    test('honours the locale decimal separator', () {
      expect(
        parseShoppingMajorAmountToMinorUnits('3,50', const Locale('de')),
        350,
      );
      expect(
        parseShoppingMajorAmountToMinorUnits('3.50', const Locale('en')),
        350,
      );
      expect(
        parseShoppingMajorAmountToMinorUnits('1.234,56', const Locale('de')),
        123456,
      );
      expect(
        parseShoppingMajorAmountToMinorUnits('٣٫٥', const Locale('ar')),
        350,
      );
    });

    test('rejects exponents and words double.tryParse would accept', () {
      expect(
        parseShoppingMajorAmountToMinorUnits('1e3', const Locale('en')),
        isNull,
      );
      expect(
        parseShoppingMajorAmountToMinorUnits('Infinity', const Locale('en')),
        isNull,
      );
      expect(
        parseShoppingMajorAmountToMinorUnits('abc', const Locale('en')),
        isNull,
      );
    });
  });

  test('shoppingUnitLabel localizes known units and keeps legacy text', () {
    final l10n = AppLocalizationsEn();
    expect(shoppingUnitLabel(l10n, 'pieces'), 'pc');
    expect(shoppingUnitLabel(l10n, 'kg'), 'kg');
    expect(shoppingUnitLabel(l10n, 'bags'), 'bags');
    expect(shoppingQuantityLabel(l10n, 2, 'liters'), '2 L');
  });

  test('findOpenShoppingDuplicate ignores case, checked items and self', () {
    final items = [_item('a', 'Milk'), _item('b', 'Bread', checked: true)];
    expect(findOpenShoppingDuplicate(items, ' milk ')?.id, 'a');
    expect(findOpenShoppingDuplicate(items, 'bread'), isNull);
    expect(findOpenShoppingDuplicate(items, 'Milk', exceptId: 'a'), isNull);
  });

  group('share export', () {
    test('file name keeps Arabic letters and strips path characters', () {
      expect(
        shoppingShareFileName('قائمة الأسبوع', 'csv'),
        'قائمة_الأسبوع.csv',
      );
      expect(shoppingShareFileName('a/b:c', 'json'), 'a_b_c.json');
      expect(shoppingShareFileName('  ', 'csv'), 'shopping_list.csv');
    });

    test('CSV neutralises spreadsheet formulas and escapes quotes', () {
      final csv = shoppingListToCsv([
        _item('a', '=HYPERLINK("x")'),
        _item('b', 'Say "hi"'),
      ]);
      expect(csv, contains('"\'=HYPERLINK(""x"")"'));
      expect(csv, contains('"Say ""hi"""'));
    });

    test('text export uses localized units', () {
      const list = ShoppingListOut(
        id: 'l',
        name: 'Weekly',
        status: ShoppingListStatus.active,
      );
      final text = shoppingListToText(list, [
        _item('a', 'Eggs', checked: true),
      ], AppLocalizationsEn());
      expect(text, contains('[x] Eggs 1 pc'));
    });
  });

  test('actions follow the list lifecycle', () {
    const active = ShoppingListOut(
      id: 'l',
      name: 'L',
      status: ShoppingListStatus.active,
    );
    expect(
      shoppingDetailActionsFor(active),
      containsAll([
        ShoppingDetailAction.complete,
        ShoppingDetailAction.edit,
        ShoppingDetailAction.archive,
        ShoppingDetailAction.delete,
      ]),
    );
    final archived = shoppingDetailActionsFor(
      active.copyWith(status: ShoppingListStatus.archived),
    );
    expect(archived, isNot(contains(ShoppingDetailAction.complete)));
    expect(archived, isNot(contains(ShoppingDetailAction.archive)));
    expect(shoppingDetailActionsFor(null), isEmpty);
  });

  test('amounts use the household currency symbol when known', () {
    String fmt(String locale, String? currency) =>
        shoppingAmountFormat(locale, currency).format(12.5).trim();
    expect(fmt('de', 'EUR'), '12,50\u00a0€');
    expect(fmt('en-US', 'USD'), r'$12.50');
    expect(fmt('de', null), '12,50');
  });
}
