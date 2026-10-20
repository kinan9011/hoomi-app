import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/widgets/glass/glass_buttons.dart';
import 'package:hoomi_app/core/api/auth_token_store.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/auth/auth_controller.dart';
import 'package:hoomi_app/features/auth/models/auth_models.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/data/taxonomy_controller.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/locations_screen.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());

  // CatalogChips loads the catalog; keep tests off the network.
  @override
  Future<LocationCatalog> fetchCatalog({CancelToken? cancelToken}) async =>
      LocationCatalog.empty();
}

class _FakeTagsRepository extends TagsRepository {
  _FakeTagsRepository() : super(Dio());
}

class _LocationsScreenController extends TaxonomyController {
  _LocationsScreenController({required TaxonomyState initialState})
    : super(
        locationsRepository: _FakeLocationsRepository(),
        tagsRepository: _FakeTagsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initialState;
  }

  bool refreshCalled = false;
  final deletedIds = <String>[];
  final deletedItems = <LocationItemsOnDelete>[];
  bool deleteSucceeds = true;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {
    refreshCalled = true;
  }

  @override
  Future<bool> deleteLocation(
    String id, {
    Iterable<String> activeLocationFilterIds = const <String>[],
    Iterable<String> activeTagFilterIds = const <String>[],
    LocationItemsOnDelete items = LocationItemsOnDelete.none,
  }) async {
    deletedIds.add(id);
    deletedItems.add(items);
    return deleteSucceeds;
  }
}

class _FakeTokenStore extends AuthTokenStore {
  _FakeTokenStore() : super(const FlutterSecureStorage());
}

class _TestAuthController extends AuthController {
  _TestAuthController(AuthUser user, {required super.read})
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

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  Future<_LocationsScreenController> pumpScreen(
    WidgetTester tester, {
    required TaxonomyState state,
    AuthUser? user,
  }) async {
    final controller = _LocationsScreenController(initialState: state);
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          taxonomyControllerProvider.overrideWith((ref) => controller),
          locationsRepositoryProvider.overrideWithValue(
            _FakeLocationsRepository(),
          ),
          if (user != null)
            authControllerProvider.overrideWith(
              (ref) => _TestAuthController(user, read: container.read),
            ),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Consumer(
            builder: (context, ref, child) {
              // Materialise the auth provider the way the app shell does.
              if (user != null) ref.watch(authControllerProvider);
              return const LocationsScreen();
            },
          ),
        ),
      ),
    );
    await tester.pump();
    return controller;
  }

  // Rooms is the default view; the hierarchy lives in the Tree segment.
  Future<void> showTree(WidgetTester tester) async {
    await tester.tap(find.text('Tree'));
    await tester.pumpAndSettle();
  }

  TaxonomyState buildLoadedState({bool isRefreshing = false}) {
    return TaxonomyState(
      locationTree: const [
        LocationTreeNode(
          id: 'loc-root',
          name: 'Home',
          recursiveItemCount: 3,
          directItemCount: 2,
          children: [
            LocationTreeNode(
              id: 'loc-garage',
              name: 'Garage',
              recursiveItemCount: 1,
              directItemCount: 1,
              items: [ItemTreeNode(id: 'item-drill', name: 'Drill')],
            ),
          ],
        ),
      ],
      tags: const [],
      locationsStatus: TaxonomyLoadStatus.loaded,
      tagsStatus: TaxonomyLoadStatus.empty,
      isRefreshing: isRefreshing,
      mutationStatus: TaxonomyMutationStatus.idle,
      expandedLocationIds: const <String>{},
      parentOfId: const {'loc-garage': 'loc-root'},
    );
  }

  const emptyState = TaxonomyState(
    locationTree: <LocationTreeNode>[],
    tags: <InventoryTag>[],
    locationsStatus: TaxonomyLoadStatus.empty,
    tagsStatus: TaxonomyLoadStatus.empty,
    isRefreshing: false,
    mutationStatus: TaxonomyMutationStatus.idle,
    expandedLocationIds: <String>{},
  );

  testWidgets('loaded roots are collapsed initially and expand on tap', (
    tester,
  ) async {
    await pumpScreen(tester, state: buildLoadedState());
    await showTree(tester);

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Garage'), findsNothing);
    expect(find.text('3 items'), findsOneWidget);

    await tester.tap(find.byTooltip('Expand'));
    await tester.pumpAndSettle();

    expect(find.text('Garage'), findsOneWidget);
  });

  testWidgets('leaf location with items can be expanded to show them', (
    tester,
  ) async {
    final controller = await pumpScreen(tester, state: buildLoadedState());
    await showTree(tester);
    controller.expandAll();
    await tester.pumpAndSettle();

    // Garage has no sub-locations but holds an item: it still gets a toggle
    // and (expanded) shows the item row.
    expect(find.text('Drill'), findsOneWidget);
  });

  testWidgets('empty state guides the first-time user to create', (
    tester,
  ) async {
    await pumpScreen(tester, state: emptyState);

    expect(find.text('No locations yet'), findsOneWidget);
    expect(find.text('Create first location'), findsOneWidget);
    // The top bar stays so the drawer/menu is reachable.
    expect(find.byType(GlassTopBar), findsOneWidget);

    await tester.tap(find.text('Create first location'));
    await tester.pumpAndSettle();
    expect(find.text('New location'), findsOneWidget);
  });

  testWidgets('FAB opens the create sheet; empty name is rejected', (
    tester,
  ) async {
    await pumpScreen(tester, state: buildLoadedState());

    await tester.tap(find.text('Add a room'));
    await tester.pumpAndSettle();

    expect(find.text('New location'), findsOneWidget);
    await tester.tap(find.byKey(const Key('locationSubmitButton')));
    await tester.pump();
    expect(find.text('Enter a name for this location.'), findsOneWidget);
  });

  testWidgets('duplicate sibling name is rejected before any request', (
    tester,
  ) async {
    await pumpScreen(tester, state: buildLoadedState());

    await tester.tap(find.text('Add a room'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const Key('locationNameField')),
      ' home ',
    );
    await tester.tap(find.byKey(const Key('locationSubmitButton')));
    await tester.pump();

    expect(
      find.text('A location with this name already exists here.'),
      findsOneWidget,
    );
  });

  testWidgets(
    'row menu delete explains the cascade and deletes after confirm',
    (tester) async {
      final controller = await pumpScreen(tester, state: buildLoadedState());

      await tester.tap(find.byTooltip('Actions for Home'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete location'));
      await tester.pumpAndSettle();

      expect(find.text('Delete “Home”?'), findsOneWidget);
      expect(
        find.textContaining(
          '2 items are stored directly in this location. Where should '
          'they go?',
        ),
        findsOneWidget,
      );
      // Top-level location: no parent to move to, so trash is the choice.
      expect(find.byKey(const Key('locationDeleteMoveToParent')), findsNothing);
      expect(
        find.byKey(const Key('locationDeleteMoveToTrash')),
        findsOneWidget,
      );
      expect(
        find.textContaining('Its sub-location moves to the top level'),
        findsOneWidget,
      );

      await tester.tap(find.widgetWithText(HButton, 'Delete location'));
      await tester.pumpAndSettle();

      expect(controller.deletedIds, ['loc-root']);
      expect(controller.deletedItems, [LocationItemsOnDelete.trash]);
      expect(find.text('Location deleted'), findsOneWidget);
    },
  );

  testWidgets('cancelling delete does not call the controller', (tester) async {
    final controller = await pumpScreen(tester, state: buildLoadedState());

    await tester.tap(find.byTooltip('Actions for Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete location'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keep location'));
    await tester.pumpAndSettle();

    expect(controller.deletedIds, isEmpty);
  });

  testWidgets('failed delete shows an error snackbar', (tester) async {
    final controller = await pumpScreen(tester, state: buildLoadedState());
    controller.deleteSucceeds = false;

    await tester.tap(find.byTooltip('Actions for Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete location'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(HButton, 'Delete location'));
    await tester.pumpAndSettle();

    expect(
      find.text('Hoomi could not delete this location. Try again.'),
      findsOneWidget,
    );
  });

  testWidgets('search lists deep matches flat with their path', (tester) async {
    await pumpScreen(tester, state: buildLoadedState());
    await showTree(tester);

    await tester.enterText(
      find.byKey(const Key('locationsSearchField')),
      'gar',
    );
    await tester.pumpAndSettle();

    expect(find.text('Garage'), findsOneWidget);
    expect(find.text('Home · 1 item'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('locationsSearchField')), 'zz');
    await tester.pumpAndSettle();
    expect(find.text('No locations match “zz”'), findsOneWidget);
  });

  testWidgets('refresh indicator path keeps rows visible', (tester) async {
    await pumpScreen(tester, state: buildLoadedState(isRefreshing: true));

    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('refresh failure keeps the tree and offers an inline retry', (
    tester,
  ) async {
    final failed = buildLoadedState().copyWith(
      locationsStatus: TaxonomyLoadStatus.failure,
    );
    final controller = await pumpScreen(tester, state: failed);

    expect(find.text('Home'), findsOneWidget);
    await tester.tap(find.text('Reload Locations'));
    await tester.pump();
    expect(controller.refreshCalled, isTrue);
  });

  testWidgets('view-only users get no create/edit/delete affordances', (
    tester,
  ) async {
    await pumpScreen(
      tester,
      state: buildLoadedState(),
      user: _user(const ['locations:view']),
    );

    expect(find.text('Add a room'), findsNothing);
    await tester.tap(find.byTooltip('Actions for Home'));
    await tester.pumpAndSettle();
    expect(find.text('Floor Plan'), findsOneWidget);
    expect(find.text('Edit location'), findsNothing);
    expect(find.text('Delete location'), findsNothing);
    expect(find.text('Add sub-location'), findsNothing);
  });

  testWidgets('users with locations:create|edit|delete see every action', (
    tester,
  ) async {
    await pumpScreen(
      tester,
      state: buildLoadedState(),
      user: _user(const [
        'locations:view',
        'locations:create',
        'locations:edit',
        'locations:delete',
      ]),
    );

    expect(find.text('Add a room'), findsOneWidget);
    await tester.tap(find.byTooltip('Actions for Home'));
    await tester.pumpAndSettle();
    expect(find.text('Edit location'), findsOneWidget);
    expect(find.text('Delete location'), findsOneWidget);
    expect(find.text('Add sub-location'), findsOneWidget);
  });
}
