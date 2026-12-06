import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/printing/data/printing_locations_controller.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements LocationsRepository {}

LocationSummary _loc(String id, String name) => LocationSummary(
  id: id,
  name: name,
  createdAt: DateTime.utc(2026, 1, 1),
  updatedAt: DateTime.utc(2026, 1, 1),
);

void main() {
  group('PrintingLocationsController', () {
    late _MockRepo repo;

    setUp(() {
      repo = _MockRepo();
    });

    PrintingLocationsController makeController() =>
        PrintingLocationsController(repo);

    test('initial state while loading is loading + empty list', () {
      // Slow the fetch so we can observe the loading state.
      final completer = Completer<List<LocationSummary>>();
      when(
        () => repo.fetchLocations(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) => completer.future);

      final controller = makeController();
      expect(controller.state.status, PrintingLocationsStatus.loading);
      expect(controller.state.locations, isEmpty);

      completer.complete(<LocationSummary>[]);
    });

    test('successful fetch populates locations + status loaded', () async {
      when(
        () => repo.fetchLocations(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [_loc('kitchen', 'Kitchen'), _loc('garage', 'Garage')],
      );

      final controller = makeController();
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(const Duration(milliseconds: 5));

      expect(controller.state.status, PrintingLocationsStatus.loaded);
      expect(controller.state.locations.length, 2);
      expect(controller.state.locations.first.id, 'kitchen');
      expect(controller.state.locations[1].id, 'garage');
    });

    test('200 with [] is loaded + empty list (NOT failure)', () async {
      when(
        () => repo.fetchLocations(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => <LocationSummary>[]);

      final controller = makeController();
      await Future<void>.delayed(const Duration(milliseconds: 5));

      expect(controller.state.status, PrintingLocationsStatus.empty);
      expect(controller.state.locations, isEmpty);
      expect(controller.state.error, isNull);
    });

    test(
      'network error surfaces as failure + the underlying exception',
      () async {
        when(
          () => repo.fetchLocations(cancelToken: any(named: 'cancelToken')),
        ).thenThrow(DioException(requestOptions: RequestOptions(path: '/x')));

        final controller = makeController();
        await Future<void>.delayed(const Duration(milliseconds: 5));

        expect(controller.state.status, PrintingLocationsStatus.failure);
        expect(controller.state.error, isA<DioException>());
      },
    );

    test('refresh() re-fetches and replaces the list', () async {
      var first = true;
      when(
        () => repo.fetchLocations(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {
        if (first) {
          first = false;
          return [_loc('kitchen', 'Kitchen')];
        }
        return [_loc('kitchen', 'Kitchen'), _loc('garage', 'Garage')];
      });

      final controller = makeController();
      await Future<void>.delayed(const Duration(milliseconds: 5));
      expect(controller.state.locations.length, 1);

      await controller.refresh();
      await Future<void>.delayed(const Duration(milliseconds: 5));
      expect(controller.state.locations.length, 2);
    });

    test('findById returns the matching location or null', () async {
      when(
        () => repo.fetchLocations(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [_loc('kitchen', 'Kitchen'), _loc('garage', 'Garage')],
      );

      final controller = makeController();
      await Future<void>.delayed(const Duration(milliseconds: 5));

      expect(controller.findById('kitchen')?.name, 'Kitchen');
      expect(controller.findById('garage')?.name, 'Garage');
      expect(controller.findById('attic'), isNull);
    });
  });
}
