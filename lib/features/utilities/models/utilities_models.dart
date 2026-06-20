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

// ─── Billing Cycle Enum ───────────────────────────────────────────────────────

enum BillingCycle {
  @JsonValue('monthly')
  monthly,
  @JsonValue('quarterly')
  quarterly,
  @JsonValue('annual')
  annual,
  @JsonValue('custom')
  custom,
}

// ─── Reading Mode Enum ────────────────────────────────────────────────────────

enum ReadingMode {
  @JsonValue('cumulative')
  cumulative,
  @JsonValue('delta')
  delta,
}

// ─── Meter Contract Models ────────────────────────────────────────────────────

@freezed
class MeterContractCreate with _$MeterContractCreate {
  const factory MeterContractCreate({
    required double allowanceAmount,
    required String allowanceUnit,
    @Default('') String costTierRules,
    @Default(0.0) double standingCharge,
    double? prepaymentAmount,
    required BillingCycle billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  }) = _MeterContractCreate;

  factory MeterContractCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterContractCreateFromJson(json);
}

@freezed
class MeterContractUpdate with _$MeterContractUpdate {
  const factory MeterContractUpdate({
    double? allowanceAmount,
    String? allowanceUnit,
    String? costTierRules,
    double? standingCharge,
    double? prepaymentAmount,
    BillingCycle? billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
  }) = _MeterContractUpdate;

  factory MeterContractUpdate.fromJson(Map<String, dynamic> json) =>
      _$MeterContractUpdateFromJson(json);
}

@freezed
class MeterContractOut with _$MeterContractOut {
  const factory MeterContractOut({
    required String id,
    required String meterId,
    required double allowanceAmount,
    required String allowanceUnit,
    @Default('') String costTierRules,
    @Default(0.0) double standingCharge,
    double? prepaymentAmount,
    required BillingCycle billingCycle,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? startDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? endDate,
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
  }) = _MeterContractOut;

  factory MeterContractOut.fromJson(Map<String, dynamic> json) =>
      _$MeterContractOutFromJson(json);
}

// ─── Meter Reading Models ─────────────────────────────────────────────────────

@freezed
class MeterReadingCreate with _$MeterReadingCreate {
  const factory MeterReadingCreate({
    required double value,
    required ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required DateTime? recordedAt,
    @Default('') String notes,
  }) = _MeterReadingCreate;

  factory MeterReadingCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterReadingCreateFromJson(json);
}

@freezed
class MeterReadingOut with _$MeterReadingOut {
  const factory MeterReadingOut({
    required String id,
    required String meterId,
    required double value,
    required ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required DateTime? recordedAt,
    @Default('') String notes,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
  }) = _MeterReadingOut;

  factory MeterReadingOut.fromJson(Map<String, dynamic> json) =>
      _$MeterReadingOutFromJson(json);
}

// ─── Meter Device Models ──────────────────────────────────────────────────────

@freezed
class MeterDeviceCreate with _$MeterDeviceCreate {
  const factory MeterDeviceCreate({
    required String name,
    double? powerWatts,
    @Default('') String notes,
  }) = _MeterDeviceCreate;

  factory MeterDeviceCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterDeviceCreateFromJson(json);
}

@freezed
class MeterDeviceUpdate with _$MeterDeviceUpdate {
  const factory MeterDeviceUpdate({
    String? name,
    double? powerWatts,
    String? notes,
  }) = _MeterDeviceUpdate;

  factory MeterDeviceUpdate.fromJson(Map<String, dynamic> json) =>
      _$MeterDeviceUpdateFromJson(json);
}

@freezed
class MeterDeviceOut with _$MeterDeviceOut {
  const factory MeterDeviceOut({
    required String id,
    required String meterId,
    required String name,
    double? powerWatts,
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
  }) = _MeterDeviceOut;

  factory MeterDeviceOut.fromJson(Map<String, dynamic> json) =>
      _$MeterDeviceOutFromJson(json);
}

// ─── Readings Page (plain class) ──────────────────────────────────────────────

class ReadingsPage {
  const ReadingsPage({required this.readings, required this.total});
  final List<MeterReadingOut> readings;
  final int total;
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

// ─── Meter Stats Period Enum ──────────────────────────────────────────────────

enum MeterStatsPeriod {
  @JsonValue('7d')
  d7,
  @JsonValue('1m')
  m1,
  @JsonValue('3m')
  m3,
  @JsonValue('1y')
  y1,
}

// ─── Cost Engine Models ───────────────────────────────────────────────────────

@freezed
class CostEngineOut with _$CostEngineOut {
  const factory CostEngineOut({
    required String meterId,
    @Default(0.0) double consumptionToDate,
    @Default(0.0) double costToDate,
    double? prepaymentBalance,
    double? projectedEndBalance,
    @Default(0) int projectedDaysRemaining,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? periodStart,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? periodEnd,
  }) = _CostEngineOut;

  factory CostEngineOut.fromJson(Map<String, dynamic> json) =>
      _$CostEngineOutFromJson(json);
}

// ─── Annotated Reading Model ──────────────────────────────────────────────────

@freezed
class AnnotatedReading with _$AnnotatedReading {
  const factory AnnotatedReading({
    required String id,
    required String meterId,
    required double value,
    required ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? recordedAt,
    @Default('') String notes,
    @Default(false) bool isAnomaly,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
  }) = _AnnotatedReading;

  factory AnnotatedReading.fromJson(Map<String, dynamic> json) =>
      _$AnnotatedReadingFromJson(json);
}

// ─── Meter Stats Models ───────────────────────────────────────────────────────

@freezed
class MeterStatsOut with _$MeterStatsOut {
  const factory MeterStatsOut({
    required String meterId,
    required MeterStatsPeriod period,
    @Default([]) List<AnnotatedReading> readings,
    @Default(0.0) double totalConsumption,
    @Default(0.0) double averagePerDay,
    @Default(0) int anomalyCount,
  }) = _MeterStatsOut;

  factory MeterStatsOut.fromJson(Map<String, dynamic> json) =>
      _$MeterStatsOutFromJson(json);
}

// ─── HA Ingestion Models ──────────────────────────────────────────────────────

@freezed
class HaDeviceBreakdown with _$HaDeviceBreakdown {
  const factory HaDeviceBreakdown({
    required String deviceName,
    @Default(0.0) double consumptionKwh,
    @Default(0.0) double costEstimate,
    @Default(0.0) double percentageShare,
  }) = _HaDeviceBreakdown;

  factory HaDeviceBreakdown.fromJson(Map<String, dynamic> json) =>
      _$HaDeviceBreakdownFromJson(json);
}

@freezed
class HaIngestionOut with _$HaIngestionOut {
  const factory HaIngestionOut({
    required String meterId,
    @Default([]) List<HaDeviceBreakdown> devices,
  }) = _HaIngestionOut;

  factory HaIngestionOut.fromJson(Map<String, dynamic> json) =>
      _$HaIngestionOutFromJson(json);
}
