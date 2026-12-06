import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/items_api_paths.dart';
import 'package:hoomi_app/core/api/locations_api_paths.dart';

void main() {
  group('LocationsApiPaths constants', () {
    test('locations list path matches backend spec', () {
      expect(LocationsApiPaths.locations, equals('/api/v1/locations'));
    });

    test('locations tree path matches backend spec', () {
      expect(LocationsApiPaths.locationsTree, equals('/api/v1/locations/tree'));
    });

    test('location detail path matches backend spec', () {
      expect(
        LocationsApiPaths.location('abc'),
        equals('/api/v1/locations/abc'),
      );
    });

    test('floor plan path matches backend spec', () {
      expect(
        LocationsApiPaths.floorPlan('abc'),
        equals('/api/v1/locations/abc/floor-plan'),
      );
    });

    test('floor plan markers path matches backend spec', () {
      expect(
        LocationsApiPaths.floorPlanMarkers('abc'),
        equals('/api/v1/locations/abc/floor-plan/markers'),
      );
    });
  });

  group('ItemsApiPaths maintenance constants', () {
    test('maintenanceList path matches backend spec', () {
      expect(ItemsApiPaths.maintenanceList, equals('/api/v1/maintenance'));
    });

    test('maintenance detail path matches backend spec', () {
      expect(
        ItemsApiPaths.maintenance('abc'),
        equals('/api/v1/maintenance/abc'),
      );
    });
  });
}
