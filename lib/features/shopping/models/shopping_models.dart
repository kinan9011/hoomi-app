// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';

part 'shopping_models.freezed.dart';
part 'shopping_models.g.dart';

// ─── Inventory Link Summaries ─────────────────────────────────────────────────

@freezed
class ShoppingFoodItemSummary with _$ShoppingFoodItemSummary {
  const factory ShoppingFoodItemSummary({
    required String id,
    required String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    required String unit,
    String? categoryId,
  }) = _ShoppingFoodItemSummary;

  factory ShoppingFoodItemSummary.fromJson(Map<String, dynamic> json) =>
      _$ShoppingFoodItemSummaryFromJson(json);
}

@freezed
class ShoppingSuppliesItemSummary with _$ShoppingSuppliesItemSummary {
  const factory ShoppingSuppliesItemSummary({
    required String id,
    required String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    required String unit,
    String? categoryId,
  }) = _ShoppingSuppliesItemSummary;

  factory ShoppingSuppliesItemSummary.fromJson(Map<String, dynamic> json) =>
      _$ShoppingSuppliesItemSummaryFromJson(json);
}

// ─── Store + Aisle Models ─────────────────────────────────────────────────────

@freezed
class StoreCreate with _$StoreCreate {
  const factory StoreCreate({
    required String name,
    required String address,
    String? description,
  }) = _StoreCreate;

  factory StoreCreate.fromJson(Map<String, dynamic> json) =>
      _$StoreCreateFromJson(json);
}

@freezed
class StoreUpdate with _$StoreUpdate {
  const factory StoreUpdate({
    required String name,
    required String address,
    String? description,
  }) = _StoreUpdate;

  factory StoreUpdate.fromJson(Map<String, dynamic> json) =>
      _$StoreUpdateFromJson(json);
}

@freezed
class StoreOut with _$StoreOut {
  const factory StoreOut({
    required String id,
    required String name,
    required String address,
    String? description,
    int? aisleCount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  }) = _StoreOut;

  factory StoreOut.fromJson(Map<String, dynamic> json) =>
      _$StoreOutFromJson(json);
}

@freezed
class AisleCreate with _$AisleCreate {
  const factory AisleCreate({
    required String name,
    required int order,
  }) = _AisleCreate;

  factory AisleCreate.fromJson(Map<String, dynamic> json) =>
      _$AisleCreateFromJson(json);
}

@freezed
class AisleUpdate with _$AisleUpdate {
  const factory AisleUpdate({
    required String name,
    required int order,
  }) = _AisleUpdate;

  factory AisleUpdate.fromJson(Map<String, dynamic> json) =>
      _$AisleUpdateFromJson(json);
}

@freezed
class AisleOut with _$AisleOut {
  const factory AisleOut({
    required String id,
    required String storeId,
    required String name,
    required int order,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  }) = _AisleOut;

  factory AisleOut.fromJson(Map<String, dynamic> json) =>
      _$AisleOutFromJson(json);
}

@freezed
class AisleCategoryEntry with _$AisleCategoryEntry {
  const factory AisleCategoryEntry({
    required String aisleId,
    required String aisleName,
    @Default(<String>[]) List<String> categoryIds,
  }) = _AisleCategoryEntry;

  factory AisleCategoryEntry.fromJson(Map<String, dynamic> json) =>
      _$AisleCategoryEntryFromJson(json);
}

@freezed
class StoreCategoryMapping with _$StoreCategoryMapping {
  @JsonSerializable(explicitToJson: true)
  const factory StoreCategoryMapping({
    required String storeId,
    @Default(<AisleCategoryEntry>[]) List<AisleCategoryEntry> mappings,
  }) = _StoreCategoryMapping;

  factory StoreCategoryMapping.fromJson(Map<String, dynamic> json) =>
      _$StoreCategoryMappingFromJson(json);
}

// ─── Shopping List Models ─────────────────────────────────────────────────────

@freezed
class ShoppingListCreate with _$ShoppingListCreate {
  const factory ShoppingListCreate({
    required String name,
    String? description,
    String? storeId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? budget,
    String? templateId,
    String? defaultCategory,
  }) = _ShoppingListCreate;

  factory ShoppingListCreate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListCreateFromJson(json);
}

@freezed
class ShoppingListUpdate with _$ShoppingListUpdate {
  const factory ShoppingListUpdate({
    String? name,
    String? description,
    String? storeId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? budget,
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    ShoppingListStatus? status,
  }) = _ShoppingListUpdate;

  factory ShoppingListUpdate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListUpdateFromJson(json);
}

@freezed
class ShoppingListOut with _$ShoppingListOut {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingListOut({
    required String id,
    required String name,
    String? description,
    @JsonKey(
      fromJson: ShoppingListStatus.fromJson,
      toJson: _shoppingListStatusToJson,
    )
    required ShoppingListStatus status,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? budget,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? spent,
    String? storeId,
    StoreOut? store,
    @Default(<ShoppingItemOut>[]) List<ShoppingItemOut> items,
    @Default(0) int itemCount,
    @Default(0) int checkedCount,
    String? defaultCategory,
    @Default(false) bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedTotal,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualTotal,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? completedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  }) = _ShoppingListOut;

  factory ShoppingListOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListOutFromJson(json);
}

@freezed
class ShoppingListPaginatedResult with _$ShoppingListPaginatedResult {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingListPaginatedResult({
    @Default(<ShoppingListOut>[]) List<ShoppingListOut> items,
    required int total,
    required int page,
    required int pageSize,
  }) = _ShoppingListPaginatedResult;

  factory ShoppingListPaginatedResult.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListPaginatedResultFromJson(json);
}

@freezed
class ShoppingListQuery with _$ShoppingListQuery {
  const ShoppingListQuery._();

  const factory ShoppingListQuery({
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    ShoppingListStatus? status,
    String? search,
    int? page,
    int? pageSize,
  }) = _ShoppingListQuery;

  factory ShoppingListQuery.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (status != null) params['status'] = status!.toJson();
    if (search != null) params['search'] = search!;
    if (page != null) params['page'] = page!;
    if (pageSize != null) params['pageSize'] = pageSize!;
    return params;
  }
}

// ─── Shopping Item Models ─────────────────────────────────────────────────────

@freezed
class ShoppingItemCreate with _$ShoppingItemCreate {
  const factory ShoppingItemCreate({
    required String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    String? categoryId,
    String? notes,
    String? linkedFoodItemId,
    String? linkedSupplyItemId,
    @Default(<String>[]) List<String> storeIds,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedPrice,
    String? category,
  }) = _ShoppingItemCreate;

  factory ShoppingItemCreate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingItemCreateFromJson(json);
}

@freezed
class ShoppingItemUpdate with _$ShoppingItemUpdate {
  const factory ShoppingItemUpdate({
    String? name,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? quantity,
    @JsonKey(fromJson: _nullablePantryUnitFromJson, toJson: _nullablePantryUnitToJson)
    PantryUnit? unit,
    @JsonKey(
      fromJson: _nullableShoppingItemStatusFromJson,
      toJson: _nullableShoppingItemStatusToJson,
    )
    ShoppingItemStatus? status,
    String? notes,
    String? linkedFoodItemId,
    String? linkedSupplyItemId,
    List<String>? storeIds,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualQuantity,
    String? category,
  }) = _ShoppingItemUpdate;

  factory ShoppingItemUpdate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingItemUpdateFromJson(json);
}

@freezed
class ShoppingItemOut with _$ShoppingItemOut {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingItemOut({
    required String id,
    String? listId,
    required String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    @JsonKey(fromJson: _pantryUnitFromJsonOrPiece, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    @JsonKey(
      name: 'checked',
      fromJson: _shoppingItemStatusFromChecked,
      toJson: _shoppingItemStatusCheckedToJson,
    )
    required ShoppingItemStatus status,
    String? notes,
    String? linkedFoodItemId,
    String? linkedSupplyItemId,
    String? categoryId,
    String? aisleId,
    @Default(<StoreOut>[]) List<StoreOut> stores,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? estimatedPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualPrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? actualQuantity,
    String? photoPath,
    String? category,
    String? origin,
    ShoppingFoodItemSummary? foodItem,
    ShoppingSuppliesItemSummary? suppliesItem,
    String? sourceItemId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  }) = _ShoppingItemOut;

  factory ShoppingItemOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingItemOutFromJson(json);
}

// ─── Template Models ──────────────────────────────────────────────────────────

@freezed
class ShoppingTemplateCreate with _$ShoppingTemplateCreate {
  const factory ShoppingTemplateCreate({
    required String name,
    String? description,
    String? storeId,
  }) = _ShoppingTemplateCreate;

  factory ShoppingTemplateCreate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingTemplateCreateFromJson(json);
}

@freezed
class ShoppingTemplateUpdate with _$ShoppingTemplateUpdate {
  const factory ShoppingTemplateUpdate({
    String? name,
    String? description,
    String? storeId,
  }) = _ShoppingTemplateUpdate;

  factory ShoppingTemplateUpdate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingTemplateUpdateFromJson(json);
}

@freezed
class ShoppingTemplateOut with _$ShoppingTemplateOut {
  const factory ShoppingTemplateOut({
    required String id,
    required String name,
    String? description,
    String? storeId,
    required int itemCount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,
  }) = _ShoppingTemplateOut;

  factory ShoppingTemplateOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingTemplateOutFromJson(json);
}

// ─── Trip Mode Models ─────────────────────────────────────────────────────────

@freezed
class ShoppingTripItem with _$ShoppingTripItem {
  const factory ShoppingTripItem({
    required String id,
    required String name,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    required bool checked,
    required int aisleOrder,
  }) = _ShoppingTripItem;

  factory ShoppingTripItem.fromJson(Map<String, dynamic> json) =>
      _$ShoppingTripItemFromJson(json);
}

@freezed
class ShoppingTripGroup with _$ShoppingTripGroup {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingTripGroup({
    required String aisleName,
    required int aisleOrder,
    @Default(<ShoppingTripItem>[]) List<ShoppingTripItem> items,
  }) = _ShoppingTripGroup;

  factory ShoppingTripGroup.fromJson(Map<String, dynamic> json) =>
      _$ShoppingTripGroupFromJson(json);
}

@freezed
class ShoppingTripOut with _$ShoppingTripOut {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingTripOut({
    @Default(<ShoppingTripGroup>[]) List<ShoppingTripGroup> groups,
  }) = _ShoppingTripOut;

  factory ShoppingTripOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingTripOutFromJson(json);
}

// ─── Analytics Models ─────────────────────────────────────────────────────────

@freezed
class SpendingByCategory with _$SpendingByCategory {
  const factory SpendingByCategory({
    required String categoryId,
    required String categoryName,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num amount,
  }) = _SpendingByCategory;

  factory SpendingByCategory.fromJson(Map<String, dynamic> json) =>
      _$SpendingByCategoryFromJson(json);
}

@freezed
class SpendingByMonth with _$SpendingByMonth {
  const factory SpendingByMonth({
    required String month,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num amount,
  }) = _SpendingByMonth;

  factory SpendingByMonth.fromJson(Map<String, dynamic> json) =>
      _$SpendingByMonthFromJson(json);
}

@freezed
class ShoppingSpendingAnalytics with _$ShoppingSpendingAnalytics {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingSpendingAnalytics({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num totalSpent,
    @Default(<SpendingByCategory>[]) List<SpendingByCategory> byCategory,
    @Default(<SpendingByMonth>[]) List<SpendingByMonth> byMonth,
  }) = _ShoppingSpendingAnalytics;

  factory ShoppingSpendingAnalytics.fromJson(Map<String, dynamic> json) =>
      _$ShoppingSpendingAnalyticsFromJson(json);
}

@freezed
class FrequentItem with _$FrequentItem {
  const factory FrequentItem({
    required String itemName,
    required int purchaseCount,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? avgIntervalDays,
  }) = _FrequentItem;

  factory FrequentItem.fromJson(Map<String, dynamic> json) =>
      _$FrequentItemFromJson(json);
}

@freezed
class ShoppingFrequencyAnalytics with _$ShoppingFrequencyAnalytics {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingFrequencyAnalytics({
    @Default(<FrequentItem>[]) List<FrequentItem> mostPurchased,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? avgReorderIntervalDays,
  }) = _ShoppingFrequencyAnalytics;

  factory ShoppingFrequencyAnalytics.fromJson(Map<String, dynamic> json) =>
      _$ShoppingFrequencyAnalyticsFromJson(json);
}

@freezed
class SeasonalSuggestion with _$SeasonalSuggestion {
  const factory SeasonalSuggestion({
    required String itemName,
    String? categoryId,
    required String season,
  }) = _SeasonalSuggestion;

  factory SeasonalSuggestion.fromJson(Map<String, dynamic> json) =>
      _$SeasonalSuggestionFromJson(json);
}

@freezed
class ShoppingSeasonalSuggestions with _$ShoppingSeasonalSuggestions {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingSeasonalSuggestions({
    @Default(<SeasonalSuggestion>[]) List<SeasonalSuggestion> suggestions,
    required String currentSeason,
  }) = _ShoppingSeasonalSuggestions;

  factory ShoppingSeasonalSuggestions.fromJson(Map<String, dynamic> json) =>
      _$ShoppingSeasonalSuggestionsFromJson(json);
}

@freezed
class ShoppingAnalyticsOut with _$ShoppingAnalyticsOut {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingAnalyticsOut({
    ShoppingSpendingAnalytics? spending,
    ShoppingFrequencyAnalytics? frequency,
    ShoppingSeasonalSuggestions? seasonal,
  }) = _ShoppingAnalyticsOut;

  factory ShoppingAnalyticsOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingAnalyticsOutFromJson(json);
}

// ─── SSE Event Model ──────────────────────────────────────────────────────────

@freezed
class ShoppingSSEEvent with _$ShoppingSSEEvent {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingSSEEvent({
    @JsonKey(
      fromJson: ShoppingSSEEventType.fromJson,
      toJson: _shoppingSSEEventTypeToJson,
    )
    required ShoppingSSEEventType type,
    ShoppingItemOut? item,
    ShoppingListOut? list,
  }) = _ShoppingSSEEvent;

  factory ShoppingSSEEvent.fromJson(Map<String, dynamic> json) =>
      _$ShoppingSSEEventFromJson(json);
}

// ─── Private Serialization Helpers ────────────────────────────────────────────

DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) {
    return null;
  }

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
  if (value == null) {
    return null;
  }

  if (value is num) {
    return value;
  }

  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return num.tryParse(trimmed);
  }

  return null;
}

Object? _nullableNumToJson(num? value) => value;

num _numFromJson(Object? value) => _nullableNumFromJson(value) ?? 0;

Object _numToJson(num value) => value;

String _pantryUnitToJson(PantryUnit u) => u.toJson();

String _shoppingListStatusToJson(ShoppingListStatus s) => s.toJson();
ShoppingListStatus? _nullableShoppingListStatusFromJson(Object? value) =>
    value == null ? null : ShoppingListStatus.fromJson(value as String);
String? _nullableShoppingListStatusToJson(ShoppingListStatus? s) => s?.toJson();

String _shoppingItemStatusToJson(ShoppingItemStatus s) => s.toJson();
ShoppingItemStatus? _nullableShoppingItemStatusFromJson(Object? value) =>
    value == null ? null : ShoppingItemStatus.fromJson(value as String);
String? _nullableShoppingItemStatusToJson(ShoppingItemStatus? s) => s?.toJson();

ShoppingItemStatus _shoppingItemStatusFromChecked(Object? value) {
  if (value is bool) {
    return value ? ShoppingItemStatus.checked : ShoppingItemStatus.pending;
  }
  if (value is String) return ShoppingItemStatus.fromJson(value);
  return ShoppingItemStatus.pending;
}

bool _shoppingItemStatusCheckedToJson(ShoppingItemStatus s) =>
    s == ShoppingItemStatus.checked;

PantryUnit? _nullablePantryUnitFromJson(Object? value) =>
    value == null ? null : PantryUnit.fromJson(value as String);
String? _nullablePantryUnitToJson(PantryUnit? u) => u?.toJson();

PantryUnit _pantryUnitFromJsonOrPiece(Object? value) =>
    value == null ? PantryUnit.piece : PantryUnit.fromJson(value as String);

String _shoppingSSEEventTypeToJson(ShoppingSSEEventType t) => t.toJson();
