import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shopping/data/shopping_repository.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';

class _Request {
  _Request(this.method, this.path, this.body);

  final String method;
  final String path;
  final Object? body;

  Map<String, dynamic> get json => body is String
      ? jsonDecode(body! as String) as Map<String, dynamic>
      : Map<String, dynamic>.from(body! as Map);
}

/// Answers by `METHOD path` and records every request.
class _RouteAdapter implements HttpClientAdapter {
  _RouteAdapter(this.routes);

  final Map<String, Object?> routes;
  final List<_Request> requests = [];

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(_Request(options.method, options.path, options.data));
    final key = '${options.method} ${options.path}';
    if (!routes.containsKey(key)) {
      return ResponseBody.fromString('{"error":"no route $key"}', 404);
    }
    return ResponseBody.fromString(
      jsonEncode(routes[key]),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

const _itemPath = '/api/v1/shopping/lists/list-1/items/item-1';
const _listPath = '/api/v1/shopping/lists/list-1';

final _serverItem = <String, dynamic>{
  'id': 'item-1',
  'name': 'Milk',
  'quantity': 2,
  'unit': 'liters',
  'checked': true,
  'notes': 'organic',
  'category': 'food',
  'foodItem': {'id': 'food-9', 'name': 'Milk', 'quantity': 1, 'unit': 'l'},
  'stores': [
    {'id': 'store-1', 'name': 'Aldi'},
  ],
  'estimatedPrice': 199,
  'actualPrice': 249,
  'actualQuantity': 3,
};

final _serverList = <String, dynamic>{
  'id': 'list-1',
  'name': 'Weekly',
  'description': 'Groceries',
  'status': 'active',
  'defaultCategory': 'food',
  'budget': 5000,
};

void main() {
  late _RouteAdapter adapter;
  late ShoppingRepository repository;

  void setUpRepo(Map<String, Object?> routes) {
    adapter = _RouteAdapter(routes);
    final dio = Dio(BaseOptions(baseUrl: 'https://example.test'))
      ..httpClientAdapter = adapter;
    repository = ShoppingRepository(dio);
  }

  group('updateItem (backend PUT replaces every field)', () {
    test('keeps actual price/quantity, inventory link and stores the edit '
        'form does not send', () async {
      setUpRepo({'GET $_itemPath': _serverItem, 'PUT $_itemPath': _serverItem});

      await repository.updateItem(
        'list-1',
        'item-1',
        const ShoppingItemUpdate(name: 'Oat milk', quantity: 4),
      );

      expect(adapter.requests.map((r) => r.method), ['GET', 'PUT']);
      final body = adapter.requests.last.json;
      expect(body['name'], 'Oat milk');
      expect(body['quantity'], 4);
      expect(body['unit'], 'liters');
      expect(body['notes'], 'organic');
      expect(body['category'], 'food');
      expect(body['foodItemId'], 'food-9');
      expect(body['storeIds'], ['store-1']);
      expect(body['estimatedPrice'], 199);
      expect(body['actualPrice'], 249);
      expect(body['actualQuantity'], 3);
    });

    test('explicit empty values still clear', () async {
      setUpRepo({'GET $_itemPath': _serverItem, 'PUT $_itemPath': _serverItem});

      await repository.updateItem(
        'list-1',
        'item-1',
        const ShoppingItemUpdate(estimatedPrice: 0, storeIds: [], notes: ''),
      );

      final body = adapter.requests.last.json;
      expect(body['estimatedPrice'], 0);
      expect(body['storeIds'], isEmpty);
      expect(body['notes'], '');
    });
  });

  group('updateList (backend PUT replaces every field)', () {
    test('a rename keeps the budget and description', () async {
      setUpRepo({'GET $_listPath': _serverList, 'PUT $_listPath': _serverList});

      await repository.updateList(
        'list-1',
        const ShoppingListUpdate(name: 'Monthly'),
      );

      final body = adapter.requests.last.json;
      expect(body, {
        'name': 'Monthly',
        'description': 'Groceries',
        'defaultCategory': 'food',
        'budget': 5000,
      });
    });

    test('a full update is sent without a read first', () async {
      setUpRepo({'PUT $_listPath': _serverList});

      await repository.updateList(
        'list-1',
        const ShoppingListUpdate(
          name: 'Monthly',
          description: '',
          defaultCategory: 'mixed',
          budget: 0,
        ),
      );

      expect(adapter.requests.map((r) => r.method), ['PUT']);
    });
  });

  group('store and color (S5)', () {
    test('update sends storeId/color only when set; empty clears', () async {
      setUpRepo({'GET $_listPath': _serverList, 'PUT $_listPath': _serverList});

      await repository.updateList(
        'list-1',
        const ShoppingListUpdate(
          name: 'Monthly',
          storeId: '',
          color: '#43A047',
        ),
      );

      final body = adapter.requests.last.json;
      expect(body['storeId'], '');
      expect(body['color'], '#43A047');
    });

    test('create omits an unset store and color', () async {
      setUpRepo({'POST /api/v1/shopping/lists': _serverList});

      await repository.createList(const ShoppingListCreate(name: 'Weekly'));

      final body = adapter.requests.last.json;
      expect(body.containsKey('storeId'), isFalse);
      expect(body.containsKey('color'), isFalse);
    });

    test('list out parses storeId and color', () {
      final list = ShoppingListOut.fromJson({
        ..._serverList,
        'storeId': 'store-1',
        'color': '#1E88E5',
      });
      expect(list.storeId, 'store-1');
      expect(list.color, '#1E88E5');
      expect(ShoppingListOut.fromJson(_serverList).color, '');
    });

    test('query sends storeId', () {
      expect(const ShoppingListQuery(storeId: 's1').toQueryParameters(), {
        'storeId': 's1',
      });
    });
  });

  test('unarchive patches the unarchive route and returns the list', () async {
    setUpRepo({
      'PATCH /api/v1/shopping/lists/list-1/unarchive': {
        ..._serverList,
        'status': 'completed',
      },
    });

    final list = await repository.unarchiveList('list-1');

    expect(adapter.requests.single.method, 'PATCH');
    expect(list.status.name, 'completed');
  });

  test('syncItems returns the created/failed counts', () async {
    setUpRepo({
      'PATCH /api/v1/shopping/lists/list-1/sync-items': {
        'created': 2,
        'failed': 1,
        'failedItemIds': ['x'],
      },
    });

    final result = await repository.syncItems('list-1', ['a', 'b', 'x']);

    expect(result.created, 2);
    expect(result.failed, 1);
    expect(adapter.requests.single.json, {
      'itemIds': ['a', 'b', 'x'],
    });
  });

  group('toggleItem (D7)', () {
    test(
      'sends an explicit checked state; a bare flip sends no body',
      () async {
        setUpRepo({'PATCH $_itemPath/toggle': _serverItem});

        await repository.toggleItem('list-1', 'item-1', checked: true);
        await repository.toggleItem('list-1', 'item-1');

        expect(adapter.requests[0].json['checked'], isTrue);
        expect(adapter.requests[1].body, isNull);
      },
    );
  });
}
