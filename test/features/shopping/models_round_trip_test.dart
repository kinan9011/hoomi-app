import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';

void main() {
  group('ShoppingListOut', () {
    test('parses integer cents', () {
      final json = {
        'id': 'l1',
        'name': 'Costco',
        'description': 'weekly',
        'status': 'active',
        'defaultCategory': 'food',
        'isTemplate': false,
        'budget': 5000,
        'itemCount': 2,
        'checkedCount': 1,
        'estimatedTotal': 1234,
        'actualTotal': 1100,
        'createdAt': '2026-01-01T00:00:00Z',
        'updatedAt': '2026-01-02T00:00:00Z',
      };
      final out = ShoppingListOut.fromJson(json);
      expect(out.budget, 5000);
      expect(out.estimatedTotal, 1234);
      expect(out.actualTotal, 1100);
      expect(out.status, ShoppingListStatus.active);
      expect(out.isTemplate, false);
      expect(out.toJson()['budget'], 5000);
    });

    test('parses string budget as int', () {
      final json = {
        'id': 'l1',
        'name': 'X',
        'budget': '5000',
        'estimatedTotal': '0',
        'actualTotal': '0',
        'status': 'active',
        'isTemplate': false,
        'defaultCategory': '',
      };
      final out = ShoppingListOut.fromJson(json);
      expect(out.budget, 5000);
    });

    test('coerces missing cents to 0', () {
      final json = {
        'id': 'l1',
        'name': 'X',
        'status': 'completed',
        'isTemplate': true,
        'defaultCategory': 'food',
      };
      final out = ShoppingListOut.fromJson(json);
      expect(out.budget, 0);
      expect(out.estimatedTotal, 0);
      expect(out.actualTotal, 0);
    });
  });

  group('ShoppingItemOut', () {
    test('decodes checked bool to status pending/checked', () {
      final checked = ShoppingItemOut.fromJson({
        'id': 'i1',
        'name': 'Milk',
        'quantity': 1,
        'unit': 'liters',
        'checked': true,
      });
      expect(checked.checked, isTrue);

      final pending = ShoppingItemOut.fromJson({
        'id': 'i2',
        'name': 'Eggs',
        'quantity': 12,
        'unit': 'pieces',
        'checked': false,
      });
      expect(pending.checked, isFalse);
    });

    test('optional actualQuantity is nullable', () {
      final json = {
        'id': 'i1',
        'name': 'X',
        'quantity': 1,
        'unit': 'pieces',
        'checked': false,
        'actualQuantity': null,
      };
      final item = ShoppingItemOut.fromJson(json);
      expect(item.actualQuantity, isNull);
    });

    test('integer quantity round trip', () {
      final item = ShoppingItemOut(
        id: 'i1',
        name: 'Milk',
        quantity: 2,
        unit: 'liters',
        checked: false,
      );
      expect(item.toJson()['quantity'], 2);
      expect(item.toJson()['checked'], false);
    });
  });

  group('ShoppingListQuery', () {
    test('toQueryParameters omits null fields', () {
      const q = ShoppingListQuery();
      expect(q.toQueryParameters(), <String, dynamic>{});
    });

    test('encodes status and isTemplate', () {
      const q = ShoppingListQuery(
        status: ShoppingListStatus.completed,
        isTemplate: false,
      );
      expect(q.toQueryParameters(), {
        'status': 'completed',
        'isTemplate': 'false',
      });
    });
  });

  group('StoreOut', () {
    test('decodes color + aisles + aisleCategoryMap', () {
      final store = StoreOut.fromJson({
        'id': 's1',
        'name': 'Costco',
        'color': '#FF0000',
        'aisles': [
          {'id': 'a1', 'name': 'Dairy', 'position': 1},
        ],
        'aisleCategoryMap': {
          'a1': ['cat1', 'cat2'],
        },
      });
      expect(store.color, '#FF0000');
      expect(store.aisles.single.position, 1);
      expect(store.aisleCategoryMap['a1'], ['cat1', 'cat2']);
    });
  });
}
