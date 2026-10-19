import 'dart:ui' show Size;

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/locations/data/floor_plan_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository({this.floorPlanToReturn}) : super(Dio());

  FloorPlan? floorPlanToReturn;

  @override
  Future<FloorPlan?> fetchFloorPlan(
    String locationId, {
    CancelToken? cancelToken,
  }) async {
    return floorPlanToReturn;
  }

  @override
  Future<FloorPlan> uploadFloorPlan(
    String locationId,
    String filePath, {
    String? filename,
    CancelToken? cancelToken,
  }) async {
    return floorPlanToReturn!;
  }

  @override
  Future<FloorPlan> updateFloorPlanMarkers(
    String locationId,
    List<FloorPlanMarker> markers, {
    CancelToken? cancelToken,
  }) async {
    final updated = floorPlanToReturn!.copyWith(markers: markers);
    floorPlanToReturn = updated;
    return updated;
  }

  @override
  Future<void> deleteFloorPlan(
    String locationId, {
    CancelToken? cancelToken,
  }) async {}
}

FloorPlanController _makeController(
  LocationsRepository repo, {
  String locationId = 'loc-1',
}) {
  return FloorPlanController(
    repository: repo,
    locationId: locationId,
    cancelToken: CancelToken(),
  );
}

const _testPlan = FloorPlan(
  id: 'fp-1',
  locationId: 'loc-1',
  imageUrl: 'https://example.com/floor.png',
  markers: [],
);

void main() {
  group('FloorPlanController', () {
    test(
      'FP-01: load() sets loadStatus.loaded when API returns floor plan',
      () async {
        final fake = _FakeLocationsRepository(floorPlanToReturn: _testPlan);
        final controller = _makeController(fake);

        await controller.load();

        expect(controller.state.loadStatus, FloorPlanLoadStatus.loaded);
        expect(controller.state.floorPlan, _testPlan);
      },
    );

    test('FP-02: load() sets loadStatus.empty when API returns 404', () async {
      final fake = _FakeLocationsRepository(floorPlanToReturn: null);
      final controller = _makeController(fake);

      await controller.load();

      expect(controller.state.loadStatus, FloorPlanLoadStatus.empty);
      expect(controller.state.floorPlan, isNull);
    });

    test(
      'FP-03: uploadFloorPlan sets mutationStatus.success on completion',
      () async {
        final fake = _FakeLocationsRepository(floorPlanToReturn: _testPlan);
        final controller = _makeController(fake);

        await controller.uploadFloorPlan('/path/to/image.jpg');

        expect(
          controller.state.mutationStatus,
          FloorPlanMutationStatus.success,
        );
        expect(controller.state.floorPlan, _testPlan);
        expect(controller.state.loadStatus, FloorPlanLoadStatus.loaded);
      },
    );

    test(
      'FP-04: addMarker calls PUT markers endpoint and updates state',
      () async {
        const initialPlan = FloorPlan(
          id: 'fp-1',
          locationId: 'loc-1',
          imageUrl: 'https://example.com/floor.png',
          markers: [],
        );
        final fake = _FakeLocationsRepository(floorPlanToReturn: initialPlan);
        final controller = _makeController(fake);
        // Seed loaded state
        await controller.load();
        expect(controller.state.loadStatus, FloorPlanLoadStatus.loaded);

        await controller.addMarker(
          const Offset(0.5, 0.5),
          'item-1',
          'Test Item',
        );

        expect(
          controller.state.mutationStatus,
          FloorPlanMutationStatus.success,
        );
        expect(controller.state.floorPlan!.markers, hasLength(1));
        expect(controller.state.floorPlan!.markers.first.itemId, 'item-1');
      },
    );

    test('L2: a marker save takes the plan the server returns', () async {
      final fake = _FakeLocationsRepository(floorPlanToReturn: _testPlan);
      final controller = _makeController(fake);
      await controller.load();
      fake.floorPlanToReturn = _testPlan.copyWith(imageUrl: 'server.png');

      await controller.addMarker(const Offset(0.2, 0.3), 'item-1', 'Saw');

      expect(controller.state.floorPlan!.imageUrl, 'server.png');
      expect(controller.state.floorPlan!.locationId, 'loc-1');
      expect(controller.state.floorPlan!.markers.single.x, 0.2);
    });

    test(
      'L2: legacy pixel markers become image fractions before saving',
      () async {
        // 1600x600 image -> web stage 800x300: stage-normalised y 0.25 is
        // pixel 150, i.e. half the image height.
        const legacy = FloorPlan(
          id: 'fp-1',
          markersVersion: 0,
          markers: [FloorPlanMarker(id: 'm-1', x: 0.5, y: 0.25, itemId: 'i')],
        );
        final fake = _FakeLocationsRepository(floorPlanToReturn: legacy);
        final controller = _makeController(fake);
        await controller.load();

        controller.useImageSize(const Size(1600, 600));
        final plan = controller.state.floorPlan!;
        expect(plan.markersVersion, floorPlanMarkersFractions);
        expect(plan.markers.single.y, closeTo(0.5, 1e-9));

        await controller.addMarker(const Offset(0.1, 0.1), 'item-2', null);
        final sent = fake.floorPlanToReturn!.markers;
        expect(sent.first.y, closeTo(0.5, 1e-9));
        expect(sent.last.x, 0.1);
      },
    );

    test('FP-05: deleteMarker removes marker from state', () async {
      const marker1 = FloorPlanMarker(
        id: 'marker-1',
        x: 0.3,
        y: 0.4,
        itemId: 'item-1',
        itemName: 'Item 1',
      );
      const marker2 = FloorPlanMarker(
        id: 'marker-2',
        x: 0.6,
        y: 0.7,
        itemId: 'item-2',
        itemName: 'Item 2',
      );
      const initialPlan = FloorPlan(
        id: 'fp-1',
        locationId: 'loc-1',
        imageUrl: 'https://example.com/floor.png',
        markers: [marker1, marker2],
      );
      final fake = _FakeLocationsRepository(floorPlanToReturn: initialPlan);
      final controller = _makeController(fake);
      await controller.load();

      await controller.deleteMarker('marker-1');

      expect(controller.state.mutationStatus, FloorPlanMutationStatus.success);
      expect(controller.state.floorPlan!.markers, hasLength(1));
      expect(controller.state.floorPlan!.markers.first.id, 'marker-2');
    });

    test('FP-06: deleteFloorPlan clears floorPlan from state', () async {
      final fake = _FakeLocationsRepository(floorPlanToReturn: _testPlan);
      final controller = _makeController(fake);
      await controller.load();
      expect(controller.state.floorPlan, isNotNull);

      await controller.deleteFloorPlan();

      expect(controller.state.floorPlan, isNull);
      expect(controller.state.loadStatus, FloorPlanLoadStatus.empty);
    });
  });

  group('marker saves', () {
    const m1 = FloorPlanMarker(id: 'a', x: 0.1, y: 0.1, itemId: 'i1');
    const plan = FloorPlan(id: 'fp-1', locationId: 'loc-1', markers: [m1]);

    test('moveMarker clamps and saves the new position', () async {
      final repo = _ScriptedMarkers(plan);
      final c = _makeController(repo);
      await c.load();
      expect(await c.moveMarker('a', const Offset(1.4, 0.5)), isTrue);
      final saved = repo.puts.single.single;
      expect(saved.x, 1.0);
      expect(saved.y, 0.5);
      expect(c.state.floorPlan!.markers.single.x, 1.0);
    });

    test('a failed save rolls the marker list back', () async {
      final repo = _ScriptedMarkers(plan)..fail = true;
      final c = _makeController(repo);
      await c.load();
      expect(await c.deleteMarker('a'), isFalse);
      expect(c.state.floorPlan!.markers.single.id, 'a');
      expect(c.state.mutationStatus, FloorPlanMutationStatus.failure);
      expect(c.state.mutationKind, FloorPlanMutationKind.markers);
    });

    test('saves reach the server in order, each with the full list', () async {
      final repo = _ScriptedMarkers(plan)..delay = true;
      final c = _makeController(repo);
      await c.load();
      final first = c.addMarker(const Offset(0.5, 0.5), 'i2', 'Two');
      final second = c.deleteMarker('a');
      await Future.wait([first, second]);
      expect(repo.puts, hasLength(2));
      expect(repo.puts[0].map((m) => m.itemId), ['i1', 'i2']);
      expect(repo.puts[1].map((m) => m.itemId), ['i2']);
      expect(c.state.floorPlan!.markers.map((m) => m.itemId), ['i2']);
    });

    test('no state writes after dispose', () async {
      final repo = _ScriptedMarkers(plan)..delay = true;
      final c = _makeController(repo);
      await c.load();
      final pending = c.addMarker(const Offset(0.5, 0.5), 'i2', null);
      c.dispose();
      await pending; // must not throw "used after dispose"
    });
  });
}

class _ScriptedMarkers extends LocationsRepository {
  _ScriptedMarkers(this.plan) : super(Dio());

  final FloorPlan plan;
  bool fail = false;
  bool delay = false;
  final List<List<FloorPlanMarker>> puts = [];

  @override
  Future<FloorPlan?> fetchFloorPlan(
    String locationId, {
    CancelToken? cancelToken,
  }) async => plan;

  @override
  Future<FloorPlan?> updateFloorPlanMarkers(
    String locationId,
    List<FloorPlanMarker> markers, {
    CancelToken? cancelToken,
  }) async {
    if (delay) await Future<void>.delayed(const Duration(milliseconds: 5));
    puts.add(markers);
    if (fail) throw DioException(requestOptions: RequestOptions(path: '/'));
    return null;
  }
}
