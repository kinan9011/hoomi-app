// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/shopping/models/shopping_models.dart';

part 'recipe_models.freezed.dart';
part 'recipe_models.g.dart';

// ─── Private Serialization Helpers ────────────────────────────────────────────

DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) return null;
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty ||
        trimmed == '0001-01-01T00:00:00Z' ||
        trimmed == '0001-01-01T00:00:00.000Z' ||
        trimmed == '0001-01-01T00:00:00+00:00' ||
        trimmed == '0001-01-01T00:00:00.000+00:00' ||
        trimmed == '0001-01-01') {
      return null;
    }
    return DateTime.parse(trimmed);
  }
  return null;
}

String? _nullableDateTimeToJson(DateTime? value) => value?.toIso8601String();

num? _nullableNumFromJson(Object? value) {
  if (value == null) return null;
  if (value is num) return value;
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return num.tryParse(trimmed);
  }
  return null;
}

Object? _nullableNumToJson(num? value) => value;

num _numFromJson(Object? value) => _nullableNumFromJson(value) ?? 0;

Object _numToJson(num value) => value;

String _recipeReadinessStatusToJson(RecipeReadinessStatus s) => s.toJson();

String _mealSlotToJson(MealSlot s) => s.toJson();

// ─── Nutrition ────────────────────────────────────────────────────────────────

@freezed
class NutritionInfo with _$NutritionInfo {
  const factory NutritionInfo({
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? protein,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? fat,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? carbs,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? fiber,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? sugar,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? sodium,
  }) = _NutritionInfo;

  factory NutritionInfo.fromJson(Map<String, dynamic> json) =>
      _$NutritionInfoFromJson(json);
}

// ─── Tags ─────────────────────────────────────────────────────────────────────

@freezed
class TagOut with _$TagOut {
  const factory TagOut({
    required String id,
    required String name,
    required int recipeCount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
  }) = _TagOut;

  factory TagOut.fromJson(Map<String, dynamic> json) => _$TagOutFromJson(json);
}

@freezed
class TagCreate with _$TagCreate {
  const factory TagCreate({
    required String name,
  }) = _TagCreate;

  factory TagCreate.fromJson(Map<String, dynamic> json) =>
      _$TagCreateFromJson(json);
}

@freezed
class TagUpdate with _$TagUpdate {
  const factory TagUpdate({
    required String name,
  }) = _TagUpdate;

  factory TagUpdate.fromJson(Map<String, dynamic> json) =>
      _$TagUpdateFromJson(json);
}

// ─── Steps ────────────────────────────────────────────────────────────────────

@freezed
class SubStepData with _$SubStepData {
  const factory SubStepData({
    required String text,
    required int durationMinutes,
    required int position,
  }) = _SubStepData;

  factory SubStepData.fromJson(Map<String, dynamic> json) =>
      _$SubStepDataFromJson(json);
}

@freezed
class RecipeStepCreate with _$RecipeStepCreate {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeStepCreate({
    String? title,
    String? body,
    int? durationMinutes,
    List<SubStepData>? subSteps,
  }) = _RecipeStepCreate;

  factory RecipeStepCreate.fromJson(Map<String, dynamic> json) =>
      _$RecipeStepCreateFromJson(json);
}

@freezed
class RecipeStepUpdate with _$RecipeStepUpdate {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeStepUpdate({
    String? title,
    String? body,
    int? durationMinutes,
    List<SubStepData>? subSteps,
  }) = _RecipeStepUpdate;

  factory RecipeStepUpdate.fromJson(Map<String, dynamic> json) =>
      _$RecipeStepUpdateFromJson(json);
}

@freezed
class RecipeStepOut with _$RecipeStepOut {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeStepOut({
    required String id,
    required String title,
    required String body,
    required int position,
    required int durationMinutes,
    required String imagePath,
    @Default(<SubStepData>[]) List<SubStepData> subSteps,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
  }) = _RecipeStepOut;

  factory RecipeStepOut.fromJson(Map<String, dynamic> json) =>
      _$RecipeStepOutFromJson(json);
}

// ─── Photos ───────────────────────────────────────────────────────────────────

@freezed
class RecipePhotoOut with _$RecipePhotoOut {
  const factory RecipePhotoOut({
    required String id,
    required String filePath,
    required String fileUrl,
    String? caption,
    required int position,
    required bool isCover,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
  }) = _RecipePhotoOut;

  factory RecipePhotoOut.fromJson(Map<String, dynamic> json) =>
      _$RecipePhotoOutFromJson(json);
}

@freezed
class RecipePhotoUpdate with _$RecipePhotoUpdate {
  const factory RecipePhotoUpdate({
    String? caption,
    @JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false) String? name,
  }) = _RecipePhotoUpdate;

  factory RecipePhotoUpdate.fromJson(Map<String, dynamic> json) =>
      _$RecipePhotoUpdateFromJson(json);
}

// ─── Readiness ────────────────────────────────────────────────────────────────

@freezed
class RecipeReadiness with _$RecipeReadiness {
  const factory RecipeReadiness({
    @JsonKey(
      fromJson: RecipeReadinessStatus.fromJson,
      toJson: _recipeReadinessStatusToJson,
    )
    required RecipeReadinessStatus status,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required num coveragePercent,
    required int missingCount,
    required int requiredCount,
    required int availableCount,
    required int unlinkedCount,
  }) = _RecipeReadiness;

  factory RecipeReadiness.fromJson(Map<String, dynamic> json) =>
      _$RecipeReadinessFromJson(json);
}

// ─── Summary ──────────────────────────────────────────────────────────────────

@freezed
class RecipeOutSummary with _$RecipeOutSummary {
  const factory RecipeOutSummary({
    required String id,
    required String name,
    String? coverUrl,
    RecipeReadiness? readiness,
  }) = _RecipeOutSummary;

  factory RecipeOutSummary.fromJson(Map<String, dynamic> json) =>
      _$RecipeOutSummaryFromJson(json);
}

// ─── Core Recipe ──────────────────────────────────────────────────────────────

@freezed
class RecipeCreate with _$RecipeCreate {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeCreate({
    required String name,
    String? description,
    int? servings,
    int? prepTime,
    int? cookTime,
    String? instructions,
    String? categoryId,
    String? notes,
    String? cuisine,
    int? calories,
    NutritionInfo? nutrition,
  }) = _RecipeCreate;

  factory RecipeCreate.fromJson(Map<String, dynamic> json) =>
      _$RecipeCreateFromJson(json);
}

@freezed
class RecipeUpdate with _$RecipeUpdate {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeUpdate({
    required String name,
    required String description,
    int? servings,
    int? prepTime,
    int? cookTime,
    String? instructions,
    String? categoryId,
    String? notes,
    String? cuisine,
    int? calories,
    NutritionInfo? nutrition,
  }) = _RecipeUpdate;

  factory RecipeUpdate.fromJson(Map<String, dynamic> json) =>
      _$RecipeUpdateFromJson(json);
}

@freezed
class RecipeOut with _$RecipeOut {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeOut({
    required String id,
    required String name,
    required String description,
    required int servings,
    required int prepTime,
    required int cookTime,
    required String instructions,
    required String imagePath,
    required String sourceType,
    String? sourceName,
    String? sourceUrl,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? importedAt,
    String? notes,
    String? cuisine,
    int? calories,
    NutritionInfo? nutrition,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
    FoodCategoryOut? category,
    required int ingredientCount,
    @Default(<RecipeIngredientOut>[]) List<RecipeIngredientOut> ingredients,
    @Default(<TagOut>[]) List<TagOut> tags,
    required RecipeReadiness readiness,
    @Default(<RecipeStepOut>[]) List<RecipeStepOut> steps,
    required int totalStepTime,
    @Default(<RecipePhotoOut>[]) List<RecipePhotoOut> photos,
    String? coverUrl,
    @Default(<RecipeOutSummary>[]) List<RecipeOutSummary> relatedRecipes,
    required bool isFavorite,
  }) = _RecipeOut;

  factory RecipeOut.fromJson(Map<String, dynamic> json) =>
      _$RecipeOutFromJson(json);
}

// ─── Ingredients ──────────────────────────────────────────────────────────────

@freezed
class FoodItemSummary with _$FoodItemSummary {
  const factory FoodItemSummary({
    required String id,
    required String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    required String unit,
    String? categoryId,
  }) = _FoodItemSummary;

  factory FoodItemSummary.fromJson(Map<String, dynamic> json) =>
      _$FoodItemSummaryFromJson(json);
}

@freezed
class SuppliesItemSummary with _$SuppliesItemSummary {
  const factory SuppliesItemSummary({
    required String id,
    required String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    required String unit,
    String? categoryId,
  }) = _SuppliesItemSummary;

  factory SuppliesItemSummary.fromJson(Map<String, dynamic> json) =>
      _$SuppliesItemSummaryFromJson(json);
}

@freezed
class RecipeIngredientCreate with _$RecipeIngredientCreate {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeIngredientCreate({
    required String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    required String unit,
    required bool optional,
    String? foodItemId,
    String? suppliesItemId,
  }) = _RecipeIngredientCreate;

  factory RecipeIngredientCreate.fromJson(Map<String, dynamic> json) =>
      _$RecipeIngredientCreateFromJson(json);
}

@freezed
class RecipeIngredientUpdate with _$RecipeIngredientUpdate {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeIngredientUpdate({
    required String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    required String unit,
    required bool optional,
    String? foodItemId,
    String? suppliesItemId,
  }) = _RecipeIngredientUpdate;

  factory RecipeIngredientUpdate.fromJson(Map<String, dynamic> json) =>
      _$RecipeIngredientUpdateFromJson(json);
}

@freezed
class RecipeIngredientOut with _$RecipeIngredientOut {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeIngredientOut({
    required String id,
    required String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    required String unit,
    required bool optional,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
    FoodItemSummary? foodItem,
    SuppliesItemSummary? suppliesItem,
    required String availabilityStatus,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required num availableQuantity,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    required num requiredQuantity,
    required String linkType,
  }) = _RecipeIngredientOut;

  factory RecipeIngredientOut.fromJson(Map<String, dynamic> json) =>
      _$RecipeIngredientOutFromJson(json);
}

// ─── Shopping Integration ─────────────────────────────────────────────────────

@freezed
class IngredientSelection with _$IngredientSelection {
  const factory IngredientSelection({
    required String ingredientId,
    required bool include,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
  }) = _IngredientSelection;

  factory IngredientSelection.fromJson(Map<String, dynamic> json) =>
      _$IngredientSelectionFromJson(json);
}

@freezed
class AddToListRequest with _$AddToListRequest {
  @JsonSerializable(explicitToJson: true)
  const factory AddToListRequest({
    required String shoppingListId,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num servings,
    String? mode,
    required List<IngredientSelection> ingredientSelections,
  }) = _AddToListRequest;

  factory AddToListRequest.fromJson(Map<String, dynamic> json) =>
      _$AddToListRequestFromJson(json);
}

@freezed
class AddToListResponse with _$AddToListResponse {
  @JsonSerializable(explicitToJson: true)
  const factory AddToListResponse({
    @Default(<ShoppingItemOut>[]) List<ShoppingItemOut> created,
    @Default(<RecipeIngredientOut>[]) List<RecipeIngredientOut> skipped,
  }) = _AddToListResponse;

  factory AddToListResponse.fromJson(Map<String, dynamic> json) =>
      _$AddToListResponseFromJson(json);
}

// ─── Import / Scrape ──────────────────────────────────────────────────────────

@freezed
class ScrapedIngredient with _$ScrapedIngredient {
  const factory ScrapedIngredient({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    required String unit,
    required String name,
  }) = _ScrapedIngredient;

  factory ScrapedIngredient.fromJson(Map<String, dynamic> json) =>
      _$ScrapedIngredientFromJson(json);
}

@freezed
class ScrapedRecipeData with _$ScrapedRecipeData {
  @JsonSerializable(explicitToJson: true)
  const factory ScrapedRecipeData({
    required String name,
    String? description,
    int? servings,
    int? prepTime,
    int? cookTime,
    String? instructions,
    String? categoryId,
    String? notes,
    String? cuisine,
    int? calories,
    NutritionInfo? nutrition,
    String? sourceUrl,
    String? sourceType,
    List<ScrapedIngredient>? ingredients,
    List<String>? steps,
  }) = _ScrapedRecipeData;

  factory ScrapedRecipeData.fromJson(Map<String, dynamic> json) =>
      _$ScrapedRecipeDataFromJson(json);
}

@freezed
class RecipeImportRequest with _$RecipeImportRequest {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeImportRequest({
    required String sourceType,
    String? sourceName,
    String? sourceUrl,
    String? imageUrl,
    required RecipeCreate recipe,
    List<RecipeIngredientCreate>? ingredients,
    List<String>? steps,
    List<String>? tags,
  }) = _RecipeImportRequest;

  factory RecipeImportRequest.fromJson(Map<String, dynamic> json) =>
      _$RecipeImportRequestFromJson(json);
}

@freezed
class RecipeScrapeResponse with _$RecipeScrapeResponse {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeScrapeResponse({
    required ScrapedRecipeData recipe,
    required String imageUrl,
    required bool partial,
    List<String>? tags,
  }) = _RecipeScrapeResponse;

  factory RecipeScrapeResponse.fromJson(Map<String, dynamic> json) =>
      _$RecipeScrapeResponseFromJson(json);
}

// ─── Meal Plan ────────────────────────────────────────────────────────────────

@freezed
class MealPlanCreate with _$MealPlanCreate {
  const factory MealPlanCreate({
    required String recipeId,
    required String plannedDate,
    @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)
    required MealSlot mealSlot,
    String? notes,
  }) = _MealPlanCreate;

  factory MealPlanCreate.fromJson(Map<String, dynamic> json) =>
      _$MealPlanCreateFromJson(json);
}

@freezed
class MealPlanOut with _$MealPlanOut {
  const factory MealPlanOut({
    required String id,
    required String recipeId,
    required String recipeName,
    String? coverUrl,
    required String plannedDate,
    @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)
    required MealSlot mealSlot,
    String? notes,
  }) = _MealPlanOut;

  factory MealPlanOut.fromJson(Map<String, dynamic> json) =>
      _$MealPlanOutFromJson(json);
}

// ─── Query Classes (plain Dart — no Freezed) ──────────────────────────────────

class RecipeQuery {
  final String? categoryId;
  final String? q;
  final List<String>? tag;
  final bool? favorites;

  const RecipeQuery({
    this.categoryId,
    this.q,
    this.tag,
    this.favorites,
  });

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (categoryId != null) params['categoryId'] = categoryId!;
    if (q != null) params['q'] = q!;
    if (tag != null && tag!.isNotEmpty) params['tag'] = tag!.join(',');
    if (favorites != null) params['favorites'] = favorites!;
    return params;
  }
}

class MealPlanQuery {
  final String from;
  final String to;

  const MealPlanQuery({required this.from, required this.to});

  Map<String, dynamic> toQueryParameters() => {'from': from, 'to': to};
}
