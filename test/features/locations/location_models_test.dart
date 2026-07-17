import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';

void main() {
  group('location models', () {
    test('LocationSummary.fromJson parses backend fields', () {
      final location = LocationSummary.fromJson({
        'id': 'loc-1',
        'name': 'Garage',
        'description': 'Main storage area',
        'createdAt': '2026-05-01T08:30:00.000Z',
        'updatedAt': '2026-05-02T09:45:00.000Z',
        'parent': {'id': 'loc-root', 'name': 'Home'},
        'children': [
          {'id': 'loc-2', 'name': 'Shelf'},
        ],
        'itemCount': 4,
        'totalPrice': 219.5,
      });

      expect(location.parent?.id, 'loc-root');
      expect(location.children.single.name, 'Shelf');
      expect(location.itemCount, 4);
      expect(location.totalPrice, 219.5);
    });

    test(
      'normalizeLocationTree removes item nodes and computes recursive totals',
      () {
        final tree = [
          LocationTreeApiNode.fromJson({
            'id': 'loc-root',
            'name': 'Home',
            'type': 'location',
            'children': [
              {
                'id': 'loc-garage',
                'name': 'Garage',
                'type': 'location',
                'children': [
                  {
                    'id': 'item-1',
                    'name': 'Drill',
                    'type': 'item',
                    'children': [],
                  },
                ],
              },
              {'id': 'item-2', 'name': 'Bike', 'type': 'item', 'children': []},
            ],
          }),
        ];

        final normalized = normalizeLocationTree(tree);
        final root = normalized.single;
        final garage = root.children.single;

        expect(root.directItemCount, 1);
        expect(root.recursiveItemCount, 2);
        expect(root.children, hasLength(1));
        expect(garage.name, 'Garage');
        expect(garage.directItemCount, 1);
        expect(garage.recursiveItemCount, 1);
        expect(garage.children, isEmpty);
      },
    );

    test('FloorPlan.fromJson accepts missing id (upload response shape)', () {
      final plan = FloorPlan.fromJson({
        'locationId': 'loc-1',
        'imagePath': 'https://example.com/floor.png',
        'markers': [],
      });

      expect(plan.id, isNull);
      expect(plan.locationId, 'loc-1');
      expect(plan.imageUrl, 'https://example.com/floor.png');
      expect(plan.markers, isEmpty);
    });

    test(
      'DESC-01: description propagated from LocationTreeApiNode to LocationTreeNode via normalization',
      () {
        final apiNodes = [
          LocationTreeApiNode.fromJson({
            'id': 'loc-1',
            'name': 'Workshop',
            'description': 'Main workshop area',
            'type': 'location',
            'children': [],
          }),
          LocationTreeApiNode.fromJson({
            'id': 'loc-2',
            'name': 'Storage',
            'type': 'location',
            'children': [],
          }),
        ];

        final normalized = normalizeLocationTree(apiNodes);

        expect(normalized[0].description, 'Main workshop area');
        expect(normalized[1].description, isNull);
      },
    );

    test('location create and update inputs serialize backend keys', () {
      const create = LocationCreateInput(
        name: 'Closet',
        description: 'Hallway closet',
        parentId: 'loc-root',
      );
      const update = LocationUpdateInput(
        name: 'Closet',
        description: 'Updated',
        parentId: 'loc-root',
      );

      expect(create.toJson(), {
        'name': 'Closet',
        'description': 'Hallway closet',
        'parentId': 'loc-root',
      });
      expect(update.toJson(), {
        'name': 'Closet',
        'description': 'Updated',
        'parentId': 'loc-root',
      });
    });
  });
}
