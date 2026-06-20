// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'expenses_models.freezed.dart';
part 'expenses_models.g.dart';

// ─── Wallet Models ────────────────────────────────────────────────────────────

@freezed
class WalletCreate with _$WalletCreate {
  const factory WalletCreate({
    required String name,
    required String currency,
    @Default('') String notes,
  }) = _WalletCreate;

  factory WalletCreate.fromJson(Map<String, dynamic> json) =>
      _$WalletCreateFromJson(json);
}

@freezed
class WalletUpdate with _$WalletUpdate {
  const factory WalletUpdate({
    String? name,
    String? currency,
    String? notes,
  }) = _WalletUpdate;

  factory WalletUpdate.fromJson(Map<String, dynamic> json) =>
      _$WalletUpdateFromJson(json);
}

@freezed
class WalletOut with _$WalletOut {
  const factory WalletOut({
    required String id,
    required String name,
    required String currency,
    @Default(0.0) double balance,
    @JsonKey(name: 'is_archived') @Default(false) bool isArchived,
    @Default('') String notes,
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
  }) = _WalletOut;

  factory WalletOut.fromJson(Map<String, dynamic> json) =>
      _$WalletOutFromJson(json);
}

// ─── Category Models ──────────────────────────────────────────────────────────

@freezed
class CategoryCreate with _$CategoryCreate {
  const factory CategoryCreate({
    required String name,
    @JsonKey(name: 'parent_id') String? parentId,
    @Default('#F44336') String color,
    @Default('category_outlined') String icon,
  }) = _CategoryCreate;

  factory CategoryCreate.fromJson(Map<String, dynamic> json) =>
      _$CategoryCreateFromJson(json);
}

@freezed
class CategoryUpdate with _$CategoryUpdate {
  const factory CategoryUpdate({
    String? name,
    @JsonKey(name: 'parent_id') String? parentId,
    String? color,
    String? icon,
  }) = _CategoryUpdate;

  factory CategoryUpdate.fromJson(Map<String, dynamic> json) =>
      _$CategoryUpdateFromJson(json);
}

@freezed
class CategoryOut with _$CategoryOut {
  const factory CategoryOut({
    required String id,
    required String name,
    @JsonKey(name: 'parent_id') String? parentId,
    @Default('#F44336') String color,
    @Default('category_outlined') String icon,
    @JsonKey(name: 'transaction_count') @Default(0) int transactionCount,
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
  }) = _CategoryOut;

  factory CategoryOut.fromJson(Map<String, dynamic> json) =>
      _$CategoryOutFromJson(json);
}

// ─── Private Serialization Helpers ───────────────────────────────────────────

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
