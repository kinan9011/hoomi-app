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
  _FakeLocationsRepository repo, {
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
}
