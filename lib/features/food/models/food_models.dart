// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';

part 'food_models.freezed.dart';
part 'food_models.g.dart';

// ─── Category Models ─────────────────────────────────────────────────────────

@freezed
class FoodCategoryCreate with _$FoodCategoryCreate {
  const factory FoodCategoryCreate({
    required String name,
    required String description,
  }) = _FoodCategoryCreate;

  factory FoodCategoryCreate.fromJson(Map<String, dynamic> json) =>
      _$FoodCategoryCreateFromJson(json);
}

@freezed
class FoodCategoryUpdate with _$FoodCategoryUpdate {
  const factory FoodCategoryUpdate({
    required String name,
    required String description,
  }) = _FoodCategoryUpdate;

  factory FoodCategoryUpdate.fromJson(Map<String, dynamic> json) =>
      _$FoodCategoryUpdateFromJson(json);
}

@freezed
class FoodCategoryOut with _$FoodCategoryOut {
  const factory FoodCategoryOut({
    required String id,
    required String name,
    required String description,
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
    required int itemCount,
  }) = _FoodCategoryOut;

  factory FoodCategoryOut.fromJson(Map<String, dynamic> json) =>
      _$FoodCategoryOutFromJson(json);
}

// ─── Batch Models ─────────────────────────────────────────────────────────────

@freezed
class FoodItemBatchCreate with _$FoodItemBatchCreate {
  @JsonSerializable(explicitToJson: true)
  const factory FoodItemBatchCreate({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
      includeIfNull: false,
    )
    DateTime? expiryDate,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? price,
    required String batchNumber,
    required String lotNumber,
    required String manufacturer,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
      includeIfNull: false,
    )
    DateTime? purchaseDate,
    required String notes,
  }) = _FoodItemBatchCreate;

  factory FoodItemBatchCreate.fromJson(Map<String, dynamic> json) =>
      _$FoodItemBatchCreateFromJson(json);
}

@freezed
class FoodItemBatchUpdate with _$FoodItemBatchUpdate {
  @JsonSerializable(explicitToJson: true)
  const factory FoodItemBatchUpdate({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
      includeIfNull: false,
    )
    DateTime? expiryDate,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? price,
    required String batchNumber,
    required String lotNumber,
    required String manufacturer,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
      includeIfNull: false,
    )
    DateTime? purchaseDate,
    required String notes,
  }) = _FoodItemBatchUpdate;

  factory FoodItemBatchUpdate.fromJson(Map<String, dynamic> json) =>
      _$FoodItemBatchUpdateFromJson(json);
}

@freezed
class FoodItemBatchOut with _$FoodItemBatchOut {
  const factory FoodItemBatchOut({
    required String id,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? expiryDate,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? price,
    required String batchNumber,
    required String lotNumber,
    required String manufacturer,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDate,
    required String notes,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? consumedAt,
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
  }) = _FoodItemBatchOut;

  factory FoodItemBatchOut.fromJson(Map<String, dynamic> json) =>
      _$FoodItemBatchOutFromJson(json);
}

// ─── Item Models ──────────────────────────────────────────────────────────────

@freezed
class FoodItemCreate with _$FoodItemCreate {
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
  }) = _FoodItemCreate;

  factory FoodItemCreate.fromJson(Map<String, dynamic> json) =>
      _$FoodItemCreateFromJson(json);
}

@freezed
class FoodItemUpdate with _$FoodItemUpdate {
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
  }) = _FoodItemUpdate;

  factory FoodItemUpdate.fromJson(Map<String, dynamic> json) =>
      _$FoodItemUpdateFromJson(json);
}

@freezed
class FoodItemOut with _$FoodItemOut {
  const factory FoodItemOut({
    required String id,
    required String name,
    required String description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? expiryDate,
    required int lowStockThreshold,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? price,
    required String barcode,
    required String notes,
    required String icon,
    required String imageURL,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? consumedAt,
    @Default(<int>[]) List<int> firedReminders,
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
    FoodCategoryOut? category,
    FoodLocationSummary? location,
    @Default(<FoodWarningOut>[]) List<FoodWarningOut> warnings,
    @Default(<FoodItemBatchOut>[]) List<FoodItemBatchOut> batches,
  }) = _FoodItemOut;

  factory FoodItemOut.fromJson(Map<String, dynamic> json) =>
      _$FoodItemOutFromJson(json);
}

// ─── Query + Paginated Models ─────────────────────────────────────────────────

@freezed
class FoodItemQuery with _$FoodItemQuery {
  const FoodItemQuery._();

  const factory FoodItemQuery({
    String? q,
    String? categoryId,
    bool? expired,
    bool? expiringSoon,
    bool? lowStock,
    String? locationId,
    int? limit,
    int? offset,
  }) = _FoodItemQuery;

  factory FoodItemQuery.fromJson(Map<String, dynamic> json) =>
      _$FoodItemQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (q != null) params['q'] = q!;
    if (categoryId != null) params['categoryId'] = categoryId!;
    if (expired != null) params['expired'] = expired!;
    if (expiringSoon != null) params['expiringSoon'] = expiringSoon!;
    if (lowStock != null) params['lowStock'] = lowStock!;
    if (locationId != null) params['locationId'] = locationId!;
    if (limit != null) params['limit'] = limit!;
    if (offset != null) params['offset'] = offset!;
    return params;
  }
}

@freezed
class FoodItemPaginatedResult with _$FoodItemPaginatedResult {
  const factory FoodItemPaginatedResult({
    required List<FoodItemOut> items,
    required int total,
  }) = _FoodItemPaginatedResult;

  factory FoodItemPaginatedResult.fromJson(Map<String, dynamic> json) =>
      _$FoodItemPaginatedResultFromJson(json);
}

// ─── Consume Request ──────────────────────────────────────────────────────────

@freezed
class ConsumeRequest with _$ConsumeRequest {
  const factory ConsumeRequest({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
  }) = _ConsumeRequest;

  factory ConsumeRequest.fromJson(Map<String, dynamic> json) =>
      _$ConsumeRequestFromJson(json);
}

// ─── Warning + Stats + Location Count ────────────────────────────────────────

@freezed
class FoodWarningOut with _$FoodWarningOut {
  const factory FoodWarningOut({
    required String id,
    required String warningId,
    required String title,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? publishedDate,
    required String detailUrl,
  }) = _FoodWarningOut;

  factory FoodWarningOut.fromJson(Map<String, dynamic> json) =>
      _$FoodWarningOutFromJson(json);
}

@freezed
class FoodStats with _$FoodStats {
  const factory FoodStats({
    required int totalItems,
    required int expiringSoon,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num stockValue,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num healthScore,
  }) = _FoodStats;

  factory FoodStats.fromJson(Map<String, dynamic> json) =>
      _$FoodStatsFromJson(json);
}

// ─── Expiry Stats (PAN-21) ──────────────────────────────────────────────────

@freezed
class FoodExpiryStats with _$FoodExpiryStats {
  const factory FoodExpiryStats({
    @Default(0) int expiredCount,
    @Default(0) int expiringSoonCount,
  }) = _FoodExpiryStats;

  factory FoodExpiryStats.fromJson(Map<String, dynamic> json) =>
      _$FoodExpiryStatsFromJson(json);
}

@freezed
class LocationCount with _$LocationCount {
  const factory LocationCount({
    required String locationId,
    required String locationName,
    required int count,
  }) = _LocationCount;

  factory LocationCount.fromJson(Map<String, dynamic> json) =>
      _$LocationCountFromJson(json);
}

@freezed
class FoodLocationSummary with _$FoodLocationSummary {
  const factory FoodLocationSummary({
    required String id,
    required String name,
    required String description,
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
  }) = _FoodLocationSummary;

  factory FoodLocationSummary.fromJson(Map<String, dynamic> json) =>
      _$FoodLocationSummaryFromJson(json);
}

// ─── Audit Log Models ─────────────────────────────────────────────────────────

@freezed
class FoodAuditLogOut with _$FoodAuditLogOut {
  const factory FoodAuditLogOut({
    required String id,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    String? foodItemId,
    required String itemName,
    required String categoryName,
    required String locationName,
    required String action,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num quantity,
    @JsonKey(fromJson: PantryUnit.fromJson, toJson: _pantryUnitToJson)
    required PantryUnit unit,
  }) = _FoodAuditLogOut;

  factory FoodAuditLogOut.fromJson(Map<String, dynamic> json) =>
      _$FoodAuditLogOutFromJson(json);
}

@freezed
class FoodAuditLogPaginatedResult with _$FoodAuditLogPaginatedResult {
  const factory FoodAuditLogPaginatedResult({
    required List<FoodAuditLogOut> entries,
    required int total,
  }) = _FoodAuditLogPaginatedResult;

  factory FoodAuditLogPaginatedResult.fromJson(Map<String, dynamic> json) =>
      _$FoodAuditLogPaginatedResultFromJson(json);
}

@freezed
class FoodAuditLogQuery with _$FoodAuditLogQuery {
  const FoodAuditLogQuery._();

  const factory FoodAuditLogQuery({
    int? limit,
    int? offset,
  }) = _FoodAuditLogQuery;

  factory FoodAuditLogQuery.fromJson(Map<String, dynamic> json) =>
      _$FoodAuditLogQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (limit != null) params['limit'] = limit!;
    if (offset != null) params['offset'] = offset!;
    return params;
  }
}

// ─── Barcode Model ────────────────────────────────────────────────────────────

@freezed
class FoodBarcodeResult with _$FoodBarcodeResult {
  const factory FoodBarcodeResult({
    required String barcode,
    required String name,
    required String description,
    required String brand,
    required String quantity,
    required String imageURL,
  }) = _FoodBarcodeResult;

  factory FoodBarcodeResult.fromJson(Map<String, dynamic> json) =>
      _$FoodBarcodeResultFromJson(json);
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
