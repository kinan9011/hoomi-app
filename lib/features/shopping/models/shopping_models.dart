// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';

part 'shopping_models.freezed.dart';
part 'shopping_models.g.dart';

// ─── Inventory Link Summaries ─────────────────────────────────────────────────

@freezed
class ShoppingFoodItemSummary with _$ShoppingFoodItemSummary {
  const factory ShoppingFoodItemSummary({
    required String id,
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int quantity,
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
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int quantity,
    required String unit,
    String? categoryId,
  }) = _ShoppingSuppliesItemSummary;

  factory ShoppingSuppliesItemSummary.fromJson(Map<String, dynamic> json) =>
      _$ShoppingSuppliesItemSummaryFromJson(json);
}

// ─── Store + Aisle Models ─────────────────────────────────────────────────────

@freezed
class StoreAisle with _$StoreAisle {
  const factory StoreAisle({
    String? id,
    required String name,
    required int position,
  }) = _StoreAisle;

  factory StoreAisle.fromJson(Map<String, dynamic> json) =>
      _$StoreAisleFromJson(json);
}

@freezed
class StoreCreate with _$StoreCreate {
  const factory StoreCreate({
    required String name,
    @Default('') String description,
    @Default('') String address,
    @Default('#000000') String color,
    @Default(<StoreAisle>[]) List<StoreAisle> aisles,
    @Default(<String, List<String>>{}) Map<String, List<String>> aisleCategoryMap,
  }) = _StoreCreate;

  factory StoreCreate.fromJson(Map<String, dynamic> json) =>
      _$StoreCreateFromJson(json);
}

@freezed
class StoreUpdate with _$StoreUpdate {
  const factory StoreUpdate({
    required String name,
    @Default('') String description,
    @Default('') String address,
    @Default('#000000') String color,
    @Default(<StoreAisle>[]) List<StoreAisle> aisles,
    @Default(<String, List<String>>{}) Map<String, List<String>> aisleCategoryMap,
  }) = _StoreUpdate;

  factory StoreUpdate.fromJson(Map<String, dynamic> json) =>
      _$StoreUpdateFromJson(json);
}

@freezed
class StoreOut with _$StoreOut {
  @JsonSerializable(explicitToJson: true)
  const factory StoreOut({
    required String id,
    required String name,
    @Default('') String description,
    @Default('') String address,
    @Default('#000000') String color,
    @Default('') String logoPath,
    @Default(<StoreAisle>[]) List<StoreAisle> aisles,
    @Default(<String, List<String>>{}) Map<String, List<String>> aisleCategoryMap,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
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
    required int position,
  }) = _AisleCreate;

  factory AisleCreate.fromJson(Map<String, dynamic> json) =>
      _$AisleCreateFromJson(json);
}

@freezed
class AisleUpdate with _$AisleUpdate {
  const factory AisleUpdate({
    required String name,
    required int position,
  }) = _AisleUpdate;

  factory AisleUpdate.fromJson(Map<String, dynamic> json) =>
      _$AisleUpdateFromJson(json);
}

@freezed
class AisleOut with _$AisleOut {
  @JsonSerializable(explicitToJson: true)
  const factory AisleOut({
    required String id,
    required String storeId,
    required String name,
    required int position,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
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
    @Default('') String description,
    @Default('') String defaultCategory,
    @Default(false) bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int budget,
  }) = _ShoppingListCreate;

  factory ShoppingListCreate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListCreateFromJson(json);
}

@freezed
class ShoppingListUpdate with _$ShoppingListUpdate {
  const factory ShoppingListUpdate({
    String? name,
    String? description,
    String? defaultCategory,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? budget,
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
    @Default('') String description,
    @JsonKey(
      fromJson: ShoppingListStatus.fromJson,
      toJson: _shoppingListStatusToJson,
    )
    required ShoppingListStatus status,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? completedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
    @Default(0) int itemCount,
    @Default(0) int checkedCount,
    @Default('') String defaultCategory,
    @Default(false) bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int budget,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int estimatedTotal,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int actualTotal,
  }) = _ShoppingListOut;

  factory ShoppingListOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListOutFromJson(json);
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
    @JsonKey(name: 'isTemplate') bool? isTemplate,
  }) = _ShoppingListQuery;

  factory ShoppingListQuery.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (status != null) params['status'] = status!.toJson();
    if (isTemplate != null) params['isTemplate'] = '$isTemplate';
    return params;
  }
}

// ─── Shopping Item Models ─────────────────────────────────────────────────────

@freezed
class ShoppingItemCreate with _$ShoppingItemCreate {
  const factory ShoppingItemCreate({
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required int quantity,
    required String unit,
    @Default('') String notes,
    @Default('food') String category,
    String? foodItemId,
    String? suppliesItemId,
    @Default(<String>[]) List<String> storeIds,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? estimatedPrice,
  }) = _ShoppingItemCreate;

  factory ShoppingItemCreate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingItemCreateFromJson(json);
}

@freezed
class ShoppingItemUpdate with _$ShoppingItemUpdate {
  const factory ShoppingItemUpdate({
    String? name,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? quantity,
    String? unit,
    String? notes,
    String? category,
    String? foodItemId,
    String? suppliesItemId,
    List<String>? storeIds,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? estimatedPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
  }) = _ShoppingItemUpdate;

  factory ShoppingItemUpdate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingItemUpdateFromJson(json);
}

@freezed
class ShoppingItemOut with _$ShoppingItemOut {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingItemOut({
    required String id,
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    required int quantity,
    required String unit,
    required bool checked,
    @Default('') String origin,
    @Default('') String notes,
    @Default('food') String category,
    String? sourceItemId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
    ShoppingFoodItemSummary? foodItem,
    ShoppingSuppliesItemSummary? suppliesItem,
    @Default(<StoreOut>[]) List<StoreOut> stores,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int estimatedPrice,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int actualPrice,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
    @Default('') String photoPath,
  }) = _ShoppingItemOut;

  factory ShoppingItemOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingItemOutFromJson(json);
}

// ─── Action / Picker DTOs ─────────────────────────────────────────────────────

@freezed
class CompleteItemAction with _$CompleteItemAction {
  const factory CompleteItemAction({
    required String shoppingItemId,
    required String action,
    String? linkToId,
  }) = _CompleteItemAction;

  factory CompleteItemAction.fromJson(Map<String, dynamic> json) =>
      _$CompleteItemActionFromJson(json);
}

@freezed
class CompleteListRequest with _$CompleteListRequest {
  const factory CompleteListRequest({
    @Default(<CompleteItemAction>[]) List<CompleteItemAction> itemActions,
  }) = _CompleteListRequest;

  factory CompleteListRequest.fromJson(Map<String, dynamic> json) =>
      _$CompleteListRequestFromJson(json);
}

@freezed
class ToggleItemRequest with _$ToggleItemRequest {
  const factory ToggleItemRequest({
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualQuantity,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? actualPrice,
  }) = _ToggleItemRequest;

  factory ToggleItemRequest.fromJson(Map<String, dynamic> json) =>
      _$ToggleItemRequestFromJson(json);
}

@freezed
class SyncItemsRequest with _$SyncItemsRequest {
  const factory SyncItemsRequest({
    required List<String> itemIds,
  }) = _SyncItemsRequest;

  factory SyncItemsRequest.fromJson(Map<String, dynamic> json) =>
      _$SyncItemsRequestFromJson(json);
}

// ─── Price History ────────────────────────────────────────────────────────────

@freezed
class ShoppingPriceHistoryOut with _$ShoppingPriceHistoryOut {
  const factory ShoppingPriceHistoryOut({
    required String id,
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int price,
    required int quantity,
    required String unit,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? purchasedAt,
    String? storeId,
    String? storeName,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
  }) = _ShoppingPriceHistoryOut;

  factory ShoppingPriceHistoryOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingPriceHistoryOutFromJson(json);
}

// ─── Analytics Models (new backend shapes) ────────────────────────────────────

@freezed
class SpendingPeriod with _$SpendingPeriod {
  const factory SpendingPeriod({
    required String period,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int total,
    @Default(0) int itemCount,
  }) = _SpendingPeriod;

  factory SpendingPeriod.fromJson(Map<String, dynamic> json) =>
      _$SpendingPeriodFromJson(json);
}

@freezed
class StoreSpending with _$StoreSpending {
  const factory StoreSpending({
    String? storeId,
    required String storeName,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int total,
  }) = _StoreSpending;

  factory StoreSpending.fromJson(Map<String, dynamic> json) =>
      _$StoreSpendingFromJson(json);
}

@freezed
class TopItem with _$TopItem {
  const factory TopItem({
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int total,
    @Default(0) int count,
  }) = _TopItem;

  factory TopItem.fromJson(Map<String, dynamic> json) =>
      _$TopItemFromJson(json);
}

@freezed
class SpendingOverview with _$SpendingOverview {
  @JsonSerializable(explicitToJson: true)
  const factory SpendingOverview({
    @Default(<SpendingPeriod>[]) List<SpendingPeriod> totals,
    @Default(<StoreSpending>[]) List<StoreSpending> byStore,
    @Default(<TopItem>[]) List<TopItem> topItems,
  }) = _SpendingOverview;

  factory SpendingOverview.fromJson(Map<String, dynamic> json) =>
      _$SpendingOverviewFromJson(json);
}

@freezed
class FrequencyItem with _$FrequencyItem {
  const factory FrequencyItem({
    required String name,
    @Default(0) int purchaseCount,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? avgIntervalDays,
  }) = _FrequencyItem;

  factory FrequencyItem.fromJson(Map<String, dynamic> json) =>
      _$FrequencyItemFromJson(json);
}

@freezed
class FrequencyResult with _$FrequencyResult {
  @JsonSerializable(explicitToJson: true)
  const factory FrequencyResult({
    @Default(<FrequencyItem>[]) List<FrequencyItem> items,
  }) = _FrequencyResult;

  factory FrequencyResult.fromJson(Map<String, dynamic> json) =>
      _$FrequencyResultFromJson(json);
}

@freezed
class SeasonalItem with _$SeasonalItem {
  const factory SeasonalItem({
    required String name,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? lastBought,
    @Default(0) int yearsBought,
  }) = _SeasonalItem;

  factory SeasonalItem.fromJson(Map<String, dynamic> json) =>
      _$SeasonalItemFromJson(json);
}

@freezed
class SeasonalResult with _$SeasonalResult {
  @JsonSerializable(explicitToJson: true)
  const factory SeasonalResult({
    @Default(<SeasonalItem>[]) List<SeasonalItem> suggestions,
  }) = _SeasonalResult;

  factory SeasonalResult.fromJson(Map<String, dynamic> json) =>
      _$SeasonalResultFromJson(json);
}

// ─── Analytics Models (legacy client shapes) ─────────────────────────────────

@freezed
class SpendingByCategory with _$SpendingByCategory {
  const factory SpendingByCategory({
    required String categoryId,
    required String categoryName,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int amount,
  }) = _SpendingByCategory;

  factory SpendingByCategory.fromJson(Map<String, dynamic> json) =>
      _$SpendingByCategoryFromJson(json);
}

@freezed
class SpendingByMonth with _$SpendingByMonth {
  const factory SpendingByMonth({
    required String month,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int amount,
  }) = _SpendingByMonth;

  factory SpendingByMonth.fromJson(Map<String, dynamic> json) =>
      _$SpendingByMonthFromJson(json);
}

@freezed
class ShoppingSpendingAnalytics with _$ShoppingSpendingAnalytics {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingSpendingAnalytics({
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int totalSpent,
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
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? avgIntervalDays,
  }) = _FrequentItem;

  factory FrequentItem.fromJson(Map<String, dynamic> json) =>
      _$FrequentItemFromJson(json);
}

@freezed
class ShoppingFrequencyAnalytics with _$ShoppingFrequencyAnalytics {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingFrequencyAnalytics({
    @Default(<FrequentItem>[]) List<FrequentItem> mostPurchased,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? avgReorderIntervalDays,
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

int _intFromJson(Object? value) {
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

Object _intToJson(int value) => value;

int? _nullableIntFromJson(Object? value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

Object? _nullableIntToJson(int? value) => value;

String _shoppingListStatusToJson(ShoppingListStatus s) => s.toJson();
ShoppingListStatus? _nullableShoppingListStatusFromJson(Object? value) =>
    value == null ? null : ShoppingListStatus.fromJson(value as String);
String? _nullableShoppingListStatusToJson(ShoppingListStatus? s) => s?.toJson();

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

String _shoppingSSEEventTypeToJson(ShoppingSSEEventType t) => t.toJson();