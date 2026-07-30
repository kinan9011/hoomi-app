import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _FakeLocationsRepository extends Fake implements LocationsRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
    registerFallbackValue(const ItemDuplicateRequest());
    registerFallbackValue(const MaintenanceEntryCreate(name: 'x'));
    SharedPreferences.setMockInitialValues({});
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

  test(
    'copyWith enforces locked locationIds even when caller supplies different value',
    () {
      final s = controller.state.copyWith(
        query: controller.state.query.copyWith(locationIds: const ['evil-id']),
      );
      expect(s.query.locationIds, ['loc-1']);
    },
  );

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
    when(
      () => itemsRepo.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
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
        verify(
              () => itemsRepo.fetchItems(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as ItemsQuery;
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

  test(
    'applyFilters keeps [locationId] locked and applies other filters',
    () async {
      await controller.applyFilters(tagIds: const ['tag-1']);
      expect(controller.state.query.locationIds, ['loc-1']);
      expect(controller.state.query.tagIds, ['tag-1']);
    },
  );

  test('loadMore appends and preserves selection across pages', () async {
    controller.setItemsForTest(items);
    controller.setTotalForTest(4);
    controller.toggleSelection('item-1');
    when(
      () => itemsRepo.fetchItems(
        any(that: predicate<ItemsQuery>((q) => q.page == 2)),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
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

  // Task 5: bulk delete / duplicate / maintenance

  test('bulkDelete loops, clears selection on done', () async {
    controller.setItemsForTest(items);
    controller.toggleSelection('item-1');
    controller.toggleSelection('item-2');
    when(
      () => itemsRepo.deleteItem(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});
    await controller.bulkDelete();
    verify(
      () => itemsRepo.deleteItem(
        'item-1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verify(
      () => itemsRepo.deleteItem(
        'item-2',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(controller.state.selectedItemIds, isEmpty);
    expect(controller.state.bulkProgress, isNull);
  });

  test('bulkDelete continues after per-item failure', () async {
    controller.setItemsForTest(items);
    controller.toggleSelection('item-1');
    controller.toggleSelection('item-2');
    var calls = 0;
    when(
      () => itemsRepo.deleteItem(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {
      calls++;
      if (calls == 1) {
        throw DioException(requestOptions: RequestOptions(path: '/'));
      }
    });
    await controller.bulkDelete();
    expect(calls, 2);
    expect(controller.state.selectedItemIds, isEmpty);
  });

  test(
    'bulkDuplicate calls duplicateItem once per selected item with nameSuffix',
    () async {
      controller.setItemsForTest(items);
      controller.toggleSelection('item-1');
      controller.toggleSelection('item-2');
      when(
        () => itemsRepo.duplicateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => ItemDetail(
          id: 'new',
          assetId: 'A-001',
          name: 'X',
          quantity: 1,
          createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
          updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
        ),
      );
      await controller.bulkDuplicate(nameSuffix: ' (Copy)');
      final captured = verify(
        () => itemsRepo.duplicateItem(
          captureAny(),
          captureAny(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).captured;
      expect(captured.length, 4);
      final ids = captured.whereType<String>().toList();
      final reqs = captured.whereType<ItemDuplicateRequest>().toList();
      expect(ids, containsAll(['item-1', 'item-2']));
      expect(reqs.every((r) => r.nameSuffix == ' (Copy)'), isTrue);
      expect(controller.state.selectedItemIds, isEmpty);
    },
  );

  test('bulkCreateMaintenance posts same body to each item', () async {
    controller.setItemsForTest(items);
    controller.toggleSelection('item-1');
    controller.toggleSelection('item-2');
    const body = MaintenanceEntryCreate(name: 'Oil change');
    when(
      () => itemsRepo.createMaintenanceEntry(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => MaintenanceEntrySummary(
        id: 'm-1',
        itemId: 'item-1',
        name: 'Oil change',
      ),
    );
    await controller.bulkCreateMaintenance(body);
    verify(
      () => itemsRepo.createMaintenanceEntry(
        'item-1',
        body,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    verify(
      () => itemsRepo.createMaintenanceEntry(
        'item-2',
        body,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(controller.state.selectedItemIds, isEmpty);
  });

  test('cancelBulkProgress stops new dispatch during delete loop', () async {
    controller.setItemsForTest(items);
    controller.toggleSelection('item-1');
    controller.toggleSelection('item-2');
    controller.toggleSelection('item-3');
    when(
      () => itemsRepo.deleteItem(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    });
    final fut = controller.bulkDelete();
    await Future<void>.delayed(const Duration(milliseconds: 1));
    controller.cancelBulkProgress();
    await fut;
    final calls = verify(
      () => itemsRepo.deleteItem(
        captureAny(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).captured.length;
    expect(calls, lessThan(3));
  });
}
