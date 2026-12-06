import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/food/data/cached_food_repository.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/items/data/cached_items_repository.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/cached_locations_repository.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/shopping/data/cached_shopping_repository.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _MockLocationsRepository extends Mock implements LocationsRepository {}

class _MockFoodRepository extends Mock implements FoodRepository {}

class _MockShoppingRepository extends Mock implements ShoppingRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
    registerFallbackValue(const FoodItemQuery());
    registerFallbackValue(const ShoppingListQuery());
  });

  late AppDatabase db;
  late _MockItemsRepository itemsInner;
  late _MockLocationsRepository locationsInner;
  late _MockFoodRepository foodInner;
  late _MockShoppingRepository shoppingInner;
  late CachedItemsRepository items;
  late CachedLocationsRepository locations;
  late CachedFoodRepository food;
  late CachedShoppingRepository shopping;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    itemsInner = _MockItemsRepository();
    locationsInner = _MockLocationsRepository();
    foodInner = _MockFoodRepository();
    shoppingInner = _MockShoppingRepository();

    items = CachedItemsRepository(
      inner: itemsInner,
      db: db,
      activeGroupId: () => 1,
    );
    locations = CachedLocationsRepository(
      inner: locationsInner,
      db: db,
      activeGroupId: () => 1,
    );
    food = CachedFoodRepository(
      inner: foodInner,
      db: db,
      activeGroupId: () => 1,
    );
    shopping = CachedShoppingRepository(
      inner: shoppingInner,
      db: db,
      activeGroupId: () => 1,
    );
  });

  tearDown(() => db.close());

  Future<void> seed({
    required int groupId,
    required String entityType,
    required String entityId,
    required Object payload,
    int deleted = 0,
  }) async {
    await db
        .into(db.cachedEntities)
        .insert(
          CachedEntitiesCompanion.insert(
            id: '$groupId:$entityType:$entityId',
            groupId: groupId,
            entityType: entityType,
            entityId: entityId,
            payloadJson: jsonEncode(payload),
            updatedAt: DateTime(2026, 7, 25).millisecondsSinceEpoch,
            deleted: Value(deleted),
          ),
        );
  }

  Future<T> forceOffline<T>(Invocation invocation) async {
    throw DioException(
      requestOptions: RequestOptions(path: invocation.memberName.toString()),
      type: DioExceptionType.connectionError,
    );
  }

  Map<String, dynamic> item({
    required String id,
    required String name,
    String locationId = 'loc-1',
    List<String> tagIds = const ['tag-1'],
    num? purchasePrice,
    bool archived = false,
    bool? deleted,
  }) {
    final result = <String, dynamic>{
      'id': id,
      'assetId': id.toUpperCase(),
      'name': name,
      'description': 'Cached $name',
      'quantity': 1,
      'createdAt': '2026-05-01T08:30:00.000Z',
      'updatedAt': '2026-05-02T09:45:00.000Z',
      'purchasePrice': purchasePrice,
      'insuranceValue': null,
      'archived': archived,
      'location': {'id': locationId, 'name': locationId},
      'tags': [
        for (final tagId in tagIds) {'id': tagId, 'name': tagId},
      ],
      'attachments': const [],
      'fields': const [],
    };
    if (deleted != null) result['deleted'] = deleted;
    return result;
  }

  test(
    'items apply cached search, filters, sort, tombstones, and group scope',
    () async {
      await seed(
        groupId: 1,
        entityType: 'item',
        entityId: 'items:list:cached',
        payload: {
          'page': 1,
          'pageSize': 25,
          'total': 4,
          'items': [
            item(id: 'item-z', name: 'Zulu Lamp', purchasePrice: 20),
            item(id: 'item-a', name: 'Alpha Lamp', purchasePrice: 10),
            item(id: 'item-deleted', name: 'Deleted Lamp', deleted: true),
            item(id: 'item-archived', name: 'Archived Lamp', archived: true),
          ],
        },
      );
      await seed(
        groupId: 1,
        entityType: 'item',
        entityId: 'item-row-tombstone',
        payload: item(id: 'item-row-tombstone', name: 'Row Tombstone Lamp'),
        deleted: 1,
      );
      await seed(
        groupId: 2,
        entityType: 'item',
        entityId: 'items:list:other-group',
        payload: {
          'page': 1,
          'pageSize': 25,
          'total': 1,
          'items': [item(id: 'other', name: 'Other Group Lamp')],
        },
      );
      when(
        () => itemsInner.fetchItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(forceOffline);

      final result = await items.fetchItems(
        const ItemsQuery(
          search: 'lamp',
          locationIds: ['loc-1'],
          sort: ItemsSort.name,
          pageSize: 10,
        ),
      );

      expect(result.items.map((value) => value.id), ['item-a', 'item-z']);
      expect(result.total, 2);
      verify(
        () => itemsInner.fetchItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    },
  );

  test(
    'items return an existing empty result when the local filter matches nothing',
    () async {
      await seed(
        groupId: 1,
        entityType: 'item',
        entityId: 'items:list:cached',
        payload: {
          'page': 1,
          'pageSize': 25,
          'total': 1,
          'items': [item(id: 'item-1', name: 'Workshop Lamp')],
        },
      );
      when(
        () => itemsInner.fetchItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(forceOffline);

      final result = await items.fetchItems(
        const ItemsQuery(search: 'does-not-exist'),
      );

      expect(result.items, isEmpty);
      expect(result.total, 0);
    },
  );

  test(
    'food applies cached search and filters while excluding deleted rows',
    () async {
      await seed(
        groupId: 1,
        entityType: 'food_items',
        entityId: 'list:cached',
        payload: {
          'items': [
            {
              'id': 'food-1',
              'name': 'Apples',
              'description': 'Fresh fruit',
              'quantity': 2,
              'unit': 'pieces',
              'expiryDate': '2026-08-01',
              'lowStockThreshold': 3,
              'price': 2,
              'barcode': '111',
              'notes': '',
              'icon': '',
              'imageURL': '',
              'category': {
                'id': 'fruit',
                'name': 'Fruit',
                'description': '',
                'itemCount': 1,
              },
              'location': {'id': 'pantry', 'name': 'Pantry', 'description': ''},
            },
            {
              'id': 'food-deleted',
              'name': 'Apples Deleted',
              'description': '',
              'quantity': 1,
              'unit': 'pieces',
              'lowStockThreshold': 2,
              'barcode': '',
              'notes': '',
              'icon': '',
              'imageURL': '',
              'deleted': true,
            },
            {
              'id': 'food-other',
              'name': 'Other Category Apple',
              'description': '',
              'quantity': 1,
              'unit': 'pieces',
              'lowStockThreshold': 2,
              'barcode': '',
              'notes': '',
              'icon': '',
              'imageURL': '',
              'category': {
                'id': 'other',
                'name': 'Other',
                'description': '',
                'itemCount': 1,
              },
            },
          ],
          'total': 3,
        },
      );
      when(
        () => foodInner.fetchFoodItems(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(forceOffline);

      final result = await food.fetchFoodItems(
        const FoodItemQuery(q: 'apple', categoryId: 'fruit', lowStock: true),
      );

      expect(result.items.map((value) => value.id), ['food-1']);
      expect(result.total, 1);
    },
  );

  test('shopping filters cached lists by status/template and group', () async {
    await seed(
      groupId: 1,
      entityType: 'shopping_lists',
      entityId: 'list:cached',
      payload: {
        'items': [
          {
            'id': 'shopping-active',
            'name': 'Weekly groceries',
            'status': 'active',
            'isTemplate': false,
            'createdAt': '2026-05-01T08:30:00.000Z',
            'updatedAt': '2026-05-02T09:45:00.000Z',
          },
          {
            'id': 'shopping-archived',
            'name': 'Old groceries',
            'status': 'archived',
            'isTemplate': false,
            'createdAt': '2026-05-01T08:30:00.000Z',
            'updatedAt': '2026-05-02T09:45:00.000Z',
          },
          {
            'id': 'shopping-template',
            'name': 'Template',
            'status': 'active',
            'isTemplate': true,
            'createdAt': '2026-05-01T08:30:00.000Z',
            'updatedAt': '2026-05-02T09:45:00.000Z',
          },
          {
            'id': 'shopping-deleted',
            'name': 'Deleted',
            'status': 'active',
            'isTemplate': false,
            'deleted': true,
          },
        ],
      },
    );
    await seed(
      groupId: 2,
      entityType: 'shopping_lists',
      entityId: 'list:other-group',
      payload: {
        'items': [
          {
            'id': 'shopping-other',
            'name': 'Other group',
            'status': 'active',
            'isTemplate': false,
          },
        ],
      },
    );
    when(
      () => shoppingInner.fetchLists(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(forceOffline);

    final result = await shopping.fetchLists(
      const ShoppingListQuery(
        status: ShoppingListStatus.active,
        isTemplate: false,
      ),
    );

    expect(result.map((value) => value.id), ['shopping-active']);
  });

  test(
    'locations apply cached catalog filters and exclude deleted rows',
    () async {
      await seed(
        groupId: 1,
        entityType: 'location_list',
        entityId: 'list:cached',
        payload: {
          'items': [
            {
              'id': 'location-1',
              'name': 'Garage',
              'description': '',
              'createdAt': '2026-05-01T08:30:00.000Z',
              'updatedAt': '2026-05-02T09:45:00.000Z',
              'itemTypes': ['tools'],
              'assignedModules': ['module-a'],
            },
            {
              'id': 'location-2',
              'name': 'Kitchen',
              'description': '',
              'createdAt': '2026-05-01T08:30:00.000Z',
              'updatedAt': '2026-05-02T09:45:00.000Z',
              'itemTypes': ['food'],
              'assignedModules': ['module-b'],
            },
            {
              'id': 'location-deleted',
              'name': 'Deleted',
              'description': '',
              'createdAt': '2026-05-01T08:30:00.000Z',
              'updatedAt': '2026-05-02T09:45:00.000Z',
              'deleted': true,
            },
          ],
        },
      );
      when(
        () => locationsInner.fetchLocations(
          filterChildren: any(named: 'filterChildren'),
          cancelToken: any(named: 'cancelToken'),
          itemTypes: any(named: 'itemTypes'),
          assignedModules: any(named: 'assignedModules'),
        ),
      ).thenAnswer(forceOffline);

      final result = await locations.fetchLocations(
        itemTypes: const ['tools'],
        assignedModules: const ['module-a'],
      );

      expect(result.map((value) => value.id), ['location-1']);
    },
  );
}
