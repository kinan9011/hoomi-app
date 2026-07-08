import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _FakeLocationsRepository extends Fake implements LocationsRepository {}

LocationSummary _location({String id = 'loc-1'}) => LocationSummary(
      id: id,
      name: 'Bedroom',
      createdAt: DateTime.parse('2026-05-01T00:00:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T00:00:00.000Z'),
      children: const [],
      itemCount: 0,
    );

void main() {
  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
  });

  late _MockItemsRepository itemsRepo;
  late LocationDetailController controller;

  setUp(() {
    itemsRepo = _MockItemsRepository();
    controller = LocationDetailController(
      locationId: 'loc-1',
      repository: _FakeLocationsRepository(),
      itemsRepository: itemsRepo,
      cancelToken: CancelToken(),
    );
  });

  test('initial state locks query.locationIds to [locationId]', () {
    expect(controller.state.query.locationIds, ['loc-1']);
    expect(controller.state.viewMode, ItemsViewMode.grid);
    expect(controller.state.selectedItemIds, isEmpty);
    expect(controller.state.bulkProgress, isNull);
  });

  test('copyWith preserves query.locked locationIds invariant', () {
    final s = controller.state.copyWith(query: controller.state.query);
    expect(s.query.locationIds, ['loc-1']);
  });
}
