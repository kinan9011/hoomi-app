// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';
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
abstract class NutritionInfo with _$NutritionInfo {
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
abstract class TagOut with _$TagOut {
  const factory TagOut({
    required String id,
    required String name,
    required int recipeCount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  }) = _TagOut;

  factory TagOut.fromJson(Map<String, dynamic> json) => _$TagOutFromJson(json);
}

@freezed
abstract class TagCreate with _$TagCreate {
  const factory TagCreate({required String name}) = _TagCreate;

  factory TagCreate.fromJson(Map<String, dynamic> json) =>
      _$TagCreateFromJson(json);
}

@freezed
abstract class TagUpdate with _$TagUpdate {
  const factory TagUpdate({required String name}) = _TagUpdate;

  factory TagUpdate.fromJson(Map<String, dynamic> json) =>
      _$TagUpdateFromJson(json);
}

// ─── Steps ────────────────────────────────────────────────────────────────────

@freezed
abstract class SubStepData with _$SubStepData {
  const factory SubStepData({
    required String text,
    required int durationMinutes,
    required int position,
  }) = _SubStepData;

  factory SubStepData.fromJson(Map<String, dynamic> json) =>
      _$SubStepDataFromJson(json);
}

@freezed
abstract class RecipeStepCreate with _$RecipeStepCreate {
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
abstract class RecipeStepUpdate with _$RecipeStepUpdate {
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
abstract class RecipeStepOut with _$RecipeStepOut {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeStepOut({
    required String id,
    required String title,
    required String body,
    required int position,
    required int durationMinutes,
    required String imagePath,
    @Default(<SubStepData>[]) List<SubStepData> subSteps,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _RecipeStepOut;

  factory RecipeStepOut.fromJson(Map<String, dynamic> json) =>
      _$RecipeStepOutFromJson(json);
}

// ─── Photos ───────────────────────────────────────────────────────────────────

@freezed
abstract class RecipePhotoOut with _$RecipePhotoOut {
  const factory RecipePhotoOut({
    required String id,
    required String filePath,
    required String fileUrl,
    String? caption,
    required int position,
    required bool isCover,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  }) = _RecipePhotoOut;

  factory RecipePhotoOut.fromJson(Map<String, dynamic> json) =>
      _$RecipePhotoOutFromJson(json);
}

@freezed
abstract class RecipePhotoUpdate with _$RecipePhotoUpdate {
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
abstract class RecipeReadiness with _$RecipeReadiness {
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
abstract class RecipeOutSummary with _$RecipeOutSummary {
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
abstract class RecipeCreate with _$RecipeCreate {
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
abstract class RecipeUpdate with _$RecipeUpdate {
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
abstract class RecipeOut with _$RecipeOut {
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
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? importedAt,
    String? notes,
    String? cuisine,
    int? calories,
    NutritionInfo? nutrition,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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

    /// Row version for optimistic concurrency (`If-Match`). Null from a
    /// backend that predates versions.
    int? version,
  }) = _RecipeOut;

  factory RecipeOut.fromJson(Map<String, dynamic> json) =>
      _$RecipeOutFromJson(json);
}

// ─── Ingredients ──────────────────────────────────────────────────────────────

@freezed
abstract class FoodItemSummary with _$FoodItemSummary {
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
abstract class SuppliesItemSummary with _$SuppliesItemSummary {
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
abstract class RecipeIngredientCreate with _$RecipeIngredientCreate {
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
abstract class RecipeIngredientUpdate with _$RecipeIngredientUpdate {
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
abstract class RecipeIngredientOut with _$RecipeIngredientOut {
  @JsonSerializable(explicitToJson: true)
  const factory RecipeIngredientOut({
    required String id,
    required String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    required String unit,
    required bool optional,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
abstract class IngredientSelection with _$IngredientSelection {
  const factory IngredientSelection({
    required String ingredientId,
    required bool include,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
  }) = _IngredientSelection;

  factory IngredientSelection.fromJson(Map<String, dynamic> json) =>
      _$IngredientSelectionFromJson(json);
}

@freezed
abstract class AddToListRequest with _$AddToListRequest {
  @JsonSerializable(explicitToJson: true)
  const factory AddToListRequest({
    required String shoppingListId,
    required int servings,
    required String mode,
    required List<IngredientSelection> ingredientSelections,
  }) = _AddToListRequest;

  factory AddToListRequest.fromJson(Map<String, dynamic> json) =>
      _$AddToListRequestFromJson(json);
}

/// An ingredient add-to-list did not add (the server embeds the full
/// ingredient; only what the UI shows is read).
@freezed
abstract class AddToListSkipped with _$AddToListSkipped {
  const factory AddToListSkipped({
    @Default('') String id,
    @Default('') String name,

    /// `not-selected`, `excluded`, `available`, `unsupported-unit` or
    /// `zero-quantity`.
    @Default('') String reason,
  }) = _AddToListSkipped;

  factory AddToListSkipped.fromJson(Map<String, dynamic> json) =>
      _$AddToListSkippedFromJson(json);
}

@freezed
abstract class AddToListResponse with _$AddToListResponse {
  @JsonSerializable(explicitToJson: true)
  const factory AddToListResponse({
    @Default(<ShoppingItemOut>[]) List<ShoppingItemOut> created,
    @Default(<AddToListSkipped>[]) List<AddToListSkipped> skipped,
  }) = _AddToListResponse;

  const AddToListResponse._();

  /// Skipped rows the user did not deselect themselves: the ones worth
  /// reporting (unsupported unit, zero quantity, already in stock).
  List<AddToListSkipped> get notAdded => skipped
      .where((s) => s.reason != 'not-selected' && s.reason != 'excluded')
      .toList(growable: false);

  factory AddToListResponse.fromJson(Map<String, dynamic> json) =>
      _$AddToListResponseFromJson(json);
}

// ─── Import / Scrape ──────────────────────────────────────────────────────────

@freezed
abstract class ScrapedIngredient with _$ScrapedIngredient {
  const factory ScrapedIngredient({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    required String unit,
    required String name,
  }) = _ScrapedIngredient;

  factory ScrapedIngredient.fromJson(Map<String, dynamic> json) =>
      _$ScrapedIngredientFromJson(json);
}

@freezed
abstract class ScrapedRecipeData with _$ScrapedRecipeData {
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
abstract class RecipeImportRequest with _$RecipeImportRequest {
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
abstract class RecipeScrapeResponse with _$RecipeScrapeResponse {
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
abstract class MealPlanCreate with _$MealPlanCreate {
  const factory MealPlanCreate({
    required String recipeId,
    required String plannedDate,
    @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)
    required MealSlot mealSlot,
    String? notes,

    /// Overrides the recipe's servings for this entry (`null` = default).
    int? servings,
  }) = _MealPlanCreate;

  factory MealPlanCreate.fromJson(Map<String, dynamic> json) =>
      _$MealPlanCreateFromJson(json);
}

/// `PUT /meal-plans/{id}` body: replaces date, slot, notes and servings
/// (omitted notes/servings are cleared). The recipe stays the same.
@freezed
abstract class MealPlanUpdate with _$MealPlanUpdate {
  const factory MealPlanUpdate({
    required String plannedDate,
    @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)
    required MealSlot mealSlot,
    String? notes,
    int? servings,
  }) = _MealPlanUpdate;

  factory MealPlanUpdate.fromJson(Map<String, dynamic> json) =>
      _$MealPlanUpdateFromJson(json);
}

@freezed
abstract class MealPlanOut with _$MealPlanOut {
  const factory MealPlanOut({
    required String id,
    required String recipeId,
    required String recipeName,
    String? coverUrl,
    required String plannedDate,
    @JsonKey(fromJson: MealSlot.fromJson, toJson: _mealSlotToJson)
    required MealSlot mealSlot,
    String? notes,

    /// Entry-specific servings; `null` means [recipeServings].
    int? servings,

    /// The recipe's default servings (0 from servers that predate it).
    @Default(0) int recipeServings,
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

  /// Server sort key: `name` (default), `updated` (newest first) or
  /// `cookTime`.
  final String? sort;

  /// 1-based page. With [page] or [pageSize] set, `GET /recipes` answers
  /// with a `{page, pageSize, total, items}` envelope instead of an array.
  final int? page;
  final int? pageSize;

  static const String sortName = 'name';
  static const String sortUpdated = 'updated';

  /// Page size of the main recipe list (server max is 200).
  static const int defaultPageSize = 50;

  const RecipeQuery({
    this.categoryId,
    this.q,
    this.tag,
    this.favorites,
    this.sort,
    this.page,
    this.pageSize,
  });

  /// Same filters and sort, another page.
  RecipeQuery withPage(int? page, int? pageSize) => RecipeQuery(
    categoryId: categoryId,
    q: q,
    tag: tag,
    favorites: favorites,
    sort: sort,
    page: page,
    pageSize: pageSize,
  );

  /// Query string for `GET /recipes` (backend `repo.RecipeQuery`, decoded by
  /// gorilla/schema): `categoryId`, `favorites`, `q`, a **repeated** `tag`
  /// (`tag=a&tag=b`, any of them, case-insensitive by name), `sort` and
  /// `page`/`pageSize`. A comma-joined `tag=a,b` would be read as one tag
  /// named "a,b" and match nothing.
  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    final category = categoryId?.trim();
    if (category != null && category.isNotEmpty) {
      params['categoryId'] = category;
    }
    final search = q?.trim();
    if (search != null && search.isNotEmpty) params['q'] = search;
    final tags = tag
        ?.map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toSet()
        .toList(growable: false);
    if (tags != null && tags.isNotEmpty) params['tag'] = tags;
    // `favorites=false` is the same as no filter server-side.
    if (favorites == true) params['favorites'] = true;
    // `name` is the server default; omitting it keeps cache keys stable.
    if (sort != null && sort != sortName) params['sort'] = sort;
    if (page != null && page! > 0) params['page'] = page;
    if (pageSize != null && pageSize! > 0) params['pageSize'] = pageSize;
    return params;
  }

  /// Stable string form of [toQueryParameters], used as a cache key.
  String get cacheKey {
    final params = toQueryParameters();
    final keys = params.keys.toList()..sort();
    return keys
        .map((k) {
          final v = params[k];
          return '$k=${v is List ? (List.of(v)..sort()).join('|') : v}';
        })
        .join('&');
  }

  @override
  bool operator ==(Object other) =>
      other is RecipeQuery && other.cacheKey == cacheKey;

  @override
  int get hashCode => cacheKey.hashCode;
}

class MealPlanQuery {
  final String from;
  final String to;

  const MealPlanQuery({required this.from, required this.to});

  Map<String, dynamic> toQueryParameters() => {'from': from, 'to': to};
}
