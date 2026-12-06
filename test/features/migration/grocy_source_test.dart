import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/migration/data/grocy_source.dart';
import 'package:hoomi_app/features/migration/data/live_source.dart';
import 'package:hoomi_app/features/migration/data/migration_repository.dart';

Map<String, List<Map<dynamic, dynamic>>> _raw() => {
  'quantity_units': [
    {'id': 1, 'name': 'Piece'},
    {'id': 2, 'name': 'Gram'},
    {'id': 3, 'name': 'Pack'},
  ],
  'locations': [
    {'id': 1, 'name': 'Pantry'},
    {'id': 2, 'name': 'Fridge'},
  ],
  'product_groups': [
    {'id': 1, 'name': 'Dairy'},
  ],
  'products': [
    {
      'id': 10,
      'name': 'Milk',
      'description': '<p>Whole &amp; fresh</p>',
      'location_id': 2,
      'product_group_id': 1,
      'qu_id_stock': 3,
      'min_stock_amount': '1.5',
      'active': 1,
    },
    {'id': 11, 'name': 'Flour', 'location_id': 1, 'qu_id_stock': 2},
    {'id': 12, 'name': 'Old thing', 'active': 0},
  ],
  'product_barcodes': [
    {'product_id': 10, 'barcode': '4001234567890'},
  ],
  'stock': [
    {
      'product_id': 10,
      'amount': '2',
      'best_before_date': '2026-12-01',
      'purchased_date': '2026-10-01',
      'price': '1.19',
    },
    {
      'product_id': 10,
      'amount': 1,
      'best_before_date': '2026-11-01',
      'price': 0,
    },
    {'product_id': 11, 'amount': 500, 'best_before_date': '2999-12-31'},
    {'product_id': 11, 'amount': 0, 'best_before_date': '2026-01-01'},
  ],
  'shopping_lists': [
    {'id': 1, 'name': 'Weekly'},
    {'id': 2, 'name': 'Empty'},
  ],
  'shopping_list': [
    {'shopping_list_id': 1, 'product_id': 10, 'amount': 1.2, 'qu_id': 3},
    {
      'shopping_list_id': 1,
      'product_id': null,
      'note': 'Batteries',
      'amount': 4,
    },
    {'shopping_list_id': 1, 'product_id': 11, 'amount': 1, 'done': 1},
  ],
  'recipes': [
    {
      'id': 1,
      'name': 'Pancakes',
      'type': 'normal',
      'base_servings': 4,
      'description': '<p>Mix everything</p><p>Fry it</p>',
      'picture_file_name': 'pancakes.jpg',
    },
    {'id': 2, 'name': 'shadow-1', 'type': 'mealplan-day'},
  ],
  'recipes_pos': [
    {'recipe_id': 1, 'product_id': 11, 'amount': 200, 'qu_id': 2},
    {
      'recipe_id': 1,
      'product_id': null,
      'note': 'a pinch of love',
      'amount': 1,
    },
  ],
};

class _FakeRepo extends MigrationRepository {
  _FakeRepo() : super(Dio());

  final created = <Map<String, Object?>>[];
  final batches = <String, List<Map<String, Object?>>>{};
  final newLocations = <String>[];
  final newCategories = <String>[];
  final items = <String, List<Map<String, Object?>>>{};

  @override
  Future<List<({String id, String name})>> locations() async => [
    (id: 'loc-pantry', name: 'Pantry'),
  ];

  @override
  Future<String> createLocation(
    String name,
    String module, {
    CancelToken? cancelToken,
  }) async {
    expect(module, 'food');
    newLocations.add(name);
    return 'loc-$name';
  }

  @override
  Future<Map<String, String>> foodCategories({
    CancelToken? cancelToken,
  }) async => {};

  @override
  Future<String> createFoodCategory(
    String name, {
    CancelToken? cancelToken,
  }) async {
    newCategories.add(name);
    return 'cat-$name';
  }

  @override
  Future<Map<String, String>> foodItemNames({CancelToken? cancelToken}) async =>
      {'flour': 'food-flour'};

  @override
  Future<String> createFoodItem(
    Map<String, Object?> body, {
    CancelToken? cancelToken,
  }) async {
    created.add(body);
    return 'food-${body['name']}';
  }

  @override
  Future<void> addFoodBatch(
    String itemId,
    Map<String, Object?> body, {
    CancelToken? cancelToken,
  }) async => (batches[itemId] ??= []).add(body);

  @override
  Future<Map<String, String>> shoppingLists({CancelToken? cancelToken}) async =>
      {};

  @override
  Future<String> createShoppingList(
    String name, {
    CancelToken? cancelToken,
  }) async => 'list-$name';

  @override
  Future<void> addShoppingItem(
    String listId,
    Map<String, Object?> body, {
    CancelToken? cancelToken,
  }) async => (items[listId] ??= []).add(body);

  @override
  Future<Set<String>> recipeNames({CancelToken? cancelToken}) async => {};

  @override
  Future<String> importRecipe(
    Map<String, Object?> body, {
    CancelToken? cancelToken,
  }) async => 'recipe-1';
}

void main() {
  test('htmlToText turns paragraphs into lines', () {
    expect(
      htmlToText('<p>Mix&nbsp;it &amp; go</p><p>Fry<br/>serve</p>'),
      'Mix it & go\nFry\nserve',
    );
  });

  group('grocyData', () {
    final d = grocyData(_raw(), 'http://grocy.lan');

    test('maps products with stock, group, location and barcode', () {
      expect(d.products.map((p) => p.name), ['Milk', 'Flour']);
      final milk = d.products.first;
      expect(milk.description, 'Whole & fresh');
      expect(
        (milk.group, milk.location, milk.unit),
        ('Dairy', 'Fridge', 'package'),
      );
      expect(milk.minStock, 2);
      expect(milk.barcode, '4001234567890');
      // Soonest expiry first.
      expect(milk.batches.map((b) => b.amount), [1, 2]);
      expect(milk.batches.last.price, 1.19);
      expect(milk.batches.first.price, isNull);
      expect(milk.batches.last.toJson()['price'], 119);
      expect(milk.batches.last.toJson()['purchaseDate'], '2026-10-01');
    });

    test('never-expiring stock has no date; empty stock is dropped', () {
      final flour = d.products.last;
      expect(flour.batches, hasLength(1));
      expect(flour.batches.single.expiry, isNull);
      expect(flour.unit, 'grams');
      expect(flour.batches.single.toJson().containsKey('expiryDate'), isFalse);
    });

    test('shopping lists keep open items, rounded up', () {
      expect(d.lists, hasLength(1));
      final items = d.lists.single.items;
      expect(items.map((i) => (i.name, i.quantity, i.product)), [
        ('Milk', 2, 'Milk'),
        ('Batteries', 4, ''),
      ]);
    });

    test('recipes skip meal-plan shadows, split steps, build ingredients', () {
      expect(d.recipes.map((r) => r.name), ['Pancakes']);
      final r = d.recipes.single;
      expect(r.servings, 4);
      expect(r.steps, ['Mix everything', 'Fry it']);
      expect(r.ingredients.map((i) => (i.name, i.quantity, i.unit)), [
        ('Flour', 200, 'grams'),
        ('a pinch of love', 1, 'pieces'),
      ]);
      expect(
        r.imageUrl,
        'http://grocy.lan/api/files/recipepictures/cGFuY2FrZXMuanBn',
      );
    });
  });

  test('write creates what is missing and links list items to food', () async {
    final d = grocyData(_raw(), 'http://grocy.lan');
    final repo = _FakeRepo();
    final summary = await const GrocySource().write(
      d,
      repo,
      SourceCtx(
        dio: Dio(),
        base: 'http://grocy.lan',
        key: 'k',
        cancel: CancelToken(),
        modules: const {'food', 'shopping', 'recipes'},
      ),
    );
    // Pantry exists, Fridge is new; Flour exists so only Milk is created.
    expect(repo.newLocations, ['Fridge']);
    expect(repo.newCategories, ['Dairy']);
    expect(repo.created.map((b) => b['name']), ['Milk']);
    final milk = repo.created.single;
    expect(milk['categoryId'], 'cat-Dairy');
    expect(milk['locationId'], 'loc-Fridge');
    expect(milk['lowStockThreshold'], 2);
    expect((milk['firstBatch'] as Map)['quantity'], 1);
    expect(repo.batches['food-Milk'], hasLength(1));
    final list = repo.items['list-Weekly']!;
    expect(list.first['foodItemId'], 'food-Milk');
    expect(list.last.containsKey('foodItemId'), isFalse);
    // Milk + list + recipe imported; Flour skipped.
    expect(summary.imported, 3);
    expect(summary.skipped, 1);
    expect(summary.errors.where((e) => !e.startsWith('Pancakes')), isEmpty);
  });
}
