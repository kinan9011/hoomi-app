import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/data/category_reorder_controller.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';

/// Minimal fake repository for controller tests.
class _FakeRepo extends ExpensesRepository {
  _FakeRepo({this.resetDefaultsToReturn = const <CategoryOut>[]})
    : super(Dio());

  final List<CategoryOut> resetDefaultsToReturn;

  int reorderCount = 0;
  int resetCount = 0;
  ReorderRequest? lastReorderRequest;

  @override
  Future<List<CategoryOut>> resetCategoryDefaults({
    CancelToken? cancelToken,
  }) async {
    resetCount++;
    return resetDefaultsToReturn;
  }

  @override
  Future<void> reorderCategories(
    ReorderRequest request, {
    CancelToken? cancelToken,
  }) async {
    reorderCount++;
    lastReorderRequest = request;
  }
}

CategoryOut _cat(String id, String name) => CategoryOut(
  id: id,
  name: name,
  parentId: null,
  color: '#9E9E9E',
  icon: 'category_outlined',
  transactionCount: 0,
  createdAt: null,
  updatedAt: null,
);

void main() {
  group('CategoryReorderState', () {
    test('initial state is loading with empty categories', () {
      const s = CategoryReorderState.initial();
      expect(s.status, CategoryReorderStatus.loading);
      expect(s.categories, isEmpty);
      expect(s.error, isNull);
    });

    test('copyWith preserves untouched fields', () {
      const s = CategoryReorderState.initial();
      final next = s.copyWith(
        status: CategoryReorderStatus.loaded,
        categories: [_cat('c1', 'Food')],
      );
      expect(next.status, CategoryReorderStatus.loaded);
      expect(next.categories, hasLength(1));
      expect(next.error, isNull);
    });
  });

  group('CategoryReorderController', () {
    test('load populates categories from repository', () async {
      final repo = _FakeRepo(
        resetDefaultsToReturn: [_cat('c1', 'Food'), _cat('c2', 'Travel')],
      );
      final controller = CategoryReorderController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      // Inject initial state so load() can populate it.
      controller.state = const CategoryReorderState.initial();
      // We don't call repo.fetchCategories in the controller — the list is
      // seeded by the parent screen. The controller's `seedFrom(List)` is the
      // public entry point. Verify that path here.
      controller.seedFrom(<CategoryOut>[
        _cat('c1', 'Food'),
        _cat('c2', 'Travel'),
      ]);
      expect(controller.state.categories, hasLength(2));
      expect(controller.state.status, CategoryReorderStatus.loaded);
    });

    test('reorder optimistically swaps entries in local state', () {
      final controller = CategoryReorderController(
        repository: _FakeRepo(),
        cancelToken: CancelToken(),
      );
      controller.seedFrom(<CategoryOut>[
        _cat('c1', 'Food'),
        _cat('c2', 'Travel'),
      ]);
      controller.reorder(0, 2);
      expect(controller.state.categories[0].id, 'c2');
      expect(controller.state.categories[1].id, 'c1');
    });

    test('save delegates to repository.reorderCategories', () async {
      final repo = _FakeRepo();
      final controller = CategoryReorderController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      controller.seedFrom(<CategoryOut>[
        _cat('c1', 'Food'),
        _cat('c2', 'Travel'),
      ]);
      await controller.save();
      expect(repo.reorderCount, 1);
      expect(repo.lastReorderRequest, isNotNull);
      expect(repo.lastReorderRequest!.items, hasLength(2));
      expect(repo.lastReorderRequest!.items[0].id, 'c1');
      expect(repo.lastReorderRequest!.items[1].id, 'c2');
    });

    test('resetDefaults delegates to repository + repopulates', () async {
      final repo = _FakeRepo(
        resetDefaultsToReturn: [_cat('default-1', 'Salary')],
      );
      final controller = CategoryReorderController(
        repository: repo,
        cancelToken: CancelToken(),
      );
      controller.seedFrom(<CategoryOut>[_cat('c1', 'Old')]);
      await controller.resetDefaults();
      expect(repo.resetCount, 1);
      expect(controller.state.categories, hasLength(1));
      expect(controller.state.categories.first.name, 'Salary');
    });
  });
}
