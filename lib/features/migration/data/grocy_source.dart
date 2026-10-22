import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/api/migration_api_paths.dart';
import '../models/migration_models.dart';
import 'concurrency.dart';
import 'live_source.dart';
import 'migration_errors.dart';
import 'migration_repository.dart';
import 'recipe_import.dart';
import 'source_error.dart';

/// One stock entry of a Grocy product.
class GrocyBatch {
  const GrocyBatch(this.amount, {this.expiry, this.purchased, this.price});

  final num amount;
  final DateTime? expiry;
  final DateTime? purchased;

  /// Per unit, major currency units.
  final num? price;

  Map<String, Object?> toJson() => {
    'quantity': amount,
    'expiryDate': ?(expiry == null ? null : isoDate(expiry!)),
    'price': ?(price == null ? null : (price! * 100).round()),
    'batchNumber': '',
    'lotNumber': '',
    'manufacturer': '',
    'purchaseDate': ?(purchased == null ? null : isoDate(purchased!)),
    'notes': '',
  };
}

class GrocyProduct {
  const GrocyProduct({
    required this.name,
    this.description = '',
    this.group = '',
    this.location = '',
    this.unit = 'pieces',
    this.minStock = 0,
    this.barcode = '',
    this.batches = const [],
  });

  final String name;
  final String description;
  final String group;
  final String location;
  final String unit;
  final int minStock;
  final String barcode;
  final List<GrocyBatch> batches;
}

class GrocyListItem {
  const GrocyListItem(this.name, this.quantity, this.unit, {this.product = ''});

  /// Product name when the entry is a product, else the free text.
  final String name;
  final int quantity;
  final String unit;
  final String product;
}

class GrocyList {
  const GrocyList(this.name, this.items);

  final String name;
  final List<GrocyListItem> items;
}

class GrocyData {
  const GrocyData({
    this.products = const [],
    this.lists = const [],
    this.recipes = const [],
  });

  final List<GrocyProduct> products;
  final List<GrocyList> lists;
  final List<RecipeDraft> recipes;

  Set<String> get locations => {
    for (final p in products)
      if (p.location.isNotEmpty) p.location,
  };
}

/// Grocy (`GROCY-API-KEY`): products with stock, locations and groups,
/// shopping lists and recipes, read through the generic objects API.
/// Chores, batteries, meal plans and product pictures are not imported.
class GrocySource implements LiveSource {
  const GrocySource();

  @override
  Future<Object> read(SourceCtx ctx) async {
    final food = ctx.modules.contains('food');
    final shopping = ctx.modules.contains('shopping');
    final recipes = ctx.modules.contains('recipes');
    final headers = {'GROCY-API-KEY': ctx.key.trim()};
    final entities = <String>[
      'quantity_units',
      if (food || shopping || recipes) 'products',
      if (food) ...['locations', 'product_groups', 'product_barcodes', 'stock'],
      if (shopping) ...['shopping_lists', 'shopping_list'],
      if (recipes) ...['recipes', 'recipes_pos'],
    ];
    final raw = <String, List<Map<dynamic, dynamic>>>{};
    ctx.progress?.call(0, entities.length);
    for (final e in entities) {
      final reply = await sourceGet(
        ctx,
        MigrationApiPaths.grocyObjects(e),
        headers: headers,
      );
      if (reply is! List) {
        throw const SourceException(SourceErrorKind.notRecognised);
      }
      raw[e] = [
        for (final r in reply)
          if (r is Map) r,
      ];
      ctx.progress?.call(raw.length, entities.length);
    }
    return grocyData(raw, ctx.base);
  }

  @override
  Map<LiveKind, int> counts(Object data) {
    final d = data as GrocyData;
    return {
      LiveKind.locations: d.locations.length,
      LiveKind.products: d.products.length,
      LiveKind.shoppingLists: d.lists.length,
      LiveKind.recipes: d.recipes.length,
    };
  }

  @override
  Future<ImportSummary> write(
    Object data,
    MigrationRepository repo,
    SourceCtx ctx,
  ) async {
    final d = data as GrocyData;
    var imported = 0;
    var skipped = 0;
    final errors = <String>[];
    var foodIds = <String, String>{};

    if (d.products.isNotEmpty) {
      final locations = {
        for (final l in await repo.locations())
          l.name.trim().toLowerCase(): l.id,
      };
      for (final name in d.locations) {
        final key = name.toLowerCase();
        if (locations.containsKey(key)) continue;
        await _guarded(errors, 'Location $name', () async {
          locations[key] = await repo.createLocation(
            name,
            'food',
            cancelToken: ctx.cancel,
          );
        });
      }
      final categories = await repo.foodCategories(cancelToken: ctx.cancel);
      for (final name in {
        for (final p in d.products)
          if (p.group.isNotEmpty) p.group,
      }) {
        final key = name.toLowerCase();
        if (categories.containsKey(key)) continue;
        await _guarded(errors, 'Group $name', () async {
          categories[key] = await repo.createFoodCategory(
            name,
            cancelToken: ctx.cancel,
          );
        });
      }
      foodIds = await repo.foodItemNames(cancelToken: ctx.cancel);
      final fresh = [
        for (final p in d.products)
          if (!foodIds.containsKey(p.name.toLowerCase())) p,
      ];
      skipped += d.products.length - fresh.length;
      var done = 0;
      ctx.progress?.call(0, fresh.length);
      await mapConcurrent(fresh, 4, (p, _) async {
        await _guarded(errors, p.name, () async {
          final first = p.batches.isEmpty
              ? const GrocyBatch(0)
              : p.batches.first;
          final id = await repo.createFoodItem({
            'name': p.name,
            'description': p.description,
            'categoryId': ?categories[p.group.toLowerCase()],
            'locationId': ?locations[p.location.toLowerCase()],
            'unit': p.unit,
            'lowStockThreshold': p.minStock,
            'barcode': p.barcode,
            'notes': '',
            'icon': '',
            'imageURL': '',
            'firstBatch': first.toJson(),
          }, cancelToken: ctx.cancel);
          foodIds[p.name.toLowerCase()] = id;
          imported++;
          for (final b in p.batches.skip(1)) {
            await repo.addFoodBatch(id, b.toJson(), cancelToken: ctx.cancel);
          }
        });
        ctx.progress?.call(++done, fresh.length);
      });
    }

    if (d.lists.isNotEmpty) {
      final have = await repo.shoppingLists(cancelToken: ctx.cancel);
      for (final list in d.lists) {
        if (have.containsKey(list.name.toLowerCase())) {
          skipped++;
          continue;
        }
        await _guarded(errors, list.name, () async {
          final id = await repo.createShoppingList(
            list.name,
            cancelToken: ctx.cancel,
          );
          imported++;
          for (final i in list.items) {
            await repo.addShoppingItem(id, {
              'name': i.name,
              'quantity': i.quantity,
              'unit': i.unit,
              'notes': '',
              'category': 'food',
              'foodItemId': ?foodIds[i.product.toLowerCase()],
              'storeIds': const <String>[],
            }, cancelToken: ctx.cancel);
          }
        });
      }
    }

    if (d.recipes.isNotEmpty) {
      final res = await writeRecipes(
        d.recipes,
        repo,
        ctx,
        imageHeaders: {'GROCY-API-KEY': ctx.key.trim()},
      );
      imported += res.imported;
      skipped += res.skipped;
      errors.addAll(res.errors);
    }
    return ImportSummary(imported: imported, skipped: skipped, errors: errors);
  }

  /// One record failing must not stop the rest; a cancel or an unreachable
  /// source does.
  Future<void> _guarded(
    List<String> errors,
    String label,
    Future<void> Function() task,
  ) async {
    try {
      await task();
    } catch (e) {
      if (e is SourceException ||
          (e is DioException && e.type == DioExceptionType.cancel)) {
        rethrow;
      }
      errors.add('$label: ${classifyMigrationError(e).detail ?? e}');
    }
  }
}

/// Maps the raw Grocy entity lists (by entity name) to what Hoomi imports.
GrocyData grocyData(Map<String, List<Map<dynamic, dynamic>>> raw, String base) {
  String s(Object? v) => '${v ?? ''}'.trim();
  List<Map<dynamic, dynamic>> all(String e) => raw[e] ?? const [];
  Map<String, String> names(String e) => {
    for (final r in all(e)) s(r['id']): s(r['name']),
  };

  final units = names('quantity_units');
  String unit(Object? id) => recipeUnit(units[s(id)] ?? '') ?? 'pieces';
  final locations = names('locations');
  final groups = names('product_groups');
  final productNames = names('products');

  final barcodes = <String, String>{};
  for (final b in all('product_barcodes')) {
    barcodes.putIfAbsent(s(b['product_id']), () => s(b['barcode']));
  }
  final stock = <String, List<GrocyBatch>>{};
  for (final e in all('stock')) {
    final amount = e['amount'] is num
        ? e['amount'] as num
        : num.tryParse(s(e['amount']));
    if (amount == null || amount <= 0) continue;
    final price = e['price'] is num
        ? e['price'] as num
        : num.tryParse(s(e['price']));
    final expiry = _date(e['best_before_date']);
    stock
        .putIfAbsent(s(e['product_id']), () => [])
        .add(
          GrocyBatch(
            amount,
            // Grocy marks "never expires" as 2999-12-31.
            expiry: expiry != null && expiry.year >= 2999 ? null : expiry,
            purchased: _date(e['purchased_date']),
            price: price != null && price > 0 ? price : null,
          ),
        );
  }
  for (final list in stock.values) {
    list.sort(
      (a, b) => (a.expiry ?? DateTime.utc(9999)).compareTo(
        b.expiry ?? DateTime.utc(9999),
      ),
    );
  }

  final products = [
    for (final p in all('products'))
      if (s(p['name']).isNotEmpty && s(p['active']) != '0')
        GrocyProduct(
          name: s(p['name']),
          description: htmlToText(s(p['description'])),
          group: groups[s(p['product_group_id'])] ?? '',
          location: locations[s(p['location_id'])] ?? '',
          unit: unit(p['qu_id_stock']),
          minStock:
              ((p['min_stock_amount'] is num
                      ? p['min_stock_amount'] as num
                      : num.tryParse(s(p['min_stock_amount'])) ?? 0))
                  .ceil(),
          barcode: barcodes[s(p['id'])] ?? '',
          batches: stock[s(p['id'])] ?? const [],
        ),
  ];

  final listNames = names('shopping_lists');
  final listItems = <String, List<GrocyListItem>>{};
  for (final i in all('shopping_list')) {
    if (s(i['done']) == '1') continue;
    final product = productNames[s(i['product_id'])] ?? '';
    final note = s(i['note']);
    final name = product.isNotEmpty ? product : note;
    if (name.isEmpty) continue;
    final amount = i['amount'] is num
        ? i['amount'] as num
        : num.tryParse(s(i['amount'])) ?? 1;
    listItems
        .putIfAbsent(s(i['shopping_list_id']), () => [])
        .add(
          GrocyListItem(
            name,
            amount < 1 ? 1 : amount.ceil(),
            unit(i['qu_id']),
            product: product,
          ),
        );
  }
  final lists = [
    for (final e in listNames.entries)
      if (e.value.isNotEmpty && (listItems[e.key] ?? const []).isNotEmpty)
        GrocyList(e.value, listItems[e.key]!),
  ];

  final positions = <String, List<IngredientDraft>>{};
  for (final p in all('recipes_pos')) {
    final product = productNames[s(p['product_id'])] ?? '';
    final note = s(p['note']);
    final text = product.isNotEmpty
        ? (note.isEmpty ? product : '$product, $note')
        : note;
    if (text.isEmpty) continue;
    final amount = p['amount'] is num
        ? p['amount'] as num
        : num.tryParse(s(p['amount'])) ?? 0;
    positions
        .putIfAbsent(s(p['recipe_id']), () => [])
        .add(
          IngredientDraft(
            name: text,
            quantity: amount,
            unit: units[s(p['qu_id'])] ?? '',
          ),
        );
  }
  final recipes = [
    for (final r in all('recipes'))
      // Meal-plan "shadow" recipes share the table.
      if (s(r['name']).isNotEmpty &&
          (s(r['type']).isEmpty || s(r['type']) == 'normal'))
        RecipeDraft(
          name: s(r['name']),
          servings: firstInt(r['base_servings']) ?? 2,
          steps: [
            for (final l in htmlToText(s(r['description'])).split('\n'))
              if (l.trim().isNotEmpty) l.trim(),
          ],
          ingredients: positions[s(r['id'])] ?? const [],
          sourceName: 'Grocy',
          imageUrl: s(r['picture_file_name']).isEmpty
              ? null
              : '$base${MigrationApiPaths.grocyRecipePicture(base64.encode(utf8.encode(s(r['picture_file_name']))))}',
        ),
  ];

  return GrocyData(products: products, lists: lists, recipes: recipes);
}

/// Grocy keeps descriptions as HTML; Hoomi wants plain text, one paragraph
/// per line.
String htmlToText(String html) {
  var t = html.replaceAll(
    RegExp(r'<\s*br\s*/?>|</\s*(?:p|div|li|h[1-6])\s*>', caseSensitive: false),
    '\n',
  );
  t = t.replaceAll(RegExp(r'<[^>]*>'), '');
  t = t
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll('&amp;', '&');
  return t
      .split('\n')
      .map((l) => l.replaceAll(RegExp(r'[ \t]+'), ' ').trim())
      .join('\n')
      .replaceAll(RegExp(r'\n{3,}'), '\n\n')
      .trim();
}

DateTime? _date(Object? v) {
  final s = '${v ?? ''}'.trim();
  if (s.length < 10 || s.startsWith('0000')) return null;
  final d = DateTime.tryParse(s.substring(0, 10));
  return d == null ? null : DateTime.utc(d.year, d.month, d.day);
}
