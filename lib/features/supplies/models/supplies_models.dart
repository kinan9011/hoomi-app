// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';

part 'supplies_models.freezed.dart';
part 'supplies_models.g.dart';

// ─── Category Models ─────────────────────────────────────────────────────────

@freezed
class SupplyCategoryCreate with _$SupplyCategoryCreate {
  const factory SupplyCategoryCreate({
    required String name,
    required String description,
  }) = _SupplyCategoryCreate;

  factory SupplyCategoryCreate.fromJson(Map<String, dynamic> json) =>
      _$SupplyCategoryCreateFromJson(json);
}

@freezed
class SupplyCategoryUpdate with _$SupplyCategoryUpdate {
  const factory SupplyCategoryUpdate({
    required String name,
    required String description,
  }) = _SupplyCategoryUpdate;

  factory SupplyCategoryUpdate.fromJson(Map<String, dynamic> json) =>
      _$SupplyCategoryUpdateFromJson(json);
}

@freezed
class SupplyCategoryOut with _$SupplyCategoryOut {
  const factory SupplyCategoryOut({
    required String id,
    required String name,
    required String description,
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
    required int itemCount,
  }) = _SupplyCategoryOut;

  factory SupplyCategoryOut.fromJson(Map<String, dynamic> json) =>
      _$SupplyCategoryOutFromJson(json);
}

// ─── Batch Models ─────────────────────────────────────────────────────────────

@freezed
class SupplyItemBatchCreate with _$SupplyItemBatchCreate {
  @JsonSerializable(explicitToJson: true)
  const factory SupplyItemBatchCreate({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? price,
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
class SupplyItemBatchUpdate with _$SupplyItemBatchUpdate {
  @JsonSerializable(explicitToJson: true)
  const factory SupplyItemBatchUpdate({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? price,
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
  }) = _SupplyItemBatchUpdate;

  factory SupplyItemBatchUpdate.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemBatchUpdateFromJson(json);
}

@freezed
class SupplyItemBatchOut with _$SupplyItemBatchOut {
  const factory SupplyItemBatchOut({
    required String id,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? price,
    required String batchNumber,
    required String lotNumber,
    required String manufacturer,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
    )
    DateTime? purchaseDate,
    required String notes,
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
  }) = _SupplyItemBatchOut;

  factory SupplyItemBatchOut.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemBatchOutFromJson(json);
}

// ─── Item Models ──────────────────────────────────────────────────────────────

@freezed
class SupplyItemCreate with _$SupplyItemCreate {
  @JsonSerializable(explicitToJson: true)
  const factory SupplyItemCreate({
    required String name,
    required String description,
    String? categoryId,
    String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    required int lowStockThreshold,
    required String notes,
    required String icon,
  }) = _SupplyItemCreate;

  factory SupplyItemCreate.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemCreateFromJson(json);
}

@freezed
class SupplyItemUpdate with _$SupplyItemUpdate {
  @JsonSerializable(explicitToJson: true)
  const factory SupplyItemUpdate({
    required String name,
    required String description,
    String? categoryId,
    String? locationId,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    required int lowStockThreshold,
    required String notes,
    required String icon,
  }) = _SupplyItemUpdate;

  factory SupplyItemUpdate.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemUpdateFromJson(json);
}

@freezed
class SupplyItemOut with _$SupplyItemOut {
  const factory SupplyItemOut({
    required String id,
    required String name,
    required String description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    @JsonKey(fromJson: _nullableExpiryFromJson)
    String? expiryDate,
    required int lowStockThreshold,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? price,
    required String barcode,
    required String notes,
    required String icon,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? consumedAt,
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
    String? categoryId,
    SupplyCategoryOut? category,
    SupplyLocationSummary? location,
    @Default(<SupplyItemBatchOut>[]) List<SupplyItemBatchOut> batches,
  }) = _SupplyItemOut;

  factory SupplyItemOut.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemOutFromJson(json);
}

// ─── Location Summary ─────────────────────────────────────────────────────────

@freezed
class SupplyLocationSummary with _$SupplyLocationSummary {
  const factory SupplyLocationSummary({
    required String id,
    required String name,
    required String description,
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
  }) = _SupplyLocationSummary;

  factory SupplyLocationSummary.fromJson(Map<String, dynamic> json) =>
      _$SupplyLocationSummaryFromJson(json);
}

// ─── Query + Paginated Models ─────────────────────────────────────────────────

@freezed
class SupplyItemQuery with _$SupplyItemQuery {
  const SupplyItemQuery._();

  const factory SupplyItemQuery({
    String? categoryId,
    String? locationId,
    String? search,
    bool? lowStock,
    int? page,
    int? pageSize,
  }) = _SupplyItemQuery;

  factory SupplyItemQuery.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (categoryId != null) params['categoryId'] = categoryId!;
    if (locationId != null) params['locationId'] = locationId!;
    if (lowStock != null) params['lowStock'] = lowStock!;
    final p = page ?? 1;
    final ps = pageSize ?? 25;
    params['limit'] = ps;
    params['offset'] = (p - 1) * ps;
    return params;
  }
}

@freezed
class SupplyItemPaginatedResult with _$SupplyItemPaginatedResult {
  const factory SupplyItemPaginatedResult({
    required List<SupplyItemOut> items,
    required int total,
  }) = _SupplyItemPaginatedResult;

  factory SupplyItemPaginatedResult.fromJson(Map<String, dynamic> json) =>
      _$SupplyItemPaginatedResultFromJson(json);
}

// ─── Restock Request ──────────────────────────────────────────────────────────

@freezed
class SupplyRestockRequest with _$SupplyRestockRequest {
  const factory SupplyRestockRequest({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    required String notes,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? purchaseDate,
  }) = _SupplyRestockRequest;

  factory SupplyRestockRequest.fromJson(Map<String, dynamic> json) =>
      _$SupplyRestockRequestFromJson(json);
}

// ─── Consume Request ──────────────────────────────────────────────────────────

@freezed
class SupplyConsumeRequest with _$SupplyConsumeRequest {
  const factory SupplyConsumeRequest({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    @JsonKey(includeIfNull: false) String? notes,
  }) = _SupplyConsumeRequest;

  factory SupplyConsumeRequest.fromJson(Map<String, dynamic> json) =>
      _$SupplyConsumeRequestFromJson(json);
}

// ─── Stats Models ─────────────────────────────────────────────────────────────

@freezed
class SupplyStats with _$SupplyStats {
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

Object? _nullableNumToJson(num? value) => value;

num _numFromJson(Object? value) => _nullableNumFromJson(value) ?? 0;

Object _numToJson(num value) => value;

String _pantryUnitToJson(PantryUnit u) => u.toJson();
