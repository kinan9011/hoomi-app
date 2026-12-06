import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/food/data/food_categories_controller.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepo extends Mock implements FoodRepository {}

FoodCategoryOut _cat(
  String id,
  String name, {
  String description = '',
  int itemCount = 0,
}) => FoodCategoryOut(
  id: id,
  name: name,
  description: description,
  itemCount: itemCount,
);

ProviderContainer _container(FoodRepository repo) {
  final c = ProviderContainer(
    overrides: [foodRepositoryProvider.overrideWithValue(repo)],
  );
  c.listen(foodCategoriesControllerProvider, (_, _) {});
  return c;
}

void main() {
  late _MockRepo repo;

  setUp(() {
    repo = _MockRepo();
    when(
      () => repo.fetchCategories(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) async => [
        _cat('1', 'Dairy', description: 'Milk and cheese'),
        _cat('2', 'Bakery', description: 'Bread and pastries'),
        _cat('3', 'Sauces', description: 'Tomato-based'),
        _cat('4', 'Frozen'),
      ],
    );
    registerFallbackValue(CancelToken());
    registerFallbackValue(const FoodCategoryCreate(name: '', description: ''));
  });

  test('setSearch filters name + description case-insensitively', () async {
    final c = _container(repo);
    final notifier = c.read(foodCategoriesControllerProvider.notifier);
    await notifier.load();

    notifier.setSearch('dairy');
    expect(
      c
          .read(foodCategoriesControllerProvider)
          .visibleCategories
          .map((c) => c.id),
      ['1'],
    );

    notifier.setSearch('BREAD');
    expect(
      c
          .read(foodCategoriesControllerProvider)
          .visibleCategories
          .map((c) => c.id),
      ['2'],
    );

    notifier.setSearch('tomato');
    expect(
      c
          .read(foodCategoriesControllerProvider)
          .visibleCategories
          .map((c) => c.id),
      ['3'],
    );

    notifier.setSearch('');
    expect(
      c.read(foodCategoriesControllerProvider).visibleCategories.length,
      4,
    );
  });

  test('toggleNameSort flips order of visible list', () async {
    final c = _container(repo);
    final notifier = c.read(foodCategoriesControllerProvider.notifier);
    await notifier.load();

    final asc = c
        .read(foodCategoriesControllerProvider)
        .visibleCategories
        .map((c) => c.name)
        .toList();
    expect(asc, ['Bakery', 'Dairy', 'Frozen', 'Sauces']);

    notifier.toggleNameSort();
    final desc = c
        .read(foodCategoriesControllerProvider)
        .visibleCategories
        .map((c) => c.name)
        .toList();
    expect(desc, ['Sauces', 'Frozen', 'Dairy', 'Bakery']);

    notifier.toggleNameSort();
    final ascAgain = c
        .read(foodCategoriesControllerProvider)
        .visibleCategories
        .map((c) => c.name)
        .toList();
    expect(ascAgain, asc);
  });

  test('duplicate or empty names fail locally (server answers 500)', () async {
    final c = _container(repo);
    final notifier = c.read(foodCategoriesControllerProvider.notifier);
    await notifier.load();

    await notifier.createCategory(
      const FoodCategoryCreate(name: ' dairy ', description: ''),
    );
    var state = c.read(foodCategoriesControllerProvider);
    expect(state.mutationStatus, FoodCategoryMutationStatus.failure);
    expect(
      (state.mutationError as ConflictException).code,
      kFoodCategoryDuplicateNameCode,
    );

    await notifier.updateCategory(
      '2',
      const FoodCategoryUpdate(name: '  ', description: ''),
    );
    state = c.read(foodCategoriesControllerProvider);
    expect(state.mutationError, isA<ValidationException>());

    // Renaming a category to its own name is not a duplicate.
    expect(state.isDuplicateName('Dairy', exceptId: '1'), isFalse);
    verifyNever(
      () => repo.createCategory(any(), cancelToken: any(named: 'cancelToken')),
    );
  });
}
