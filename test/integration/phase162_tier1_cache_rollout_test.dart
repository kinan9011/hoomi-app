import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/dashboard/data/cached_dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_repository.dart';
import 'package:hoomi_app/features/dashboard/models/dashboard_models.dart';
import 'package:hoomi_app/features/expenses/data/cached_expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/food/data/cached_food_repository.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/locations/data/cached_locations_repository.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/reports/data/cached_reports_repository.dart';
import 'package:hoomi_app/features/reports/data/reports_repository.dart';
import 'package:hoomi_app/features/shopping/data/cached_shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:hoomi_app/features/supplies/data/cached_supplies_repository.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/features/tags/data/cached_tags_repository.dart';
import 'package:hoomi_app/features/tags/data/tags_repository.dart';
import 'package:hoomi_app/features/tags/models/tag_models.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:mocktail/mocktail.dart';

/// End-to-end integration test for the Tier 1 read cache rollout.
///
/// Phase 162 / OFFREAD-05 + OFFREAD-06: proves all 6 Tier 1 decorators work
/// against a single shared `AppDatabase`. Each decorator writes to its own
/// entity-type namespace, but they all share the same Drift `cached_entities`
/// table.
class _MockTagsRepository extends Mock implements TagsRepository {}
class _MockLocationsRepository extends Mock implements LocationsRepository {}
class _MockFoodRepository extends Mock implements FoodRepository {}
class _MockSuppliesRepository extends Mock implements SuppliesRepository {}
class _MockShoppingRepository extends Mock implements ShoppingRepository {}
class _MockExpensesRepository extends Mock implements ExpensesRepository {}
class _MockDashboardRepository extends Mock implements DashboardRepository {}
class _MockReportsRepository extends Mock implements ReportsRepository {}

void main() {
  late AppDatabase db;
  const groupId = 7;

  setUpAll(() {
    registerFallbackValue(
      const FoodItemCreate(
        name: 'fb',
        description: 'd',
        unit: PantryUnit.piece,
        lowStockThreshold: 0,
        barcode: '',
        notes: '',
        icon: '',
        imageURL: '',
        firstBatch: FoodItemBatchCreate(
          quantity: 1,
          batchNumber: '',
          lotNumber: '',
          manufacturer: '',
          notes: '',
        ),
      ),
    );
    registerFallbackValue(
      const SupplyItemCreate(
        name: 'fb',
        description: 'd',
        unit: PantryUnit.piece,
        lowStockThreshold: 0,
        notes: '',
        icon: '',
      ),
    );
    registerFallbackValue(const TagCreateInput(name: 'fb'));
    registerFallbackValue(const FoodItemQuery());
    registerFallbackValue(const SupplyItemQuery());
    registerFallbackValue(const ShoppingListQuery());
    registerFallbackValue(
      const AccountCreate(name: 'fb'),
    );
  });

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
  });

  tearDown(() async {
    await db.close();
  });

  test('all 6 Tier 1 decorators share the same cache table', () async {
    final tagsInner = _MockTagsRepository();
    final tags = CachedTagsRepository(
      inner: tagsInner,
      db: db,
      activeGroupId: () => groupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
    when(() => tagsInner.getTag(any(), cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => InventoryTag(
              id: 'tag-1',
              name: 'Lighting',
              description: 'Lights',
              color: '#FFAA00',
              createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
              updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
            ));

    final locationsInner = _MockLocationsRepository();
    final locations = CachedLocationsRepository(
      inner: locationsInner,
      db: db,
      activeGroupId: () => groupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
    when(() => locationsInner.getLocation(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => LocationSummary(
              id: 'loc-1',
              name: 'Garage',
              createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
              updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
            ));

    final foodInner = _MockFoodRepository();
    final food = CachedFoodRepository(
      inner: foodInner,
      db: db,
      activeGroupId: () => groupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
    when(() => foodInner.fetchFoodItem(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => FoodItemOut(
              id: 'food-1',
              name: 'Apples',
              description: 'Fresh',
              unit: PantryUnit.piece,
              lowStockThreshold: 1,
              barcode: '',
              notes: '',
              icon: '',
              imageURL: '',
            ));

    final suppliesInner = _MockSuppliesRepository();
    final supplies = CachedSuppliesRepository(
      inner: suppliesInner,
      db: db,
      activeGroupId: () => groupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
    when(() => suppliesInner.fetchSupplyItem(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => SupplyItemOut(
              id: 'sup-1',
              name: 'Batteries',
              description: 'AA',
              unit: PantryUnit.piece,
              lowStockThreshold: 2,
              barcode: '',
              notes: '',
              icon: '',
            ));

    final shoppingInner = _MockShoppingRepository();
    final shopping = CachedShoppingRepository(
      inner: shoppingInner,
      db: db,
      activeGroupId: () => groupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
    when(() => shoppingInner.fetchStore(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => StoreOut(id: 'store-1', name: 'Walmart'));

    final expensesInner = _MockExpensesRepository();
    final expenses = CachedExpensesRepository(
      inner: expensesInner,
      db: db,
      activeGroupId: () => groupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
    when(() => expensesInner.fetchAccount(any(),
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => AccountOut(
              id: 'acc-1',
              name: 'Checking',
            ));

    final dashboardInner = _MockDashboardRepository();
    final dashboard = CachedDashboardRepository(
      inner: dashboardInner,
      db: db,
      activeGroupId: () => groupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
    when(() => dashboardInner.fetchStatistics(
            cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => GroupStatistics(
              totalUsers: 0,
              totalItems: 1,
              totalLocations: 1,
              totalTags: 1,
              totalItemPrice: 0,
              totalWithWarranty: 0,
            ));

    final reportsInner = _MockReportsRepository();
    final reports = CachedReportsRepository(
      inner: reportsInner,
      db: db,
      activeGroupId: () => groupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
    when(() => reportsInner.getBomCsv(cancelToken: any(named: 'cancelToken')))
        .thenAnswer((_) async => Uint8List.fromList([1, 2, 3]));

    await tags.getTag('tag-1');
    await locations.getLocation('loc-1');
    await food.fetchFoodItem('food-1');
    await supplies.fetchSupplyItem('sup-1');
    await shopping.fetchStore('store-1');
    await expenses.fetchAccount('acc-1');
    await dashboard.fetchStatistics();
    await reports.getBomCsv();

    final rows = await db.select(db.cachedEntities).get();
    final entityTypes = rows.map((r) => r.entityType).toSet();
    expect(entityTypes, containsAll(<String>{
      'tag_detail',
      'location_detail',
      'food_item',
      'supplies_item',
      'shopping_store',
      'expenses_account',
      'dashboard_stats',
      'report_bom',
    }));
    expect(rows.every((r) => r.groupId == groupId), isTrue);
    expect(rows, hasLength(8));
  });

  test('group isolation: rows for different groups do not bleed', () async {
    final tagsInner = _MockTagsRepository();
    final tagsA = CachedTagsRepository(
      inner: tagsInner,
      db: db,
      activeGroupId: () => 1,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
    final tagsB = CachedTagsRepository(
      inner: tagsInner,
      db: db,
      activeGroupId: () => 2,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
    when(() => tagsInner.getTag(any(), cancelToken: any(named: 'cancelToken')))
        .thenAnswer((inv) async {
      final id = inv.positionalArguments[0] as String;
      return InventoryTag(
        id: id,
        name: 'FromNetwork',
        description: '',
        color: '#000',
        createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
        updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
      );
    });

    final a = await tagsA.getTag('shared');
    expect(a.name, 'FromNetwork');

    final b = await tagsB.getTag('shared');
    expect(b.name, 'FromNetwork');

    final rows = await db.select(db.cachedEntities).get();
    expect(rows.where((r) => r.groupId == 1), hasLength(1));
    expect(rows.where((r) => r.groupId == 2), hasLength(1));
  });
}
