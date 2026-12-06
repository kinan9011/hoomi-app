// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';

part 'supplies_models.freezed.dart';
part 'supplies_models.g.dart';

// ─── Category Models ─────────────────────────────────────────────────────────

@freezed
abstract class SupplyCategoryCreate with _$SupplyCategoryCreate {
  const factory SupplyCategoryCreate({
    required String name,
    required String description,
  }) = _SupplyCategoryCreate;

  factory SupplyCategoryCreate.fromJson(Map<String, dynamic> json) =>
      _$SupplyCategoryCreateFromJson(json);
}

@freezed
abstract class SupplyCategoryUpdate with _$SupplyCategoryUpdate {
  const factory SupplyCategoryUpdate({
    required String name,
    required String description,
  }) = _SupplyCategoryUpdate;

  factory SupplyCategoryUpdate.fromJson(Map<String, dynamic> json) =>
      _$SupplyCategoryUpdateFromJson(json);
}

@freezed
abstract class SupplyCategoryOut with _$SupplyCategoryOut {
  const factory SupplyCategoryOut({
    required String id,
    required String name,
    required String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    required int itemCount,
  }) = _SupplyCategoryOut;

  factory SupplyCategoryOut.fromJson(Map<String, dynamic> json) =>
      _$SupplyCategoryOutFromJson(json);
}

// ─── Batch Models ─────────────────────────────────────────────────────────────

@freezed
abstract class SupplyItemBatchCreate with _$SupplyItemBatchCreate {
  @JsonSerializable(explicitToJson: true)
  const factory SupplyItemBatchCreate({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required num quantity,

    /// Major currency units (e.g. 2.49). The wire value is integer cents.
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? expiryDate,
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
  }) = _SupplyItemBatchCreate;

  factory SupplyItemBatchCreate.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemBatchCreateFromJson(json);
}

@freezed
abstract class SupplyItemBatchUpdate with _$SupplyItemBatchUpdate {
  /// Full-form batch PUT. The server treats an omitted field as unchanged and
  /// `""` as "clear" (SUP4), so every field is sent: a null date goes out as
  /// `""` and clears the stored date.
  @JsonSerializable(explicitToJson: true)
  const factory SupplyItemBatchUpdate({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required num quantity,

    /// Major currency units (e.g. 2.49). The wire value is integer cents;
    /// null goes out as 0 (no price), since an omitted price is "unchanged".
    @JsonKey(fromJson: _centsFromJson, toJson: _centsOrClearToJson) num? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? expiryDate,
    required String batchNumber,
    required String lotNumber,
    required String manufacturer,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _dateOrClearToJson)
    DateTime? purchaseDate,
    required String notes,
  }) = _SupplyItemBatchUpdate;

  factory SupplyItemBatchUpdate.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemBatchUpdateFromJson(json);
}

@freezed
abstract class SupplyItemBatchOut with _$SupplyItemBatchOut {
  const factory SupplyItemBatchOut({
    required String id,
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required num quantity,

    /// Major currency units (e.g. 2.49). The wire value is integer cents.
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expiryDate,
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
  }) = _SupplyItemBatchOut;

  factory SupplyItemBatchOut.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemBatchOutFromJson(json);
}

// ─── Item Models ──────────────────────────────────────────────────────────────

@freezed
abstract class SupplyItemCreate with _$SupplyItemCreate {
  @JsonSerializable(explicitToJson: true)
  const factory SupplyItemCreate({
    required String name,
    required String description,
    String? categoryId,
    String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    required int lowStockThreshold,
    @Default('') String barcode,
    required String notes,
    required String icon,

    /// Opening stock, created atomically with the item. Omitted (no batch)
    /// when null.
    @JsonKey(includeIfNull: false) SupplyItemBatchCreate? firstBatch,
  }) = _SupplyItemCreate;

  factory SupplyItemCreate.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemCreateFromJson(json);
}

@freezed
abstract class SupplyItemUpdate with _$SupplyItemUpdate {
  @JsonSerializable(explicitToJson: true)
  const factory SupplyItemUpdate({
    required String name,
    required String description,
    String? categoryId,
    String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    required int lowStockThreshold,

    /// The PUT replaces every field: send the stored barcode back or it is
    /// wiped.
    @Default('') String barcode,
    required String notes,
    required String icon,
  }) = _SupplyItemUpdate;

  factory SupplyItemUpdate.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemUpdateFromJson(json);
}

@freezed
abstract class SupplyItemOut with _$SupplyItemOut {
  const factory SupplyItemOut({
    required String id,
    required String name,
    required String description,
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    @Default(0)
    num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    @JsonKey(fromJson: _nullableExpiryFromJson) String? expiryDate,
    required int lowStockThreshold,

    /// Major currency units (e.g. 2.49). The wire value is integer cents.
    @JsonKey(fromJson: _centsFromJson, toJson: _centsToJson) num? price,
    required String barcode,
    required String notes,
    required String icon,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? consumedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    String? categoryId,
    SupplyCategoryOut? category,
    SupplyLocationSummary? location,
    @Default(<SupplyItemBatchOut>[]) List<SupplyItemBatchOut> batches,

    /// Row version for optimistic concurrency (`If-Match`). Null from a
    /// backend that predates versions.
    int? version,
  }) = _SupplyItemOut;

  factory SupplyItemOut.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemOutFromJson(json);
}

// ─── Location Summary ─────────────────────────────────────────────────────────

@freezed
abstract class SupplyLocationSummary with _$SupplyLocationSummary {
  const factory SupplyLocationSummary({
    required String id,
    required String name,
    required String description,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _SupplyLocationSummary;

  factory SupplyLocationSummary.fromJson(Map<String, dynamic> json) =>
      _$SupplyLocationSummaryFromJson(json);
}

// ─── Query + Paginated Models ─────────────────────────────────────────────────

@freezed
abstract class SupplyItemQuery with _$SupplyItemQuery {
  const SupplyItemQuery._();

  const factory SupplyItemQuery({
    String? categoryId,
    String? locationId,
    String? search,
    bool? lowStock,
    int? page,
    int? pageSize,

    /// Server-side sort: name (default), quantity, expiry, price, category
    /// or location; [order] is `asc` or `desc`.
    String? sort,
    String? order,
  }) = _SupplyItemQuery;

  factory SupplyItemQuery.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (categoryId != null) params['categoryId'] = categoryId!;
    if (locationId != null) params['locationId'] = locationId!;
    final term = search?.trim() ?? '';
    // `search` matches name, description and category name. Do not also
    // send `name`: the backend ANDs the two, hiding description matches.
    if (term.isNotEmpty) params['search'] = term;
    if (lowStock == true) params['lowStock'] = true;
    if (sort != null && sort!.isNotEmpty) params['sort'] = sort!;
    if (order != null && order!.isNotEmpty) params['order'] = order!;
    final p = page ?? 1;
    final ps = pageSize ?? 25;
    params['limit'] = ps;
    params['offset'] = (p - 1) * ps;
    return params;
  }
}

@freezed
abstract class SupplyItemPaginatedResult with _$SupplyItemPaginatedResult {
  const factory SupplyItemPaginatedResult({
    required List<SupplyItemOut> items,
    required int total,
  }) = _SupplyItemPaginatedResult;

  factory SupplyItemPaginatedResult.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemPaginatedResultFromJson(json);
}

// ─── Restock / Consume Requests ───────────────────────────────────────────────
//
// Both endpoints decode `{"quantity": int}` strictly: any other key (notes,
// purchaseDate) is rejected with a 400. Restock inherits the latest batch's
// price; use a batch create for a priced/dated batch.

@freezed
abstract class SupplyRestockRequest with _$SupplyRestockRequest {
  const factory SupplyRestockRequest({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required num quantity,
  }) = _SupplyRestockRequest;

  factory SupplyRestockRequest.fromJson(Map<String, dynamic> json) =>
      _$SupplyRestockRequestFromJson(json);
}

@freezed
abstract class SupplyConsumeRequest with _$SupplyConsumeRequest {
  const factory SupplyConsumeRequest({
    @JsonKey(fromJson: _numFromJson, toJson: _quantityToJson)
    required num quantity,
  }) = _SupplyConsumeRequest;

  factory SupplyConsumeRequest.fromJson(Map<String, dynamic> json) =>
      _$SupplyConsumeRequestFromJson(json);
}

// ─── Stats Models ─────────────────────────────────────────────────────────────

@freezed
abstract class SupplyStats with _$SupplyStats {
  const factory SupplyStats({
    required int totalItems,
    required int lowStockCount,
    required int categoriesCount,
  }) = _SupplyStats;

  factory SupplyStats.fromJson(Map<String, dynamic> json) =>
      _$SupplyStatsFromJson(json);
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

String? _nullableExpiryFromJson(Object? value) {
  if (value is String && value.trim().isNotEmpty) return value.trim();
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

num _numFromJson(Object? value) => _nullableNumFromJson(value) ?? 0;

/// The backend decodes quantities into Go `int` and rejects `2.0` (what
/// jsonEncode emits for a whole double), so whole values go out as ints.
/// The UI only accepts whole numbers; a fraction would be rejected (400).
Object _quantityToJson(num value) =>
    value.isFinite && value == value.truncate() ? value.toInt() : value;

/// Integer cents on the wire → major currency units in the app. The backend
/// has no "unset" price (it stores 0), so 0 reads as "no price".
num? _centsFromJson(Object? value) {
  final cents = _nullableNumFromJson(value);
  if (cents == null || cents == 0) return null;
  return cents / 100;
}

/// Major currency units → integer cents (int64 on the backend, fractions
/// rejected).
int? _centsToJson(num? value) {
  if (value == null || !value.isFinite) return null;
  return (value * 100).round();
}

int _centsOrClearToJson(num? value) => _centsToJson(value) ?? 0;

String _dateOrClearToJson(DateTime? value) => apiDateOnlyOrNull(value) ?? '';

String _pantryUnitToJson(PantryUnit u) => u.toJson();
