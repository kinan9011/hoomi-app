import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/widgets/bulk_selection_bar.dart';
import 'package:hoomi_app/features/items/ui/widgets/items_search_field.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/location_detail_screen.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_progress_dialog.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_label_dialog.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

LocationSummary _buildLocation({String id = 'loc-1', String name = 'Bedroom'}) {
  return LocationSummary(
    id: id,
    name: name,
    createdAt: DateTime.parse('2026-05-01T00:00:00.000Z'),
    updatedAt: DateTime.parse('2026-05-02T00:00:00.000Z'),
    children: const [],
    itemCount: 0,
  );
}

LocationDetailState _buildLoadedState(LocationSummary location) {
  return LocationDetailState(
    locationId: location.id,
    status: LocationDetailStatus.loaded,
    location: location,
    query: ItemsQuery(locationIds: [location.id]),
    viewMode: ItemsViewMode.grid,
    selectedItemIds: const <String>{},
    items: const [],
    total: 0,
    page: 1,
    isLoadingMore: false,
  );
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    SharedPreferences.setMockInitialValues({});
  });

  Future<_StubController> pumpScreen(
    WidgetTester tester, {
    required LocationDetailState state,
    String initialLocation = '${Routes.locations_}/loc-1',
  }) async {
    final stub = _StubController(state);
    final router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: Routes.locations_,
          builder: (context, state) =>
              const Scaffold(body: Text('locations-root')),
          routes: [
            GoRoute(
              path: ':id',
              builder: (context, state) =>
                  LocationDetailScreen(locationId: state.pathParameters['id']!),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          locationDetailControllerProvider.overrideWith((ref, id) => stub),
          taxonomyControllerProvider.overrideWith(
            (ref) => _StubTaxonomyController(),
          ),
        ],
        child: MaterialApp.router(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return stub;
  }

  testWidgets('renders its own AppBar with back button + title + actions', (
    tester,
  ) async {
    final location = _buildLocation(name: 'Bedroom');
    await pumpScreen(tester, state: _buildLoadedState(location));

    expect(find.byType(GlassTopBar), findsOneWidget);
    expect(find.text('Bedroom'), findsOneWidget);
    expect(find.byTooltip('Back'), findsOneWidget);
    expect(find.byTooltip('More options'), findsOneWidget);
  });

  testWidgets('back button pops the branch Navigator', (tester) async {
    final location = _buildLocation();
    await pumpScreen(tester, state: _buildLoadedState(location));

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.text('locations-root'), findsOneWidget);
  });

  testWidgets('does not write to pageHeaderProvider', (tester) async {
    // After removal of pageHeaderProvider, this test only asserts the screen
    // renders without crashing when no provider exists. Acts as a smoke test
    // that the deletion of pageHeaderProvider is safe.
    final location = _buildLocation();
    await pumpScreen(tester, state: _buildLoadedState(location));

    expect(find.text('Bedroom'), findsOneWidget);
  });

  testWidgets('search field appears under app bar', (tester) async {
    final loc = _buildLocation();
    await pumpScreen(tester, state: _buildLoadedState(loc));

    expect(find.byType(ItemsSearchField), findsOneWidget);
  });

  testWidgets('long-press enters selection mode and shows BulkSelectionBar', (
    tester,
  ) async {
    final loc = _buildLocation();
    final state = _buildLoadedState(loc).copyWith(
      items: [
        ItemSummary(
          id: 'item-1',
          assetId: 'A-1',
          name: 'Lamp',
          quantity: 1,
          createdAt: DateTime(2026),
          updatedAt: DateTime(2026),
        ),
      ],
      total: 1,
    );
    await pumpScreen(tester, state: state);

    await tester.longPress(find.text('Lamp'));
    await tester.pumpAndSettle();

    expect(find.byType(BulkSelectionBar), findsOneWidget);
  });

  testWidgets('initial state with null location shows spinner, not crash', (
    tester,
  ) async {
    final initial = LocationDetailState.initial('loc-1');
    final router = GoRouter(
      initialLocation: '${Routes.locations_}/loc-1',
      routes: [
        GoRoute(
          path: Routes.locations_,
          builder: (context, state) =>
              const Scaffold(body: Text('locations-root')),
          routes: [
            GoRoute(
              path: ':id',
              builder: (context, state) =>
                  LocationDetailScreen(locationId: state.pathParameters['id']!),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          locationDetailControllerProvider.overrideWith(
            (ref, id) => _StubController(initial),
          ),
          taxonomyControllerProvider.overrideWith(
            (ref) => _StubTaxonomyController(),
          ),
        ],
        child: MaterialApp.router(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('QR icon in app bar opens LocationLabelDialog', (tester) async {
    final loc = _buildLocation();
    await pumpScreen(tester, state: _buildLoadedState(loc));

    await tester.tap(find.byTooltip('Print location label'));
    await tester.pumpAndSettle();

    expect(find.byType(LocationLabelDialog), findsOneWidget);
  });

  testWidgets('not-found state offers a way back to the locations list', (
    tester,
  ) async {
    final loc = _buildLocation();
    await pumpScreen(
      tester,
      state: _buildLoadedState(
        loc,
      ).copyWith(status: LocationDetailStatus.notFound),
    );

    expect(find.byType(GlassTopBar), findsOneWidget);
    await tester.tap(find.text('Back to locations'));
    await tester.pumpAndSettle();
    expect(find.text('locations-root'), findsOneWidget);
  });

  testWidgets('shows parent breadcrumb, description and sub-locations', (
    tester,
  ) async {
    final loc = _buildLocation().copyWith(
      description: 'Upstairs, left',
      parent: const LocationRelationSummary(id: 'loc-0', name: 'House'),
      children: const [
        LocationRelationSummary(id: 'loc-2', name: 'Wardrobe'),
        LocationRelationSummary(id: 'loc-3', name: 'Nightstand'),
      ],
    );
    await pumpScreen(tester, state: _buildLoadedState(loc));

    expect(find.text('In House'), findsOneWidget);
    expect(find.text('Upstairs, left'), findsOneWidget);
    expect(find.text('Spots in this room'), findsOneWidget);
    expect(find.text('Wardrobe'), findsOneWidget);
    expect(find.text('Nightstand'), findsOneWidget);
  });

  testWidgets('menu offers edit, sub-location, floor plan, label, delete', (
    tester,
  ) async {
    await pumpScreen(tester, state: _buildLoadedState(_buildLocation()));

    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    for (final label in [
      'Edit location',
      'Add sub-location',
      'Floor Plan',
      'Print location label',
      'Delete location',
    ]) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
  });

  testWidgets('edit keeps the existing description (PUT replaces it)', (
    tester,
  ) async {
    final loc = _buildLocation().copyWith(description: 'Keep me');
    await pumpScreen(tester, state: _buildLoadedState(loc));

    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit location'));
    await tester.pumpAndSettle();

    final field = tester.widget<TextField>(
      find.byKey(const Key('locationDescriptionField')),
    );
    expect(field.controller!.text, 'Keep me');
  });

  testWidgets('delete warns about the item cascade and leaves on success', (
    tester,
  ) async {
    // The count comes from the server's live itemCount (L31), not the list.
    final loc = _buildLocation().copyWith(
      itemCount: 3,
      parent: const LocationRelationSummary(id: 'loc-0', name: 'House'),
    );
    final stub = await pumpScreen(tester, state: _buildLoadedState(loc));

    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete location'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('3 items are stored directly in this location'),
      findsOneWidget,
    );
    // With a parent, "move to parent" is offered and preselected.
    expect(find.text('Move them to “House”'), findsOneWidget);
    await tester.tap(find.widgetWithText(HButton, 'Delete location'));
    await tester.pumpAndSettle();

    expect(stub.deleteCalls, 1);
    expect(stub.lastDeleteItems, LocationItemsOnDelete.moveToParent);
    expect(find.text('locations-root'), findsOneWidget);
    expect(find.text('Location deleted'), findsOneWidget);
  });

  testWidgets('failed delete stays on the screen with an error', (
    tester,
  ) async {
    final stub = await pumpScreen(
      tester,
      state: _buildLoadedState(_buildLocation()),
    );
    stub.deleteResult = false;

    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete location'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Delete location'));
    await tester.pumpAndSettle();

    expect(find.text('Bedroom'), findsOneWidget);
    expect(
      find.text('Hoomi could not delete this location. Try again.'),
      findsOneWidget,
    );
  });

  testWidgets('bulk progress dialog opens with a run and closes after it', (
    tester,
  ) async {
    final stub = await pumpScreen(
      tester,
      state: _buildLoadedState(_buildLocation()),
    );

    stub.setBulkProgressForTest(
      const BulkProgress(
        done: 1,
        total: 3,
        currentLabel: 'Lamp',
        status: BulkProgressStatus.running,
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(LocationBulkProgressDialog), findsOneWidget);

    stub.setBulkProgressForTest(null);
    await tester.pumpAndSettle();
    // No invisible, non-dismissible barrier left behind.
    expect(find.byType(LocationBulkProgressDialog), findsNothing);
    expect(find.byType(ModalBarrier), findsOneWidget);
    await tester.tap(find.byTooltip('More options'));
    await tester.pumpAndSettle();
    expect(find.text('Edit location'), findsOneWidget);
  });
}

class _StubController extends LocationDetailController {
  _StubController(LocationDetailState initial)
    : super(
        locationId: initial.locationId,
        repository: _FakeLocationsRepository(),
        itemsRepository: _FakeItemsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  int deleteCalls = 0;
  LocationItemsOnDelete? lastDeleteItems;
  bool deleteResult = true;

  @override
  Future<void> load() async {}

  @override
  Future<bool> deleteLocation({
    LocationItemsOnDelete items = LocationItemsOnDelete.none,
  }) async {
    deleteCalls++;
    lastDeleteItems = items;
    return deleteResult;
  }
}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _StubTaxonomyController extends TaxonomyController {
  _StubTaxonomyController()
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = const TaxonomyState(
      locationTree: [],
      tags: [],
      locationsStatus: TaxonomyLoadStatus.empty,
      tagsStatus: TaxonomyLoadStatus.empty,
      isRefreshing: false,
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: <String>{},
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}
