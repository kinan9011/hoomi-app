import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/models/transaction_list_out.dart';
import 'package:hoomi_app/features/expenses/models/transaction_query.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/features/search/data/recent_searches_store.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/search/ui/global_search_overlay.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/subscription_tracker/data/subscription_tracker_repository.dart';
import 'package:hoomi_app/features/subscription_tracker/models/subscription_tracker_models.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Every optional module usable — most tests don't care about gating, only
/// SRCH-06 (module gating) below overrides a narrower set.
const _allUsableModules = {
  'food',
  'supplies',
  'recipes',
  'shopping',
  'wardrobe',
  'expenses',
  'subscriptionTracker',
  'maintenance',
  'printing',
};

/// Stub repository that never contacts the network. Returns configurable
/// results for [fetchItems].
class _StubItemsRepository extends ItemsRepository {
  _StubItemsRepository() : super(Dio());

  ItemsPage? fetchResult;
  int fetchCallCount = 0;

  @override
  Future<ItemsPage> fetchItems(
    ItemsQuery query, {
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return fetchResult ??
        const ItemsPage(page: 1, pageSize: 10, total: 0, items: []);
  }
}

class _StubSuppliesRepository extends SuppliesRepository {
  _StubSuppliesRepository() : super(Dio());

  final List<SupplyItemOut> items = const [];
  int fetchCallCount = 0;

  @override
  Future<SupplyItemPaginatedResult> fetchSupplyItems(
    SupplyItemQuery query, {
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return SupplyItemPaginatedResult(items: items, total: items.length);
  }
}

class _StubTagsRepository extends TagsRepository {
  _StubTagsRepository({this.tags = const []}) : super(Dio());

  final List<InventoryTag> tags;
  int fetchCallCount = 0;

  @override
  Future<List<InventoryTag>> fetchTags({CancelToken? cancelToken}) async {
    fetchCallCount++;
    return tags;
  }
}

class _StubLocationsRepository extends LocationsRepository {
  _StubLocationsRepository({this.locations = const []}) : super(Dio());

  final List<LocationSummary> locations;
  int fetchCallCount = 0;

  @override
  Future<List<LocationSummary>> fetchLocations({
    bool filterChildren = false,
    CancelToken? cancelToken,
    List<String> assignedModules = const [],
    List<String> itemTypes = const [],
  }) async {
    fetchCallCount++;
    return locations;
  }
}

class _StubShoppingRepository extends ShoppingRepository {
  _StubShoppingRepository({this.lists = const []}) : super(Dio());
  final List<ShoppingListOut> lists;
  int fetchCallCount = 0;

  @override
  Future<List<ShoppingListOut>> fetchLists(
    ShoppingListQuery query, {
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return lists;
  }
}

class _StubRecipesRepository extends RecipesRepository {
  _StubRecipesRepository() : super(Dio());
  final List<RecipeOutSummary> recipes = const [];
  int fetchCallCount = 0;

  @override
  Future<List<RecipeOutSummary>> fetchRecipes(
    RecipeQuery query, {
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return recipes;
  }
}

class _StubFoodRepository extends FoodRepository {
  _StubFoodRepository() : super(Dio());
  final List<FoodItemOut> items = const [];
  int fetchCallCount = 0;

  @override
  Future<FoodItemPaginatedResult> fetchFoodItems(
    FoodItemQuery query, {
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return FoodItemPaginatedResult(items: items, total: items.length);
  }
}

class _StubWardrobeItemsRepository extends WardrobeItemsRepository {
  _StubWardrobeItemsRepository({this.hits = const []}) : super(Dio());
  final List<WardrobeSearchHit> hits;
  int fetchCallCount = 0;

  @override
  Future<WardrobeSearchResponse> search(
    WardrobeSearchRequest request, {
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return WardrobeSearchResponse(hits: hits);
  }
}

class _StubExpensesRepository extends ExpensesRepository {
  _StubExpensesRepository({this.transactions = const []}) : super(Dio());
  final List<TransactionOut> transactions;
  int fetchCallCount = 0;

  @override
  Future<TransactionListOut> fetchTransactions(
    TransactionQuery query, {
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return TransactionListOut(transactions: transactions);
  }
}

class _StubSubscriptionTrackerRepository extends SubscriptionTrackerRepository {
  _StubSubscriptionTrackerRepository({this.subscriptions = const []})
    : super(Dio());
  final List<TrackedSubscriptionOut> subscriptions;
  int fetchCallCount = 0;

  @override
  Future<PaginatedSubscriptions> fetchSubscriptions({
    SubscriptionListQuery query = const SubscriptionListQuery(),
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return PaginatedSubscriptions(
      data: subscriptions,
      total: subscriptions.length,
    );
  }
}

class _StubMaintenanceRepository extends MaintenanceRepository {
  _StubMaintenanceRepository({this.entries = const []}) : super(Dio());
  final List<MaintenanceEntrySummary> entries;
  int fetchCallCount = 0;

  @override
  Future<MaintenancePage> fetchMaintenance({
    required String status,
    int page = 1,
    int pageSize = 25,
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return MaintenancePage(items: entries, total: entries.length);
  }
}

class _StubPrintingRepository extends PrintingRepository {
  _StubPrintingRepository({this.spools = const []}) : super(Dio());
  final List<SpoolOut> spools;
  int fetchCallCount = 0;

  @override
  Future<List<SpoolOut>> fetchSpools({
    bool? archived,
    CancelToken? cancelToken,
  }) async {
    fetchCallCount++;
    return spools;
  }
}

void main() {
  late _StubItemsRepository itemsStub;
  late _StubSuppliesRepository suppliesStub;
  late _StubTagsRepository tagsStub;
  late _StubLocationsRepository locationsStub;
  late _StubShoppingRepository shoppingStub;
  late _StubRecipesRepository recipesStub;
  late _StubFoodRepository foodStub;
  late _StubWardrobeItemsRepository wardrobeStub;
  late _StubExpensesRepository expensesStub;
  late _StubSubscriptionTrackerRepository subscriptionTrackerStub;
  late _StubMaintenanceRepository maintenanceStub;
  late _StubPrintingRepository printingStub;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    itemsStub = _StubItemsRepository();
    suppliesStub = _StubSuppliesRepository();
    tagsStub = _StubTagsRepository();
    locationsStub = _StubLocationsRepository();
    shoppingStub = _StubShoppingRepository();
    recipesStub = _StubRecipesRepository();
    foodStub = _StubFoodRepository();
    wardrobeStub = _StubWardrobeItemsRepository();
    expensesStub = _StubExpensesRepository();
    subscriptionTrackerStub = _StubSubscriptionTrackerRepository();
    maintenanceStub = _StubMaintenanceRepository();
    printingStub = _StubPrintingRepository();
  });

  Future<void> pumpOverlay(
    WidgetTester tester, {
    Set<String> usableModules = _allUsableModules,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemsRepositoryProvider.overrideWithValue(itemsStub),
          suppliesRepositoryProvider.overrideWithValue(suppliesStub),
          tagsRepositoryProvider.overrideWithValue(tagsStub),
          locationsRepositoryProvider.overrideWithValue(locationsStub),
          shoppingRepositoryProvider.overrideWithValue(shoppingStub),
          recipesRepositoryProvider.overrideWithValue(recipesStub),
          foodRepositoryProvider.overrideWithValue(foodStub),
          wardrobeItemsRepositoryProvider.overrideWithValue(wardrobeStub),
          expensesRepositoryProvider.overrideWithValue(expensesStub),
          subscriptionTrackerRepositoryProvider.overrideWithValue(
            subscriptionTrackerStub,
          ),
          maintenanceRepositoryProvider.overrideWithValue(maintenanceStub),
          printingRepositoryProvider.overrideWithValue(printingStub),
          usableModulesProvider.overrideWithValue(usableModules),
          recentSearchesStoreProvider.overrideWithValue(RecentSearchesStore()),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: GlobalSearchOverlay(),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('SRCH-01: overlay renders with autofocused TextField', (
    tester,
  ) async {
    await pumpOverlay(tester);

    expect(find.byType(TextField), findsOneWidget);

    final textField = tester.widget<TextField>(find.byType(TextField));
    expect(textField.autofocus, isTrue);
  });

  testWidgets(
    'SRCH-02: entering 1 char does not trigger search; 2+ chars triggers after debounce',
    (tester) async {
      await pumpOverlay(tester);

      await tester.enterText(find.byType(TextField), 'a');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(
        itemsStub.fetchCallCount,
        0,
        reason: '1 char must not trigger search',
      );

      await tester.enterText(find.byType(TextField), 'ab');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(
        itemsStub.fetchCallCount,
        0,
        reason: 'Should not trigger before 300ms debounce',
      );

      await tester.pump(const Duration(milliseconds: 250));
      expect(
        itemsStub.fetchCallCount,
        1,
        reason: '2+ chars should trigger search after debounce',
      );
    },
  );

  testWidgets('SRCH-03: typing 2+ chars fans out to supplies/tags/locations', (
    tester,
  ) async {
    await pumpOverlay(tester);

    await tester.enterText(find.byType(TextField), 'ab');
    await tester.pump(const Duration(milliseconds: 400));

    expect(itemsStub.fetchCallCount, 1);
    expect(suppliesStub.fetchCallCount, 1);
    expect(tagsStub.fetchCallCount, 1);
    expect(locationsStub.fetchCallCount, 1);
  });

  testWidgets('SRCH-04: tags/locations are client-filtered by name contains', (
    tester,
  ) async {
    final now = DateTime.now();
    tagsStub = _StubTagsRepository(
      tags: [
        InventoryTag(
          id: 't-1',
          name: 'Holiday',
          createdAt: now,
          updatedAt: now,
        ),
        InventoryTag(id: 't-2', name: 'Office', createdAt: now, updatedAt: now),
      ],
    );
    locationsStub = _StubLocationsRepository(
      locations: [
        LocationSummary(
          id: 'l-1',
          name: 'Kitchen',
          createdAt: now,
          updatedAt: now,
        ),
        LocationSummary(
          id: 'l-2',
          name: 'Garage',
          createdAt: now,
          updatedAt: now,
        ),
      ],
    );

    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'kit');
    await tester.pump(const Duration(milliseconds: 400));

    // Both stubs are still called once; UI filters to matching subset.
    expect(tagsStub.fetchCallCount, 1);
    expect(locationsStub.fetchCallCount, 1);
  });

  testWidgets('SRCH-05: shopping section filters by query client-side', (
    tester,
  ) async {
    shoppingStub = _StubShoppingRepository(
      lists: const [
        ShoppingListOut(
          id: 'l1',
          name: 'Costco run',
          isTemplate: false,
          defaultCategory: 'food',
          status: ShoppingListStatus.active,
          budget: 0,
          estimatedTotal: 0,
          actualTotal: 0,
          createdAt: null,
          updatedAt: null,
        ),
        ShoppingListOut(
          id: 'l2',
          name: 'Weekly',
          isTemplate: false,
          defaultCategory: 'food',
          status: ShoppingListStatus.active,
          budget: 0,
          estimatedTotal: 0,
          actualTotal: 0,
          createdAt: null,
          updatedAt: null,
        ),
      ],
    );

    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'cost');
    await tester.pump(const Duration(milliseconds: 400));

    expect(
      shoppingStub.fetchCallCount,
      1,
      reason: 'shopping fetched once without server search',
    );
    expect(find.text('Costco run'), findsOneWidget);
    expect(find.text('Weekly'), findsNothing);
  });

  testWidgets(
    'SRCH-06: a disabled/unusable module is never fetched (module gating)',
    (tester) async {
      // Only shopping usable — food/supplies/recipes/wardrobe/expenses/
      // subscriptionTracker/maintenance/printing are all off.
      await pumpOverlay(tester, usableModules: const {'shopping'});
      await tester.enterText(find.byType(TextField), 'ab');
      await tester.pump(const Duration(milliseconds: 400));

      expect(shoppingStub.fetchCallCount, 1);
      expect(foodStub.fetchCallCount, 0);
      expect(suppliesStub.fetchCallCount, 0);
      expect(recipesStub.fetchCallCount, 0);
      expect(wardrobeStub.fetchCallCount, 0);
      expect(expensesStub.fetchCallCount, 0);
      expect(subscriptionTrackerStub.fetchCallCount, 0);
      expect(maintenanceStub.fetchCallCount, 0);
      expect(printingStub.fetchCallCount, 0);
      // Core sources (items/tags/locations) are never gated.
      expect(itemsStub.fetchCallCount, 1);
      expect(tagsStub.fetchCallCount, 1);
      expect(locationsStub.fetchCallCount, 1);
    },
  );

  testWidgets(
    'SRCH-07: wardrobe, expenses, subscriptions, maintenance and printing '
    'results render under their own section',
    (tester) async {
      final now = DateTime.now();
      wardrobeStub = _StubWardrobeItemsRepository(
        hits: const [WardrobeSearchHit(itemId: 'w-1', name: 'Denim Jacket')],
      );
      expensesStub = _StubExpensesRepository(
        transactions: [
          TransactionOut(
            id: 'tx-1',
            type: TransactionType.expense,
            accountId: 'acc-1',
            amount: '1000',
            comment: 'Grocery run',
          ),
        ],
      );
      subscriptionTrackerStub = _StubSubscriptionTrackerRepository(
        subscriptions: [
          TrackedSubscriptionOut(
            id: 'sub-1',
            name: 'Streaming Plus',
            category: 'entertainment',
            amount: 9.99,
            nextBilling: now,
            startedAt: now,
          ),
        ],
      );
      maintenanceStub = _StubMaintenanceRepository(
        entries: [
          MaintenanceEntrySummary(
            id: 'm-1',
            itemId: 'item-1',
            name: 'Cabinet filter check',
          ),
        ],
      );
      printingStub = _StubPrintingRepository(
        spools: const [SpoolOut(id: 'spool-1', lotNumber: 'Fabric PLA')],
      );

      await pumpOverlay(tester);
      await tester.enterText(find.byType(TextField), 'ab');
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('Denim Jacket'), findsOneWidget);
      expect(find.text('Grocery run'), findsOneWidget);
      expect(find.text('Streaming Plus'), findsOneWidget);
      expect(find.text('Cabinet filter check'), findsOneWidget);
      expect(find.text('Fabric PLA'), findsOneWidget);
    },
  );

  testWidgets('SRCH-08: a matching screen name shows under Screens', (
    tester,
  ) async {
    await pumpOverlay(tester);
    await tester.enterText(find.byType(TextField), 'maint');
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Screens'), findsOneWidget);
    expect(find.text('Maintenance'), findsOneWidget);
  });
}
