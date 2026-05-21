import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../food/models/food_models.dart';
import '../models/recipe_models.dart';

final recipesRepositoryProvider = Provider<RecipesRepository>((ref) {
  return RecipesRepository(ref.read(dioProvider));
});

class RecipesRepository {
  const RecipesRepository(this._dio);

  final Dio _dio;

  // ─── Recipes CRUD ─────────────────────────────────────────────────────────────

  Future<List<RecipeOutSummary>> fetchRecipes(RecipeQuery query) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.recipes,
        queryParameters: query.toQueryParameters(),
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipeOutSummary.fromJson)
        .toList(growable: false);
  }

  Future<RecipeOut> fetchRecipe(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.recipe(id)),
    );
    return RecipeOut.fromJson(response.data ?? const {});
  }

  Future<RecipeOut> createRecipe(RecipeCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipes,
        data: request.toJson(),
      ),
    );
    return RecipeOut.fromJson(response.data ?? const {});
  }

  Future<RecipeOut> updateRecipe(String id, RecipeUpdate request) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipe(id),
        data: request.toJson(),
      ),
    );
    return RecipeOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteRecipe(String id) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.recipe(id)));
  }

  // ─── Search ───────────────────────────────────────────────────────────────────

  Future<List<RecipeOutSummary>> searchRecipes(RecipeQuery query) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.recipeSearch,
        queryParameters: query.toQueryParameters(),
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipeOutSummary.fromJson)
        .toList(growable: false);
  }

  // ─── Import / Scrape ──────────────────────────────────────────────────────────

  Future<RecipeOut> importRecipe(RecipeImportRequest request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeImport,
        data: request.toJson(),
      ),
    );
    return RecipeOut.fromJson(response.data ?? const {});
  }

  Future<RecipeScrapeResponse> scrapeRecipe(String url) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeImport,
        data: {'url': url},
      ),
    );
    return RecipeScrapeResponse.fromJson(response.data ?? const {});
  }

  // ─── Ingredients ──────────────────────────────────────────────────────────────

  Future<List<RecipeIngredientOut>> fetchIngredients(String recipeId) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipeIngredients(recipeId)),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipeIngredientOut.fromJson)
        .toList(growable: false);
  }

  Future<RecipeIngredientOut> addIngredient(
    String recipeId,
    RecipeIngredientCreate request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeIngredients(recipeId),
        data: request.toJson(),
      ),
    );
    return RecipeIngredientOut.fromJson(response.data ?? const {});
  }

  Future<RecipeIngredientOut> updateIngredient(
    String recipeId,
    String ingredientId,
    RecipeIngredientUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipeIngredient(recipeId, ingredientId),
        data: request.toJson(),
      ),
    );
    return RecipeIngredientOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteIngredient(String recipeId, String ingredientId) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.recipeIngredient(recipeId, ingredientId),
      ),
    );
  }

  // ─── Steps ────────────────────────────────────────────────────────────────────

  Future<List<RecipeStepOut>> fetchSteps(String recipeId) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipeSteps(recipeId)),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipeStepOut.fromJson)
        .toList(growable: false);
  }

  Future<RecipeStepOut> createStep(
    String recipeId,
    RecipeStepCreate request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeSteps(recipeId),
        data: request.toJson(),
      ),
    );
    return RecipeStepOut.fromJson(response.data ?? const {});
  }

  Future<RecipeStepOut> updateStep(
    String recipeId,
    String stepId,
    RecipeStepUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipeStep(recipeId, stepId),
        data: request.toJson(),
      ),
    );
    return RecipeStepOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteStep(String recipeId, String stepId) async {
    await _guard(
      () => _dio.delete<void>(PantryApiPaths.recipeStep(recipeId, stepId)),
    );
  }

  Future<void> reorderSteps(String recipeId, List<String> stepIds) async {
    await _guard(
      () => _dio.put<void>(
        PantryApiPaths.recipeStepsReorder(recipeId),
        data: <String, dynamic>{'stepIds': stepIds},
      ),
    );
  }

  Future<RecipeStepOut> uploadStepPhoto(
    String recipeId,
    String stepId,
    FormData formData,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeStepPhoto(recipeId, stepId),
        data: formData,
      ),
    );
    return RecipeStepOut.fromJson(response.data ?? const {});
  }

  // ─── Photos ───────────────────────────────────────────────────────────────────

  Future<List<RecipePhotoOut>> fetchPhotos(String recipeId) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipePhotos(recipeId)),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipePhotoOut.fromJson)
        .toList(growable: false);
  }

  Future<RecipePhotoOut> uploadPhoto(
    String recipeId,
    FormData formData,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipePhotos(recipeId),
        data: formData,
      ),
    );
    return RecipePhotoOut.fromJson(response.data ?? const {});
  }

  Future<RecipePhotoOut> fetchPhoto(String recipeId, String photoId) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.recipePhoto(recipeId, photoId),
      ),
    );
    return RecipePhotoOut.fromJson(response.data ?? const {});
  }

  Future<RecipePhotoOut> updatePhoto(
    String recipeId,
    String photoId,
    RecipePhotoUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipePhoto(recipeId, photoId),
        data: request.toJson(),
      ),
    );
    return RecipePhotoOut.fromJson(response.data ?? const {});
  }

  Future<void> deletePhoto(String recipeId, String photoId) async {
    await _guard(
      () => _dio.delete<void>(PantryApiPaths.recipePhoto(recipeId, photoId)),
    );
  }

  Future<void> setPhotoCover(String recipeId, String photoId) async {
    await _guard(
      () => _dio.post<void>(
        PantryApiPaths.recipePhotoCover(recipeId, photoId),
        data: <String, dynamic>{},
      ),
    );
  }

  // ─── Tags ─────────────────────────────────────────────────────────────────────

  Future<List<TagOut>> fetchTags() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipeTags),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TagOut.fromJson)
        .toList(growable: false);
  }

  Future<TagOut> createTag(TagCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeTags,
        data: request.toJson(),
      ),
    );
    return TagOut.fromJson(response.data ?? const {});
  }

  Future<TagOut> fetchTag(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.recipeTag(id)),
    );
    return TagOut.fromJson(response.data ?? const {});
  }

  Future<TagOut> updateTag(String id, TagUpdate request) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipeTag(id),
        data: request.toJson(),
      ),
    );
    return TagOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTag(String id) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.recipeTag(id)));
  }

  Future<void> attachTag(String recipeId, String tagId) async {
    await _guard(
      () => _dio.post<void>(
        PantryApiPaths.recipeTagAttach(recipeId),
        data: {'tagId': tagId},
      ),
    );
  }

  Future<void> detachTag(String recipeId, String tagId) async {
    await _guard(
      () => _dio.delete<void>(PantryApiPaths.recipeTagDetach(recipeId, tagId)),
    );
  }

  // ─── Categories ───────────────────────────────────────────────────────────────

  Future<List<FoodCategoryOut>> fetchCategories() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipeCategories),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FoodCategoryOut.fromJson)
        .toList(growable: false);
  }

  Future<FoodCategoryOut> createCategory(FoodCategoryCreate request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeCategories,
        data: request.toJson(),
      ),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<FoodCategoryOut> fetchCategory(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.recipeCategory(id)),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<FoodCategoryOut> updateCategory(
    String id,
    FoodCategoryUpdate request,
  ) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipeCategory(id),
        data: request.toJson(),
      ),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteCategory(String id) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.recipeCategory(id)));
  }

  // ─── Favorites / Readiness / Related ─────────────────────────────────────────

  Future<RecipeOut> toggleFavorite(String id) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipeFavorite(id),
        data: <String, dynamic>{},
      ),
    );
    return RecipeOut.fromJson(response.data ?? const {});
  }

  Future<RecipeReadiness> fetchReadiness(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.recipeReadiness(id)),
    );
    return RecipeReadiness.fromJson(response.data ?? const {});
  }

  Future<List<RecipeOutSummary>> fetchRelated(String id) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipeRelated(id)),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipeOutSummary.fromJson)
        .toList(growable: false);
  }

  Future<void> linkRelated(String recipeId, String relatedId) async {
    await _guard(
      () => _dio.post<void>(
        PantryApiPaths.recipeRelatedLink(recipeId, relatedId),
        data: <String, dynamic>{},
      ),
    );
  }

  Future<void> unlinkRelated(String recipeId, String relatedId) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.recipeRelatedLink(recipeId, relatedId),
      ),
    );
  }

  // ─── Shopping ─────────────────────────────────────────────────────────────────

  Future<AddToListResponse> addToShoppingList(
    String id,
    AddToListRequest request,
  ) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeAddToShoppingList(id),
        data: request.toJson(),
      ),
    );
    return AddToListResponse.fromJson(response.data ?? const {});
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(
        error,
        error.stackTrace,
        '[RecipesRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
