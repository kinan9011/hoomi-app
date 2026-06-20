// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'utilities_models.freezed.dart';
part 'utilities_models.g.dart';

// ─── Meter Type Enum ──────────────────────────────────────────────────────────

enum MeterType { electricity, gas, water, heating, other }

// ─── Meter Models ─────────────────────────────────────────────────────────────

@freezed
class MeterCreate with _$MeterCreate {
  const factory MeterCreate({
    required String name,
    required MeterType type,
    required String unit,
    @Default('bolt') String icon,
    @Default('') String notes,
  }) = _MeterCreate;

  factory MeterCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterCreateFromJson(json);
}

@freezed
class MeterUpdate with _$MeterUpdate {
  const factory MeterUpdate({
    String? name,
    MeterType? type,
    String? unit,
    String? icon,
    String? notes,
  }) = _MeterUpdate;

  factory MeterUpdate.fromJson(Map<String, dynamic> json) =>
      _$MeterUpdateFromJson(json);
}

@freezed
class MeterOut with _$MeterOut {
  const factory MeterOut({
    required String id,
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
    required String name,
    required MeterType type,
    required String unit,
    @Default('bolt') String icon,
    @Default('') String notes,
  }) = _MeterOut;

  factory MeterOut.fromJson(Map<String, dynamic> json) =>
      _$MeterOutFromJson(json);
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

double? _nullableDoubleFromJson(Object? value) {
  if (value == null) {
    return null;
  }

  if (value is num) {
    return value.toDouble();
  }

  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return double.tryParse(trimmed);
  }

  return null;
}

Object? _nullableDoubleToJson(double? value) => value;

double _doubleFromJson(Object? value) => _nullableDoubleFromJson(value) ?? 0;

Object _doubleToJson(double value) => value;
