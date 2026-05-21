// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'printing_models.freezed.dart';
part 'printing_models.g.dart';

// ─── Filament Models ─────────────────────────────────────────────────────────

@freezed
class FilamentCreate with _$FilamentCreate {
  const factory FilamentCreate({
    required String name,
    required String material,
    @Default('') String manufacturer,
    @Default('') String colorName,
    @Default('') String colorHex,
    double? diameter,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(1.24)
    double density,
    @Default('filament') String type,
    int? wavelength,
    double? exposureTime,
    double? bottomExposureTime,
    double? viscosity,
  }) = _FilamentCreate;

  factory FilamentCreate.fromJson(Map<String, dynamic> json) =>
      _$FilamentCreateFromJson(json);
}

@freezed
class FilamentUpdate with _$FilamentUpdate {
  const factory FilamentUpdate({
    required String name,
    required String material,
    @Default('') String manufacturer,
    @Default('') String colorName,
    @Default('') String colorHex,
    double? diameter,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(1.24)
    double density,
    @Default('filament') String type,
    int? wavelength,
    double? exposureTime,
    double? bottomExposureTime,
    double? viscosity,
  }) = _FilamentUpdate;

  factory FilamentUpdate.fromJson(Map<String, dynamic> json) =>
      _$FilamentUpdateFromJson(json);
}

@freezed
class FilamentOut with _$FilamentOut {
  const factory FilamentOut({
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
    required String material,
    @Default('') String manufacturer,
    @Default('') String colorName,
    @Default('') String colorHex,
    double? diameter,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(1.24)
    double density,
    @Default('filament') String type,
    int? wavelength,
    double? exposureTime,
    double? bottomExposureTime,
    double? viscosity,
  }) = _FilamentOut;

  factory FilamentOut.fromJson(Map<String, dynamic> json) =>
      _$FilamentOutFromJson(json);
}

// ─── Spool Models ────────────────────────────────────────────────────────────

@freezed
class SpoolCreate with _$SpoolCreate {
  const factory SpoolCreate({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDate,
    String? lotNumber,
    @Default('') String notes,
    @Default('home') String visibility,
    required String materialId,
    String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
  }) = _SpoolCreate;

  factory SpoolCreate.fromJson(Map<String, dynamic> json) =>
      _$SpoolCreateFromJson(json);
}

@freezed
class SpoolUpdate with _$SpoolUpdate {
  const factory SpoolUpdate({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? weightTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? openedAt,
    bool? archived,
    String? lotNumber,
    String? notes,
    String? visibility,
    String? materialId,
    String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeUsed,
  }) = _SpoolUpdate;

  factory SpoolUpdate.fromJson(Map<String, dynamic> json) =>
      _$SpoolUpdateFromJson(json);
}

@freezed
class SpoolOut with _$SpoolOut {
  @JsonSerializable(explicitToJson: true)
  const factory SpoolOut({
    required String id,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightRemaining,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double percentRemaining,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double price,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? purchaseDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? openedAt,
    @Default(false) bool archived,
    String? lotNumber,
    @Default('') String notes,
    @Default('home') String visibility,
    FilamentOut? filament,
    String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeUsed,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeRemaining,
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
  }) = _SpoolOut;

  factory SpoolOut.fromJson(Map<String, dynamic> json) =>
      _$SpoolOutFromJson(json);
}

@freezed
class SpoolQuery with _$SpoolQuery {
  const SpoolQuery._();

  const factory SpoolQuery({
    bool? archived,
  }) = _SpoolQuery;

  factory SpoolQuery.fromJson(Map<String, dynamic> json) =>
      _$SpoolQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (archived != null) params['archived'] = archived!;
    return params;
  }
}

@freezed
class WeightAdjustment with _$WeightAdjustment {
  const factory WeightAdjustment({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double weightUsed,
  }) = _WeightAdjustment;

  factory WeightAdjustment.fromJson(Map<String, dynamic> json) =>
      _$WeightAdjustmentFromJson(json);
}

// ─── Print Job Models ────────────────────────────────────────────────────────

@freezed
class PrintJobCreate with _$PrintJobCreate {
  const factory PrintJobCreate({
    required String name,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double weightUsed,
    @Default(0) int durationMins,
    @Default('completed') String status,
    required DateTime printedAt,
    @Default('') String printerName,
    @Default('') String notes,
  }) = _PrintJobCreate;

  factory PrintJobCreate.fromJson(Map<String, dynamic> json) =>
      _$PrintJobCreateFromJson(json);
}

@freezed
class PrintJobUpdate with _$PrintJobUpdate {
  const factory PrintJobUpdate({
    String? name,
    int? durationMins,
    String? status,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? printedAt,
    String? printerName,
    String? notes,
  }) = _PrintJobUpdate;

  factory PrintJobUpdate.fromJson(Map<String, dynamic> json) =>
      _$PrintJobUpdateFromJson(json);
}

@freezed
class PrintJobOut with _$PrintJobOut {
  const factory PrintJobOut({
    required String id,
    @Default('') String name,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightUsed,
    @Default(0) int durationMins,
    @Default('completed') String status,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? printedAt,
    @Default('') String printerName,
    @Default('') String notes,
    @Default('') String spoolId,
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
  }) = _PrintJobOut;

  factory PrintJobOut.fromJson(Map<String, dynamic> json) =>
      _$PrintJobOutFromJson(json);
}

// ─── Stats & Analytics Models ────────────────────────────────────────────────

@freezed
class PrintingStats with _$PrintingStats {
  const factory PrintingStats({
    @Default(0) int totalJobs,
    @Default(0) int completedJobs,
    @Default(0) int failedJobs,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double totalWeight,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double successRate,
  }) = _PrintingStats;

  factory PrintingStats.fromJson(Map<String, dynamic> json) =>
      _$PrintingStatsFromJson(json);
}

@freezed
class AnalyticsSummary with _$AnalyticsSummary {
  const factory AnalyticsSummary({
    @Default(0) int totalSpools,
    @Default(0) int activeSpools,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double totalSpend,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double totalVolumeMl,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double totalWeightG,
    @Default(0) int totalJobs,
    @Default(0) int completedJobs,
    @Default(0) int failedJobs,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double successRate,
  }) = _AnalyticsSummary;

  factory AnalyticsSummary.fromJson(Map<String, dynamic> json) =>
      _$AnalyticsSummaryFromJson(json);
}

@freezed
class ConsumptionMonth with _$ConsumptionMonth {
  const factory ConsumptionMonth({
    @Default('') String month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightUsedG,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double volumeUsedMl,
  }) = _ConsumptionMonth;

  factory ConsumptionMonth.fromJson(Map<String, dynamic> json) =>
      _$ConsumptionMonthFromJson(json);
}

@freezed
class ConsumptionResponse with _$ConsumptionResponse {
  @JsonSerializable(explicitToJson: true)
  const factory ConsumptionResponse({
    @Default(<ConsumptionMonth>[]) List<ConsumptionMonth> months,
  }) = _ConsumptionResponse;

  factory ConsumptionResponse.fromJson(Map<String, dynamic> json) =>
      _$ConsumptionResponseFromJson(json);
}

@freezed
class MaterialBreakdown with _$MaterialBreakdown {
  const factory MaterialBreakdown({
    @Default('') String material,
    @Default(0) int spoolCount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightG,
  }) = _MaterialBreakdown;

  factory MaterialBreakdown.fromJson(Map<String, dynamic> json) =>
      _$MaterialBreakdownFromJson(json);
}

@freezed
class QuarterlySpend with _$QuarterlySpend {
  const factory QuarterlySpend({
    @Default('') String quarter,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double amount,
  }) = _QuarterlySpend;

  factory QuarterlySpend.fromJson(Map<String, dynamic> json) =>
      _$QuarterlySpendFromJson(json);
}

@freezed
class BreakdownResponse with _$BreakdownResponse {
  @JsonSerializable(explicitToJson: true)
  const factory BreakdownResponse({
    @Default(<MaterialBreakdown>[]) List<MaterialBreakdown> byMaterial,
    @Default(<QuarterlySpend>[]) List<QuarterlySpend> spendByQuarter,
  }) = _BreakdownResponse;

  factory BreakdownResponse.fromJson(Map<String, dynamic> json) =>
      _$BreakdownResponseFromJson(json);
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
