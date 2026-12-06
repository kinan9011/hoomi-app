import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/recipes/data/meal_plan_repository.dart';
import 'package:hoomi_app/features/recipes/data/recipes_repository.dart';
import 'package:hoomi_app/features/recipes/models/recipe_models.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';

/// Records every request and answers from [handler].
class _Adapter implements HttpClientAdapter {
  _Adapter(this.handler);

  final Object? Function(RequestOptions options) handler;
  final List<RequestOptions> requests = [];

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    final data = handler(options);
    return ResponseBody.fromString(
      data == null ? '' : jsonEncode(data),
      data == null ? 204 : 200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

const _base = 'https://api.example.test';

Map<String, dynamic> _recipeJson({
  String id = 'r1',
  int servings = 2,
  String? coverPhotoId = 'p1',
}) => {
  'id': id,
  'name': 'Soup',
  'description': '',
  'servings': servings,
  'prepTime': 5,
  'cookTime': 10,
  'instructions': '',
  'imagePath': '',
  'sourceType': 'manual',
  'sourceName': null,
  'sourceUrl': null,
  'importedAt': null,
  'notes': null,
  'cuisine': 'Thai',
  'calories': 300,
  'nutrition': null,
  'createdAt': '2026-10-01T10:00:00Z',
  'updatedAt': '2026-10-01T10:00:00Z',
  'ingredientCount': 1,
  'ingredients': [
    {
      'id': 'i1',
      'name': 'Salt',
      'quantity': 1.5,
      'unit': 'tsp',
      'optional': false,
      'createdAt': '2026-10-01T10:00:00Z',
      'updatedAt': '2026-10-01T10:00:00Z',
      'availabilityStatus': 'unlinked',
      'availableQuantity': 0,
      'requiredQuantity': 1.5,
      'linkType': 'unlinked',
    },
  ],
  'tags': [
    {
      'id': 't1',
      'name': 'Quick',
      'recipeCount': 0,
      'createdAt': '2026-10-01T10:00:00Z',
    },
  ],
  'readiness': {
    'status': 'needs-linking',
    'coveragePercent': 0,
    'missingCount': 1,
    'requiredCount': 1,
    'availableCount': 0,
    'unlinkedCount': 1,
  },
  'steps': [
    {
      'id': 's1',
      'title': '',
      'body': 'Boil',
      'position': 0,
      'durationMinutes': 3,
      'imagePath': 'recipe-step-photos/g1/s1.jpg',
      'subSteps': <Object>[],
      'createdAt': '2026-10-01T10:00:00Z',
      'updatedAt': '2026-10-02T10:00:00Z',
    },
    {
      'id': 's2',
      'title': '',
      'body': 'Serve',
      'position': 1,
      'durationMinutes': 0,
      'imagePath': '',
      'subSteps': <Object>[],
      'createdAt': '2026-10-01T10:00:00Z',
      'updatedAt': '2026-10-01T10:00:00Z',
    },
  ],
  'totalStepTime': 3,
  'photos': [
    if (coverPhotoId != null)
      {
        'id': coverPhotoId,
        'filePath': 'recipes-gallery-photos/g1/$coverPhotoId.jpg',
        'fileUrl': '/recipes/photos/$coverPhotoId/file',
        'caption': null,
        'position': 0,
        'isCover': true,
        'createdAt': '2026-10-01T10:00:00Z',
      },
  ],
  'coverUrl': coverPhotoId == null
      ? null
      : '/recipes/photos/$coverPhotoId/file',
  'relatedRecipes': [
    {'id': 'r2', 'name': 'Bread', 'coverUrl': '/recipes/photos/p9/file'},
  ],
  'isFavorite': false,
};

void main() {
  late _Adapter adapter;
  late Dio dio;
  late RecipesRepository repo;

  void serve(Object? Function(RequestOptions o) handler) {
    adapter = _Adapter(handler);
    dio = Dio(BaseOptions(baseUrl: _base))..httpClientAdapter = adapter;
    repo = RecipesRepository(dio);
  }

  group('RecipeQuery', () {
    test('sends tags as a repeated param, trims q, omits empty values', () {
      const query = RecipeQuery(
        q: '  soup ',
        tag: ['Quick', ' ', 'Thai', 'Quick'],
        favorites: false,
        categoryId: '',
      );
      expect(query.toQueryParameters(), {
        'q': 'soup',
        'tag': ['Quick', 'Thai'],
      });
    });

    test('favorites=true is sent; cache key is order-independent', () {
      const a = RecipeQuery(favorites: true, tag: ['b', 'a']);
      const b = RecipeQuery(favorites: true, tag: ['a', 'b']);
      expect(a.toQueryParameters()['favorites'], isTrue);
      expect(a.cacheKey, b.cacheKey);
      expect(a, b);
      expect(const RecipeQuery(q: ' '), const RecipeQuery());
    });

    test('sort and paging are sent; the default name sort is omitted', () {
      const query = RecipeQuery(sort: RecipeQuery.sortName);
      expect(query.toQueryParameters(), isEmpty);
      expect(
        const RecipeQuery(
          q: 'x',
          sort: RecipeQuery.sortUpdated,
        ).withPage(2, 50).toQueryParameters(),
        {'q': 'x', 'sort': 'updated', 'page': 2, 'pageSize': 50},
      );
      expect(
        const RecipeQuery().withPage(1, 50).cacheKey,
        isNot(const RecipeQuery().withPage(2, 50).cacheKey),
      );
    });

    test('a paged response envelope is unwrapped', () async {
      serve(
        (_) => {
          'page': 1,
          'pageSize': 50,
          'total': 1,
          'items': [_recipeJson()],
        },
      );
      final list = await repo.fetchRecipes(const RecipeQuery().withPage(1, 50));
      expect(list.single.id, 'r1');
      expect(adapter.requests.single.uri.queryParameters, {
        'page': '1',
        'pageSize': '50',
      });
    });

    test('Dio encodes the tag list as tag=a&tag=b', () async {
      serve((_) => <Object>[]);
      await repo.fetchRecipes(const RecipeQuery(tag: ['Quick', 'Thai']));
      final uri = adapter.requests.single.uri.toString();
      expect(uri, contains('tag=Quick&tag=Thai'));
      expect(uri, isNot(contains('%2C')));
    });
  });

  group('media URLs', () {
    test(
      'detail cover, gallery, related and step URLs become absolute',
      () async {
        serve((_) => _recipeJson());
        final recipe = await repo.fetchRecipe('r1');

        expect(recipe.coverUrl, '$_base/api/v1/recipes/photos/p1/file');
        expect(
          recipe.photos.single.fileUrl,
          '$_base/api/v1/recipes/photos/p1/file',
        );
        expect(
          recipe.relatedRecipes.single.coverUrl,
          '$_base/api/v1/recipes/photos/p9/file',
        );
        final stepVersion = DateTime.parse(
          '2026-10-02T10:00:00Z',
        ).millisecondsSinceEpoch;
        expect(
          recipe.steps.first.imagePath,
          '$_base/api/v1/recipes/steps/s1/photo?v=$stepVersion',
        );
        expect(recipe.steps.last.imagePath, isEmpty);
      },
    );

    test('list summaries get absolute cover URLs; null stays null', () async {
      serve((_) => [_recipeJson(), _recipeJson(id: 'r3', coverPhotoId: null)]);
      final list = await repo.fetchRecipes(const RecipeQuery());
      expect(list.first.coverUrl, '$_base/api/v1/recipes/photos/p1/file');
      expect(list.first.readiness?.status, RecipeReadinessStatus.needsLinking);
      expect(list.last.coverUrl, isNull);
    });

    test('normalisation is idempotent for absolute URLs', () {
      serve((_) => null);
      const url = 'https://cdn.example.test/x.jpg';
      expect(repo.absoluteMediaUrl(url), url);
      expect(
        repo.absoluteMediaUrl('/api/v1/recipes/photos/a/file'),
        '$_base/api/v1/recipes/photos/a/file',
      );
      expect(repo.photoFileUrl('a'), '$_base/api/v1/recipes/photos/a/file');
    });

    test(
      'server URLs already carrying /api/v1 are not prefixed twice',
      () async {
        serve(
          (_) => {
            ..._recipeJson(),
            'coverUrl': '/api/v1/recipes/photos/p1/file',
            'relatedRecipes': [
              {
                'id': 'r2',
                'name': 'Bread',
                'coverUrl': '/api/v1/recipes/photos/p9/file',
              },
            ],
          },
        );
        final recipe = await repo.fetchRecipe('r1');
        expect(recipe.coverUrl, '$_base/api/v1/recipes/photos/p1/file');
        expect(
          recipe.relatedRecipes.single.coverUrl,
          '$_base/api/v1/recipes/photos/p9/file',
        );
      },
    );
  });

  group('writes', () {
    test('reorderIngredients PUTs every id in the new order', () async {
      serve((_) => null);
      await repo.reorderIngredients('r1', ['i2', 'i1']);
      final request = adapter.requests.single;
      expect(request.method, 'PUT');
      expect(request.path, '/api/v1/recipes/r1/ingredients/reorder');
      expect(request.data, {
        'ingredientIds': ['i2', 'i1'],
      });
    });

    test('create without servings sends the default (not 0)', () async {
      serve((_) => _recipeJson());
      await repo.createRecipe(const RecipeCreate(name: 'Soup'));
      final body = adapter.requests.single.data as Map<String, dynamic>;
      expect(body['servings'], RecipesRepository.defaultServings);
    });

    test(
      'update without servings keeps the current servings (PUT replaces all)',
      () async {
        serve((o) => _recipeJson(servings: 6));
        await repo.updateRecipe(
          'r1',
          const RecipeUpdate(name: 'Soup', description: ''),
        );
        expect(adapter.requests.map((r) => r.method), ['GET', 'PUT']);
        final body = adapter.requests.last.data as Map<String, dynamic>;
        expect(body['servings'], 6);
        // Nullable fields are sent explicitly (null clears server-side).
        expect(body.containsKey('categoryId'), isTrue);
      },
    );

    test(
      'duplicate posts to /duplicate with photos and a trimmed name',
      () async {
        serve((_) => _recipeJson(id: 'r2'));
        final copy = await repo.duplicateRecipe('r1', name: '  Soup 2 ');
        final request = adapter.requests.single;
        expect(request.method, 'POST');
        expect(request.uri.path, '/api/v1/recipes/r1/duplicate');
        expect(request.uri.queryParameters, {
          'photos': 'true',
          'name': 'Soup 2',
        });
        expect(copy.id, 'r2');
        expect(copy.coverUrl, '$_base/api/v1/recipes/photos/p1/file');
      },
    );

    test('update with servings does not pre-fetch', () async {
      serve((o) => _recipeJson());
      await repo.updateRecipe(
        'r1',
        const RecipeUpdate(name: 'Soup', description: '', servings: 3),
      );
      expect(adapter.requests.map((r) => r.method), ['PUT']);
    });

    test('ingredient update sends nil UUIDs to clear links', () async {
      serve((_) => (_recipeJson()['ingredients'] as List).first);
      await repo.updateIngredient(
        'i1',
        const RecipeIngredientUpdate(
          name: 'Salt',
          quantity: 1,
          unit: '',
          optional: false,
          foodItemId: null,
          suppliesItemId: '',
        ),
      );
      final body = adapter.requests.single.data as Map<String, dynamic>;
      expect(body['foodItemId'], RecipesRepository.nilUuid);
      expect(body['suppliesItemId'], RecipesRepository.nilUuid);
      expect(body['unit'], 'pieces');
      expect(adapter.requests.single.path, '/api/v1/recipes/ingredients/i1');
    });

    test('ingredient update keeps a set link', () async {
      serve((_) => (_recipeJson()['ingredients'] as List).first);
      await repo.updateIngredient(
        'i1',
        const RecipeIngredientUpdate(
          name: 'Salt',
          quantity: 1,
          unit: 'tsp',
          optional: false,
          foodItemId: 'f1',
        ),
      );
      final body = adapter.requests.single.data as Map<String, dynamic>;
      expect(body['foodItemId'], 'f1');
      expect(body['suppliesItemId'], RecipesRepository.nilUuid);
    });

    test('ingredient create drops empty link ids and fixes unit', () async {
      serve((_) => (_recipeJson()['ingredients'] as List).first);
      await repo.addIngredient(
        'r1',
        const RecipeIngredientCreate(
          name: 'Salt',
          quantity: 1,
          unit: 'Teaspoon',
          optional: false,
          foodItemId: ' ',
        ),
      );
      final body = adapter.requests.single.data as Map<String, dynamic>;
      expect(body['foodItemId'], isNull);
      expect(body['unit'], 'tsp');
    });

    test('fetchIngredients uses GET /recipes/{id}/ingredients', () async {
      serve((_) => _recipeJson()['ingredients']);
      final ingredients = await repo.fetchIngredients('r1');
      expect(ingredients.single.id, 'i1');
      expect(adapter.requests.single.method, 'GET');
      expect(adapter.requests.single.path, '/api/v1/recipes/r1/ingredients');
    });

    test(
      'add-to-list body is normalised to what the backend accepts',
      () async {
        serve((_) => {'created': <Object>[], 'skipped': <Object>[]});
        await repo.addToShoppingList(
          'r1',
          const AddToListRequest(
            shoppingListId: 'l1',
            servings: 2,
            mode: '',
            ingredientSelections: [
              IngredientSelection(
                ingredientId: 'i1',
                include: true,
                quantity: 2,
              ),
              IngredientSelection(
                ingredientId: 'i2',
                include: false,
                quantity: 5,
              ),
              IngredientSelection(
                ingredientId: 'i1',
                include: true,
                quantity: -1,
              ),
              IngredientSelection(
                ingredientId: ' ',
                include: true,
                quantity: 1,
              ),
            ],
          ),
        );
        final body = adapter.requests.single.data as Map<String, dynamic>;
        expect(body['mode'], 'selected');
        expect(body['ingredientSelections'], [
          {'ingredientId': 'i2', 'include': false, 'quantity': 0},
          {'ingredientId': 'i1', 'include': true, 'quantity': 0},
        ]);
      },
    );
  });

  group('MealPlanRepository', () {
    test('dates are zero-padded YYYY-MM-DD; invalid dates are rejected', () {
      expect(MealPlanRepository.normalizeDate('2026-1-5'), '2026-01-05');
      expect(
        MealPlanRepository.normalizeDate('2026-10-12T08:00:00Z'),
        '2026-10-12',
      );
      expect(
        () => MealPlanRepository.normalizeDate('2026-02-30'),
        throwsA(isA<ValidationException>()),
      );
      expect(
        () => MealPlanRepository.normalizeDate(''),
        throwsA(isA<ValidationException>()),
      );
    });

    test('create sends a normalised date and drops blank notes', () async {
      final adapter = _Adapter(
        (_) => {
          'id': 'm1',
          'recipeId': 'r1',
          'recipeName': 'Soup',
          'coverUrl': '/recipes/photos/p1/file',
          'plannedDate': '2026-10-05',
          'mealSlot': 'dinner',
          'notes': null,
        },
      );
      final mealRepo = MealPlanRepository(
        Dio(BaseOptions(baseUrl: _base))..httpClientAdapter = adapter,
      );
      final created = await mealRepo.createMealPlan(
        const MealPlanCreate(
          recipeId: 'r1',
          plannedDate: '2026-10-5',
          mealSlot: MealSlot.dinner,
          notes: '  ',
        ),
      );
      final body = adapter.requests.single.data as Map<String, dynamic>;
      expect(body['plannedDate'], '2026-10-05');
      expect(body['notes'], isNull);
      expect(body['mealSlot'], 'dinner');
      expect(created.coverUrl, '$_base/api/v1/recipes/photos/p1/file');
    });

    test(
      'update is one PUT on the same id with date, slot and servings',
      () async {
        final adapter = _Adapter(
          (_) => {
            'id': 'm1',
            'recipeId': 'r1',
            'recipeName': 'Soup',
            'coverUrl': '/api/v1/recipes/photos/p1/file',
            'plannedDate': '2026-10-06',
            'mealSlot': 'lunch',
            'notes': 'leftovers',
            'servings': 3,
            'recipeServings': 2,
          },
        );
        final mealRepo = MealPlanRepository(
          Dio(BaseOptions(baseUrl: _base))..httpClientAdapter = adapter,
        );
        final updated = await mealRepo.updateMealPlan(
          'm1',
          const MealPlanUpdate(
            plannedDate: '2026-10-6',
            mealSlot: MealSlot.lunch,
            notes: ' leftovers ',
            servings: 3,
          ),
        );
        final request = adapter.requests.single;
        expect(request.method, 'PUT');
        expect(request.uri.path, '/api/v1/meal-plans/m1');
        final body = request.data as Map<String, dynamic>;
        expect(body['plannedDate'], '2026-10-06');
        expect(body['mealSlot'], 'lunch');
        expect(body['notes'], 'leftovers');
        expect(body['servings'], 3);
        expect(updated.id, 'm1');
        expect(updated.servings, 3);
        expect(updated.recipeServings, 2);
        expect(updated.coverUrl, '$_base/api/v1/recipes/photos/p1/file');
      },
    );
  });
}
