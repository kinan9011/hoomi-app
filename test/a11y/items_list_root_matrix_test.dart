import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/items_list_screen.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';

import '../helpers/screen_matrix.dart';

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _ScreenItemsController extends ItemsController {
  _ScreenItemsController({required ItemsState initialState})
    : super(repository: _FakeItemsRepository(), cancelToken: CancelToken()) {
    state = initialState;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}

  @override
  Future<void> loadMore() async {}

  @override
  Future<void> retryLoadMore() async {}

  @override
  void updateSearch(String value) {}
}

class _ScreenTaxonomyController extends TaxonomyController {
  _ScreenTaxonomyController({required TaxonomyState initialState})
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initialState;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

final _items = [
  ItemSummary(
    id: 'item-1',
    assetId: 'A-101',
    name: 'Workshop Lamp',
    quantity: 2,
    purchasePrice: 45,
    insuranceValue: 80,
    createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    location: const ItemLocationSummary(id: 'location-1', name: 'Garage'),
    tags: const [
      ItemTagSummary(id: 'tag-1', name: 'Lighting'),
      ItemTagSummary(id: 'tag-2', name: 'Tools'),
    ],
    // No thumbnailId/imageId: a real id renders HoomiNetworkImage →
    // CachedNetworkImage, which needs real network + path_provider +
    // sqflite plumbing that flutter_test doesn't provide.
  ),
];

final _itemsState = ItemsState(
  query: const ItemsQuery(locationIds: ['location-1'], tagIds: ['tag-1']),
  items: _items,
  total: 1,
  status: ItemsStatus.loaded,
  isRefreshing: false,
  isLoadingMore: false,
  selectedItemIds: const <String>{},
  bulkEditStatus: BulkEditStatus.idle,
  viewMode: ItemsViewMode.grid,
);

final _taxonomyState = TaxonomyState(
  locationTree: const [
    LocationTreeNode(id: 'location-1', name: 'Garage', recursiveItemCount: 1),
  ],
  tags: [
    InventoryTag(
      id: 'tag-1',
      name: 'Lighting',
      description: '',
      color: '#FFAA00',
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    ),
  ],
  locationsStatus: TaxonomyLoadStatus.loaded,
  tagsStatus: TaxonomyLoadStatus.loaded,
  isRefreshing: false,
  mutationStatus: TaxonomyMutationStatus.idle,
  expandedLocationIds: const <String>{},
);

void main() {
  final overrides = <Override>[
    itemsControllerProvider.overrideWith(
      (ref) => _ScreenItemsController(initialState: _itemsState),
    ),
    taxonomyControllerProvider.overrideWith(
      (ref) => _ScreenTaxonomyController(initialState: _taxonomyState),
    ),
  ];

  testWidgets(
    'ItemsListScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const ItemsListScreen(),
        overrides: overrides,
      );
    },
  );

  testWidgets(
    'ItemsListScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const ItemsListScreen(),
        overrides: overrides,
        width: 390,
        locale: kMatrixLocaleEn,
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
