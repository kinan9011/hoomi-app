import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/features/expenses/data/cached_expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/category_reorder_controller.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/tags_list_controller.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_budget_form_screen.dart';
import 'package:hoomi_app/features/expenses/models/expenses_money.dart';

/// Records the last request and answers from [handler].
class _Adapter implements HttpClientAdapter {
  _Adapter(this.handler);

  final Object? Function(RequestOptions options) handler;
  final List<RequestOptions> requests = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final body = handler(options);
    if (body == null) return ResponseBody.fromString('', 204);
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, Object?> _categoryJson(String id, String name) => {
  'id': id,
  'name': name,
  'categoryType': 'expense',
  'parentCategoryId': null,
  'color': '#F44336',
  'icon': '',
  'transactionCount': 3,
};

ExpensesRepository _repo(_Adapter adapter) {
  final dio = Dio(BaseOptions(baseUrl: 'http://test'))
    ..httpClientAdapter = adapter;
  return ExpensesRepository(dio);
}

void main() {
  group('category wire contract (backend CategoryOutV2 / CreateV2)', () {
    test('CategoryOut parses camelCase backend keys', () {
      final c = CategoryOut.fromJson({
        'id': 'c2',
        'name': 'Fast food',
        'categoryType': 'expense',
        'parentCategoryId': 'c1',
        'color': '#FF0000',
        'icon': 'fastfood_outlined',
        'transactionCount': 7,
      });
      expect(c.parentId, 'c1');
      expect(c.categoryType, 'expense');
      expect(c.transactionCount, 7);
    });

    test('CategoryCreate serialises categoryType / parentCategoryId', () {
      final json = const CategoryCreate(
        name: 'Snacks',
        parentId: 'c1',
        categoryType: 'expense',
      ).toJson();
      expect(json['categoryType'], 'expense');
      expect(json['parentCategoryId'], 'c1');
      expect(json.containsKey('category_type'), isFalse);
      expect(json.containsKey('parent_id'), isFalse);
    });
  });

  group('repository HTTP verbs match routes_expenses.go', () {
    test('updateCategory uses PUT /categories/{id}', () async {
      final adapter = _Adapter((_) => _categoryJson('c1', 'Food'));
      await _repo(
        adapter,
      ).updateCategory('c1', const CategoryUpdate(name: 'Food'));
      expect(adapter.requests.single.method, 'PUT');
      expect(adapter.requests.single.path, '/api/v1/expenses/categories/c1');
    });

    test('updateBudget uses PUT /budgets/{id}', () async {
      final adapter = _Adapter(
        (_) => {
          'id': 'b1',
          'groupId': 'g',
          'name': 'Food',
          'amount': 100.0,
          'currency': 'EUR',
          'periodStart': '2026-10-01T00:00:00Z',
          'periodEnd': '2026-11-01T00:00:00Z',
          'repeatCycle': 'monthly',
          'rollover': false,
        },
      );
      await _repo(adapter).updateBudget('b1', const BudgetUpdate(amount: 100));
      expect(adapter.requests.single.method, 'PUT');
      expect(adapter.requests.single.path, '/api/v1/expenses/budgets/b1');
    });

    test('resetCategoryDefaults re-reads the list after a 204', () async {
      final adapter = _Adapter(
        (o) => o.method == 'GET' ? [_categoryJson('c9', 'Salary')] : null,
      );
      final out = await _repo(adapter).resetCategoryDefaults();
      expect(adapter.requests.map((r) => r.method), ['POST', 'GET']);
      expect(out.single.name, 'Salary');
    });
  });

  group('cached repository invalidates on category / tag mutations', () {
    late AppDatabase db;
    setUp(() => db = AppDatabase.forTesting(NativeDatabase.memory()));
    tearDown(() => db.close());

    test('createCategory → next fetchCategories hits the network', () async {
      var listCalls = 0;
      final adapter = _Adapter((o) {
        if (o.method == 'GET') {
          listCalls++;
          return [
            _categoryJson('c1', 'Food'),
            if (listCalls > 1) _categoryJson('c2', 'New'),
          ];
        }
        return _categoryJson('c2', 'New');
      });
      final cache = CachedExpensesRepository(
        inner: _repo(adapter),
        db: db,
        activeGroupId: () => 1,
      );
      expect(await cache.fetchCategories(), hasLength(1));
      expect(await cache.fetchCategories(), hasLength(1)); // cache hit
      await cache.createCategory(
        const CategoryCreate(name: 'New', categoryType: 'expense'),
      );
      expect(await cache.fetchCategories(), hasLength(2));
      expect(listCalls, 2);
    });

    test('fetchTags cache key ignores the CancelToken', () async {
      var calls = 0;
      final adapter = _Adapter((_) {
        calls++;
        return [
          {'id': 't1', 'name': 'Work', 'color': '#000000'},
        ];
      });
      final cache = CachedExpensesRepository(
        inner: _repo(adapter),
        db: db,
        activeGroupId: () => 1,
      );
      await cache.fetchTags(cancelToken: CancelToken());
      await cache.fetchTags(cancelToken: CancelToken());
      expect(calls, 1);
    });
  });

  group('budget progress units and periods', () {
    test('spent / limit / remaining are minor units → major', () {
      const p = BudgetProgressOut(
        spent: '32050',
        limit: '25000',
        percent: 128.2,
        remaining: '-7050',
        currency: 'EUR',
        periodStart: '1790812800000',
        periodEnd: '1793491200000',
      );
      expect(p.spentMajor, closeTo(320.50, 1e-9));
      expect(p.limitMajor, closeTo(250.0, 1e-9));
      expect(p.remainingMajor, closeTo(-70.50, 1e-9));
      expect(p.periodStartDate, DateTime.utc(2026, 10, 1));
      expect(p.periodEndDate, DateTime.utc(2026, 11, 1));
    });

    test('currentBudgetCycle mirrors backend computeCurrentPeriod (UTC)', () {
      final now = DateTime.utc(2026, 12, 31, 23, 30);
      expect(currentBudgetCycle(RepeatCycle.monthly, now), (
        DateTime.utc(2026, 12),
        DateTime.utc(2027),
      ));
      expect(currentBudgetCycle(RepeatCycle.quarterly, now), (
        DateTime.utc(2026, 10),
        DateTime.utc(2027),
      ));
      expect(currentBudgetCycle(RepeatCycle.yearly, now), (
        DateTime.utc(2026),
        DateTime.utc(2027),
      ));
      // 2026-12-31 is a Thursday → week starts Monday 2026-12-28.
      expect(currentBudgetCycle(RepeatCycle.weekly, now), (
        DateTime.utc(2026, 12, 28),
        DateTime.utc(2027, 1, 4),
      ));
    });

    test('parseExpensesAmount accepts comma decimals', () {
      expect(parseExpensesAmount('12,50'), 12.5);
      expect(parseExpensesAmount(' 300 '), 300);
      expect(parseExpensesAmount('abc'), isNull);
    });
  });

  group('category reorder controller', () {
    test('provider loads categories on creation', () async {
      final adapter = _Adapter(
        (_) => [_categoryJson('c1', 'Food'), _categoryJson('c2', 'Rent')],
      );
      final container = ProviderContainer(
        overrides: [
          expensesRepositoryProvider.overrideWithValue(_repo(adapter)),
        ],
      );
      addTearDown(container.dispose);
      final sub = container.listen(
        categoryReorderControllerProvider,
        (_, _) {},
      );
      addTearDown(sub.close);
      for (
        var i = 0;
        i < 100 &&
            container.read(categoryReorderControllerProvider).status ==
                CategoryReorderStatus.loading;
        i++
      ) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      final state = container.read(categoryReorderControllerProvider);
      expect(state.status, CategoryReorderStatus.loaded);
      expect(state.categories.map((c) => c.id), ['c1', 'c2']);
    });
  });

  group('tags list controller', () {
    test(
      'isNameTaken is trimmed + case-insensitive; update replaces',
      () async {
        final adapter = _Adapter((o) {
          if (o.method == 'GET') {
            return [
              {'id': 't1', 'name': 'Work', 'color': '#000000'},
            ];
          }
          return {'id': 't1', 'name': 'Office', 'color': '#FF0000'};
        });
        final controller = TagsListController(
          repository: _repo(adapter),
          groupId: null,
          cancelToken: CancelToken(),
        );
        addTearDown(controller.dispose);
        await controller.load();
        expect(controller.isNameTaken('  work '), isTrue);
        expect(controller.isNameTaken('work', exceptId: 't1'), isFalse);
        await controller.update('t1', name: 'Office', color: '#FF0000');
        expect(controller.isNameTaken('office'), isTrue);
        expect(adapter.requests.last.method, 'PUT');
      },
    );
  });
}
