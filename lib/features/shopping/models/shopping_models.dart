// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';

part 'shopping_models.freezed.dart';
part 'shopping_models.g.dart';

// ─── Inventory Link Summaries ─────────────────────────────────────────────────

@freezed
abstract class ShoppingFoodItemSummary with _$ShoppingFoodItemSummary {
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
abstract class ShoppingSuppliesItemSummary with _$ShoppingSuppliesItemSummary {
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
abstract class StoreAisle with _$StoreAisle {
  const factory StoreAisle({
    String? id,
    required String name,
    required int position,
  }) = _StoreAisle;

  factory StoreAisle.fromJson(Map<String, dynamic> json) =>
      _$StoreAisleFromJson(json);
}

@freezed
abstract class StoreCreate with _$StoreCreate {
  const factory StoreCreate({
    required String name,
    @Default('') String description,
    @Default('') String address,
    @Default('#000000') String color,
    @Default(<StoreAisle>[]) List<StoreAisle> aisles,
    @Default(<String, List<String>>{})
    Map<String, List<String>> aisleCategoryMap,
  }) = _StoreCreate;

  factory StoreCreate.fromJson(Map<String, dynamic> json) =>
      _$StoreCreateFromJson(json);
}

@freezed
abstract class StoreUpdate with _$StoreUpdate {
  const factory StoreUpdate({
    required String name,
    @Default('') String description,
    @Default('') String address,
    @Default('#000000') String color,
    @Default(<StoreAisle>[]) List<StoreAisle> aisles,
    @Default(<String, List<String>>{})
    Map<String, List<String>> aisleCategoryMap,
  }) = _StoreUpdate;

  factory StoreUpdate.fromJson(Map<String, dynamic> json) =>
      _$StoreUpdateFromJson(json);
}

@freezed
abstract class StoreOut with _$StoreOut {
  @JsonSerializable(explicitToJson: true)
  const factory StoreOut({
    required String id,
    required String name,
    @Default('') String description,
    @Default('') String address,
    @Default('#000000') String color,
    @Default('') String logoPath,
    @Default(<StoreAisle>[]) List<StoreAisle> aisles,
    @Default(<String, List<String>>{})
    Map<String, List<String>> aisleCategoryMap,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _StoreOut;

  factory StoreOut.fromJson(Map<String, dynamic> json) =>
      _$StoreOutFromJson(json);
}

// ─── Shopping List Models ─────────────────────────────────────────────────────

@freezed
abstract class ShoppingListCreate with _$ShoppingListCreate {
  const factory ShoppingListCreate({
    required String name,
    @Default('') String description,
    @Default('') String defaultCategory,
    @Default(false) bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) @Default(0) int budget,
    @JsonKey(includeIfNull: false) String? storeId,

    /// `#rrggbb`, or null for no color.
    @JsonKey(includeIfNull: false) String? color,
  }) = _ShoppingListCreate;

  factory ShoppingListCreate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListCreateFromJson(json);
}

@freezed
abstract class ShoppingListUpdate with _$ShoppingListUpdate {
  const factory ShoppingListUpdate({
    String? name,
    String? description,
    String? defaultCategory,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? budget,

    /// Null keeps the current store, `''` clears it, an id sets it.
    @JsonKey(includeIfNull: false) String? storeId,

    /// Null keeps the current color, `''` clears it, `#rrggbb` sets it.
    @JsonKey(includeIfNull: false) String? color,
  }) = _ShoppingListUpdate;

  factory ShoppingListUpdate.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListUpdateFromJson(json);
}

/// `PUT /shopping/lists/{id}` replaces every field (an omitted `budget`
/// becomes 0, an omitted `description` becomes '') except `storeId` and
/// `color`, which the server keeps when omitted. A null field means
/// "unchanged", so the repository fills the gaps from the current list.
extension ShoppingListUpdateMerge on ShoppingListUpdate {
  bool get isComplete =>
      name != null &&
      description != null &&
      defaultCategory != null &&
      budget != null;

  ShoppingListUpdate filledFrom(ShoppingListOut current) => ShoppingListUpdate(
    name: name ?? current.name,
    description: description ?? current.description,
    defaultCategory: defaultCategory ?? current.defaultCategory,
    budget: budget ?? current.budget,
    storeId: storeId,
    color: color,
  );
}

@freezed
abstract class ShoppingListOut with _$ShoppingListOut {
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
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? completedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    @Default(0) int itemCount,
    @Default(0) int checkedCount,
    @Default('') String defaultCategory,
    @Default(false) bool isTemplate,
    String? sourceTemplateId,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) @Default(0) int budget,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int estimatedTotal,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson)
    @Default(0)
    int actualTotal,
    String? storeId,

    /// `#rrggbb`; empty when the list has no color.
    @Default('') String color,
  }) = _ShoppingListOut;

  factory ShoppingListOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListOutFromJson(json);
}

@freezed
abstract class ShoppingListQuery with _$ShoppingListQuery {
  const ShoppingListQuery._();

  const factory ShoppingListQuery({
    @JsonKey(
      fromJson: _nullableShoppingListStatusFromJson,
      toJson: _nullableShoppingListStatusToJson,
    )
    ShoppingListStatus? status,
    @JsonKey(name: 'isTemplate') bool? isTemplate,
    String? storeId,
  }) = _ShoppingListQuery;

  factory ShoppingListQuery.fromJson(Map<String, dynamic> json) =>
      _$ShoppingListQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (status != null) params['status'] = status!.toJson();
    if (isTemplate != null) params['isTemplate'] = '$isTemplate';
    if (storeId != null) params['storeId'] = storeId;
    return params;
  }
}

// ─── Shopping Item Models ─────────────────────────────────────────────────────

@freezed
abstract class ShoppingItemCreate with _$ShoppingItemCreate {
  const factory ShoppingItemCreate({
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int quantity,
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
abstract class ShoppingItemUpdate with _$ShoppingItemUpdate {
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

/// `PUT /shopping/lists/{list_id}/items/{id}` replaces every field: an omitted
/// `actualPrice` becomes 0, an omitted `actualQuantity` / `foodItemId` is
/// cleared and an omitted `unit` fails the backend enum. A null field on
/// [ShoppingItemUpdate] means "unchanged", so the repository fills the gaps
/// from the current item before sending. To clear a value send its empty
/// form: `estimatedPrice: 0`, `storeIds: []`, `notes: ''`. A food/supplies
/// link cannot be cleared through a partial update.
extension ShoppingItemUpdateMerge on ShoppingItemUpdate {
  ShoppingItemUpdate filledFrom(ShoppingItemOut current) => ShoppingItemUpdate(
    name: name ?? current.name,
    quantity: quantity ?? current.quantity,
    unit: unit ?? current.unit,
    notes: notes ?? current.notes,
    category: category ?? current.category,
    foodItemId: foodItemId ?? current.foodItem?.id,
    suppliesItemId: suppliesItemId ?? current.suppliesItem?.id,
    storeIds:
        storeIds ??
        current.stores.map((store) => store.id).toList(growable: false),
    estimatedPrice: estimatedPrice ?? current.estimatedPrice,
    actualPrice: actualPrice ?? current.actualPrice,
    actualQuantity: actualQuantity ?? current.actualQuantity,
  );
}

/// Units accepted by the backend `shopping_items.unit` enum. Any other string
/// is rejected when an item is created or updated.
const List<String> kShoppingItemUnits = <String>[
  'pieces',
  'grams',
  'kg',
  'ml',
  'liters',
  'oz',
  'lbs',
  'cup',
  'tbsp',
  'tsp',
  'fl_oz',
  'mg',
  'pinch',
  'dash',
  'bunch',
  'slice',
  'clove',
  'can',
  'package',
  'stick',
  'handful',
];

@freezed
abstract class ShoppingItemOut with _$ShoppingItemOut {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingItemOut({
    required String id,
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int quantity,
    required String unit,
    required bool checked,
    @Default('') String origin,
    @Default('') String notes,
    @Default('food') String category,
    String? sourceItemId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
abstract class CompleteItemAction with _$CompleteItemAction {
  const factory CompleteItemAction({
    required String shoppingItemId,
    required String action,
    String? linkToId,
  }) = _CompleteItemAction;

  factory CompleteItemAction.fromJson(Map<String, dynamic> json) =>
      _$CompleteItemActionFromJson(json);
}

@freezed
abstract class CompleteListRequest with _$CompleteListRequest {
  const factory CompleteListRequest({
    @Default(<CompleteItemAction>[]) List<CompleteItemAction> itemActions,
  }) = _CompleteListRequest;

  factory CompleteListRequest.fromJson(Map<String, dynamic> json) =>
      _$CompleteListRequestFromJson(json);
}

@freezed
abstract class ToggleItemRequest with _$ToggleItemRequest {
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
abstract class SyncItemsRequest with _$SyncItemsRequest {
  const factory SyncItemsRequest({required List<String> itemIds}) =
      _SyncItemsRequest;

  factory SyncItemsRequest.fromJson(Map<String, dynamic> json) =>
      _$SyncItemsRequestFromJson(json);
}

/// `PATCH /shopping/lists/{id}/sync-items` result. The server answers 422
/// when every item failed.
@freezed
abstract class SyncItemsResult with _$SyncItemsResult {
  const factory SyncItemsResult({
    @Default(0) int created,
    @Default(0) int failed,
  }) = _SyncItemsResult;

  factory SyncItemsResult.fromJson(Map<String, dynamic> json) =>
      _$SyncItemsResultFromJson(json);
}

// ─── Price History ────────────────────────────────────────────────────────────

@freezed
abstract class ShoppingPriceHistoryOut with _$ShoppingPriceHistoryOut {
  const factory ShoppingPriceHistoryOut({
    required String id,
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int price,
    required int quantity,
    required String unit,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? purchasedAt,
    String? storeId,
    String? storeName,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  }) = _ShoppingPriceHistoryOut;

  factory ShoppingPriceHistoryOut.fromJson(Map<String, dynamic> json) =>
      _$ShoppingPriceHistoryOutFromJson(json);
}

// ─── Analytics Models (new backend shapes) ────────────────────────────────────

@freezed
abstract class SpendingPeriod with _$SpendingPeriod {
  const factory SpendingPeriod({
    required String period,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int total,
    @Default(0) int itemCount,
  }) = _SpendingPeriod;

  factory SpendingPeriod.fromJson(Map<String, dynamic> json) =>
      _$SpendingPeriodFromJson(json);
}

@freezed
abstract class StoreSpending with _$StoreSpending {
  const factory StoreSpending({
    String? storeId,
    required String storeName,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int total,
  }) = _StoreSpending;

  factory StoreSpending.fromJson(Map<String, dynamic> json) =>
      _$StoreSpendingFromJson(json);
}

@freezed
abstract class TopItem with _$TopItem {
  const factory TopItem({
    required String name,
    @JsonKey(fromJson: _intFromJson, toJson: _intToJson) required int total,
    @Default(0) int count,
  }) = _TopItem;

  factory TopItem.fromJson(Map<String, dynamic> json) =>
      _$TopItemFromJson(json);
}

@freezed
abstract class SpendingOverview with _$SpendingOverview {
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
abstract class FrequencyItem with _$FrequencyItem {
  const factory FrequencyItem({
    required String name,
    @Default(0) int purchaseCount,
    @JsonKey(name: 'avgDaysBetween') @Default(0) int avgDaysBetween,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? lastPurchased,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? predictedNext,
  }) = _FrequencyItem;

  factory FrequencyItem.fromJson(Map<String, dynamic> json) =>
      _$FrequencyItemFromJson(json);
}

@freezed
abstract class FrequencyResult with _$FrequencyResult {
  @JsonSerializable(explicitToJson: true)
  const factory FrequencyResult({
    @Default(<FrequencyItem>[]) List<FrequencyItem> items,
  }) = _FrequencyResult;

  factory FrequencyResult.fromJson(Map<String, dynamic> json) =>
      _$FrequencyResultFromJson(json);
}

@freezed
abstract class SeasonalItem with _$SeasonalItem {
  const factory SeasonalItem({
    required String name,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? lastBought,
    @Default(0) int yearsBought,
  }) = _SeasonalItem;

  factory SeasonalItem.fromJson(Map<String, dynamic> json) =>
      _$SeasonalItemFromJson(json);
}

@freezed
abstract class SeasonalResult with _$SeasonalResult {
  @JsonSerializable(explicitToJson: true)
  const factory SeasonalResult({
    @Default(<SeasonalItem>[]) List<SeasonalItem> suggestions,
  }) = _SeasonalResult;

  factory SeasonalResult.fromJson(Map<String, dynamic> json) =>
      _$SeasonalResultFromJson(json);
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
abstract class ShoppingSSEEvent with _$ShoppingSSEEvent {
  @JsonSerializable(explicitToJson: true)
  const factory ShoppingSSEEvent({
    @JsonKey(
      fromJson: ShoppingSSEEventType.fromJson,
      toJson: _shoppingSSEEventTypeToJson,
    )
    required ShoppingSSEEventType type,
    String? userId,
    @JsonKey(fromJson: _nullableIntFromJson, toJson: _nullableIntToJson)
    int? count,
    ShoppingItemOut? item,
    ShoppingListOut? list,
  }) = _ShoppingSSEEvent;

  factory ShoppingSSEEvent.fromJson(Map<String, dynamic> json) =>
      _$ShoppingSSEEventFromJson(json);
}

String _shoppingSSEEventTypeToJson(ShoppingSSEEventType t) => t.toJson();
