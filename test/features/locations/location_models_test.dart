import 'dart:convert';

import 'package:flutter/painting.dart' show Size;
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
        'itemTypes': <String>[],
        'assignedModules': <String>[],
      });
      expect(update.toJson(), {
        'name': 'Closet',
        'description': 'Updated',
        'parentId': 'loc-root',
        'itemTypes': <String>[],
        'assignedModules': <String>[],
      });
    });

    test(
      'LocationCreateInput and LocationUpdateInput serialize catalog arrays',
      () {
        const create = LocationCreateInput(
          name: 'Pantry',
          itemTypes: ['food'],
          assignedModules: ['food'],
        );
        const update = LocationUpdateInput(
          name: 'Pantry',
          itemTypes: ['food'],
          assignedModules: ['food'],
        );
        expect(create.toJson(), {
          'name': 'Pantry',
          'description': '',
          'parentId': null,
          'itemTypes': ['food'],
          'assignedModules': ['food'],
        });
        expect(update.toJson(), {
          'name': 'Pantry',
          'description': null,
          'parentId': null,
          'itemTypes': ['food'],
          'assignedModules': ['food'],
        });
      },
    );
  });

  group('filterLocationTree', () {
    LocationTreeNode node({
      required String id,
      List<String> itemTypes = const [],
      List<String> assignedModules = const [],
      List<LocationTreeNode> children = const [],
    }) {
      return LocationTreeNode(
        id: id,
        name: id,
        itemTypes: itemTypes,
        assignedModules: assignedModules,
        children: children,
      );
    }

    test('returns the tree untouched when both filters are empty', () {
      final tree = [
        node(id: 'a'),
        node(
          id: 'b',
          children: [node(id: 'b1')],
        ),
      ];
      final filtered = filterLocationTree(tree);
      expect(filtered, tree);
    });

    test('itemTypes filter matches by intersection, OR within', () {
      final tree = [
        node(id: 'a', itemTypes: ['food']),
        node(id: 'b', itemTypes: ['supplies']),
        node(id: 'c', itemTypes: ['food', 'supplies']),
      ];
      final filtered = filterLocationTree(tree, itemTypes: ['food', 'other']);
      expect(filtered.map((n) => n.id), ['a', 'c']);
    });

    test('assignedModules filter uses OR within and AND across dimensions', () {
      final tree = [
        node(id: 'a', itemTypes: ['food'], assignedModules: ['food']),
        node(id: 'b', itemTypes: ['supplies'], assignedModules: ['inventory']),
        node(id: 'c', itemTypes: ['food'], assignedModules: ['3d-printing']),
      ];
      final filtered = filterLocationTree(
        tree,
        itemTypes: ['food'],
        assignedModules: ['food'],
      );
      expect(filtered.map((n) => n.id), ['a']);
    });

    test('node with empty arrays matches any non-empty filter (wildcard)', () {
      final tree = [
        node(id: 'a'),
        node(id: 'b', itemTypes: ['food']),
      ];
      final filtered = filterLocationTree(tree, itemTypes: ['food']);
      // Both: 'a' has no itemTypes so the filter matches it as wildcard;
      // 'b' intersects explicitly.
      expect(filtered.map((n) => n.id), ['a', 'b']);
    });
  });

  group('floor plan markers (web + app interop)', () {
    test('parses web markers: stage pixels, label, no id', () {
      final plan = FloorPlan.fromJson({
        'id': 'fp-1',
        'markers': jsonEncode([
          {'itemId': 'item-1', 'x': 400, 'y': 150, 'label': 'Drill'},
        ]),
      });
      final m = plan.markers.single;
      expect(m.itemId, 'item-1');
      expect(m.x, closeTo(0.5, 1e-9));
      expect(m.y, closeTo(0.25, 1e-9));
      expect(m.itemName, 'Drill');
      expect(m.id, isNotEmpty);
    });

    test('keeps normalised app markers and skips malformed entries', () {
      final plan = FloorPlan.fromJson({
        'markers': [
          {'id': 'm-1', 'itemId': 'item-1', 'x': 0.2, 'y': 0.8},
          {'id': 'm-2', 'x': 0.1, 'y': 0.1}, // no item
          {'itemId': 'item-3', 'x': 'bad', 'y': 1},
          'garbage',
        ],
      });
      expect(plan.markers.map((m) => m.id), ['m-1']);
      expect(plan.markers.single.x, 0.2);
    });

    test(
      'invalid marker JSON string yields no markers instead of throwing',
      () {
        expect(FloorPlan.fromJson({'markers': '{not json'}).markers, isEmpty);
        expect(FloorPlan.fromJson({'markers': ''}).markers, isEmpty);
      },
    );

    test('L2: typed markerList (fractions) wins over the legacy string', () {
      final plan = FloorPlan.fromJson({
        'id': 'fp-1',
        'markers': jsonEncode([
          {'itemId': 'old', 'x': 400, 'y': 300},
        ]),
        'markerList': [
          {
            'id': 'm-1',
            'itemId': 'item-1',
            'x': 0.75,
            'y': 0.1,
            'label': 'Saw',
          },
        ],
        'markersVersion': 1,
      });
      expect(plan.markersVersion, floorPlanMarkersFractions);
      final m = plan.markers.single;
      expect(
        (m.id, m.itemId, m.x, m.y, m.itemName),
        ('m-1', 'item-1', 0.75, 0.1, 'Saw'),
      );
      // Already fractions: the image size changes nothing.
      expect(
        identical(plan.withImageFractions(const Size(1600, 600)), plan),
        isTrue,
      );
    });

    test('legacy plan (markersVersion 0) converts through the web fit', () {
      // 1600x600 image -> web stage 800x300; pixel (400, 150) is the centre.
      final plan = FloorPlan.fromJson({
        'markers': jsonEncode([
          {'id': 'm-1', 'itemId': 'item-1', 'x': 400, 'y': 150},
        ]),
        'markersVersion': 0,
      });
      expect(plan.markersVersion, 0);
      final converted = plan.withImageFractions(const Size(1600, 600));
      expect(converted.markersVersion, floorPlanMarkersFractions);
      expect(converted.markers.single.x, closeTo(0.5, 1e-9));
      expect(converted.markers.single.y, closeTo(0.5, 1e-9));
    });

    test('toApiJson writes typed fraction markers', () {
      const m = FloorPlanMarker(
        id: 'm-1',
        x: 0.5,
        y: 0.25,
        itemId: 'item-1',
        itemName: 'Drill',
      );
      expect(m.toApiJson(), {
        'id': 'm-1',
        'itemId': 'item-1',
        'x': 0.5,
        'y': 0.25,
        'label': 'Drill',
      });
      // The PUT response (markerList) parses back to the same marker.
      final back = FloorPlan.fromJson({
        'markerList': [m.toApiJson()],
        'markersVersion': 1,
      }).markers.single;
      expect(back, m);
    });

    test('cache round trip (toJson/fromJson) keeps positions', () {
      const plan = FloorPlan(
        id: 'fp-1',
        markers: [FloorPlanMarker(id: 'a', x: 0.9, y: 0.1, itemId: 'i')],
      );
      final back = FloorPlan.fromJson(
        jsonDecode(jsonEncode(plan.toJson())) as Map<String, dynamic>,
      );
      expect(back.markers.single.x, 0.9);
      expect(back.markers.single.y, 0.1);
    });
  });

  test(
    'floorPlanStageSize matches the web editor fit (max 800x600, no upscale)',
    () {
      expect(floorPlanStageSize(const Size(1600, 600)), const Size(800, 300));
      expect(floorPlanStageSize(const Size(600, 1200)), const Size(300, 600));
      expect(floorPlanStageSize(const Size(400, 300)), const Size(400, 300));
      expect(floorPlanStageSize(Size.zero), const Size(800, 600));
    },
  );
}
