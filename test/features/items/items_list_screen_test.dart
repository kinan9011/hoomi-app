import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/items_list_screen.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/items/ui/widgets/active_filter_chips.dart';
import 'package:hoomi_app/features/items/ui/widgets/bulk_selection_bar.dart';
import 'package:hoomi_app/features/items/ui/widgets/items_search_field.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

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

void main() {
  final items = [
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
      // sqflite plumbing that flutter_test doesn't provide — its shimmer
      // placeholder then animates forever and pumpAndSettle never
      // completes. No test in this file asserts on thumbnail rendering.
    ),
  ];

  Future<void> pumpItemsScreen(
    WidgetTester tester, {
    required ItemsState state,
    TaxonomyState? taxonomyState,
    Size size = const Size(390, 844),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = _ScreenItemsController(initialState: state);
    final taxonomyController = _ScreenTaxonomyController(
      initialState:
          taxonomyState ??
          const TaxonomyState(
            locationTree: <LocationTreeNode>[],
            tags: <InventoryTag>[],
            locationsStatus: TaxonomyLoadStatus.empty,
            tagsStatus: TaxonomyLoadStatus.empty,
            isRefreshing: false,
            mutationStatus: TaxonomyMutationStatus.idle,
            expandedLocationIds: <String>{},
          ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemsControllerProvider.overrideWith((ref) => controller),
          taxonomyControllerProvider.overrideWith((ref) => taxonomyController),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const ItemsListScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('loaded screen renders inventory header and item card', (
    tester,
  ) async {
    await pumpItemsScreen(
      tester,
      state: ItemsState(
        query: const ItemsQuery(),
        items: items,
        total: 1,
        status: ItemsStatus.loaded,
        isRefreshing: false,
        isLoadingMore: false,
        selectedItemIds: const <String>{},
        bulkEditStatus: BulkEditStatus.idle,
        viewMode: ItemsViewMode.grid,
      ),
    );

    // "Inventory" (inventoryModule) is the shell's AppBar/drawer title —
    // this test pumps ItemsListScreen bare (no shell), so it never renders
    // here; the search field + filter chips below are this screen's own
    // header content.
    expect(find.text('Workshop Lamp'), findsOneWidget);
    expect(find.byType(ItemsSearchField), findsOneWidget);
    expect(find.byType(ActiveFilterChips), findsOneWidget);
  });

  testWidgets('empty query state renders explicit no-results copy', (
    tester,
  ) async {
    await pumpItemsScreen(
      tester,
      state: ItemsState(
        query: const ItemsQuery(search: 'lamp'),
        items: const [],
        total: 0,
        status: ItemsStatus.empty,
        isRefreshing: false,
        isLoadingMore: false,
        selectedItemIds: const <String>{},
        bulkEditStatus: BulkEditStatus.idle,
        viewMode: ItemsViewMode.grid,
      ),
    );

    expect(find.text('No matching inventory items'), findsOneWidget);
  });

  testWidgets('append failure keeps results visible and shows retry footer', (
    tester,
  ) async {
    await pumpItemsScreen(
      tester,
      state: ItemsState(
        query: const ItemsQuery(),
        items: items,
        total: 2,
        status: ItemsStatus.loaded,
        isRefreshing: false,
        isLoadingMore: false,
        appendError: Exception('offline'),
        selectedItemIds: const <String>{},
        bulkEditStatus: BulkEditStatus.idle,
        viewMode: ItemsViewMode.grid,
      ),
    );

    expect(find.text('Workshop Lamp'), findsOneWidget);
    expect(
      find.text(
        'More inventory items could not load. The current results are still available.',
      ),
      findsOneWidget,
    );
    expect(find.text('Retry Loading More Items'), findsOneWidget);
  });

  testWidgets('selection mode renders BulkSelectionBar', (tester) async {
    await pumpItemsScreen(
      tester,
      state: ItemsState(
        query: const ItemsQuery(),
        items: items,
        total: 1,
        status: ItemsStatus.loaded,
        isRefreshing: false,
        isLoadingMore: false,
        selectedItemIds: const {'item-1'},
        bulkEditStatus: BulkEditStatus.idle,
        viewMode: ItemsViewMode.grid,
      ),
    );

    expect(find.byType(BulkSelectionBar), findsOneWidget);
    expect(find.text('1 item selected'), findsOneWidget);
  });

  testWidgets('wide layouts still render results grid content', (tester) async {
    await pumpItemsScreen(
      tester,
      size: const Size(1024, 900),
      state: ItemsState(
        query: const ItemsQuery(),
        items: items,
        total: 1,
        status: ItemsStatus.loaded,
        isRefreshing: false,
        isLoadingMore: false,
        selectedItemIds: const <String>{},
        bulkEditStatus: BulkEditStatus.idle,
        viewMode: ItemsViewMode.grid,
      ),
    );

    expect(find.text('Workshop Lamp'), findsOneWidget);
  });

  testWidgets('normal tap navigates to canonical item detail route', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = _ScreenItemsController(
      initialState: ItemsState(
        query: const ItemsQuery(),
        items: items,
        total: 1,
        status: ItemsStatus.loaded,
        isRefreshing: false,
        isLoadingMore: false,
        selectedItemIds: const <String>{},
        bulkEditStatus: BulkEditStatus.idle,
        viewMode: ItemsViewMode.grid,
      ),
    );
    final taxonomyController = _ScreenTaxonomyController(
      initialState: const TaxonomyState(
        locationTree: <LocationTreeNode>[],
        tags: <InventoryTag>[],
        locationsStatus: TaxonomyLoadStatus.empty,
        tagsStatus: TaxonomyLoadStatus.empty,
        isRefreshing: false,
        mutationStatus: TaxonomyMutationStatus.idle,
        expandedLocationIds: <String>{},
      ),
    );
    final router = GoRouter(
      initialLocation: Routes.items_,
      routes: [
        GoRoute(
          path: Routes.items_,
          builder: (context, state) => const ItemsListScreen(),
        ),
        GoRoute(
          path: '/items/:id',
          builder: (context, state) =>
              Text('Detail ${state.pathParameters['id']}'),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemsControllerProvider.overrideWith((ref) => controller),
          taxonomyControllerProvider.overrideWith((ref) => taxonomyController),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Workshop Lamp'));
    await tester.tap(find.text('Workshop Lamp'));
    await tester.pumpAndSettle();

    expect(find.text('Detail item-1'), findsOneWidget);
  });

  testWidgets(
    'active filters prefer taxonomy names and fall back to stale ids',
    (tester) async {
      await pumpItemsScreen(
        tester,
        state: ItemsState(
          query: const ItemsQuery(
            locationIds: ['location-1', 'location-stale'],
            tagIds: ['tag-1'],
          ),
          items: items,
          total: 1,
          status: ItemsStatus.loaded,
          isRefreshing: false,
          isLoadingMore: false,
          selectedItemIds: const <String>{},
          bulkEditStatus: BulkEditStatus.idle,
          viewMode: ItemsViewMode.grid,
        ),
        taxonomyState: TaxonomyState(
          locationTree: const [
            LocationTreeNode(
              id: 'location-1',
              name: 'Garage',
              recursiveItemCount: 1,
            ),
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
        ),
      );

      expect(find.text('Location: Garage'), findsOneWidget);
      expect(find.text('Location: location-stale'), findsOneWidget);
      expect(find.text('Tag: Lighting'), findsOneWidget);
    },
  );
}
