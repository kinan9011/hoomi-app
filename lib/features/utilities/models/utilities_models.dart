// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';

part 'utilities_models.freezed.dart';
part 'utilities_models.g.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum MeterType {
  electricity,
  gas,
  water,
  heating,
  @JsonValue('heat')
  heat,
  @JsonValue('solar')
  solar,
  other,
}

enum BillingModel {
  @JsonValue('per_unit')
  perUnit,
  @JsonValue('allowance')
  allowance,
  @JsonValue('flat_rate')
  flatRate,
}

enum PeriodKind {
  @JsonValue('monthly')
  monthly,
  @JsonValue('quarterly')
  quarterly,
  @JsonValue('yearly')
  yearly,
}

enum StandingChargeCycle {
  @JsonValue('none')
  none,
  @JsonValue('daily')
  daily,
  @JsonValue('monthly')
  monthly,
  @JsonValue('yearly')
  yearly,
}

enum PrepaymentCycle {
  @JsonValue('monthly')
  monthly,
  @JsonValue('quarterly')
  quarterly,
  @JsonValue('yearly')
  yearly,
}

enum ReadingType {
  @JsonValue('cumulative')
  cumulative,
  @JsonValue('delta')
  delta,
}

enum ReadingSource {
  @JsonValue('manual')
  manual,
  @JsonValue('api')
  api,
  @JsonValue('homeassistant')
  homeassistant,
  @JsonValue('import')
  import,
}

enum StatsGranularity {
  @JsonValue('day')
  day,
  @JsonValue('week')
  week,
  @JsonValue('month')
  month,
  @JsonValue('quarter')
  quarter,
  @JsonValue('year')
  year,
}

// ─── Meter Models ─────────────────────────────────────────────────────────────

@freezed
abstract class MeterCreate with _$MeterCreate {
  const factory MeterCreate({
    required String name,
    required MeterType type,
    required String unit,
    @Default('bolt') String icon,
    String? meterNumber,
    @Default('') String notes,
    @Default(true) bool active,
    @Default(false) bool sumDevices,
  }) = _MeterCreate;

  factory MeterCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterCreateFromJson(json);
}

@freezed
abstract class MeterUpdate with _$MeterUpdate {
  const factory MeterUpdate({
    String? name,
    MeterType? type,
    String? unit,
    String? icon,
    String? meterNumber,
    String? notes,
    bool? active,
    bool? sumDevices,
  }) = _MeterUpdate;

  factory MeterUpdate.fromJson(Map<String, dynamic> json) =>
      _$MeterUpdateFromJson(json);
}

@freezed
abstract class MeterOut with _$MeterOut {
  const factory MeterOut({
    required String id,
    required String groupId,
    required String name,
    required MeterType type,
    required String unit,
    String? icon,
    String? meterNumber,
    @Default('') String notes,
    @Default(true) bool active,

    /// When true the meter total (consumption and cost) is the sum of its
    /// devices (sub-meters), e.g. one gas contract with a meter per heater.
    @Default(false) bool sumDevices,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? lastReadingAt,
  }) = _MeterOut;

  factory MeterOut.fromJson(Map<String, dynamic> json) =>
      _$MeterOutFromJson(json);
}

// ─── Meter Contract Models ────────────────────────────────────────────────────

@freezed
abstract class MeterContractCreate with _$MeterContractCreate {
  const factory MeterContractCreate({
    required BillingModel billingModel,
    @Default('') String provider,
    String? contractNumber,
    @Default('EUR') String currency,
    required PeriodKind periodKind,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required DateTime validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validUntil,
    @Default(false) bool autoRenew,
    @Default(0.0) double basePrice,
    @Default(0.0) double includedUnits,
    @Default(0.0) double unitRate,
    @Default(0.0) double standingCharge,
    @Default(StandingChargeCycle.none) StandingChargeCycle standingChargeCycle,
    @Default(0.0) double prepaymentAmount,
    @Default(PrepaymentCycle.monthly) PrepaymentCycle prepaymentCycle,
    @Default('') String notes,
    @Default(90.0) double allowanceWarnPercent,
  }) = _MeterContractCreate;

  factory MeterContractCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterContractCreateFromJson(json);
}

@freezed
abstract class MeterContractUpdate with _$MeterContractUpdate {
  const factory MeterContractUpdate({
    BillingModel? billingModel,
    String? provider,
    String? contractNumber,
    String? currency,
    PeriodKind? periodKind,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? periodStart,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validUntil,

    /// True removes the end date; a null [validUntil] alone means unchanged.
    @Default(false) bool clearValidUntil,
    bool? autoRenew,
    double? basePrice,
    double? includedUnits,
    double? unitRate,
    double? standingCharge,
    StandingChargeCycle? standingChargeCycle,
    double? prepaymentAmount,
    PrepaymentCycle? prepaymentCycle,
    String? notes,
    double? allowanceWarnPercent,
  }) = _MeterContractUpdate;

  factory MeterContractUpdate.fromJson(Map<String, dynamic> json) =>
      _$MeterContractUpdateFromJson(json);
}

@freezed
abstract class MeterContractOut with _$MeterContractOut {
  const factory MeterContractOut({
    required String id,
    required String groupId,
    required String meterId,
    required BillingModel billingModel,
    required String provider,
    String? contractNumber,
    required String currency,
    required PeriodKind periodKind,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required DateTime validFrom,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? validUntil,
    required bool autoRenew,
    @Default(0.0) double basePrice,
    @Default(0.0) double includedUnits,
    @Default(0.0) double unitRate,
    @Default(0.0) double standingCharge,
    @Default(StandingChargeCycle.none) StandingChargeCycle standingChargeCycle,
    @Default(0.0) double prepaymentAmount,
    @Default(PrepaymentCycle.monthly) PrepaymentCycle prepaymentCycle,
    @Default('') String notes,
    @Default(90.0) double allowanceWarnPercent,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _MeterContractOut;

  factory MeterContractOut.fromJson(Map<String, dynamic> json) =>
      _$MeterContractOutFromJson(json);
}

// ─── Prepayment Adjustment Models ─────────────────────────────────────────────

@freezed
abstract class PrepaymentAdjustmentCreate with _$PrepaymentAdjustmentCreate {
  const factory PrepaymentAdjustmentCreate({
    @Default(0.0) double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required DateTime effectiveFrom,
    @Default('') String note,
  }) = _PrepaymentAdjustmentCreate;

  factory PrepaymentAdjustmentCreate.fromJson(Map<String, dynamic> json) =>
      _$PrepaymentAdjustmentCreateFromJson(json);
}

@freezed
abstract class PrepaymentAdjustmentUpdate with _$PrepaymentAdjustmentUpdate {
  const factory PrepaymentAdjustmentUpdate({
    double? amount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? effectiveFrom,
    String? note,
  }) = _PrepaymentAdjustmentUpdate;

  factory PrepaymentAdjustmentUpdate.fromJson(Map<String, dynamic> json) =>
      _$PrepaymentAdjustmentUpdateFromJson(json);
}

@freezed
abstract class PrepaymentAdjustmentOut with _$PrepaymentAdjustmentOut {
  const factory PrepaymentAdjustmentOut({
    required String id,
    required String groupId,
    required String contractId,
    required double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required DateTime effectiveFrom,
    @Default('') String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _PrepaymentAdjustmentOut;

  factory PrepaymentAdjustmentOut.fromJson(Map<String, dynamic> json) =>
      _$PrepaymentAdjustmentOutFromJson(json);
}

// ─── Meter Payment Models ─────────────────────────────────────────────────────

@freezed
abstract class MeterPaymentCreate with _$MeterPaymentCreate {
  const factory MeterPaymentCreate({
    @Default(0.0) double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required DateTime paidAt,
    @Default('') String note,
  }) = _MeterPaymentCreate;

  factory MeterPaymentCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterPaymentCreateFromJson(json);
}

@freezed
abstract class MeterPaymentUpdate with _$MeterPaymentUpdate {
  const factory MeterPaymentUpdate({
    double? amount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? paidAt,
    String? note,
  }) = _MeterPaymentUpdate;

  factory MeterPaymentUpdate.fromJson(Map<String, dynamic> json) =>
      _$MeterPaymentUpdateFromJson(json);
}

@freezed
abstract class MeterPaymentOut with _$MeterPaymentOut {
  const factory MeterPaymentOut({
    required String id,
    required String groupId,
    required String contractId,
    required double amount,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required DateTime paidAt,
    @Default('') String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _MeterPaymentOut;

  factory MeterPaymentOut.fromJson(Map<String, dynamic> json) =>
      _$MeterPaymentOutFromJson(json);
}

// ─── Meter Device Models ──────────────────────────────────────────────────────

@freezed
abstract class MeterDeviceCreate with _$MeterDeviceCreate {
  const factory MeterDeviceCreate({
    required String meterId,
    required String name,
    String? externalId,
    String? icon,
    @Default(true) bool active,
  }) = _MeterDeviceCreate;

  factory MeterDeviceCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterDeviceCreateFromJson(json);
}

@freezed
abstract class MeterDeviceUpdate with _$MeterDeviceUpdate {
  const factory MeterDeviceUpdate({
    String? name,
    String? externalId,
    String? icon,
    bool? active,
  }) = _MeterDeviceUpdate;

  factory MeterDeviceUpdate.fromJson(Map<String, dynamic> json) =>
      _$MeterDeviceUpdateFromJson(json);
}

@freezed
abstract class MeterDeviceOut with _$MeterDeviceOut {
  const factory MeterDeviceOut({
    required String id,
    required String groupId,
    required String meterId,
    required String name,
    String? externalId,
    String? icon,
    @Default(true) bool active,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _MeterDeviceOut;

  factory MeterDeviceOut.fromJson(Map<String, dynamic> json) =>
      _$MeterDeviceOutFromJson(json);
}

// ─── Meter Reading Models ─────────────────────────────────────────────────────

@freezed
abstract class MeterReadingCreate with _$MeterReadingCreate {
  const factory MeterReadingCreate({
    @JsonKey(name: 'MeterID') String? meterId,
    String? deviceId,
    required double value,
    required ReadingType readingType,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required DateTime readingAt,
    @Default(ReadingSource.manual) ReadingSource source,
    @Default('') String note,
  }) = _MeterReadingCreate;

  factory MeterReadingCreate.fromJson(Map<String, dynamic> json) =>
      _$MeterReadingCreateFromJson(json);
}

@freezed
abstract class MeterReadingUpdate with _$MeterReadingUpdate {
  const factory MeterReadingUpdate({
    double? value,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? readingAt,
    String? note,
  }) = _MeterReadingUpdate;

  factory MeterReadingUpdate.fromJson(Map<String, dynamic> json) =>
      _$MeterReadingUpdateFromJson(json);
}

@freezed
abstract class ImportReadingRow with _$ImportReadingRow {
  const factory ImportReadingRow({
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required DateTime readingAt,
    required double value,
    required ReadingType readingType,
    @Default(ReadingSource.manual) ReadingSource source,
    String? deviceId,
    @Default('') String note,
  }) = _ImportReadingRow;

  factory ImportReadingRow.fromJson(Map<String, dynamic> json) =>
      _$ImportReadingRowFromJson(json);
}

@freezed
abstract class ImportReadingsResult with _$ImportReadingsResult {
  const factory ImportReadingsResult({
    @Default(0) int imported,
    @Default([]) List<ImportRowError> failed,
  }) = _ImportReadingsResult;

  factory ImportReadingsResult.fromJson(Map<String, dynamic> json) =>
      _$ImportReadingsResultFromJson(json);
}

@freezed
abstract class ImportRowError with _$ImportRowError {
  const factory ImportRowError({required int row, required String error}) =
      _ImportRowError;

  factory ImportRowError.fromJson(Map<String, dynamic> json) =>
      _$ImportRowErrorFromJson(json);
}

@freezed
abstract class IngestReadingItem with _$IngestReadingItem {
  const factory IngestReadingItem({
    @JsonKey(name: 'meter_id') required String meterId,
    @JsonKey(name: 'external_id') String? externalId,
    required String type,
    required double value,
    required DateTime at,
    String? source,
  }) = _IngestReadingItem;

  factory IngestReadingItem.fromJson(Map<String, dynamic> json) =>
      _$IngestReadingItemFromJson(json);
}

@freezed
abstract class IngestItemResult with _$IngestItemResult {
  const factory IngestItemResult({
    required int index,
    required String status,
    String? error,
  }) = _IngestItemResult;

  factory IngestItemResult.fromJson(Map<String, dynamic> json) =>
      _$IngestItemResultFromJson(json);
}

@freezed
abstract class IngestResponse with _$IngestResponse {
  const factory IngestResponse({
    @Default(0) int accepted,
    @Default(0) int duplicate,
    @Default(0) int errors,
    @Default([]) List<IngestItemResult> results,
  }) = _IngestResponse;

  factory IngestResponse.fromJson(Map<String, dynamic> json) =>
      _$IngestResponseFromJson(json);
}

@freezed
abstract class MeterReadingOut with _$MeterReadingOut {
  const factory MeterReadingOut({
    required String id,
    required String groupId,
    required String meterId,
    String? deviceId,
    required double value,
    required ReadingType readingType,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required DateTime readingAt,
    required ReadingSource source,
    String? externalId,
    @Default('') String note,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _MeterReadingOut;

  factory MeterReadingOut.fromJson(Map<String, dynamic> json) =>
      _$MeterReadingOutFromJson(json);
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

DateTime _dateTimeFromJson(Object? value) {
  final parsed = _nullableDateTimeFromJson(value);
  if (parsed == null) {
    throw FormatException(
      'Expected non-null ISO-8601 datetime string, got: $value',
    );
  }
  return parsed;
}

// ─── Stats Sub-Types ──────────────────────────────────────────────────────────

@freezed
abstract class CostResult with _$CostResult {
  const factory CostResult({
    @Default(0.0) double baseCost,
    @Default(0.0) double overageCost,
    @Default(0.0) double standingCost,
    @Default(0.0) double total,
  }) = _CostResult;

  factory CostResult.fromJson(Map<String, dynamic> json) =>
      _$CostResultFromJson(json);
}

@freezed
abstract class Projection with _$Projection {
  const factory Projection({
    @Default(0.0) double projectedCost,
    @Default(0.0) double projectedPrepaid,
    @Default(0.0) double projectedSettlement,
  }) = _Projection;

  factory Projection.fromJson(Map<String, dynamic> json) =>
      _$ProjectionFromJson(json);
}

@freezed
abstract class TimeSeriesBucket with _$TimeSeriesBucket {
  const factory TimeSeriesBucket({
    required DateTime at,
    @Default(0.0) double consumption,
    double? cost,
  }) = _TimeSeriesBucket;

  factory TimeSeriesBucket.fromJson(Map<String, dynamic> json) =>
      _$TimeSeriesBucketFromJson(json);
}

@freezed
abstract class DeviceBreakdownItem with _$DeviceBreakdownItem {
  const factory DeviceBreakdownItem({
    required String deviceId,
    required String deviceName,
    @Default(0.0) double consumed,
  }) = _DeviceBreakdownItem;

  factory DeviceBreakdownItem.fromJson(Map<String, dynamic> json) =>
      _$DeviceBreakdownItemFromJson(json);
}

@freezed
abstract class AnomalyOut with _$AnomalyOut {
  const factory AnomalyOut({
    required String readingId,
    required double value,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTime)
    required DateTime readingAt,
    @Default(0.0) double mean,
    @Default(0.0) double stdDev,
    @Default(0.0) double deviation,
  }) = _AnomalyOut;

  factory AnomalyOut.fromJson(Map<String, dynamic> json) =>
      _$AnomalyOutFromJson(json);
}

// ─── Meter Stats Models ───────────────────────────────────────────────────────

@freezed
abstract class MeterStatsOut with _$MeterStatsOut {
  const factory MeterStatsOut({
    required String meterId,

    /// ISO code the money fields are in: the contract's currency, else the
    /// household's (D9). Null/empty from older servers.
    String? currency,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required DateTime periodStart,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateWithMidnightUTC)
    required DateTime periodEnd,
    @Default(0.0) double consumed,
    @Default(CostResult()) CostResult costToDate,
    @Default(0.0) double prepaidToDate,
    @Default(0.0) double balance,
    @Default(Projection()) Projection projection,
    @Default([]) List<DeviceBreakdownItem> deviceBreakdown,
    @Default([]) List<TimeSeriesBucket> timeSeries,
    @Default([]) List<AnomalyOut> anomalies,
    MeterStatsOut? comparison,
  }) = _MeterStatsOut;

  factory MeterStatsOut.fromJson(Map<String, dynamic> json) =>
      _$MeterStatsOutFromJson(json);
}

@freezed
abstract class StatsQuery with _$StatsQuery {
  const factory StatsQuery({
    StatsGranularity? granularity,
    DateTime? from,
    DateTime? to,
    String? compare,
  }) = _StatsQuery;

  factory StatsQuery.fromJson(Map<String, dynamic> json) =>
      _$StatsQueryFromJson(json);
}

// ─── Readings Page ───────────────────────────────────────────────────────────

class ReadingsPage {
  const ReadingsPage({
    required this.page,
    required this.pageSize,
    required this.total,
    required this.items,
  });
  final int page;
  final int pageSize;
  final int total;
  final List<MeterReadingOut> items;
}
