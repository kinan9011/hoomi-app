// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';

part 'food_models.freezed.dart';
part 'food_models.g.dart';

// ─── Category Models ─────────────────────────────────────────────────────────

@freezed
abstract class FoodCategoryCreate with _$FoodCategoryCreate {
  const factory FoodCategoryCreate({
    required String name,
    required String description,
  }) = _FoodCategoryCreate;

  factory FoodCategoryCreate.fromJson(Map<String, dynamic> json) =>
      _$FoodCategoryCreateFromJson(json);
}

@freezed
abstract class FoodCategoryUpdate with _$FoodCategoryUpdate {
  const factory FoodCategoryUpdate({
    required String name,
    required String description,
  }) = _FoodCategoryUpdate;

  factory FoodCategoryUpdate.fromJson(Map<String, dynamic> json) =>
      _$FoodCategoryUpdateFromJson(json);
}

@freezed
abstract class FoodCategoryOut with _$FoodCategoryOut {
  const factory FoodCategoryOut({
    required String id,
    required String name,
    required String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    required int itemCount,
  }) = _FoodCategoryOut;

  factory FoodCategoryOut.fromJson(Map<String, dynamic> json) =>
      _$FoodCategoryOutFromJson(json);
}

// ─── Batch Models ─────────────────────────────────────────────────────────────

@freezed
abstract class FoodItemBatchCreate with _$FoodItemBatchCreate {
  @JsonSerializable(explicitToJson: true)
  const factory FoodItemBatchCreate({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
    required num quantity,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? expiryDate,

    /// Major currency units (e.g. 2.49). The wire value is integer cents.
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    required String batchNumber,
    required String lotNumber,
    required String manufacturer,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? purchaseDate,
    required String notes,
  }) = _FoodItemBatchCreate;

  factory FoodItemBatchCreate.fromJson(Map<String, dynamic> json) =>
      _$FoodItemBatchCreateFromJson(json);
}

@freezed
abstract class FoodItemBatchUpdate with _$FoodItemBatchUpdate {
  /// Full-form batch PUT. The server treats an omitted field as unchanged and
  /// `""` as "clear" (F4), so every field is sent: a null date goes out as
  /// `""` and clears the stored date.
  @JsonSerializable(explicitToJson: true)
  const factory FoodItemBatchUpdate({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
    required num quantity,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? expiryDate,

    /// Major currency units (e.g. 2.49). The wire value is integer cents;
    /// null goes out as 0 (no price), since an omitted price is "unchanged".
    @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? price,
    required String batchNumber,
    required String lotNumber,
    required String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? purchaseDate,
    required String notes,
  }) = _FoodItemBatchUpdate;

  factory FoodItemBatchUpdate.fromJson(Map<String, dynamic> json) =>
      _$FoodItemBatchUpdateFromJson(json);
}

@freezed
abstract class FoodItemBatchOut with _$FoodItemBatchOut {
  const factory FoodItemBatchOut({
    required String id,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expiryDate,

    /// Major currency units (e.g. 2.49). The wire value is integer cents.
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    required String batchNumber,
    required String lotNumber,
    required String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
    required String notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? consumedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _FoodItemBatchOut;

  factory FoodItemBatchOut.fromJson(Map<String, dynamic> json) =>
      _$FoodItemBatchOutFromJson(json);
}

// ─── Item Models ──────────────────────────────────────────────────────────────

@freezed
abstract class FoodItemCreate with _$FoodItemCreate {
  @JsonSerializable(explicitToJson: true)
  const factory FoodItemCreate({
    required String name,
    required String description,
    String? categoryId,
    String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    required int lowStockThreshold,
    required String barcode,
    required String notes,
    required String icon,
    required String imageURL,
    required FoodItemBatchCreate firstBatch,

    /// Product facts (FB3), usually copied from a barcode lookup.
    @Default('') String brand,
    @Default('') String packageSize,
    @Default(<String>[]) List<String> allergens,
    @Default('') String nutriScore,
    @JsonKey(includeIfNull: false) FoodNutriments? nutrimentsPer100g,
  }) = _FoodItemCreate;

  factory FoodItemCreate.fromJson(Map<String, dynamic> json) =>
      _$FoodItemCreateFromJson(json);
}

@freezed
abstract class FoodItemUpdate with _$FoodItemUpdate {
  @JsonSerializable(explicitToJson: true)
  const factory FoodItemUpdate({
    required String name,
    required String description,
    String? categoryId,
    String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    required int lowStockThreshold,
    required String barcode,
    required String notes,
    required String icon,
    required String imageURL,

    /// Product facts (FB3). Unlike the fields above these are not replaced
    /// by the PUT: null is omitted and keeps the stored value; `""` / `[]`
    /// / an empty [FoodNutriments] clears it.
    @JsonKey(includeIfNull: false) String? brand,
    @JsonKey(includeIfNull: false) String? packageSize,
    @JsonKey(includeIfNull: false) List<String>? allergens,
    @JsonKey(includeIfNull: false) String? nutriScore,
    @JsonKey(includeIfNull: false) FoodNutriments? nutrimentsPer100g,
  }) = _FoodItemUpdate;

  factory FoodItemUpdate.fromJson(Map<String, dynamic> json) =>
      _$FoodItemUpdateFromJson(json);
}

@freezed
abstract class FoodItemOut with _$FoodItemOut {
  const factory FoodItemOut({
    required String id,
    required String name,
    required String description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    @Default(0)
    num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expiryDate,
    required int lowStockThreshold,

    /// Major currency units (e.g. 2.49). The wire value is integer cents.
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    required String barcode,
    required String notes,
    required String icon,
    required String imageURL,
    @Default('') String brand,

    /// Package size text from the label, e.g. "400 g" — not stock quantity.
    @Default('') String packageSize,
    @Default(<String>[]) List<String> allergens,

    /// `a`–`e`, or `""` when unknown.
    @Default('') String nutriScore,
    @Default(FoodNutriments()) FoodNutriments nutrimentsPer100g,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? consumedAt,
    @Default(<int>[]) List<int> firedReminders,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    FoodCategoryOut? category,
    FoodLocationSummary? location,
    @Default(<FoodWarningOut>[]) List<FoodWarningOut> warnings,
    @Default(<FoodItemBatchOut>[]) List<FoodItemBatchOut> batches,
  }) = _FoodItemOut;

  factory FoodItemOut.fromJson(Map<String, dynamic> json) =>
      _$FoodItemOutFromJson(json);
}

// ─── Query + Paginated Models ─────────────────────────────────────────────────

/// `locationId` value for "items without a location" (list filter) — the
/// by-location endpoint reports that bucket with an empty id and name.
const String kFoodNoLocationId = 'none';

@freezed
abstract class FoodItemQuery with _$FoodItemQuery {
  const FoodItemQuery._();

  /// `GET /api/v1/food/items` query. The backend reads exactly these keys
  /// and silently drops anything else:
  /// - [q]: case-insensitive search over name, description and notes.
  /// - [name]: name-only "contains" filter, AND-ed with [q] when both set.
  /// - [locationId]: a location id, or [kFoodNoLocationId] for items
  ///   without a location.
  /// - [expired]: an unconsumed batch expires today or earlier.
  /// - [expiringSoon]: an unconsumed batch expires **tomorrow or earlier**
  ///   (already-expired included). For "within N days, not yet expired"
  ///   use [expiresWithinDays].
  /// - [expiresWithinDays]: an unconsumed batch expires in (today,
  ///   today + N], "today" in the group's time zone — the stats window.
  /// - [lowStock]: threshold > 0 and active quantity <= threshold.
  /// - [includeConsumed]: also list fully consumed items (server default:
  ///   hidden).
  /// - [sort]: `name` (default), `createdAt`, `expiryDate`, `quantity`,
  ///   `price`, `category` or `location`; [order] `asc`/`desc` (default asc,
  ///   createdAt desc).
  /// - [limit]: page size, server default 12, max 200. [offset]: page start.
  /// Boolean filters are sent only when `true` — `false` means "no filter"
  /// on the server too.
  const factory FoodItemQuery({
    String? q,
    String? name,
    String? categoryId,
    bool? expired,
    bool? expiringSoon,
    bool? lowStock,
    String? locationId,
    int? limit,
    int? offset,
    String? sort,
    String? order,
    int? expiresWithinDays,
    bool? includeConsumed,
  }) = _FoodItemQuery;

  static const String sortByName = 'name';
  static const String sortByCreatedAt = 'createdAt';
  static const String sortByExpiryDate = 'expiryDate';

  factory FoodItemQuery.fromJson(Map<String, dynamic> json) =>
      _$FoodItemQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    final search = q?.trim();
    if (search != null && search.isNotEmpty) params['q'] = search;
    final nameTerm = name?.trim();
    if (nameTerm != null && nameTerm.isNotEmpty) params['name'] = nameTerm;
    if (categoryId != null && categoryId!.isNotEmpty) {
      params['categoryId'] = categoryId!;
    }
    if (locationId != null && locationId!.isNotEmpty) {
      params['locationId'] = locationId!;
    }
    if (expired == true) params['expired'] = true;
    if (expiringSoon == true) params['expiringSoon'] = true;
    if (lowStock == true) params['lowStock'] = true;
    if (expiresWithinDays != null && expiresWithinDays! >= 0) {
      params['expiresWithinDays'] = expiresWithinDays!;
    }
    if (includeConsumed == true) params['includeConsumed'] = true;
    if (sort != null && sort!.isNotEmpty) params['sort'] = sort!;
    if (order != null && order!.isNotEmpty) params['order'] = order!;
    if (limit != null) params['limit'] = limit!;
    if (offset != null) params['offset'] = offset!;
    return params;
  }
}

@freezed
abstract class FoodItemPaginatedResult with _$FoodItemPaginatedResult {
  const factory FoodItemPaginatedResult({
    required List<FoodItemOut> items,
    required int total,
  }) = _FoodItemPaginatedResult;

  factory FoodItemPaginatedResult.fromJson(Map<String, dynamic> json) =>
      _$FoodItemPaginatedResultFromJson(json);
}

// ─── Consume Request ──────────────────────────────────────────────────────────

@freezed
abstract class ConsumeRequest with _$ConsumeRequest {
  const factory ConsumeRequest({
    @JsonKey(fromJson: _numFromJson, toJson: _wireQuantityToJson)
    required num quantity,
  }) = _ConsumeRequest;

  factory ConsumeRequest.fromJson(Map<String, dynamic> json) =>
      _$ConsumeRequestFromJson(json);
}

// ─── Warning + Stats + Location Count ────────────────────────────────────────

@freezed
abstract class FoodWarningOut with _$FoodWarningOut {
  const factory FoodWarningOut({
    required String id,
    required String warningId,
    required String title,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? publishedDate,
    required String detailUrl,
  }) = _FoodWarningOut;

  factory FoodWarningOut.fromJson(Map<String, dynamic> json) =>
      _$FoodWarningOutFromJson(json);
}

@freezed
abstract class FoodStats with _$FoodStats {
  const factory FoodStats({
    required int totalItems,
    required int expiringSoon,

    /// Sum of active batch prices in major currency units (wire: cents).
    @JsonKey(fromJson: _centsOrZeroFromJson, toJson: _centsOrZeroToJson)
    @Default(0)
    num stockValue,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    @Default(0)
    num healthScore,
  }) = _FoodStats;

  factory FoodStats.fromJson(Map<String, dynamic> json) =>
      _$FoodStatsFromJson(json);
}

// ─── Expiry Stats (PAN-21) ──────────────────────────────────────────────────

@freezed
abstract class FoodExpiryStats with _$FoodExpiryStats {
  const factory FoodExpiryStats({
    @Default(0) int expiredCount,
    @Default(0) int expiringSoonCount,
  }) = _FoodExpiryStats;

  factory FoodExpiryStats.fromJson(Map<String, dynamic> json) =>
      _$FoodExpiryStatsFromJson(json);
}

@freezed
abstract class LocationCount with _$LocationCount {
  const factory LocationCount({
    required String locationId,
    required String locationName,
    required int count,
  }) = _LocationCount;

  factory LocationCount.fromJson(Map<String, dynamic> json) =>
      _$LocationCountFromJson(json);
}

@freezed
abstract class FoodLocationSummary with _$FoodLocationSummary {
  const factory FoodLocationSummary({
    required String id,
    required String name,
    required String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _FoodLocationSummary;

  factory FoodLocationSummary.fromJson(Map<String, dynamic> json) =>
      _$FoodLocationSummaryFromJson(json);
}

// ─── Price History ────────────────────────────────────────────────────────────

/// One batch price change (`GET /food/items/{id}/price-history`, newest
/// first, at most 10). Prices are major currency units (wire: cents).
@freezed
abstract class FoodPriceHistoryOut with _$FoodPriceHistoryOut {
  const factory FoodPriceHistoryOut({
    required String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? previousPrice,
  }) = _FoodPriceHistoryOut;

  factory FoodPriceHistoryOut.fromJson(Map<String, dynamic> json) =>
      _$FoodPriceHistoryOutFromJson(json);
}

// ─── Audit Log Models ─────────────────────────────────────────────────────────

@freezed
abstract class FoodAuditLogOut with _$FoodAuditLogOut {
  const factory FoodAuditLogOut({
    required String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    String? foodItemId,
    required String itemName,
    required String categoryName,
    required String locationName,
    required String action,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson)
    @Default(0)
    num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
  }) = _FoodAuditLogOut;

  factory FoodAuditLogOut.fromJson(Map<String, dynamic> json) =>
      _$FoodAuditLogOutFromJson(json);
}

@freezed
abstract class FoodAuditLogPaginatedResult with _$FoodAuditLogPaginatedResult {
  const factory FoodAuditLogPaginatedResult({
    required List<FoodAuditLogOut> entries,
    required int total,
  }) = _FoodAuditLogPaginatedResult;

  factory FoodAuditLogPaginatedResult.fromJson(Map<String, dynamic> json) =>
      _$FoodAuditLogPaginatedResultFromJson(json);
}

@freezed
abstract class FoodAuditLogQuery with _$FoodAuditLogQuery {
  const FoodAuditLogQuery._();

  /// [foodItemId] keeps one item's entries; [action] is added, consumed,
  /// restocked or deleted; [from] is an RFC 3339 instant (inclusive). Server
  /// caps [limit] at 200.
  const factory FoodAuditLogQuery({
    String? foodItemId,
    String? action,
    String? from,
    int? limit,
    int? offset,
  }) = _FoodAuditLogQuery;

  factory FoodAuditLogQuery.fromJson(Map<String, dynamic> json) =>
      _$FoodAuditLogQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (foodItemId != null && foodItemId!.isNotEmpty) {
      params['foodItemId'] = foodItemId!;
    }
    if (action != null && action!.isNotEmpty) params['action'] = action!;
    if (from != null && from!.isNotEmpty) params['from'] = from!;
    if (limit != null) params['limit'] = limit!;
    if (offset != null) params['offset'] = offset!;
    return params;
  }
}

// ─── Barcode Model ────────────────────────────────────────────────────────────

@freezed
abstract class FoodBarcodeResult with _$FoodBarcodeResult {
  const factory FoodBarcodeResult({
    required String barcode,
    required String name,
    required String description,
    required String brand,

    /// Package size text, e.g. "400 g" — not stock quantity.
    required String quantity,
    required String imageURL,
    @Default('') String categories,
    @Default('') String ingredients,
    @Default(<String>[]) List<String> allergens,
    @Default('') String labels,

    /// `a`–`e`, or `""` when unknown.
    @Default('') String nutriScore,

    /// NOVA 1–4, 0 when unknown. Not stored on food items.
    @Default(0) int novaGroup,
    @Default('') String servingSize,
    @Default(FoodNutriments()) FoodNutriments nutrimentsPer100g,
  }) = _FoodBarcodeResult;

  factory FoodBarcodeResult.fromJson(Map<String, dynamic> json) =>
      _$FoodBarcodeResultFromJson(json);
}

/// Nutrition facts per 100 g/ml; null = unknown.
@freezed
abstract class FoodNutriments with _$FoodNutriments {
  const FoodNutriments._();

  const factory FoodNutriments({
    double? energyKcal,
    double? fat,
    double? saturatedFat,
    double? carbohydrates,
    double? sugars,
    double? fiber,
    double? proteins,
    double? salt,
  }) = _FoodNutriments;

  factory FoodNutriments.fromJson(Map<String, dynamic> json) =>
      _$FoodNutrimentsFromJson(json);

  bool get isEmpty => [
    energyKcal,
    fat,
    saturatedFat,
    carbohydrates,
    sugars,
    fiber,
    proteins,
    salt,
  ].every((value) => value == null);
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

/// Integer cents on the wire → major currency units in the app. The backend
/// has no "unset" price (it stores 0), so 0 reads as "no price".
num? _centsFromJson(Object? value) {
  final cents = _nullableNumFromJson(value);
  if (cents == null || cents == 0) return null;
  return cents / 100;
}

/// Major currency units → integer cents (the backend decodes into int64 and
/// rejects fractional numbers).
int? _centsToJson(num? value) {
  if (value == null || !value.isFinite) return null;
  return (value * 100).round();
}

num _centsOrZeroFromJson(Object? value) =>
    (_nullableNumFromJson(value) ?? 0) / 100;

int _centsOrZeroToJson(num value) => value.isFinite ? (value * 100).round() : 0;

int _centsOrClearToJson(num? value) => _centsToJson(value) ?? 0;

String _dateOrClearToJson(DateTime? value) => apiDateOnlyOrNull(value) ?? '';

/// Food quantities are fractional (`float64`) on the backend; whole values
/// still go out as ints so the body stays compact and stable.
num _wireQuantityToJson(num value) =>
    value.isFinite && value == value.truncateToDouble() ? value.toInt() : value;

num _numFromJson(Object? value) => _nullableNumFromJson(value) ?? 0;

Object _numToJson(num value) => value;

String _pantryUnitToJson(PantryUnit u) => u.toJson();
