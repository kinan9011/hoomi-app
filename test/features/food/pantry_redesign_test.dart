import 'dart:async';
import 'dart:ui' show Tristate;

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_batch_form_sheet.dart';
import 'package:hoomi_app/core/routing/screen_factories.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/food/data/food_expiry_stats_provider.dart';
import 'package:hoomi_app/features/food/data/food_overview_data.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/data/food_stats_provider.dart';
import 'package:hoomi_app/features/food/data/food_sync.dart';
import 'package:hoomi_app/features/food/data/food_warnings_refresh_provider.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/food/ui/food_dashboard_screen.dart';
import 'package:hoomi_app/features/shopping/data/shopping_lists_controller.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/add_to_shopping_list_sheet.dart';
import 'package:hoomi_app/features/supplies/data/supplies_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/features/supplies/ui/widgets/supplies_formatters.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import 'food_browse_test_utils.dart';

// ─── Fakes ──────────────────────────────────────────────────────────────────

/// In-memory food repository: the overview override reads [items], and
/// consume/createBatch write to it like the server (FEFO is the server's).
class _FakeFoodRepo extends FoodRepository {
  _FakeFoodRepo(List<FoodItemOut> seed)
    : items = {for (final item in seed) item.id: item},
      super(Dio());

  final Map<String, FoodItemOut> items;
  final List<(String, num)> consumed = [];
  final List<(String, FoodItemBatchCreate)> createdBatches = [];

  @override
  Future<FoodItemOut> consumeFoodItem(
    String id,
    ConsumeRequest request, {
    CancelToken? cancelToken,
  }) async {
    consumed.add((id, request.quantity));
    final next = items[id]!.copyWith(
      quantity: items[id]!.quantity - request.quantity,
    );
    if (next.quantity <= 0) {
      items.remove(id);
    } else {
      items[id] = next;
    }
    return next;
  }

  @override
  Future<FoodItemBatchOut> createBatch(
    String itemId,
    FoodItemBatchCreate request, {
    CancelToken? cancelToken,
  }) async {
    createdBatches.add((itemId, request));
    return FoodItemBatchOut(
      id: 'b-new',
      quantity: request.quantity,
      batchNumber: '',
      lotNumber: '',
      manufacturer: '',
      notes: '',
    );
  }
}

class _SuppliesRepo extends SuppliesRepository {
  _SuppliesRepo() : super(Dio());
}

class _StubSupplies extends SuppliesController {
  _StubSupplies(List<SupplyItemOut> items)
    : super(repository: _SuppliesRepo(), cancelToken: CancelToken()) {
    state = const SuppliesState.initial().copyWith(
      items: items,
      total: items.length,
      status: SuppliesStatus.loaded,
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> search(String value) async {}

  @override
  Future<void> loadMore() async {}
}

class _NoPrefs implements ServerPreferencesStore {
  @override
  Future<String?> getString(String key) async => null;

  @override
  Future<void> setString(String key, String value) async {}

  @override
  Future<void> remove(String key) async {}
}

SupplyItemOut _supply({
  required String id,
  required String name,
  num quantity = 4,
  int threshold = 5,
}) => SupplyItemOut(
  id: id,
  name: name,
  description: '',
  quantity: quantity,
  unit: PantryUnit.piece,
  lowStockThreshold: threshold,
  barcode: '',
  notes: '',
  icon: '',
);

final _foods = <FoodItemOut>[
  foodFixture(id: 'f-milk', name: 'Milk', expiresInDays: 2, quantity: 2),
  foodFixture(id: 'f-yog', name: 'Yogurt', expiresInDays: 0),
  foodFixture(id: 'f-ham', name: 'Ham', expiresInDays: -1, quantity: 1),
  foodFixture(
    id: 'f-peas',
    name: 'Peas',
    expiresInDays: 6,
    location: 'Freezer',
  ),
  foodFixture(
    id: 'f-rice',
    name: 'Rice',
    expiresInDays: 40,
    location: 'Cupboard',
  ),
  foodFixture(id: 'f-salt', name: 'Salt', location: null),
];

final _supplies = <SupplyItemOut>[
  _supply(id: 's-bat', name: 'Batteries AA', quantity: 2, threshold: 5),
  _supply(id: 's-soap', name: 'Dish soap', quantity: 9, threshold: 3),
  _supply(id: 's-bulb', name: 'Light bulbs', quantity: 3, threshold: 0),
];

late _FakeFoodRepo _repo;
late int _overviewLoads;
late int _warningChecks;

/// Set by a test to hold overview reloads (not the first load) open.
Completer<void>? _reloadGate;

List<Override> _overrides({
  List<FoodItemOut>? foods,
  bool overviewFails = false,
  List<FoodWarningOut> warnings = const [],
  Set<String> usable = const {'food', 'supplies', 'shopping'},
}) {
  _repo = _FakeFoodRepo(foods ?? _foods);
  _overviewLoads = 0;
  _warningChecks = 0;
  _reloadGate = null;
  final shopping =
      ShoppingListsController(
          repository: ShoppingRepository(Dio()),
          cancelToken: CancelToken(),
        )
        ..state = const ShoppingListsState.initial().copyWith(
          status: ShoppingListsStatus.empty,
        );
  return [
    foodRepositoryProvider.overrideWithValue(_repo),
    foodOverviewProvider.overrideWith((ref) async {
      ref.watch(foodDataRevisionProvider);
      _overviewLoads++;
      final gate = _reloadGate;
      if (gate != null && _overviewLoads > 1) await gate.future;
      if (overviewFails) throw StateError('offline');
      final overview = FoodOverview.fromItems(_repo.items.values);
      return FoodOverview(
        recent: overview.recent,
        expiring: overview.expiring,
        warnings: warnings,
        items: overview.items,
      );
    }),
    foodStatsProvider.overrideWith(
      (ref) async => const FoodStats(totalItems: 6, expiringSoon: 3),
    ),
    foodExpiryStatsProvider.overrideWith(
      (ref) async => const FoodExpiryStats(expiredCount: 1),
    ),
    foodWarningsRefreshProvider.overrideWith((ref) async {
      _warningChecks++;
      return const <FoodWarningOut>[];
    }),
    suppliesControllerProvider.overrideWith((ref) => _StubSupplies(_supplies)),
    serverPreferencesStoreProvider.overrideWithValue(_NoPrefs()),
    usableModulesProvider.overrideWithValue(usable),
    shoppingListsControllerProvider.overrideWith((ref) => shopping),
  ];
}

Future<Uri?> Function() _pump(
  WidgetTester tester, {
  PantryTab tab = PantryTab.food,
  List<Override>? overrides,
  double width = 390,
}) {
  Uri? opened;
  final future = pumpFoodScreen(
    tester,
    screenBuilder: () => FoodDashboardScreen(initialTab: tab),
    overrides: overrides ?? _overrides(),
    width: width,
    height: 2400,
    onNavigated: (uri) => opened = uri,
  );
  return () async {
    await future;
    return opened;
  };
}

Future<Uri?> _tapAndRoute(
  WidgetTester tester,
  Finder finder,
  Future<Uri?> Function() opened,
) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
  return opened();
}

Finder _row(String id) => find.byKey(ValueKey('pantry-food-$id'));

void main() {
  // ─── Step 0: keep-list (DESIGN_HANDOFF.md:1220-1507) ────────────────────
  group('keep-list: pantry food tab', () {
    for (final (tooltip, path) in const [
      ('All food', '/pantry/food'),
      ('Categories', '/pantry/food/categories'),
      ('Locations', '/pantry/food/locations'),
      ('Audit log', '/pantry/food/audit'),
      ('Scan barcode', '/scan/food'),
    ]) {
      testWidgets('toolbar "$tooltip" opens $path', (tester) async {
        final opened = _pump(tester);
        await opened();
        final uri = await _tapAndRoute(tester, find.byTooltip(tooltip), opened);
        expect(uri?.path, path);
      });
    }

    testWidgets('Add food item FAB opens the create form', (tester) async {
      final opened = _pump(tester);
      await opened();
      final uri = await _tapAndRoute(
        tester,
        find.text('Add food item'),
        opened,
      );
      expect(uri?.path, '/pantry/food/new');
    });

    testWidgets('a food row opens its detail', (tester) async {
      final opened = _pump(tester);
      await opened();
      final uri = await _tapAndRoute(
        tester,
        find.descendant(of: _row('f-rice'), matching: find.text('Rice')),
        opened,
      );
      expect(uri?.path, '/pantry/food/f-rice');
    });

    testWidgets('a use-soon card opens its detail', (tester) async {
      final opened = _pump(tester);
      await opened();
      final uri = await _tapAndRoute(
        tester,
        find.descendant(
          of: find.byKey(const ValueKey('pantry-use-soon')),
          matching: find.text('Peas'),
        ),
        opened,
      );
      expect(uri?.path, '/pantry/food/f-peas');
    });

    testWidgets('pull to refresh and the desktop refresh button reload', (
      tester,
    ) async {
      var opened = _pump(tester);
      await opened();
      // Pull down from the top (the arm distance scales with the 2400 px
      // test viewport).
      var before = _overviewLoads;
      await tester.fling(
        find.byType(Scrollable).first,
        const Offset(0, 1200),
        1000,
      );
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(_overviewLoads, greaterThan(before));

      opened = _pump(tester, width: 1024);
      await opened();
      before = _overviewLoads;
      await tester.tap(find.byTooltip('Refresh food items'));
      await tester.pumpAndSettle();
      expect(_overviewLoads, greaterThan(before));
    });

    testWidgets('load error without data offers Retry', (tester) async {
      final opened = _pump(tester, overrides: _overrides(overviewFails: true));
      await opened();
      expect(find.text('Could not load pantry. Try again.'), findsOneWidget);
      final before = _overviewLoads;
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(_overviewLoads, greaterThan(before));
    });

    testWidgets('safety warnings show with Re-check warnings', (tester) async {
      final opened = _pump(
        tester,
        overrides: _overrides(
          warnings: const [
            FoodWarningOut(
              id: 'w',
              warningId: 'w',
              title: 'Recall: Listeria',
              detailUrl: '',
            ),
          ],
        ),
      );
      await opened();
      expect(find.text('Safety Warning'), findsOneWidget);
      expect(find.text('Recall: Listeria'), findsOneWidget);
      await tester.tap(find.byTooltip('Re-check warnings'));
      await tester.pumpAndSettle();
      expect(_warningChecks, 1);
    });

    testWidgets('first run offers Add food item and Scan barcode', (
      tester,
    ) async {
      final opened = _pump(tester, overrides: _overrides(foods: const []));
      await opened();
      expect(find.text('Your pantry is empty'), findsOneWidget);
      expect(find.text('Add food item'), findsWidgets);
      final uri = await _tapAndRoute(tester, find.text('Scan barcode'), opened);
      expect(uri?.path, '/scan/food');
    });

    testWidgets('first run Add food item opens the create form', (
      tester,
    ) async {
      final opened = _pump(tester, overrides: _overrides(foods: const []));
      await opened();
      final uri = await _tapAndRoute(
        tester,
        find.widgetWithText(HButton, 'Add food item'),
        opened,
      );
      expect(uri?.path, '/pantry/food/new');
    });

    testWidgets('stats stay: total, expiring, stock value, health', (
      tester,
    ) async {
      final opened = _pump(tester);
      await opened();
      for (final label in [
        'Total Items',
        'Expiring Soon',
        'Stock Value',
        'Health Score',
        'Expired: 1',
      ]) {
        expect(find.text(label), findsOneWidget, reason: label);
      }
    });
  });

  group('keep-list: pantry supplies tab', () {
    testWidgets('search, filters, sort, categories, chips and views stay', (
      tester,
    ) async {
      final opened = _pump(tester, tab: PantryTab.supplies, width: 1024);
      await opened();
      expect(find.text('Search supplies'), findsOneWidget);
      expect(find.text('Filters'), findsOneWidget);
      expect(find.byTooltip('Categories'), findsOneWidget);
      expect(find.text('All'), findsOneWidget);
      expect(find.text('Low stock only'), findsOneWidget);
      for (final view in ['Grid view', 'Table view', 'List view']) {
        await tester.tap(find.text(view));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        if (view == 'Table view') {
          expect(find.text('Columns'), findsOneWidget);
        }
      }
      final uri = await _tapAndRoute(
        tester,
        find.byTooltip('Categories'),
        opened,
      );
      expect(uri?.path, '/pantry/supplies/categories');
    });

    testWidgets('Ctrl+F focuses supplies search', (tester) async {
      final opened = _pump(tester, tab: PantryTab.supplies);
      await opened();
      await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
      await tester.pump();
      final field = tester.widget<TextField>(find.byType(TextField).first);
      expect(field.focusNode?.hasFocus, isTrue);
    });

    testWidgets('row menu keeps Restock, Edit item and Delete item', (
      tester,
    ) async {
      final opened = _pump(tester, tab: PantryTab.supplies);
      await opened();
      await tester.tap(find.byTooltip('Actions').first);
      await tester.pumpAndSettle();
      expect(find.text('Restock'), findsOneWidget);
      expect(find.text('Edit item'), findsOneWidget);
      expect(find.text('Delete item'), findsOneWidget);
    });

    testWidgets('a supply row opens its detail', (tester) async {
      final opened = _pump(tester, tab: PantryTab.supplies);
      await opened();
      final uri = await _tapAndRoute(tester, find.text('Dish soap'), opened);
      expect(uri?.path, '/pantry/supplies/s-soap');
    });

    testWidgets('Add supply FAB opens the create form', (tester) async {
      final opened = _pump(tester, tab: PantryTab.supplies);
      await opened();
      final uri = await _tapAndRoute(tester, find.text('Add supply'), opened);
      expect(uri?.path, '/pantry/supplies/new');
    });
  });

  // ─── Step 1: wave-08 Task 8.1 tests ─────────────────────────────────────
  testWidgets('use-soon carousel lists ≤ 6 days sorted', (tester) async {
    final opened = _pump(tester);
    await opened();
    final carousel = find.byKey(const ValueKey('pantry-use-soon'));
    expect(carousel, findsOneWidget);
    double x(String name) => tester
        .getTopLeft(find.descendant(of: carousel, matching: find.text(name)))
        .dx;
    expect(x('Ham'), lessThan(x('Yogurt')));
    expect(x('Yogurt'), lessThan(x('Milk')));
    expect(x('Milk'), lessThan(x('Peas')));
    for (final later in ['Rice', 'Salt']) {
      expect(
        find.descendant(of: carousel, matching: find.text(later)),
        findsNothing,
      );
    }
    // Expiry pills use the shared wording.
    expect(
      find.descendant(of: carousel, matching: find.text('Expired')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: carousel, matching: find.text('Today')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: carousel, matching: find.text('6 days')),
      findsOneWidget,
    );
  });

  testWidgets('food rows are grouped by storage location', (tester) async {
    final opened = _pump(tester);
    await opened();
    for (final section in ['Fridge', 'Freezer', 'Cupboard', 'No location']) {
      expect(find.widgetWithText(SecTitle, section), findsOneWidget);
    }
    // Alphabetical by location name, "No location" last.
    double y(String id) => tester.getTopLeft(_row(id)).dy;
    expect(y('f-rice'), lessThan(y('f-peas'))); // Cupboard < Freezer
    expect(y('f-peas'), lessThan(y('f-milk'))); // Freezer < Fridge
    expect(y('f-milk'), lessThan(y('f-salt'))); // Fridge < No location
    expect(
      find.descendant(
        of: _row('f-rice'),
        matching: find.text('Good for 6 weeks'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('minus button decrements quantity', (tester) async {
    final opened = _pump(tester);
    await opened();
    expect(
      find.descendant(of: _row('f-milk'), matching: find.text('2')),
      findsOneWidget,
    );
    await tester.tap(find.bySemanticsLabel('Use one Milk'));
    await tester.pumpAndSettle();
    // One unit through the existing FEFO consume endpoint.
    expect(_repo.consumed, [('f-milk', 1)]);
    expect(
      find.descendant(of: _row('f-milk'), matching: find.text('1')),
      findsOneWidget,
    );
  });

  testWidgets('a second minus while reloading sends no second consume', (
    tester,
  ) async {
    final opened = _pump(tester);
    await opened();
    _reloadGate = Completer<void>();
    final minus = find.bySemanticsLabel('Use one Milk');
    await tester.tap(minus);
    await tester.pump();
    expect(_repo.consumed, [('f-milk', 1)]);
    // Still reloading: the row is busy, so this tap does nothing.
    await tester.tap(minus, warnIfMissed: false);
    await tester.pump();
    expect(_repo.consumed, [('f-milk', 1)]);
    // …and doesn't fall through to the row (no detail opened).
    expect(await opened(), isNull);
    _reloadGate!.complete();
    await tester.pumpAndSettle();
    expect(
      find.descendant(of: _row('f-milk'), matching: find.text('1')),
      findsOneWidget,
    );
    await tester.tap(minus);
    await tester.pumpAndSettle();
    expect(_repo.consumed, [('f-milk', 1), ('f-milk', 1)]);
  });

  testWidgets('past the item cap, See all opens the full list', (tester) async {
    final many = [
      for (var i = 0; i < kFoodOverviewItemsLimit + 5; i++)
        foodFixture(
          id: 'f-$i',
          name: 'Item ${i.toString().padLeft(3, '0')}',
          expiresInDays: 30,
        ),
    ];
    final opened = _pump(tester, overrides: _overrides(foods: many));
    await opened();
    await tester.scrollUntilVisible(
      find.text('See all'),
      2000,
      scrollable: find
          .byWidgetPredicate(
            (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
          )
          .first,
    );
    final uri = await _tapAndRoute(tester, find.text('See all'), opened);
    expect(uri?.path, '/pantry/food');
  });

  testWidgets('under the item cap there is no See all', (tester) async {
    final opened = _pump(tester);
    await opened();
    expect(find.text('See all'), findsNothing);
  });

  testWidgets('using the last one offers Add to list (no silent write)', (
    tester,
  ) async {
    final opened = _pump(tester);
    await opened();
    await tester.tap(find.bySemanticsLabel('Use one Ham'));
    await tester.pumpAndSettle();
    expect(_repo.consumed, [('f-ham', 1)]);
    expect(find.text('Ham used up'), findsOneWidget);
    await tester.tap(find.text('Add to list'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(AddToShoppingListSheet), findsOneWidget);
  });

  testWidgets('plus opens the add-batch form with one unit', (tester) async {
    final opened = _pump(tester);
    await opened();
    await tester.tap(find.bySemanticsLabel('Add one Milk'));
    await tester.pumpAndSettle();
    final sheet = tester.widget<PantryBatchFormSheet>(
      find.byType(PantryBatchFormSheet),
    );
    expect(sheet.mode, PantryBatchFormMode.addBatch);
    expect(sheet.initialQuantity, 1);
    await sheet.onBatchSubmit(
      const FoodItemBatchCreate(
        quantity: 1,
        batchNumber: '',
        lotNumber: '',
        manufacturer: '',
        notes: '',
      ),
      null,
    );
    await tester.pumpAndSettle();
    expect(_repo.createdBatches.single.$1, 'f-milk');
  });

  testWidgets('supplies route opens supplies segment', (tester) async {
    tester.view.physicalSize = const Size(390, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        overrides: _overrides(),
        child: MaterialApp.router(
          theme: AppTheme.buildTheme(
            state: AppearanceState(),
            brightness: Brightness.light,
          ),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: GoRouter(
            initialLocation: '/pantry/supplies',
            routes: [
              GoRoute(
                path: '/pantry/supplies',
                builder: (c, s) => screenFactories['pantrySupplies']!(c, s),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(FoodDashboardScreen), findsOneWidget);
    final supplies = find.bySemanticsLabel('Supplies');
    expect(
      tester.getSemantics(supplies.first).flagsCollection.isSelected,
      Tristate.isTrue,
    );
    expect(find.text('Batteries AA'), findsOneWidget);
    expect(find.text('Milk'), findsNothing);
    // The segment switches back to food.
    await tester.tap(find.bySemanticsLabel('Food').first);
    await tester.pumpAndSettle();
    expect(find.text('Milk'), findsWidgets);
  });

  testWidgets('low supply shows Buy', (tester) async {
    final opened = _pump(tester, tab: PantryTab.supplies);
    await opened();
    // Batteries: 2 left, threshold 5 → running low + Buy; soap is fine.
    expect(find.text('Running low · 2 pc left'), findsOneWidget);
    expect(find.text('9 pc left'), findsOneWidget);
    expect(find.text('Buy'), findsOneWidget);
    // No threshold → count only, no bar (no division by zero).
    expect(find.text('3 pc left'), findsOneWidget);
    expect(find.byType(HBar), findsNWidgets(2));
    await tester.tap(find.text('Buy'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(AddToShoppingListSheet), findsOneWidget);
  });

  test('supply stock bar: full = 2 × threshold, none without one', () {
    expect(supplyStockFraction(2, 5), closeTo(0.2, 1e-9));
    expect(supplyStockFraction(20, 5), 1.0);
    expect(supplyStockFraction(-1, 5), 0.0);
    expect(supplyStockFraction(3, 0), isNull);
    expect(supplyStockFraction(3, -2), isNull);
    // Tone matches "Running low": danger < 30 %, warn while still low.
    expect(supplyStockTone(2, 5), HTone.danger);
    expect(supplyStockTone(4, 5), HTone.warn);
    expect(supplyStockTone(9, 5), isNull);
    expect(supplyStockTone(3, 0), isNull);
  });

  testWidgets('Buy is hidden without the shopping module', (tester) async {
    final opened = _pump(
      tester,
      tab: PantryTab.supplies,
      overrides: _overrides(usable: const {'food', 'supplies'}),
    );
    await opened();
    expect(find.text('Running low · 2 pc left'), findsOneWidget);
    expect(find.text('Buy'), findsNothing);
  });

  testWidgets('only one usable module hides the segment', (tester) async {
    final opened = _pump(
      tester,
      overrides: _overrides(usable: const {'supplies'}),
    );
    await opened();
    expect(find.bySemanticsLabel('Food'), findsNothing);
    expect(find.text('Batteries AA'), findsOneWidget);
  });

  testWidgets('renders RTL and at 2x text without exceptions', (tester) async {
    for (final tab in PantryTab.values) {
      await pumpFoodBrowseMatrix(
        tester,
        screenBuilder: () => FoodDashboardScreen(initialTab: tab),
        overrides: _overrides(),
        widths: const [320, 390, 1024],
      );
    }
  });
}
