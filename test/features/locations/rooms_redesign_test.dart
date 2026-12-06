// Wave 07 / Task 7.4: Rooms (locations), room detail and floor plan.
//
// The "keep-list" tests pin every user action the pre-redesign screens had
// (DESIGN_HANDOFF.md:803-852); the other tests cover the new design.
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/core/widgets/loading_view.dart';
import 'package:hoomi_app/features/items/ui/widgets/bulk_selection_bar.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_card.dart';
import 'package:hoomi_app/features/items/ui/widgets/items_results_grid.dart';
import 'package:hoomi_app/features/items/ui/widgets/items_search_field.dart';
import 'package:hoomi_app/features/locations/data/floor_plan_controller.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/floor_plan_screen.dart';
import 'package:hoomi_app/features/locations/ui/location_detail_screen.dart';
import 'package:hoomi_app/features/locations/ui/locations_screen.dart';
import 'package:hoomi_app/features/locations/ui/widgets/catalog_chips.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_tree_row.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import '../../helpers/screen_matrix.dart';

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository({this.plan}) : super(Dio());

  FloorPlan? plan;

  @override
  Future<LocationCatalog> fetchCatalog({CancelToken? cancelToken}) async =>
      LocationCatalog.empty();

  @override
  Future<FloorPlan?> fetchFloorPlan(
    String locationId, {
    CancelToken? cancelToken,
  }) async => plan;
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _Taxonomy extends TaxonomyController {
  _Taxonomy(TaxonomyState initial)
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}
}

class _Detail extends LocationDetailController {
  _Detail(LocationDetailState initial)
    : super(
        locationId: initial.locationId,
        repository: _FakeLocationsRepository(),
        itemsRepository: _FakeItemsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> reload() async {}
}

const _tree = TaxonomyState(
  locationTree: [
    LocationTreeNode(
      id: 'loc-kitchen',
      name: 'Kitchen',
      recursiveItemCount: 5,
      directItemCount: 1,
      children: [
        LocationTreeNode(
          id: 'loc-shelf',
          name: 'Pantry shelf',
          recursiveItemCount: 4,
          directItemCount: 4,
        ),
        LocationTreeNode(id: 'loc-drawer', name: 'Drawer'),
      ],
    ),
    LocationTreeNode(
      id: 'loc-garage',
      name: 'Garage',
      recursiveItemCount: 1,
      directItemCount: 1,
    ),
  ],
  tags: [],
  locationsStatus: TaxonomyLoadStatus.loaded,
  tagsStatus: TaxonomyLoadStatus.empty,
  isRefreshing: false,
  mutationStatus: TaxonomyMutationStatus.idle,
  expandedLocationIds: <String>{},
  parentOfId: {'loc-shelf': 'loc-kitchen', 'loc-drawer': 'loc-kitchen'},
);

ItemSummary _item(String id, String name) => ItemSummary(
  id: id,
  assetId: 'A-$id',
  name: name,
  quantity: 1,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

LocationSummary _location(String id, String name) => LocationSummary(
  id: id,
  name: name,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
  children: const [],
  itemCount: 0,
);

LocationDetailState _detailState(
  LocationSummary location, {
  List<ItemSummary> items = const [],
}) => LocationDetailState(
  locationId: location.id,
  status: LocationDetailStatus.loaded,
  location: location,
  query: ItemsQuery(locationIds: [location.id]),
  viewMode: ItemsViewMode.grid,
  selectedItemIds: const <String>{},
  items: items,
  total: items.length,
  page: 1,
  isLoadingMore: false,
);

/// Room "Bedroom" (loc-1) inside "House" with spots Wardrobe / Nightstand.
LocationDetailState _stateFor(String id) => switch (id) {
  'loc-2' => _detailState(
    _location('loc-2', 'Wardrobe'),
    items: [_item('i-sock', 'Sock')],
  ),
  // Never loaded: stays in `initial` (first page still in flight).
  'loc-3' => LocationDetailState.initial('loc-3'),
  'loc-0' => _detailState(_location('loc-0', 'House')),
  _ => _detailState(
    _location(id, 'Bedroom').copyWith(
      parent: const LocationRelationSummary(id: 'loc-0', name: 'House'),
      children: const [
        LocationRelationSummary(id: 'loc-2', name: 'Wardrobe'),
        LocationRelationSummary(id: 'loc-3', name: 'Nightstand'),
      ],
    ),
    items: [_item('i-lamp', 'Lamp')],
  ),
};

class _Harness {
  _Harness(this.router, this.detail);
  final GoRouter router;
  final Map<String, _Detail> detail;

  /// Location of the top page, including pushed ones.
  String get location {
    final config = router.routerDelegate.currentConfiguration;
    final top = config.last;
    return (top is ImperativeRouteMatch ? top.matches.uri : config.uri)
        .toString();
  }
}

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _TestAuth extends AuthController {
  _TestAuth(AuthUser user, {required super.read})
    : super(tokenStore: _FakeTokenStore()) {
    state = AuthState(status: AuthStatus.authenticated, user: user);
  }

  @override
  Future<void> checkSession() async {}
}

AuthUser _user(List<String> permissions) => AuthUser(
  id: 'u1',
  name: 'Viewer',
  email: 'viewer@example.com',
  isSuperuser: false,
  isBlocked: false,
  defaultGroupId: 'g1',
  isOwner: false,
  permissions: permissions,
);

Future<_Harness> _pump(
  WidgetTester tester, {
  String initial = '/locations',
  TaxonomyState tree = _tree,
  AuthUser? user,
}) async {
  final container = ProviderContainer();
  addTearDown(container.dispose);
  tester.view.physicalSize = const Size(800, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final detail = <String, _Detail>{};
  final router = GoRouter(
    initialLocation: initial,
    routes: [
      GoRoute(
        path: Routes.locations_,
        builder: (context, state) => const LocationsScreen(),
        routes: [
          GoRoute(
            path: ':id',
            builder: (context, state) =>
                LocationDetailScreen(locationId: state.pathParameters['id']!),
            routes: [
              GoRoute(
                path: 'floor-plan',
                builder: (context, state) =>
                    Text('floor-plan:${state.pathParameters['id']}'),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: Routes.itemsNew_,
        builder: (context, state) =>
            Text('item-new:${state.uri.queryParameters['locationId']}'),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        taxonomyControllerProvider.overrideWith((ref) => _Taxonomy(tree)),
        locationsRepositoryProvider.overrideWithValue(
          _FakeLocationsRepository(),
        ),
        locationDetailControllerProvider.overrideWith(
          (ref, id) => detail[id] = _Detail(_stateFor(id)),
        ),
        if (user != null)
          authControllerProvider.overrideWith(
            (ref) => _TestAuth(user, read: container.read),
          ),
      ],
      child: MaterialApp.router(
        // Materialise the auth provider the way the app shell does.
        builder: (context, child) => Consumer(
          builder: (context, ref, _) {
            if (user != null) ref.watch(authControllerProvider);
            return child!;
          },
        ),
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
  await tester.pumpAndSettle();
  return _Harness(router, detail);
}

Future<void> _openMenu(WidgetTester tester, String tooltip) async {
  await tester.tap(find.byTooltip(tooltip).last);
  await tester.pumpAndSettle();
}

Future<void> _closeMenu(WidgetTester tester) async {
  await tester.tapAt(const Offset(4, 4));
  await tester.pumpAndSettle();
}

// 1x1 transparent PNG.
final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==',
);

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    SharedPreferences.setMockInitialValues({});
  });

  group('keep-list', () {
    testWidgets('rooms: card menu, top menu, tree search/filters/create', (
      tester,
    ) async {
      final h = await _pump(tester);

      // Row kebab actions live on each room card.
      await _openMenu(tester, 'Actions for Kitchen');
      for (final label in [
        'Add sub-location',
        'Edit location',
        'Floor Plan',
        'Delete location',
      ]) {
        expect(find.text(label), findsOneWidget, reason: label);
      }
      await tester.tap(find.text('Floor Plan'));
      await tester.pumpAndSettle();
      expect(h.location, '/locations/loc-kitchen/floor-plan');
      h.router.go(Routes.locations_);
      await tester.pumpAndSettle();

      // Tap a room → its detail.
      await tester.tap(find.text('Garage'));
      await tester.pumpAndSettle();
      expect(h.location, '/locations/loc-garage');
      h.router.go(Routes.locations_);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Tree'));
      await tester.pumpAndSettle();
      // Top bar kebab: expand / collapse all, tags.
      await _openMenu(tester, 'More options');
      expect(find.text('Expand All'), findsOneWidget);
      expect(find.text('Collapse All'), findsOneWidget);
      expect(find.text('Tags'), findsOneWidget);
      await tester.tap(find.text('Expand All'));
      await tester.pumpAndSettle();
      expect(find.text('Pantry shelf'), findsOneWidget);

      // Search field, catalog filter chips, expand chevron, Add Location.
      expect(find.byKey(const Key('locationsSearchField')), findsOneWidget);
      expect(find.byType(CatalogChips), findsOneWidget);
      expect(find.byTooltip('Collapse'), findsOneWidget);
      expect(find.text('Add Location'), findsOneWidget);
      await tester.tap(find.text('Add Location'));
      await tester.pumpAndSettle();
      expect(find.text('New location'), findsOneWidget);
    });

    testWidgets('rooms: empty tree still offers create first location', (
      tester,
    ) async {
      await _pump(
        tester,
        tree: _tree.copyWith(
          locationTree: const [],
          locationsStatus: TaxonomyLoadStatus.empty,
        ),
      );
      expect(find.text('Create first location'), findsOneWidget);
      await tester.tap(find.text('Create first location'));
      await tester.pumpAndSettle();
      expect(find.text('New location'), findsOneWidget);
    });

    testWidgets('room detail: back, label, menu, search, filter, sort, '
        'view toggle, parent, bulk select, add item', (tester) async {
      final h = await _pump(tester, initial: '/locations/loc-1');

      expect(find.byTooltip('Back'), findsOneWidget);
      expect(find.byTooltip('Print location label'), findsOneWidget);
      await _openMenu(tester, 'More options');
      for (final label in [
        'Edit location',
        'Add sub-location',
        'Floor Plan',
        'Print location label',
        'Delete location',
      ]) {
        expect(find.text(label), findsWidgets, reason: label);
      }
      await _closeMenu(tester);

      expect(find.byType(ItemsSearchField), findsOneWidget);
      expect(find.byTooltip('Filter'), findsOneWidget);
      expect(find.byTooltip('Sort'), findsOneWidget);
      expect(find.byTooltip('Grid view'), findsOneWidget);
      expect(find.byTooltip('Table view'), findsOneWidget);

      await tester.longPress(find.text('Lamp'));
      await tester.pumpAndSettle();
      expect(find.byType(BulkSelectionBar), findsOneWidget);
      h.detail['loc-1']!.clearSelection();
      await tester.pumpAndSettle();

      await tester.tap(find.text('Add item here'));
      await tester.pumpAndSettle();
      expect(find.text('item-new:loc-1'), findsOneWidget);
      h.router.go('/locations/loc-1');
      await tester.pumpAndSettle();

      await tester.tap(find.text('In House'));
      await tester.pumpAndSettle();
      expect(h.location, '/locations/loc-0');
    });

    testWidgets('room detail: long-press a spot chip opens that location', (
      tester,
    ) async {
      final h = await _pump(tester, initial: '/locations/loc-1');
      await tester.longPress(find.text('Nightstand'));
      // loc-3 is still loading (spinner never settles).
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(h.location, '/locations/loc-3');
    });

    testWidgets('floor plan: replace + delete in overflow, marker FAB', (
      tester,
    ) async {
      final repo = _FakeLocationsRepository(
        plan: const FloorPlan(id: 'fp-1', markers: []),
      );
      await pumpScreenAt(
        tester,
        screenBuilder: () =>
            const FloorPlanScreen(locationId: 'loc-1', locationName: 'Garage'),
        overrides: [
          floorPlanControllerProvider.overrideWith(
            (ref, id) => FloorPlanController(
              repository: repo,
              locationId: id,
              cancelToken: CancelToken(),
            )..load(),
          ),
          floorPlanPermissionsProvider.overrideWithValue(
            const FloorPlanPermissions.all(),
          ),
          floorPlanImageProvider.overrideWith(
            (ref, key) async =>
                FloorPlanImage(bytes: _png, size: const Size(800, 600)),
          ),
        ],
      );

      expect(find.byType(HBanner), findsNothing);
      await _openMenu(tester, 'More options');
      expect(find.text('Replace image'), findsOneWidget);
      expect(find.text('Delete Floor Plan'), findsOneWidget);
      await _closeMenu(tester);

      expect(find.byType(HFab), findsOneWidget);
      await tester.tap(find.text('Add Marker'));
      await tester.pumpAndSettle();
      expect(find.text('Cancel placement'), findsOneWidget);
      // Placement hint is an info banner.
      expect(
        find.widgetWithText(
          HBanner,
          'Tap anywhere on the floor plan to place a marker.',
        ),
        findsOneWidget,
      );
    });
  });

  testWidgets('top-level locations render as room cards with item counts', (
    tester,
  ) async {
    await _pump(tester);

    expect(find.text('Rooms'), findsWidgets);
    expect(find.text('2 rooms · 6 items'), findsOneWidget);
    expect(
      find.ancestor(of: find.text('Kitchen'), matching: find.byType(GlassCard)),
      findsOneWidget,
    );
    expect(find.text('5 items · 2 spots'), findsOneWidget);
    expect(find.text('1 item · 0 spots'), findsOneWidget);
    // Nested locations are not rooms.
    expect(find.text('Pantry shelf'), findsNothing);
    expect(find.byType(LocationTreeRow), findsNothing);
  });

  testWidgets('Tree segment shows nested rows', (tester) async {
    await _pump(tester);

    await tester.tap(find.text('Tree'));
    await tester.pumpAndSettle();
    expect(find.byType(LocationTreeRow), findsNWidgets(2));

    await tester.tap(find.byTooltip('Expand').first);
    await tester.pumpAndSettle();
    expect(find.text('Pantry shelf'), findsOneWidget);
    expect(find.text('Drawer'), findsOneWidget);
  });

  testWidgets('spot chip filters items', (tester) async {
    final h = await _pump(tester, initial: '/locations/loc-1');

    expect(find.text('Spots in this room'), findsOneWidget);
    expect(find.text('Everywhere'), findsOneWidget);
    expect(find.text('Lamp'), findsOneWidget);
    // No query: the recent items use the list (row) layout.
    expect(
      tester.widget<ItemsResultsGrid>(find.byType(ItemsResultsGrid)).layout,
      ItemCardLayout.row,
    );
    // A selection in the room must not survive the switch.
    await tester.longPress(find.text('Lamp'));
    await tester.pumpAndSettle();
    expect(h.detail['loc-1']!.state.isSelectionMode, isTrue);

    // The spot's own (server-filtered) controller only exists once tapped.
    expect(h.detail.containsKey('loc-2'), isFalse);
    await tester.tap(find.text('Wardrobe'));
    await tester.pumpAndSettle();
    expect(h.detail.containsKey('loc-2'), isTrue);
    expect(h.detail['loc-1']!.state.isSelectionMode, isFalse);
    expect(find.byType(BulkSelectionBar), findsNothing);
    expect(find.text('Sock'), findsOneWidget);
    expect(find.text('Lamp'), findsNothing);
    expect(h.location, '/locations/loc-1');

    await tester.tap(find.text('Everywhere'));
    await tester.pumpAndSettle();
    expect(find.text('Lamp'), findsOneWidget);
    expect(find.text('Sock'), findsNothing);
  });

  testWidgets('unloaded spot shows loading, not the empty state', (
    tester,
  ) async {
    await _pump(tester, initial: '/locations/loc-1');
    await tester.tap(find.text('Nightstand'));
    await tester.pump();
    expect(find.byType(LoadingView), findsOneWidget);
    expect(find.text('No inventory yet'), findsNothing);
  });

  testWidgets('a spot that disappears falls back to Everywhere', (
    tester,
  ) async {
    final h = await _pump(tester, initial: '/locations/loc-1');
    await tester.tap(find.text('Wardrobe'));
    await tester.pumpAndSettle();
    expect(find.text('Sock'), findsOneWidget);

    final room = h.detail['loc-1']!;
    room.state = room.state.copyWith(
      location: room.state.location!.copyWith(
        children: const [
          LocationRelationSummary(id: 'loc-3', name: 'Nightstand'),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Lamp'), findsOneWidget);
    expect(find.text('Sock'), findsNothing);
  });

  testWidgets('floor plan at 320 px / 2x German text has no overflow', (
    tester,
  ) async {
    final repo = _FakeLocationsRepository(
      plan: const FloorPlan(id: 'fp-1', markers: []),
    );
    await pumpScreenAt(
      tester,
      screenBuilder: () =>
          const FloorPlanScreen(locationId: 'loc-1', locationName: 'Garage'),
      width: 320,
      height: 640,
      locale: const MatrixLocale(Locale('de'), 2),
      overrides: [
        floorPlanControllerProvider.overrideWith(
          (ref, id) => FloorPlanController(
            repository: repo,
            locationId: id,
            cancelToken: CancelToken(),
          )..load(),
        ),
        floorPlanPermissionsProvider.overrideWithValue(
          const FloorPlanPermissions.all(),
        ),
        floorPlanImageProvider.overrideWith(
          (ref, key) async =>
              FloorPlanImage(bytes: _png, size: const Size(800, 600)),
        ),
      ],
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.byType(HFab));
    await tester.pumpAndSettle();
    // "Platzieren abbrechen" fits (icon button + tooltip on this width).
    expect(find.byTooltip('Platzieren abbrechen'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('read-only user gets no select / duplicate on room items', (
    tester,
  ) async {
    final h = await _pump(
      tester,
      initial: '/locations/loc-1',
      user: _user(const ['locations:view', 'items:view']),
    );
    expect(find.text('Lamp'), findsOneWidget);
    // No row menu (Select / Save as template / Duplicate) at all.
    expect(find.byTooltip('More'), findsNothing);
    expect(find.text('Duplicate Item'), findsNothing);
    await tester.longPress(find.text('Lamp'));
    await tester.pumpAndSettle();
    expect(h.detail['loc-1']!.state.isSelectionMode, isFalse);
    expect(find.byType(BulkSelectionBar), findsNothing);
    expect(find.text('Add item here'), findsNothing);
  });

  testWidgets('item editor gets the row menu on room items', (tester) async {
    await _pump(
      tester,
      initial: '/locations/loc-1',
      user: _user(const ['locations:view', 'items:view', 'items:edit']),
    );
    await tester.tap(find.byTooltip('More'));
    await tester.pumpAndSettle();
    expect(find.text('Select'), findsOneWidget);
    expect(find.text('Duplicate Item'), findsNothing);
  });

  testWidgets('floor plan card opens floor plan', (tester) async {
    final h = await _pump(tester, initial: '/locations/loc-1');

    await tester.scrollUntilVisible(
      find.text('Add a floor plan'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Add a floor plan'));
    await tester.pumpAndSettle();
    expect(h.location, '/locations/loc-1/floor-plan');
  });

  testWidgets('Add a room opens form', (tester) async {
    await _pump(tester);

    await tester.tap(find.text('Add a room'));
    await tester.pumpAndSettle();
    expect(find.text('New location'), findsOneWidget);
  });
}
