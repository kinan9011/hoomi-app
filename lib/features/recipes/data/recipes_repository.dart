import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/pantry_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../../food/models/food_models.dart';
import '../models/recipe_models.dart';

final recipesRepositoryProvider = Provider<RecipesRepository>((ref) {
  return RecipesRepository(ref.watch(dioProvider));
});

class RecipesRepository {
  const RecipesRepository(this._dio);

  final Dio _dio;

  // ─── Recipes CRUD ─────────────────────────────────────────────────────────────

  Future<List<RecipeOutSummary>> fetchRecipes(RecipeQuery query, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.recipes,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipeOutSummary.fromJson)
        .toList(growable: false);
  }

  Future<RecipeOut> fetchRecipe(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.recipe(id), cancelToken: cancelToken)
    );
    return RecipeOut.fromJson(response.data ?? const {});
  }

  Future<RecipeOut> createRecipe(RecipeCreate request, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipes,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecipeOut.fromJson(response.data ?? const {});
  }

  Future<RecipeOut> updateRecipe(String id, RecipeUpdate request, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipe(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecipeOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteRecipe(String id, {CancelToken? cancelToken}) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.recipe(id), cancelToken: cancelToken));
  }

  // ─── Search ───────────────────────────────────────────────────────────────────

  Future<List<RecipeOutSummary>> searchRecipes(RecipeQuery query, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(
        PantryApiPaths.recipeSearch,
        queryParameters: query.toQueryParameters(),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipeOutSummary.fromJson)
        .toList(growable: false);
  }

  // ─── Import / Scrape ──────────────────────────────────────────────────────────

  Future<RecipeOut> importRecipe(RecipeImportRequest request, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeImport,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecipeOut.fromJson(response.data ?? const {});
  }

  Future<RecipeScrapeResponse> scrapeRecipe(String url, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeImport,
        data: {'url': url},
        cancelToken: cancelToken,
      ),
    );
    return RecipeScrapeResponse.fromJson(response.data ?? const {});
  }

  // ─── Ingredients ──────────────────────────────────────────────────────────────

  Future<List<RecipeIngredientOut>> fetchIngredients(String recipeId, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipeIngredients(recipeId), cancelToken: cancelToken)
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
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeIngredients(recipeId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecipeIngredientOut.fromJson(response.data ?? const {});
  }

  Future<RecipeIngredientOut> updateIngredient(
    String recipeId,
    String ingredientId,
    RecipeIngredientUpdate request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipeIngredient(recipeId, ingredientId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecipeIngredientOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteIngredient(String recipeId, String ingredientId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.recipeIngredient(recipeId, ingredientId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Steps ────────────────────────────────────────────────────────────────────

  Future<List<RecipeStepOut>> fetchSteps(String recipeId, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipeSteps(recipeId), cancelToken: cancelToken)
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
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeSteps(recipeId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecipeStepOut.fromJson(response.data ?? const {});
  }

  Future<RecipeStepOut> updateStep(
    String recipeId,
    String stepId,
    RecipeStepUpdate request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipeStep(recipeId, stepId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecipeStepOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteStep(String recipeId, String stepId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(PantryApiPaths.recipeStep(recipeId, stepId), cancelToken: cancelToken)
    );
  }

  Future<void> reorderSteps(String recipeId, List<String> stepIds, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.put<void>(
        PantryApiPaths.recipeStepsReorder(recipeId),
        data: <String, dynamic>{'stepIds': stepIds},
        cancelToken: cancelToken,
      ),
    );
  }

  Future<RecipeStepOut> uploadStepPhoto(
    String recipeId,
    String stepId,
    FormData formData,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeStepPhoto(recipeId, stepId),
        data: formData,
        cancelToken: cancelToken,
      ),
    );
    return RecipeStepOut.fromJson(response.data ?? const {});
  }

  // ─── Photos ───────────────────────────────────────────────────────────────────

  Future<List<RecipePhotoOut>> fetchPhotos(String recipeId, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipePhotos(recipeId), cancelToken: cancelToken)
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
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipePhotos(recipeId),
        data: formData,
        cancelToken: cancelToken,
      ),
    );
    return RecipePhotoOut.fromJson(response.data ?? const {});
  }

  Future<RecipePhotoOut> fetchPhoto(String recipeId, String photoId, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        PantryApiPaths.recipePhoto(recipeId, photoId),
        cancelToken: cancelToken,
      ),
    );
    return RecipePhotoOut.fromJson(response.data ?? const {});
  }

  Future<RecipePhotoOut> updatePhoto(
    String recipeId,
    String photoId,
    RecipePhotoUpdate request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipePhoto(recipeId, photoId),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return RecipePhotoOut.fromJson(response.data ?? const {});
  }

  Future<void> deletePhoto(String recipeId, String photoId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(PantryApiPaths.recipePhoto(recipeId, photoId), cancelToken: cancelToken)
    );
  }

  Future<void> setPhotoCover(String recipeId, String photoId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        PantryApiPaths.recipePhotoCover(recipeId, photoId),
        data: <String, dynamic>{},
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> reorderPhotos(String recipeId, List<String> photoIds, {CancelToken? cancelToken}) async {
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
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipeTags, cancelToken: cancelToken)
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(TagOut.fromJson)
        .toList(growable: false);
  }

  Future<TagOut> createTag(TagCreate request, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeTags,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TagOut.fromJson(response.data ?? const {});
  }

  Future<TagOut> fetchTag(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.recipeTag(id), cancelToken: cancelToken)
    );
    return TagOut.fromJson(response.data ?? const {});
  }

  Future<TagOut> updateTag(String id, TagUpdate request, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipeTag(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return TagOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteTag(String id, {CancelToken? cancelToken}) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.recipeTag(id), cancelToken: cancelToken));
  }

  Future<void> attachTag(String recipeId, String tagId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        PantryApiPaths.recipeTagAttach(recipeId),
        data: {'tagId': tagId},
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> detachTag(String recipeId, String tagId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(PantryApiPaths.recipeTagDetach(recipeId, tagId), cancelToken: cancelToken)
    );
  }

  // ─── Categories ───────────────────────────────────────────────────────────────

  Future<List<FoodCategoryOut>> fetchCategories({CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipeCategories, cancelToken: cancelToken)
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FoodCategoryOut.fromJson)
        .toList(growable: false);
  }

  Future<FoodCategoryOut> createCategory(FoodCategoryCreate request, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeCategories,
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<FoodCategoryOut> fetchCategory(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.recipeCategory(id), cancelToken: cancelToken)
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<FoodCategoryOut> updateCategory(
    String id,
    FoodCategoryUpdate request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipeCategory(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return FoodCategoryOut.fromJson(response.data ?? const {});
  }

  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) async {
    await _guard(() => _dio.delete<void>(PantryApiPaths.recipeCategory(id), cancelToken: cancelToken));
  }

  // ─── Favorites / Readiness / Related ─────────────────────────────────────────

  Future<RecipeOut> toggleFavorite(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.patch<Map<String, dynamic>>(
        PantryApiPaths.recipeFavorite(id),
        data: <String, dynamic>{},
        cancelToken: cancelToken,
      ),
    );
    return RecipeOut.fromJson(response.data ?? const {});
  }

  Future<RecipeReadiness> fetchReadiness(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PantryApiPaths.recipeReadiness(id), cancelToken: cancelToken)
    );
    return RecipeReadiness.fromJson(response.data ?? const {});
  }

  Future<List<RecipeOutSummary>> fetchRelated(String id, {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PantryApiPaths.recipeRelated(id), cancelToken: cancelToken)
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(RecipeOutSummary.fromJson)
        .toList(growable: false);
  }

  Future<void> linkRelated(String recipeId, String relatedId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.post<void>(
        PantryApiPaths.recipeRelatedLink(recipeId, relatedId),
        data: <String, dynamic>{},
        cancelToken: cancelToken,
      ),
    );
  }

  Future<void> unlinkRelated(String recipeId, String relatedId, {CancelToken? cancelToken}) async {
    await _guard(
      () => _dio.delete<void>(
        PantryApiPaths.recipeRelatedLink(recipeId, relatedId),
        cancelToken: cancelToken,
      ),
    );
  }

  // ─── Shopping ─────────────────────────────────────────────────────────────────

  Future<AddToListResponse> addToShoppingList(
    String id,
    AddToListRequest request,
  {CancelToken? cancelToken}) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.recipeAddToShoppingList(id),
        data: request.toJson(),
        cancelToken: cancelToken,
      ),
    );
    return AddToListResponse.fromJson(response.data ?? const {});
  }

  // ─── Guard ────────────────────────────────────────────────────────────────────

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (error.type == DioExceptionType.cancel) rethrow;
      printError(
        error,
        error.stackTrace,
        '[RecipesRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
}
