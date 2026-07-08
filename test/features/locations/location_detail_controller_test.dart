import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _FakeLocationsRepository extends Fake implements LocationsRepository {}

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

  test('copyWith enforces locked locationIds even when caller supplies different value', () {
    final s = controller.state.copyWith(
      query: controller.state.query.copyWith(locationIds: const ['evil-id']),
    );
    expect(s.query.locationIds, ['loc-1']);
  });

  final items = [
    ItemSummary(
      id: 'item-1',
      assetId: 'A-001',
      name: 'Workshop Lamp',
      quantity: 1,
      purchasePrice: 45,
      insuranceValue: 80,
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    ),
    ItemSummary(
      id: 'item-2',
      assetId: 'A-002',
      name: 'Bin',
      quantity: 1,
      purchasePrice: 20,
      createdAt: DateTime.parse('2026-05-03T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-04T09:45:00.000Z'),
    ),
  ];

  setUp(() {
    itemsRepo = _MockItemsRepository();
    when(() => itemsRepo.fetchItems(any(), cancelToken: any(named: 'cancelToken'))).thenAnswer(
      (_) async => ItemsPage(page: 1, pageSize: 25, total: 2, items: items),
    );
    controller = LocationDetailController(
      locationId: 'loc-1',
      repository: _FakeLocationsRepository(),
      itemsRepository: itemsRepo,
      cancelToken: CancelToken(),
    );
    controller.setItemsViewModeForTest(ItemsViewMode.grid);
  });

  test('updateSearch debounces and locks locationIds', () async {
    controller.updateSearch('lamp');
    await Future<void>.delayed(const Duration(milliseconds: 500));

    final captured =
        verify(() => itemsRepo.fetchItems(captureAny(), cancelToken: any(named: 'cancelToken')))
            .captured
            .single as ItemsQuery;
    expect(captured.search, 'lamp');
    expect(captured.locationIds, ['loc-1']);
    expect(captured.page, 1);
  });

  test('applySort valueHigh sorts loaded items client-side', () async {
    controller.setItemsForTest(items);
    await controller.applySort(ItemsSort.valueHigh);
    expect(controller.state.query.sort, ItemsSort.valueHigh);
    expect(controller.state.items.first.id, 'item-1');
    expect(controller.state.query.locationIds, ['loc-1']);
  });

  test('applyFilters ignores incoming locationIds and keeps [locationId]', () async {
    await controller.applyFilters(
      locationIds: const ['someone-elses-loc'],
      tagIds: const ['tag-1'],
    );
    expect(controller.state.query.locationIds, ['loc-1']);
    expect(controller.state.query.tagIds, ['tag-1']);
  });

  test('loadMore appends and preserves selection across pages', () async {
    controller.setItemsForTest(items);
    controller.setTotalForTest(4);
    controller.toggleSelection('item-1');
    when(() => itemsRepo.fetchItems(
          any(that: predicate<ItemsQuery>((q) => q.page == 2)),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer(
      (_) async => ItemsPage(
        page: 2,
        pageSize: 25,
        total: 4,
        items: [
          ItemSummary(
            id: 'item-3',
            assetId: 'A-003',
            name: 'Shelf',
            quantity: 1,
            createdAt: DateTime.parse('2026-05-05T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-06T09:45:00.000Z'),
          ),
        ],
      ),
    );
    await controller.loadMore();
    expect(controller.state.items.length, 3);
    expect(controller.state.selectedItemIds.contains('item-1'), isTrue);
  });
}