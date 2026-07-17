import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';

void main() {
  group('StoreCreate full payload', () {
    test('serializes color + aisles + aisleCategoryMap over the wire', () {
      final payload =
          jsonDecode(
                jsonEncode(
                  StoreCreate(
                    name: 'Carrefour',
                    address: '123 Main',
                    color: '#FF7043',
                    aisles: const [
                      StoreAisle(id: 'a1', name: 'Produce', position: 0),
                      StoreAisle(name: 'Dairy', position: 1),
                    ],
                    aisleCategoryMap: const {
                      'a1': ['cat-produce'],
                    },
                  ).toJson(),
                ),
              )
              as Map<String, dynamic>;

      expect(payload['name'], 'Carrefour');
      expect(payload['color'], '#FF7043');
      expect(payload['aisles'], hasLength(2));
      expect((payload['aisles'] as List).first, {
        'id': 'a1',
        'name': 'Produce',
        'position': 0,
      });
      expect(payload['aisleCategoryMap'], {
        'a1': ['cat-produce'],
      });
    });
  });

  group('StoreUpdate full payload', () {
    test('serializes full store payload for PUT', () {
      final payload =
          jsonDecode(
                jsonEncode(
                  StoreUpdate(
                    name: 'Costco',
                    address: '456 Side St',
                    description: 'Bulk',
                    color: '#1E88E5',
                    aisles: const [
                      StoreAisle(id: 'a1', name: 'Snacks', position: 0),
                    ],
                    aisleCategoryMap: const {
                      'a1': ['cat-snacks'],
                    },
                  ).toJson(),
                ),
              )
              as Map<String, dynamic>;

      expect(payload['name'], 'Costco');
      expect(payload['address'], '456 Side St');
      expect(payload['description'], 'Bulk');
      expect(payload['color'], '#1E88E5');
      expect(payload['aisles'], hasLength(1));
      expect((payload['aisles'] as List).first, {
        'id': 'a1',
        'name': 'Snacks',
        'position': 0,
      });
      expect(payload['aisleCategoryMap'], {
        'a1': ['cat-snacks'],
      });
    });
  });

  group('StoreOut round-trip', () {
    test('decodes color + aisles + aisleCategoryMap from backend shape', () {
      final store = StoreOut.fromJson({
        'id': 's1',
        'name': 'Lidl',
        'color': '#43A047',
        'aisles': [
          {'id': 'a1', 'name': 'Bread', 'position': 0},
          {'id': 'a2', 'name': 'Frozen', 'position': 1},
        ],
        'aisleCategoryMap': {
          'a1': ['cat-bread'],
          'a2': ['cat-frozen', 'cat-ice-cream'],
        },
      });

      expect(store.color, '#43A047');
      expect(store.aisles, hasLength(2));
      expect(store.aisles[0].name, 'Bread');
      expect(store.aisles[0].position, 0);
      expect(store.aisleCategoryMap['a1'], ['cat-bread']);
      expect(store.aisleCategoryMap['a2'], ['cat-frozen', 'cat-ice-cream']);
    });

    test('serializes back to the same shape used by PUT', () {
      final original = StoreOut(
        id: 's1',
        name: 'Lidl',
        color: '#43A047',
        aisles: const [StoreAisle(id: 'a1', name: 'Bread', position: 0)],
        aisleCategoryMap: const {
          'a1': ['cat-bread'],
        },
      );

      final wire =
          jsonDecode(jsonEncode(original.toJson())) as Map<String, dynamic>;
      final restored = StoreOut.fromJson(wire);

      expect(restored.color, original.color);
      expect(restored.aisles, original.aisles);
      expect(restored.aisleCategoryMap, original.aisleCategoryMap);
    });
  });
}
