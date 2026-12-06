// Slice 8.1b: the Pantry list/admin screens (food items list, by-location,
// categories, batches, audit, supply categories). Step 0 keep-list: one
// expectation per user action the screens offered BEFORE the glass redesign,
// plus one smoke per screen that the new look renders.
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/food/data/food_audit_controller.dart';
import 'package:hoomi_app/features/food/data/food_batches_controller.dart';
import 'package:hoomi_app/features/food/data/food_by_location_provider.dart';
import 'package:hoomi_app/features/food/data/food_categories_controller.dart';
import 'package:hoomi_app/features/food/data/food_controller.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/food/ui/food_audit_screen.dart';
import 'package:hoomi_app/features/food/ui/food_batches_screen.dart';
import 'package:hoomi_app/features/food/ui/food_by_location_screen.dart';
import 'package:hoomi_app/features/food/ui/food_categories_screen.dart';
import 'package:hoomi_app/features/food/ui/expiry_format.dart';
import 'package:hoomi_app/features/food/ui/food_items_list_screen.dart';
import 'package:hoomi_app/features/food/ui/widgets/food_item_visuals.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/supplies/data/supplies_categories_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/features/supplies/ui/supplies_categories_screen.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';

import '../../helpers/screen_matrix.dart' show kHoomiTapTargetGuideline;
import 'food_browse_test_utils.dart';

class _NoPreferences implements ServerPreferencesStore {
  @override
  Future<String?> getString(String key) async => null;

  @override
  Future<void> setString(String key, String value) async {}

  @override
  Future<void> remove(String key) async {}
}

final _repo = FoodRepository(Dio());

class _FakeLocations extends LocationsRepository {
  _FakeLocations() : super(Dio());

  @override
  Future<List<LocationSummary>> fetchLocations({
    bool filterChildren = false,
    CancelToken? cancelToken,
    List<String> itemTypes = const <String>[],
    List<String> assignedModules = const <String>[],
  }) async => [
    LocationSummary(
      id: 'loc-Fridge',
      name: 'Fridge',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    ),
  ];
}

// ---------------------------------------------------------------- finders --
// One place per control, so a restyle only touches the finder.
Finder _filterButton() => find.byTooltip('Filter Items');
Finder _sortButton() => find.byTooltip('Sort items: Name');
Finder _categoriesButton() => find.byTooltip('Manage categories');
Finder _addFab() => find.byType(HFab);
Finder _viewOption(String label) => find.text(label).first;

class _FakeCategories extends FoodCategoriesController {
  _FakeCategories() : super(repository: _repo, cancelToken: CancelToken());

  final created = <String>[];
  final deleted = <String>[];

  @override
  Future<void> load() async {
    state = state.copyWith(
      status: FoodCategoriesStatus.loaded,
      categories: const [
        FoodCategoryOut(
          id: 'c1',
          name: 'Dairy',
          description: 'Milk and cheese',
          itemCount: 2,
        ),
        FoodCategoryOut(
          id: 'c2',
          name: 'Bakery',
          description: '',
          itemCount: 0,
        ),
      ],
    );
  }

  @override
  Future<void> createCategory(FoodCategoryCreate request) async {
    created.add(request.name);
  }

  @override
  Future<void> deleteCategory(String id) async {
    deleted.add(id);
  }
}

class _FakeSupplyCategories extends SuppliesCategoriesController {
  _FakeSupplyCategories()
    : super(repository: SuppliesRepository(Dio()), cancelToken: CancelToken()) {
    state = const SuppliesCategoriesState.initial().copyWith(
      status: SuppliesCategoriesStatus.loaded,
      categories: const [
        SupplyCategoryOut(
          id: 's1',
          name: 'Cleaning',
          description: 'Soap and sponges',
          itemCount: 3,
        ),
        SupplyCategoryOut(
          id: 's2',
          name: 'Paper',
          description: '',
          itemCount: 0,
        ),
      ],
    );
  }

  final deleted = <String>[];

  @override
  Future<void> load() async {}

  @override
  Future<void> deleteCategory(String id) async => deleted.add(id);
}

/// `applyFilters` waits for [gate], to look at the sheet while it is busy.
class _SlowFilterController extends FakeFoodController {
  _SlowFilterController({super.query});

  final gate = Completer<void>();

  @override
  Future<void> applyFilters({
    String? categoryId,
    String? locationId,
    bool? expired,
    bool? expiringSoon,
    bool? lowStock,
    int? limit,
  }) async {
    await gate.future;
    return super.applyFilters(
      categoryId: categoryId,
      locationId: locationId,
      expired: expired,
      expiringSoon: expiringSoon,
      lowStock: lowStock,
      limit: limit,
    );
  }
}

class _FakeAudit extends FoodAuditController {
  _FakeAudit({String? itemId, List<FoodAuditLogOut>? entries, int? total})
    : super(_repo, itemId: itemId) {
    final seeded = entries ?? _auditEntries;
    state = state.copyWith(entries: seeded, total: total ?? seeded.length);
  }

  int loadMoreCalls = 0;
  final filters = <String?>[];

  @override
  Future<void> load() async {}

  @override
  Future<void> loadMore() async => loadMoreCalls++;

  @override
  Future<void> setFilters({String? action, DateTime? from}) async {
    filters.add(action);
  }
}

final _auditEntries = <FoodAuditLogOut>[
  FoodAuditLogOut(
    id: 'a1',
    createdAt: DateTime(2026, 5, 2, 9, 30),
    foodItemId: 'food-1',
    itemName: 'Vollmilch',
    categoryName: 'Dairy',
    locationName: 'Fridge',
    action: 'consumed',
    quantity: 1,
    unit: PantryUnit.liter,
  ),
  FoodAuditLogOut(
    id: 'a2',
    createdAt: DateTime(2026, 5, 1, 18, 5),
    foodItemId: 'food-4',
    itemName: 'Bread',
    categoryName: 'Bakery',
    locationName: 'Cupboard',
    action: 'created',
    quantity: 2,
    unit: PantryUnit.piece,
  ),
];

class _FakeBatches extends FoodBatchesController {
  _FakeBatches(List<FoodItemBatchOut> batches)
    : super(repository: _repo, cancelToken: CancelToken(), itemId: 'food-1') {
    state = state.copyWith(
      status: batches.isEmpty
          ? FoodBatchesStatus.empty
          : FoodBatchesStatus.loaded,
      batches: batches,
    );
  }

  final deleted = <String>[];

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> deleteBatch(String batchId) async => deleted.add(batchId);
}

FoodItemBatchOut _batch(
  String id,
  String number, {
  int expiresInDays = 10,
  num quantity = 2,
  DateTime? consumedAt,
}) {
  final now = DateTime.now();
  return FoodItemBatchOut(
    id: id,
    quantity: quantity,
    expiryDate: DateTime(now.year, now.month, now.day + expiresInDays),
    price: 2.5,
    batchNumber: number,
    lotNumber: 'LOT-$number',
    manufacturer: 'Acme',
    notes: '',
    consumedAt: consumedAt,
  );
}

/// Mounts the list at [location] without settling (spinners never settle).
Future<void> _pumpUnsettled(
  WidgetTester tester,
  FakeFoodController c, {
  String location = '/root',
}) async {
  tester.view.physicalSize = const Size(390, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/root',
        builder: (context, state) => const FoodItemsListScreen(),
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: _listOverrides(c),
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 300));
}

List<Override> _listOverrides(FakeFoodController c) => [
  foodControllerProvider.overrideWith((ref) => c),
  serverPreferencesStoreProvider.overrideWithValue(_NoPreferences()),
  locationsRepositoryProvider.overrideWithValue(_FakeLocations()),
  foodCategoriesControllerProvider.overrideWith(
    (ref) => _FakeCategories()..load(),
  ),
];

void main() {
  group('FoodItemsListScreen keep-list', () {
    Future<List<Uri>> pump(
      WidgetTester tester,
      FakeFoodController c, {
      double width = 390,
    }) async {
      final nav = <Uri>[];
      await pumpFoodScreen(
        tester,
        screenBuilder: () => const FoodItemsListScreen(),
        overrides: _listOverrides(c),
        height: 2400,
        width: width,
        onNavigated: nav.add,
      );
      return nav;
    }

    testWidgets('add food opens the create screen', (tester) async {
      final nav = await pump(tester, FakeFoodController());
      await tester.tap(_addFab());
      await tester.pumpAndSettle();
      expect(nav.last.path, '/pantry/food/new');
    });

    testWidgets('tapping an item opens its detail', (tester) async {
      final nav = await pump(tester, FakeFoodController());
      await tester.tap(find.text('Bread'));
      await tester.pumpAndSettle();
      expect(nav.last.path, '/pantry/food/food-4');
    });

    testWidgets('filter sheet applies a server filter', (tester) async {
      final c = FakeFoodController();
      await pump(tester, c);
      await tester.tap(_filterButton());
      await tester.pumpAndSettle();
      expect(find.text('Filter Items'), findsWidgets);
      await tester.tap(find.text('Expired').last);
      await tester.pump();
      await tester.tap(find.text('Apply Filters'));
      await tester.pumpAndSettle();
      expect(c.appliedQueries.last.expired, isTrue);
    });

    testWidgets('sort sheet opens', (tester) async {
      await pump(tester, FakeFoodController());
      await tester.tap(_sortButton());
      await tester.pumpAndSettle();
      expect(find.text('Sort items'), findsWidgets);
      expect(find.text('Apply'), findsOneWidget);
    });

    testWidgets('manage categories opens the categories screen', (
      tester,
    ) async {
      final nav = await pump(tester, FakeFoodController());
      await tester.tap(_categoriesButton());
      await tester.pumpAndSettle();
      expect(nav.last.path, '/pantry/food/categories');
    });

    testWidgets('quick chips apply expired / low stock filters', (
      tester,
    ) async {
      final c = FakeFoodController();
      await pump(tester, c);
      await tester.ensureVisible(find.text('Expired').first);
      await tester.tap(find.text('Expired').first);
      await tester.pumpAndSettle();
      expect(c.appliedQueries.last.expired, isTrue);
      await tester.ensureVisible(find.text('Low Stock').first);
      await tester.tap(find.text('Low Stock').first);
      await tester.pumpAndSettle();
      expect(c.appliedQueries.last.lowStock, isTrue);
    });

    testWidgets('grid and table views, columns sheet', (tester) async {
      await pump(tester, FakeFoodController(), width: 1024);
      await tester.tap(_viewOption('Grid'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('food-grid-food-4')), findsOneWidget);
      await tester.tap(_viewOption('Table'));
      await tester.pumpAndSettle();
      expect(find.text('Columns'), findsWidgets);
      await tester.tap(find.text('Columns').first);
      await tester.pumpAndSettle();
      expect(find.text('Table columns'), findsOneWidget);
    });

    testWidgets('row menu: delete asks first, cancel keeps the item', (
      tester,
    ) async {
      await pump(tester, FakeFoodController());
      await tester.tap(find.byTooltip('Item options').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete').last);
      await tester.pumpAndSettle();
      expect(find.text('Delete food item'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Bread'), findsOneWidget);
    });

    testWidgets('search that matches nothing offers to clear it', (
      tester,
    ) async {
      await pump(tester, FakeFoodController());
      await tester.enterText(find.byType(TextField), 'zzzz');
      await tester.pumpAndSettle();
      expect(find.text('No items match your filters'), findsOneWidget);
      await tester.tap(find.text('Clear search and filters'));
      await tester.pumpAndSettle();
      expect(find.text('Bread'), findsOneWidget);
    });

    testWidgets('Ctrl/Cmd+F is bound to the search field, Esc clears it', (
      tester,
    ) async {
      await pump(tester, FakeFoodController(), width: 1024);
      final bindings = tester
          .widgetList<CallbackShortcuts>(find.byType(CallbackShortcuts))
          .expand((w) => w.bindings.keys)
          .whereType<SingleActivator>()
          .where((a) => a.trigger == LogicalKeyboardKey.keyF)
          .toList();
      expect(bindings.any((a) => a.control), isTrue);
      expect(bindings.any((a) => a.meta), isTrue);

      await tester.enterText(find.byType(TextField), 'bread');
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text,
        isEmpty,
      );
    });

    testWidgets('failure with no items offers retry', (tester) async {
      await pump(
        tester,
        FakeFoodController(items: const [], status: FoodStatus.failure),
      );
      expect(find.text('Retry'), findsOneWidget);
    });

    group('header subtitle', () {
      Finder subtitle(String text) => find.text(text);

      testWidgets('unfiltered and loaded: the home total', (tester) async {
        await pump(tester, FakeFoodController());
        expect(subtitle('4 foods at home'), findsOneWidget);
      });

      testWidgets('hidden while loading', (tester) async {
        await _pumpUnsettled(
          tester,
          FakeFoodController(items: const [], status: FoodStatus.loading),
        );
        expect(find.textContaining('foods at home'), findsNothing);
        expect(find.text('No foods at home'), findsNothing);
      });

      testWidgets('hidden when loading failed', (tester) async {
        await pump(
          tester,
          FakeFoodController(items: const [], status: FoodStatus.failure),
        );
        expect(find.textContaining('at home'), findsNothing);
      });

      testWidgets('a location route shows "Showing x of y", not the total', (
        tester,
      ) async {
        final c = FakeFoodController();
        final nav = <Uri>[];
        await pumpFoodScreen(
          tester,
          screenBuilder: () => const FoodItemsListScreen(),
          overrides: _listOverrides(c),
          height: 2400,
          location: '/root?locationId=loc-Fridge&locationName=Fridge',
          onNavigated: nav.add,
        );
        expect(find.textContaining('foods at home'), findsNothing);
        expect(find.text('Showing 4 of 4'), findsWidgets);
      });

      testWidgets('a search switches to the filtered wording', (tester) async {
        await pump(tester, FakeFoodController());
        await tester.enterText(find.byType(TextField), 'bread');
        await tester.pumpAndSettle();
        expect(find.textContaining('foods at home'), findsNothing);
        expect(find.text('Showing 1 of 4'), findsWidgets);
      });
    });

    testWidgets('the sort key shows on the button when there is room', (
      tester,
    ) async {
      await pump(tester, FakeFoodController(), width: 1024);
      expect(find.text('Name'), findsWidgets);
      expect(find.byTooltip('Sort items'), findsOneWidget);
    });

    testWidgets('filter sheet shows progress and cannot be closed while '
        'applying', (tester) async {
      final c = _SlowFilterController();
      await pump(tester, c);
      await tester.tap(_filterButton());
      await tester.pumpAndSettle();
      final expired = find.widgetWithText(HChip, 'Expired').last;
      await tester.tap(expired);
      await tester.pump();
      await tester.tap(find.text('Apply Filters'));
      await tester.pump();

      // Busy: close disabled, back / barrier ignored, sheet stays.
      final close = tester.widget<HIconButton>(
        find.widgetWithIcon(HIconButton, Icons.close_rounded),
      );
      expect(close.onPressed, isNull);
      // Barrier tap (above the sheet) is ignored too.
      await tester.tapAt(const Offset(195, 20));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('Apply Filters'), findsOneWidget);

      c.gate.complete();
      await tester.pumpAndSettle();
      expect(find.text('Apply Filters'), findsNothing);
      expect(c.appliedQueries.last.expired, isTrue);
    });

    testWidgets('removing an active filter is faded while applying', (
      tester,
    ) async {
      final c = _SlowFilterController(
        query: const FoodItemQuery(locationId: 'loc-Fridge'),
      );
      await _pumpUnsettled(tester, c, location: '/root?locationId=loc-Fridge');
      Opacity fade() => tester.widget<Opacity>(
        find
            .descendant(
              of: find.byTooltip('Remove filter'),
              matching: find.byType(Opacity),
            )
            .first,
      );
      // The route's filter is still being applied (gate closed).
      expect(fade().opacity, 0.5);
      c.gate.complete();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      expect(fade().opacity, 1);
    });

    testWidgets('renders the glass look: BigTitle and a glass list', (
      tester,
    ) async {
      await pump(tester, FakeFoodController());
      expect(find.byType(BigTitle), findsOneWidget);
      expect(find.byType(HFab), findsOneWidget);
      expect(find.byType(GlassCard), findsWidgets);
    });
  });

  group('FoodByLocationScreen keep-list', () {
    var loads = 0;
    final overrides = [
      foodByLocationProvider.overrideWith((ref) async {
        loads++;
        return const [
          LocationCount(locationId: 'l1', locationName: 'Fridge', count: 4),
          LocationCount(locationId: 'l2', locationName: 'Cupboard', count: 9),
          LocationCount(locationId: '', locationName: '', count: 3),
        ];
      }),
    ];
    setUp(() => loads = 0);

    testWidgets('refresh action, sort menu, direction and views', (
      tester,
    ) async {
      await pumpFoodScreen(
        tester,
        screenBuilder: () => const FoodByLocationScreen(),
        overrides: overrides,
        height: 1600,
      );
      expect(find.byTooltip('Refresh locations'), findsOneWidget);
      expect(loads, 1);
      await tester.tap(find.byTooltip('Refresh locations'));
      await tester.pumpAndSettle();
      expect(loads, 2);

      // Sort by item count, descending: Cupboard (9) comes first.
      await tester.tap(find.byTooltip('Sort locations'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Item count').last);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Sort ascending'));
      await tester.pumpAndSettle();
      final cupboard = tester.getTopLeft(find.text('Cupboard')).dy;
      final fridge = tester.getTopLeft(find.text('Fridge')).dy;
      expect(cupboard, lessThan(fridge));

      await tester.tap(find.byTooltip('Grid'));
      await tester.pumpAndSettle();
      expect(find.text('Fridge'), findsOneWidget);
      await tester.tap(find.byTooltip('Table'));
      await tester.pumpAndSettle();
      expect(find.text('Fridge'), findsOneWidget);
    });

    testWidgets('renders the glass look: BigTitle', (tester) async {
      await pumpFoodScreen(
        tester,
        screenBuilder: () => const FoodByLocationScreen(),
        overrides: overrides,
        height: 1600,
      );
      expect(find.byType(BigTitle), findsOneWidget);
    });
  });

  group('FoodCategoriesScreen keep-list', () {
    late _FakeCategories fake;

    Future<void> pump(WidgetTester tester, {double width = 390}) {
      fake = _FakeCategories();
      return pumpFoodScreen(
        tester,
        screenBuilder: () => const FoodCategoriesScreen(),
        overrides: [
          foodCategoriesControllerProvider.overrideWith((ref) => fake..load()),
        ],
        width: width,
        height: 1200,
      );
    }

    testWidgets('lists categories; search, filter and sort controls exist', (
      tester,
    ) async {
      await pump(tester);
      expect(find.text('Dairy'), findsOneWidget);
      expect(find.text('Bakery'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);
      expect(find.byTooltip('Filter categories'), findsOneWidget);
      expect(find.byTooltip('Sort Z to A'), findsOneWidget);
      expect(find.byTooltip('Change category view'), findsOneWidget);
      expect(find.byTooltip('Refresh categories'), findsOneWidget);

      await tester.tap(find.byTooltip('Filter categories'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Without description').last);
      await tester.pumpAndSettle();
      expect(find.text('Dairy'), findsNothing);
      expect(find.text('Bakery'), findsOneWidget);
    });

    testWidgets('add opens the form and saves a new category', (tester) async {
      await pump(tester);
      await tester.tap(find.byType(HFab));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).first, 'Frozen');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(fake.created, ['Frozen']);
    });

    testWidgets('tapping a row opens the edit form', (tester) async {
      await pump(tester);
      await tester.tap(find.text('Dairy'));
      await tester.pumpAndSettle();
      expect(find.text('Edit'), findsWidgets);
      expect(find.widgetWithText(TextFormField, 'Dairy'), findsOneWidget);
    });

    testWidgets('row menu offers edit and delete (with confirmation)', (
      tester,
    ) async {
      await pump(tester);
      await tester.tap(find.byTooltip('Actions').first);
      await tester.pumpAndSettle();
      expect(find.text('Edit'), findsWidgets);
      await tester.tap(find.text('Delete category').last);
      await tester.pumpAndSettle();
      expect(find.textContaining('uncategorized'), findsWidgets);
      await tester.tap(find.text('Delete').last);
      await tester.pumpAndSettle();
      expect(fake.deleted, isNotEmpty);
    });

    testWidgets('list, grid and table views', (tester) async {
      await pump(tester, width: 1300);
      await tester.tap(find.text('Grid'));
      await tester.pumpAndSettle();
      expect(find.text('Dairy'), findsOneWidget);
      await tester.tap(find.text('Table'));
      await tester.pumpAndSettle();
      expect(find.text('Dairy'), findsOneWidget);
      await tester.tap(find.text('List'));
      await tester.pumpAndSettle();
      expect(find.text('Dairy'), findsOneWidget);
    });

    testWidgets('renders the glass look: BigTitle', (tester) async {
      await pump(tester);
      expect(find.byType(BigTitle), findsOneWidget);
    });
  });

  group('SuppliesCategoriesScreen keep-list', () {
    late _FakeSupplyCategories fake;

    Future<void> pump(WidgetTester tester, {double width = 390}) {
      fake = _FakeSupplyCategories();
      return pumpFoodScreen(
        tester,
        screenBuilder: () => const SuppliesCategoriesScreen(),
        overrides: [
          suppliesCategoriesControllerProvider.overrideWith((ref) => fake),
        ],
        width: width,
        height: 1200,
      );
    }

    testWidgets('lists categories with the shared toolbar', (tester) async {
      await pump(tester);
      expect(find.text('Cleaning'), findsOneWidget);
      expect(find.text('Paper'), findsOneWidget);
      expect(find.byTooltip('Filter categories'), findsOneWidget);
      expect(find.byTooltip('Sort Z to A'), findsOneWidget);
      expect(find.byTooltip('Refresh categories'), findsOneWidget);
    });

    testWidgets('add, edit and delete stay reachable', (tester) async {
      await pump(tester);
      await tester.tap(find.byType(HFab));
      await tester.pumpAndSettle();
      expect(find.text('Save'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Cleaning'));
      await tester.pumpAndSettle();
      expect(find.widgetWithText(TextFormField, 'Cleaning'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      // Delete: menu -> confirmation sheet -> controller.
      await tester.tap(find.byTooltip('Actions').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete category?').last);
      await tester.pumpAndSettle();
      expect(find.textContaining('will be removed'), findsOneWidget);
      await tester.tap(find.text('Delete').last);
      await tester.pumpAndSettle();
      expect(fake.deleted, ['s1']);
    });

    testWidgets('rows show a correct item count ("1 item", not "1 items")', (
      tester,
    ) async {
      await pump(tester);
      expect(find.text('3 items'), findsOneWidget);
      expect(find.text('No items'), findsOneWidget);
    });

    testWidgets('renders the glass look: BigTitle', (tester) async {
      await pump(tester);
      expect(find.byType(BigTitle), findsOneWidget);
    });
  });

  group('FoodAuditScreen keep-list', () {
    late _FakeAudit fake;

    Future<void> pump(
      WidgetTester tester, {
      double width = 390,
      String? itemId,
      int? total,
    }) {
      fake = _FakeAudit(itemId: itemId, total: total);
      return pumpFoodScreen(
        tester,
        screenBuilder: () => FoodAuditScreen(itemId: itemId, showAppBar: true),
        overrides: [
          foodAuditControllerProvider.overrideWith((ref, id) => fake),
        ],
        width: width,
        height: 1600,
      );
    }

    testWidgets('lists entries, search narrows them', (tester) async {
      await pump(tester);
      expect(find.text('Vollmilch'), findsWidgets);
      expect(find.text('Bread'), findsWidgets);
      await tester.enterText(find.byType(TextField), 'bread');
      await tester.pumpAndSettle();
      expect(find.text('Vollmilch'), findsNothing);
      expect(find.text('Bread'), findsWidgets);
      await tester.tap(find.byTooltip('Clear audit search'));
      await tester.pumpAndSettle();
      expect(find.text('Vollmilch'), findsWidgets);
    });

    testWidgets('filters toggle: action chip and period are server filters', (
      tester,
    ) async {
      await pump(tester);
      await tester.tap(find.text('Show filters'));
      await tester.pumpAndSettle();
      expect(find.text('All actions'), findsOneWidget);
      final consumed = find.widgetWithText(HChip, 'Consumed');
      await tester.ensureVisible(consumed);
      await tester.tap(consumed);
      await tester.pumpAndSettle();
      expect(fake.filters.last, 'consumed');
      expect(find.text('Hide filters'), findsOneWidget);
    });

    testWidgets('view modes and sort menu', (tester) async {
      await pump(tester);
      await tester.tap(find.byTooltip('Sort audit entries').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Item name').last);
      await tester.pumpAndSettle();
      expect(find.text('Bread'), findsWidgets);

      for (final tip in ['Grid view', 'Table view', 'List view']) {
        await tester.ensureVisible(find.byTooltip(tip).first);
        await tester.tap(find.byTooltip(tip).first);
        await tester.pumpAndSettle();
        expect(find.text('Vollmilch'), findsWidgets);
      }
    });

    testWidgets('load more asks the controller for the next page', (
      tester,
    ) async {
      await pump(tester, total: 40);
      await tester.ensureVisible(find.text('Load more'));
      await tester.tap(find.text('Load more'));
      await tester.pump();
      expect(fake.loadMoreCalls, 1);
    });

    testWidgets('item audit uses the item title', (tester) async {
      await pump(tester, itemId: 'food-1');
      expect(find.text('Item audit log'), findsWidgets);
    });

    testWidgets('renders the glass look: BigTitle', (tester) async {
      await pump(tester);
      expect(find.byType(BigTitle), findsOneWidget);
    });
  });

  group('FoodBatchesScreen keep-list', () {
    late _FakeBatches fake;

    Future<void> pump(
      WidgetTester tester,
      List<FoodItemBatchOut> batches, {
      double width = 390,
    }) {
      fake = _FakeBatches(batches);
      return pumpFoodScreen(
        tester,
        screenBuilder: () => const FoodBatchesScreen(itemId: 'food-1'),
        overrides: [
          foodBatchesControllerProvider.overrideWith((ref, id) => fake),
        ],
        width: width,
        height: 1600,
      );
    }

    final batches = [
      _batch('b1', 'B-100', expiresInDays: -2),
      _batch('b2', 'B-200', expiresInDays: 3),
      _batch('b3', 'B-300', expiresInDays: 40),
      _batch('b4', 'B-400', expiresInDays: 5, consumedAt: DateTime(2026, 5, 1)),
    ];

    testWidgets('lists batches with summary, search and status filters', (
      tester,
    ) async {
      await pump(tester, batches);
      expect(find.text('B-100'), findsOneWidget);
      expect(find.text('Total batches'), findsOneWidget);
      await tester.enterText(find.byType(TextField), 'B-200');
      await tester.pumpAndSettle();
      expect(find.text('B-100'), findsNothing);
      expect(find.text('B-200'), findsWidgets);

      await tester.enterText(find.byType(TextField), '');
      await tester.pumpAndSettle();
      final consumed = find.widgetWithText(HChip, 'Consumed');
      await tester.ensureVisible(consumed);
      await tester.tap(consumed);
      await tester.pumpAndSettle();
      expect(find.text('B-400'), findsWidgets);
      expect(find.text('B-100'), findsNothing);
    });

    testWidgets('add action opens the batch form', (tester) async {
      await pump(tester, batches);
      await tester.tap(find.byTooltip('Add first batch'));
      await tester.pumpAndSettle();
      expect(find.text('Add food batch'), findsWidgets);
    });

    testWidgets('empty state offers the first batch', (tester) async {
      await pump(tester, const []);
      expect(find.text('No batches yet'), findsOneWidget);
      await tester.tap(find.text('Add first batch').last);
      await tester.pumpAndSettle();
      expect(find.text('Add food batch'), findsWidgets);
    });

    testWidgets('sort sheet and view modes', (tester) async {
      await pump(tester, batches);
      await tester.tap(find.text('Sort').first);
      await tester.pumpAndSettle();
      expect(find.text('Sort batches by'), findsOneWidget);
      await tester.tap(find.text('Apply sort'));
      await tester.pumpAndSettle();

      for (final tip in ['Grid', 'Table', 'List']) {
        await tester.tap(find.byTooltip(tip).first);
        await tester.pumpAndSettle();
        expect(find.text('B-100'), findsWidgets);
      }
    });

    testWidgets('tapping a batch opens the edit form', (tester) async {
      await pump(tester, batches);
      await tester.tap(find.text('B-100'));
      await tester.pumpAndSettle();
      expect(find.text('Edit food batch'), findsWidgets);
    });

    testWidgets('batch menu: delete asks first, then deletes', (tester) async {
      await pump(tester, batches);
      await tester.tap(find.byTooltip('Actions').first);
      await tester.pumpAndSettle();
      expect(find.text('Edit'), findsWidgets);
      await tester.tap(find.text('Delete').last);
      await tester.pumpAndSettle();
      expect(find.text('Delete batch?'), findsOneWidget);
      await tester.tap(find.text('Delete').last);
      await tester.pumpAndSettle();
      expect(fake.deleted, ['b1']);
    });

    testWidgets('renders the glass look: BigTitle', (tester) async {
      await pump(tester, batches);
      expect(find.byType(BigTitle), findsOneWidget);
    });
  });

  group('layout matrix: no overflow or letter-per-line wrap', () {
    testWidgets('FoodCategoriesScreen', (tester) async {
      await pumpFoodBrowseMatrix(
        tester,
        screenBuilder: () => const FoodCategoriesScreen(),
        overrides: [
          foodCategoriesControllerProvider.overrideWith(
            (ref) => _FakeCategories()..load(),
          ),
        ],
      );
    });

    testWidgets('SuppliesCategoriesScreen', (tester) async {
      await pumpFoodBrowseMatrix(
        tester,
        screenBuilder: () => const SuppliesCategoriesScreen(),
        overrides: [
          suppliesCategoriesControllerProvider.overrideWith(
            (ref) => _FakeSupplyCategories(),
          ),
        ],
      );
    });

    testWidgets('FoodAuditScreen', (tester) async {
      await pumpFoodBrowseMatrix(
        tester,
        screenBuilder: () => const FoodAuditScreen(showAppBar: true),
        overrides: [
          foodAuditControllerProvider.overrideWith((ref, id) => _FakeAudit()),
        ],
      );
    });

    testWidgets('FoodBatchesScreen', (tester) async {
      await pumpFoodBrowseMatrix(
        tester,
        screenBuilder: () => const FoodBatchesScreen(itemId: 'food-1'),
        overrides: [
          foodBatchesControllerProvider.overrideWith(
            (ref, id) => _FakeBatches([
              _batch('b1', 'B-100', expiresInDays: -2),
              _batch('b2', 'B-200', expiresInDays: 3),
            ]),
          ),
        ],
      );
    });
  });

  group('tap targets and labels', () {
    Future<void> check(
      WidgetTester tester,
      Widget screen,
      List<Override> o,
    ) async {
      await pumpFoodScreen(
        tester,
        screenBuilder: () => screen,
        overrides: o,
        height: 1600,
      );
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    }

    testWidgets('categories', (tester) async {
      await check(tester, const FoodCategoriesScreen(), [
        foodCategoriesControllerProvider.overrideWith(
          (ref) => _FakeCategories()..load(),
        ),
      ]);
    });

    testWidgets('audit', (tester) async {
      await check(tester, const FoodAuditScreen(showAppBar: true), [
        foodAuditControllerProvider.overrideWith((ref, id) => _FakeAudit()),
      ]);
    });

    testWidgets('batches', (tester) async {
      await check(tester, const FoodBatchesScreen(itemId: 'food-1'), [
        foodBatchesControllerProvider.overrideWith(
          (ref, id) => _FakeBatches([_batch('b1', 'B-100')]),
        ),
      ]);
    });
  });

  group('one expiry tone per item', () {
    testWidgets('FoodExpiryInfo.hTone follows expiryTone', (tester) async {
      late BuildContext ctx;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              ctx = context;
              return const SizedBox();
            },
          ),
        ),
      );
      final now = DateTime(2026, 5, 10);
      HTone toneIn(int days) =>
          FoodExpiryInfo.of(ctx, DateTime(2026, 5, 10 + days), now: now).hTone;
      expect(toneIn(-1), HTone.danger);
      expect(toneIn(0), HTone.warn);
      expect(toneIn(3), HTone.warn);
      // Was warn here (7-day window); the Pantry tab shows ok, so ok.
      expect(toneIn(5), HTone.ok);
      expect(toneIn(40), HTone.ok);
      expect(FoodExpiryInfo.of(ctx, null, now: now).hTone, HTone.info);
      for (final d in [-2, 0, 2, 3, 4, 9]) {
        expect(toneIn(d), expiryTone(d));
      }
    });
  });
}
