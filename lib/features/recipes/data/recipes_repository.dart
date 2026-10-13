import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../../core/pantry/pantry_enums.dart';
import '../../food/models/food_models.dart';
import '../models/recipe_models.dart';

final recipesRepositoryProvider = Provider<RecipesRepository>((ref) {
  return RecipesRepository(ref.watch(dioProvider));
});

class RecipesRepository {
  const RecipesRepository(this._dio);

  final Dio _dio;

  /// Servings used when a create omits them; 2, like the web app. The
  /// backend's `servings` column defaults to 4, but a JSON `null` decodes to
  /// Go's `0` and is written as-is, which later makes add-to-list fail with
  /// 422 ("recipe has invalid servings value").
  static const int defaultServings = 2;

  /// `uuid.Nil`: the only way to *clear* an ingredient's food/supplies link.
  /// The backend leaves the link untouched when the field is `null`.
  static const String nilUuid = '00000000-0000-0000-0000-000000000000';

  // ─── Recipes CRUD ─────────────────────────────────────────────────────────────

  /// `GET /recipes` returns the light `RecipeListOut` rows (no ingredients,
  /// steps or photos), as a plain array, or as a `{page, pageSize, total,
  /// items}` envelope when [RecipeQuery.page]/[RecipeQuery.pageSize] is set.
  /// A page shorter than `pageSize` is the last one.
  Future<List<RecipeOutSummary>> fetchRecipes(
    RecipeQuery query, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<Object>(
        PantryApiPaths.recipes,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final body = response.data;
    final data = switch (body) {
      final List<dynamic> list => list,
      {'items': final List<dynamic> items} => items,
      _ => const <dynamic>[],
    };
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipeOutSummary.fromJson)
        .map(_normalizeSummary)
        .toList(growable: false);
  }

  Future<RecipeOut> fetchRecipe(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.recipe(id),
        cancelToken: cancelToken,
      ),
    );
    return _recipeFrom(response.data);
  }

  Future<RecipeOut> createRecipe(
    RecipeCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipes,
        data: _createWithDefaults(request).toJson(),
        cancelToken: cancelToken,
      ),
    );
    return _recipeFrom(response.data);
  }

  /// `PUT /recipes/{id}` replaces **every** field of `repo.RecipeUpdate`:
  /// a `null` categoryId / notes / cuisine / calories / nutrition clears it,
  /// a `null` description / instructions becomes `""` and a `null`
  /// prepTime / cookTime becomes `0`. Callers must therefore send the full
  /// recipe (as the edit form and notes editor do). The one field that can
  /// not be cleared is `servings` (it must stay > 0), so a missing value is
  /// filled from the current recipe instead of being zeroed.
  Future<RecipeOut> updateRecipe(
    String id,
    RecipeUpdate request, {
    CancelToken? cancelToken,
  }) async {
    var body = request;
    if ((request.servings ?? 0) <= 0) {
      final current = await fetchRecipe(id, cancelToken: cancelToken);
      body = request.copyWith(
        servings: current.servings > 0 ? current.servings : defaultServings,
      );
    }
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.recipe(id),
        data: body.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return _recipeFrom(response.data);
  }

  Future<void> deleteRecipe(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.recipe(id),
        cancelToken: cancelToken,
      ),
    );
  }

  /// `POST /recipes/{id}/duplicate`: copies ingredients, steps, tags and
  /// (with [photos]) the photos into a new recipe named [name] (server
  /// default "`<name> (copy)`"). Favorite, links and meal plans are not copied.
  Future<RecipeOut> duplicateRecipe(
    String id, {
    String? name,
    bool photos = true,
    CancelToken? cancelToken,
  }) async {
    final trimmed = name?.trim();
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '${PantryApiPaths.recipe(id)}/duplicate',
        queryParameters: {
          'photos': photos,
          if (trimmed != null && trimmed.isNotEmpty) 'name': trimmed,
        },
        cancelToken: cancelToken,
      ),
    );
    return _recipeFrom(response.data);
  }

  // ─── Import / Scrape ──────────────────────────────────────────────────────────

  Future<RecipeOut> importRecipe(
    RecipeImportRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeImport,
        data: request
            .copyWith(
              recipe: _createWithDefaults(request.recipe),
              ingredients: request.ingredients
                  ?.map((i) => i.copyWith(unit: normalizeUnit(i.unit)))
                  .toList(growable: false),
            )
            .toJson(),
        cancelToken: cancelToken,
      ),
    );
    return _recipeFrom(response.data);
  }

  Future<RecipeScrapeResponse> scrapeRecipe(
    String url, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeScrape,
        data: {'url': url},
        cancelToken: cancelToken,
      ),
    );
    return RecipeScrapeResponse.fromJson(response.data ?? const {});
  }

  // ─── Ingredients ──────────────────────────────────────────────────────────────

  /// `GET /recipes/{id}/ingredients`, with availability (404 for a recipe
  /// of another group).
  Future<List<RecipeIngredientOut>> fetchIngredients(
    String recipeId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.recipeIngredients(recipeId),
        cancelToken: cancelToken,
      ),
    );
    return (response.data ?? const <dynamic>[])
        .whereType<Map<String, dynamic>>()
        .map(RecipeIngredientOut.fromJson)
        .toList(growable: false);
  }

  Future<RecipeIngredientOut> addIngredient(
    String recipeId,
    RecipeIngredientCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeIngredients(recipeId),
        data: request
            .copyWith(
              unit: normalizeUnit(request.unit),
              foodItemId: _idOrNull(request.foodItemId),
              suppliesItemId: _idOrNull(request.suppliesItemId),
            )
            .toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecipeIngredientOut.fromJson(response.data ?? const {});
  }

  /// `PUT /recipes/ingredients/{id}` replaces name, quantity, unit and
  /// optional, but treats a `null` link id as "leave unchanged". The update
  /// model carries the full link state (null = not linked), so null ids are
  /// sent as [nilUuid], which is how the backend clears a link.
  Future<RecipeIngredientOut> updateIngredient(
    String ingredientId,
    RecipeIngredientUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final body = request.copyWith(
      unit: normalizeUnit(request.unit),
      foodItemId: _idOrNull(request.foodItemId) ?? nilUuid,
      suppliesItemId: _idOrNull(request.suppliesItemId) ?? nilUuid,
    );
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.recipeIngredient(ingredientId),
        data: body.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecipeIngredientOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteIngredient(
    String ingredientId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.recipeIngredient(ingredientId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Steps ────────────────────────────────────────────────────────────────────

  Future<List<RecipeStepOut>> fetchSteps(
    String recipeId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.recipeSteps(recipeId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipeStepOut.fromJson)
        .map(_normalizeStep)
        .toList(growable: false);
  }

  Future<RecipeStepOut> createStep(
    String recipeId,
    RecipeStepCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeSteps(recipeId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return _normalizeStep(RecipeStepOut.fromJson(response.data ?? const {}));
  }

  Future<RecipeStepOut> updateStep(
    String stepId,
    RecipeStepUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.recipeStep(stepId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return _normalizeStep(RecipeStepOut.fromJson(response.data ?? const {}));
  }

  Future<void> deleteStep(String stepId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.recipeStep(stepId),
        cancelToken: cancelToken,
      ),
    );
  }

  /// PUT /recipes/{id}/ingredients/reorder with every ingredient id in the
  /// new order (422 when the list doesn't match the recipe's ingredients).
  Future<void> reorderIngredients(
    String recipeId,
    List<String> ingredientIds, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        PantryApiPaths.recipeIngredientsReorder(recipeId),
        data: <String, dynamic>{'ingredientIds': ingredientIds},
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> reorderSteps(
    String recipeId,
    List<String> stepIds, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        PantryApiPaths.recipeStepsReorder(recipeId),
        data: <String, dynamic>{'stepIds': stepIds},
        cancelToken: cancelToken,
      ),
    );
  }

  Future<RecipeStepOut> uploadStepPhoto(
    String stepId,
    FormData formData, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeStepPhoto(stepId),
        data: formData,
        cancelToken: cancelToken,
      ),
    );
    return _normalizeStep(RecipeStepOut.fromJson(response.data ?? const {}));
  }

  // ─── Photos ───────────────────────────────────────────────────────────────────

  Future<List<RecipePhotoOut>> fetchPhotos(
    String recipeId, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.recipePhotos(recipeId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipePhotoOut.fromJson)
        .map(_normalizePhoto)
        .toList(growable: false);
  }

  Future<RecipePhotoOut> uploadPhoto(
    String recipeId,
    FormData formData, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipePhotos(recipeId),
        data: formData,
        cancelToken: cancelToken,
      ),
    );
    return _normalizePhoto(RecipePhotoOut.fromJson(response.data ?? const {}));
  }

  /// Absolute photo file URL (no network call). Backend serves via
  /// `GET /api/v1/recipes/photos/{id}/file`.
  String photoFileUrl(String photoId) =>
      '$_baseUrl${PantryApiPaths.recipePhotoFile(photoId)}';

  Future<RecipePhotoOut> updatePhoto(
    String photoId,
    RecipePhotoUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.recipePhoto(photoId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return _normalizePhoto(RecipePhotoOut.fromJson(response.data ?? const {}));
  }

  Future<void> deletePhoto(String photoId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.recipePhoto(photoId),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> setPhotoCover(String photoId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.put<void>(
        PantryApiPaths.recipePhotoCover(photoId),
        data: <String, dynamic>{},
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> reorderPhotos(
    String recipeId,
    List<String> photoIds, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.put<void>(
        PantryApiPaths.recipePhotosReorder(recipeId),
        data: <String, dynamic>{'photoIds': photoIds},
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Tags ─────────────────────────────────────────────────────────────────────

  Future<List<TagOut>> fetchTags({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.recipeTags,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TagOut.fromJson)
        .toList(growable: false);
  }

  Future<TagOut> createTag(
    TagCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeTags,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TagOut.fromJson(response.data ?? const {});
  }

  Future<TagOut> updateTag(
    String id,
    TagUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.recipeTag(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TagOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTag(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.recipeTag(id),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> attachTag(
    String recipeId,
    String tagId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        PantryApiPaths.recipeTagAttach(recipeId, tagId),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> detachTag(
    String recipeId,
    String tagId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.recipeTagDetach(recipeId, tagId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Categories (food module, recipe-scoped) ─────────────────────────────────

  Future<List<FoodCategoryOut>> fetchCategories({
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.foodCategories,
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FoodCategoryOut.fromJson)
        .toList(growable: false);
  }

  Future<FoodCategoryOut> createCategory(
    FoodCategoryCreate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.foodCategories,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<FoodCategoryOut> updateCategory(
    String id,
    FoodCategoryUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.put<Map<String, dynamic>>(
        PantryApiPaths.foodCategory(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.foodCategory(id),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Favorites / Links ───────────────────────────────────────────────────────

  Future<RecipeOut> toggleFavorite(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipeFavorite(id),
        data: <String, dynamic>{},
        cancelToken: cancelToken,
      ),
    );
    return _recipeFrom(response.data);
  }

  Future<void> linkRelated(
    String recipeId,
    String targetId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.post<void>(
        PantryApiPaths.recipeLinkAdd(recipeId, targetId),
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> unlinkRelated(
    String recipeId,
    String targetId, {
    CancelToken? cancelToken,
  }) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.recipeLinkRemove(recipeId, targetId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Shopping ─────────────────────────────────────────────────────────────────

  Future<AddToListResponse> addToShoppingList(
    String id,
    AddToListRequest request, {
    CancelToken? cancelToken,
  }) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeAddToShoppingList(id),
        data: normalizeAddToListRequest(request).toJson(),
        cancelToken: cancelToken,
      ),
    );
    return AddToListResponse.fromJson(response.data ?? const {});
  }

  // ─── Request normalisation ──────────────────────────────────────────────────

  /// Maps any unit spelling to one of the 21 backend `recipe_ingredient.unit`
  /// enum values (an unknown or empty unit becomes `pieces`, the schema
  /// default). An invalid unit otherwise fails the whole write, and for an
  /// import rolls back the entire recipe.
  static String normalizeUnit(String unit) =>
      PantryUnit.fromJson(unit).toJson();

  /// Makes an add-to-list body acceptable to the backend, which rejects with
  /// 400: an empty or duplicated ingredientId, a negative quantity, and a
  /// quantity override on an excluded ingredient. Duplicates keep the last
  /// selection. A quantity override is the absolute amount to buy (it is not
  /// scaled by servings) and is rounded up to a whole number server-side.
  static AddToListRequest normalizeAddToListRequest(AddToListRequest request) {
    final byId = <String, IngredientSelection>{};
    for (final selection in request.ingredientSelections) {
      final id = selection.ingredientId.trim();
      if (id.isEmpty) continue;
      final qty = selection.quantity;
      final validQty = selection.include && qty.isFinite && qty > 0 ? qty : 0;
      byId.remove(id);
      byId[id] = selection.copyWith(ingredientId: id, quantity: validQty);
    }
    final mode = request.mode.trim();
    return request.copyWith(
      mode: mode.isEmpty ? 'selected' : mode,
      ingredientSelections: byId.values.toList(growable: false),
    );
  }

  RecipeCreate _createWithDefaults(RecipeCreate request) =>
      (request.servings ?? 0) > 0
      ? request
      : request.copyWith(servings: defaultServings);

  static String? _idOrNull(String? id) {
    final trimmed = id?.trim();
    if (trimmed == null || trimmed.isEmpty || trimmed == nilUuid) return null;
    return trimmed;
  }

  // ─── Media URL normalisation ────────────────────────────────────────────────
  //
  // The backend returns photo URLs relative to the server root
  // (`/api/v1/recipes/photos/{id}/file`; older servers omitted `/api/v1`),
  // and a step's `imagePath` is a storage path
  // (`recipe-step-photos/<gid>/<id>.jpg`), not a URL. Image widgets need
  // absolute URLs, so responses are rewritten here, once.

  String get _baseUrl {
    var base = _dio.options.baseUrl;
    while (base.endsWith('/')) {
      base = base.substring(0, base.length - 1);
    }
    return base;
  }

  /// Absolute URL for a backend media path. Idempotent: absolute URLs (for
  /// example from the offline cache) are returned unchanged.
  String absoluteMediaUrl(String url) {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return trimmed;
    final lower = trimmed.toLowerCase();
    if (lower.startsWith('http://') || lower.startsWith('https://')) {
      return trimmed;
    }
    final path = trimmed.startsWith('/') ? trimmed : '/$trimmed';
    final apiPath = path.startsWith('/api/') ? path : '/api/v1$path';
    return '$_baseUrl$apiPath';
  }

  String? _absoluteOrNull(String? url) {
    if (url == null || url.trim().isEmpty) return null;
    return absoluteMediaUrl(url);
  }

  RecipeOut _recipeFrom(Map<String, dynamic>? json) =>
      _normalizeRecipe(RecipeOut.fromJson(json ?? const {}));

  RecipeOut _normalizeRecipe(RecipeOut recipe) => recipe.copyWith(
    coverUrl: _absoluteOrNull(recipe.coverUrl),
    photos: recipe.photos.map(_normalizePhoto).toList(growable: false),
    steps: recipe.steps.map(_normalizeStep).toList(growable: false),
    relatedRecipes: recipe.relatedRecipes
        .map(_normalizeSummary)
        .toList(growable: false),
  );

  RecipeOutSummary _normalizeSummary(RecipeOutSummary summary) =>
      summary.copyWith(coverUrl: _absoluteOrNull(summary.coverUrl));

  RecipePhotoOut _normalizePhoto(RecipePhotoOut photo) =>
      photo.copyWith(fileUrl: absoluteMediaUrl(photo.fileUrl));

  /// Rewrites a step's storage path to its served URL
  /// (`GET /recipes/steps/{id}/photo`). The URL is the same for every upload
  /// of that step, so `updatedAt` is appended to bust image caches after a
  /// replace.
  RecipeStepOut _normalizeStep(RecipeStepOut step) {
    final path = step.imagePath.trim();
    if (path.isEmpty) return step;
    final lower = path.toLowerCase();
    if (lower.startsWith('http://') || lower.startsWith('https://')) {
      return step;
    }
    final version = step.updatedAt?.millisecondsSinceEpoch;
    final url = absoluteMediaUrl(PantryApiPaths.recipeStepPhoto(step.id));
    return step.copyWith(imagePath: version == null ? url : '$url?v=$version');
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(error, error.stackTrace, '[RecipesRepository] request failed');
      throw ApiErrorMapper.map(error);
    }
  }
}
