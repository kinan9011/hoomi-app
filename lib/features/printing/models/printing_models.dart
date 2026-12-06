// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';

part 'printing_models.freezed.dart';
part 'printing_models.g.dart';

// ─── Filament Metadata Enums (Phase 149 / backend 19) ───────────────────────

enum MultiColorDirection {
  @JsonValue('coaxial')
  coaxial,
  @JsonValue('longitudinal')
  longitudinal,
}

enum Finish {
  @JsonValue('matte')
  matte,
  @JsonValue('glossy')
  glossy,
}

enum Pattern {
  @JsonValue('marble')
  marble,
  @JsonValue('sparkle')
  sparkle,
}

// ─── Catalog Source/Conflict Enums (Phase 152, Vue parity) ──────────────────

enum CatalogSourceKind {
  @JsonValue('builtin_spoolmandb')
  builtinSpoolmandb,
  @JsonValue('json_url')
  jsonUrl,
  @JsonValue('github_repo')
  githubRepo,
}

enum ConflictAction {
  @JsonValue('skip')
  skip,
  @JsonValue('replace')
  replace,
  @JsonValue('merge')
  merge,
  @JsonValue('rename')
  rename,
}

// ─── Filament Models ─────────────────────────────────────────────────────────
// Backend authoritative source: `repo_filament.go`. Wire format uses
// `manufacturerId: uuid`, `colors: [hex]` (max 5 entries, each hex-validated),
// and a fully-populated SpoolOut surface. Flutter types retain the historical
// `Filament*` name for UI continuity (divergence #9).

@freezed
abstract class FilamentCreate with _$FilamentCreate {
  const factory FilamentCreate({
    required String name,
    required String material,
    String? manufacturerId,
    @Default('') String colorName,
    @Default(<String>[]) List<String> colors,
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
    double? price,
    double? netWeight,
    double? spoolWeight,
    String? articleNumber,
    @Default('') String comment,
    @Default(<String, dynamic>{}) Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    bool? translucent,
    bool? glow,
    String? externalId,
  }) = _FilamentCreate;

  factory FilamentCreate.fromJson(Map<String, dynamic> json) =>
      _$FilamentCreateFromJson(json);
}

@freezed
abstract class FilamentUpdate with _$FilamentUpdate {
  const factory FilamentUpdate({
    required String name,
    required String material,
    String? manufacturerId,
    @Default('') String colorName,
    @Default(<String>[]) List<String> colors,
    double? diameter,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? density,
    @Default('filament') String type,
    int? wavelength,
    double? exposureTime,
    double? bottomExposureTime,
    double? viscosity,
    double? price,
    double? netWeight,
    double? spoolWeight,
    String? articleNumber,
    @Default('') String comment,
    @Default(<String, dynamic>{}) Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    bool? translucent,
    bool? glow,
    String? externalId,
  }) = _FilamentUpdate;

  factory FilamentUpdate.fromJson(Map<String, dynamic> json) =>
      _$FilamentUpdateFromJson(json);
}

@freezed
abstract class FilamentOut with _$FilamentOut {
  @JsonSerializable(explicitToJson: true)
  const factory FilamentOut({
    required String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    required String name,
    required String material,
    String? manufacturerId,
    ManufacturerOut? manufacturer,
    @Default('') String colorName,
    @Default(<String>[]) List<String> colors,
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
    double? price,
    double? netWeight,
    double? spoolWeight,
    String? articleNumber,
    @Default('') String comment,
    @Default(<String, dynamic>{}) Map<String, dynamic> extraFields,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    bool? translucent,
    bool? glow,
    String? externalId,
  }) = _FilamentOut;

  factory FilamentOut.fromJson(Map<String, dynamic> json) =>
      _$FilamentOutFromJson(json);
}

// ─── Manufacturer Models ─────────────────────────────────────────────────────
// Backend authoritative source: `repo_manufacturer.go`. Update follows
// omit-vs-null-clear semantics: `emptySpoolWeight` and `extraFields` carry
// explicit clear flags (parallels PrinterUpdate's `clearApiKey`).

@freezed
abstract class ManufacturerCreate with _$ManufacturerCreate {
  const factory ManufacturerCreate({
    required String name,
    @Default('') String comment,
    double? emptySpoolWeight,
    @Default(<String, dynamic>{}) Map<String, dynamic> extraFields,
    String? externalId,
  }) = _ManufacturerCreate;

  factory ManufacturerCreate.fromJson(Map<String, dynamic> json) =>
      _$ManufacturerCreateFromJson(json);
}

@freezed
abstract class ManufacturerUpdate with _$ManufacturerUpdate {
  const ManufacturerUpdate._();

  const factory ManufacturerUpdate({
    required String name,
    @Default('') String comment,

    /// Triple-state semantics — see [spoolUpdateToJson] for the rules.
    /// `emptySpoolWeight: null` + `clearEmptySpoolWeight: false` → omit.
    /// `emptySpoolWeight: <value>` → emit value.
    /// `clearEmptySpoolWeight: true` → emit null (clear on the wire).
    double? emptySpoolWeight,
    @Default(false) bool clearEmptySpoolWeight,
    Map<String, dynamic>? extraFields,
    @Default(false) bool clearExtraFields,
    String? externalId,
  }) = _ManufacturerUpdate;

  factory ManufacturerUpdate.fromJson(Map<String, dynamic> json) =>
      _$ManufacturerUpdateFromJson(json);
}

@freezed
abstract class ManufacturerOut with _$ManufacturerOut {
  const factory ManufacturerOut({
    required String id,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
    required String name,
    @Default('') String comment,
    double? emptySpoolWeight,
    @Default(<String, dynamic>{}) Map<String, dynamic> extraFields,
    String? externalId,
  }) = _ManufacturerOut;

  factory ManufacturerOut.fromJson(Map<String, dynamic> json) =>
      _$ManufacturerOutFromJson(json);
}

// ─── Spool Models ────────────────────────────────────────────────────────────
// Backend authoritative source: `repo_spool.go`. SpoolCreate has
// `weightUsed` (default 0) and `emptySpoolWeight` (optional). SpoolUpdate
// uses triple-state for `locationId` (nil = clear per backend) and
// `extraFields` (nil pointer to nil map = clear).

@freezed
abstract class SpoolCreate with _$SpoolCreate {
  const SpoolCreate._();

  const factory SpoolCreate({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double price,
    // Go decodes into time.Time, which needs RFC 3339 — a bare
    // `YYYY-MM-DD` is rejected (the web client appends `T00:00:00Z` too).
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? purchaseDate,
    String? lotNumber,
    @Default('') String notes,
    @Default('home') String visibility,
    required String materialId,
    String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,
    @Default(<String, dynamic>{}) Map<String, dynamic> extraFields,
  }) = _SpoolCreate;

  factory SpoolCreate.fromJson(Map<String, dynamic> json) =>
      _$SpoolCreateFromJson(json);

  /// Wraps this spool as a [SpoolBatchCreate] item with the given [count].
  /// Helper used by the batch-create form to flatten one row into the
  /// `{spool: ..., count: N}` shape expected by the backend.
  SpoolBatchCreate withCount(int count) => SpoolBatchCreate(
    weightTotal: weightTotal,
    weightUsed: weightUsed,
    price: price,
    purchaseDate: purchaseDate,
    lotNumber: lotNumber,
    notes: notes,
    visibility: visibility,
    materialId: materialId,
    locationId: locationId,
    volumeTotal: volumeTotal,
    emptySpoolWeight: emptySpoolWeight,
    extraFields: extraFields,
    count: count,
  );
}

@freezed
abstract class SpoolBatchCreate with _$SpoolBatchCreate {
  const factory SpoolBatchCreate({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightUsed,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double price,
    // Go decodes into time.Time, which needs RFC 3339 — a bare
    // `YYYY-MM-DD` is rejected (the web client appends `T00:00:00Z` too).
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateWithMidnightUTCOrNull,
    )
    DateTime? purchaseDate,
    String? lotNumber,
    @Default('') String notes,
    @Default('home') String visibility,
    required String materialId,
    String? locationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,
    @Default(<String, dynamic>{}) Map<String, dynamic> extraFields,

    /// Backend hard limit is 1..50 per item (divergence not yet numbered —
    /// see `repo_spool.go:51`).
    @Default(1) int count,
  }) = _SpoolBatchCreate;

  factory SpoolBatchCreate.fromJson(Map<String, dynamic> json) =>
      _$SpoolBatchCreateFromJson(json);
}

@freezed
abstract class SpoolUpdate with _$SpoolUpdate {
  const SpoolUpdate._();

  const factory SpoolUpdate({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? weightTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? price,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? openedAt,
    bool? archived,
    String? lotNumber,
    String? notes,
    String? visibility,
    String? materialId,

    /// Triple-state semantics — see [spoolUpdateToJson] for the wire rules.
    /// `locationId: null` + `clearLocationId: false` → omit (keep existing).
    /// `locationId: <uuid>` → emit uuid (set).
    /// `clearLocationId: true` → emit null + flag (explicit clear).
    String? locationId,
    @Default(false) bool clearLocationId,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? volumeUsed,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,

    /// Triple-state pattern: omit (null + clear=false) → don't touch;
    /// present map → set; `clearExtraFields: true` → emit null (clear).
    Map<String, dynamic>? extraFields,
    @Default(false) bool clearExtraFields,
  }) = _SpoolUpdate;

  factory SpoolUpdate.fromJson(Map<String, dynamic> json) =>
      _$SpoolUpdateFromJson(json);
}

@freezed
abstract class SpoolOut with _$SpoolOut {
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
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? openedAt,
    @Default(false) bool archived,
    @Default(false) bool autoArchived,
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
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? emptySpoolWeight,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? firstUsedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? lastUsedAt,
    @Default(<String, dynamic>{}) Map<String, dynamic> extraFields,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _SpoolOut;

  factory SpoolOut.fromJson(Map<String, dynamic> json) =>
      _$SpoolOutFromJson(json);
}

@freezed
abstract class SpoolQuery with _$SpoolQuery {
  const SpoolQuery._();

  const factory SpoolQuery({bool? archived}) = _SpoolQuery;

  factory SpoolQuery.fromJson(Map<String, dynamic> json) =>
      _$SpoolQueryFromJson(json);

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (archived != null) params['archived'] = archived!;
    return params;
  }
}

@freezed
abstract class WeightAdjustment with _$WeightAdjustment {
  const factory WeightAdjustment({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double weightUsed,
  }) = _WeightAdjustment;

  factory WeightAdjustment.fromJson(Map<String, dynamic> json) =>
      _$WeightAdjustmentFromJson(json);
}

/// Atomic consumption: supply EITHER `useWeightG` OR `useLengthMm`.
///
/// Both `includeIfNull: false` so the wire body contains only the supplied
/// field — never `{"useWeightG": null, "useLengthMm": null}`. The backend
/// enforces "exactly one" via 422; the sheet's validation layer also
/// prevents both being non-null at submit time.
@freezed
abstract class SpoolUseRequest with _$SpoolUseRequest {
  const factory SpoolUseRequest({
    @JsonKey(
      name: 'useWeightG',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _nullableDoubleToJson,
    )
    double? useWeightG,
    @JsonKey(
      name: 'useLengthMm',
      includeIfNull: false,
      fromJson: _doubleFromJson,
      toJson: _nullableDoubleToJson,
    )
    double? useLengthMm,
  }) = _SpoolUseRequest;

  factory SpoolUseRequest.fromJson(Map<String, dynamic> json) =>
      _$SpoolUseRequestFromJson(json);
}

/// Atomic scale reading: record the gross weight on a scale. Backend
/// derives the consumption delta from `(weightTotal - (gross - tare)) -
/// weightUsed` and clamps to ≥0.
@freezed
abstract class SpoolMeasureRequest with _$SpoolMeasureRequest {
  const factory SpoolMeasureRequest({
    @JsonKey(
      name: 'grossWeightG',
      fromJson: _doubleFromJson,
      toJson: _doubleToJson,
    )
    required double grossWeightG,
  }) = _SpoolMeasureRequest;

  factory SpoolMeasureRequest.fromJson(Map<String, dynamic> json) =>
      _$SpoolMeasureRequestFromJson(json);
}

// ─── Print Job Models ────────────────────────────────────────────────────────
// Backend authoritative source: `repo_print_job.go`. Adds `source`,
// `moonrakerJobId`, and `printerId` so auto-tracked jobs from Moonraker
// printers can be persisted.

@freezed
abstract class PrintJobCreate with _$PrintJobCreate {
  const factory PrintJobCreate({
    required String name,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double weightUsed,
    @Default(0) int durationMins,
    @Default('completed') String status,
    // UTC with offset: a local `toIso8601String()` has no zone and Go's
    // time.Time decoder rejects it.
    @JsonKey(toJson: apiDateTime) required DateTime printedAt,
    @Default('') String printerName,
    @Default('') String notes,
    @Default('manual') String source,
    @JsonKey(includeIfNull: false) String? moonrakerJobId,
    @JsonKey(includeIfNull: false) String? printerId,
  }) = _PrintJobCreate;

  factory PrintJobCreate.fromJson(Map<String, dynamic> json) =>
      _$PrintJobCreateFromJson(json);
}

@freezed
abstract class PrintJobUpdate with _$PrintJobUpdate {
  const factory PrintJobUpdate({
    @JsonKey(includeIfNull: false) String? name,
    // PRT2: correctable after creation; the backend moves the spool's used
    // weight by the difference for completed jobs. A null printerId means
    // "unchanged" (the backend can't clear it).
    @JsonKey(includeIfNull: false) double? weightUsed,
    @JsonKey(includeIfNull: false) String? printerId,
    @JsonKey(includeIfNull: false) int? durationMins,
    @JsonKey(includeIfNull: false) String? status,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
      includeIfNull: false,
    )
    DateTime? printedAt,
    @JsonKey(includeIfNull: false) String? printerName,
    @JsonKey(includeIfNull: false) String? notes,
  }) = _PrintJobUpdate;

  factory PrintJobUpdate.fromJson(Map<String, dynamic> json) =>
      _$PrintJobUpdateFromJson(json);
}

@freezed
abstract class PrintJobOut with _$PrintJobOut {
  const factory PrintJobOut({
    required String id,
    @Default('') String name,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightUsed,
    @Default(0) int durationMins,
    @Default('completed') String status,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? printedAt,
    @Default('') String printerName,
    @Default('') String notes,
    @Default('') String spoolId,
    @Default('manual') String source,
    String? moonrakerJobId,
    String? printerId,

    /// Non-null while an auto-charged job awaits the user's review. Free
    /// text from the server: display it, never switch on it.
    String? reviewReason,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _PrintJobOut;

  factory PrintJobOut.fromJson(Map<String, dynamic> json) =>
      _$PrintJobOutFromJson(json);
}

// ─── Stats & Analytics Models ────────────────────────────────────────────────

@freezed
abstract class PrintingStats with _$PrintingStats {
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
abstract class AnalyticsSummary with _$AnalyticsSummary {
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
abstract class ConsumptionMonth with _$ConsumptionMonth {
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
abstract class ConsumptionResponse with _$ConsumptionResponse {
  @JsonSerializable(explicitToJson: true)
  const factory ConsumptionResponse({
    @Default(<ConsumptionMonth>[]) List<ConsumptionMonth> months,
  }) = _ConsumptionResponse;

  factory ConsumptionResponse.fromJson(Map<String, dynamic> json) =>
      _$ConsumptionResponseFromJson(json);
}

@freezed
abstract class MaterialBreakdown with _$MaterialBreakdown {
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
abstract class QuarterlySpend with _$QuarterlySpend {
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
abstract class BreakdownResponse with _$BreakdownResponse {
  @JsonSerializable(explicitToJson: true)
  const factory BreakdownResponse({
    @Default(<MaterialBreakdown>[]) List<MaterialBreakdown> byMaterial,
    @Default(<QuarterlySpend>[]) List<QuarterlySpend> spendByQuarter,
  }) = _BreakdownResponse;

  factory BreakdownResponse.fromJson(Map<String, dynamic> json) =>
      _$BreakdownResponseFromJson(json);
}

// ─── Analytics Time + Costs Models (FOUND-07) ───────────────────────────────

@freezed
abstract class TimeBreakdownItem with _$TimeBreakdownItem {
  const factory TimeBreakdownItem({
    @Default('') String material,
    @Default(0) int totalJobs,
    @Default(0) int totalDurationMins,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double avgDurationMins,
  }) = _TimeBreakdownItem;

  factory TimeBreakdownItem.fromJson(Map<String, dynamic> json) =>
      _$TimeBreakdownItemFromJson(json);
}

@freezed
abstract class PrinterTimeBreakdownItem with _$PrinterTimeBreakdownItem {
  const factory PrinterTimeBreakdownItem({
    @Default('') String printerId,
    @Default('') String printerName,
    @Default(0) int totalJobs,
    @Default(0) int totalDurationMins,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double avgDurationMins,
  }) = _PrinterTimeBreakdownItem;

  factory PrinterTimeBreakdownItem.fromJson(Map<String, dynamic> json) =>
      _$PrinterTimeBreakdownItemFromJson(json);
}

@freezed
abstract class TimeBreakdownResponse with _$TimeBreakdownResponse {
  @JsonSerializable(explicitToJson: true)
  const factory TimeBreakdownResponse({
    @Default(<TimeBreakdownItem>[]) List<TimeBreakdownItem> byMaterial,
    @Default(<PrinterTimeBreakdownItem>[])
    List<PrinterTimeBreakdownItem> byPrinter,
    @Default(false) bool hasPrinters,
  }) = _TimeBreakdownResponse;

  factory TimeBreakdownResponse.fromJson(Map<String, dynamic> json) =>
      _$TimeBreakdownResponseFromJson(json);
}

@freezed
abstract class CostBreakdownItem with _$CostBreakdownItem {
  const factory CostBreakdownItem({
    @Default('') String material,
    @Default(0) int spoolCount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double totalSpend,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double avgCostPerGram,
  }) = _CostBreakdownItem;

  factory CostBreakdownItem.fromJson(Map<String, dynamic> json) =>
      _$CostBreakdownItemFromJson(json);
}

@freezed
abstract class CostBreakdownResponse with _$CostBreakdownResponse {
  @JsonSerializable(explicitToJson: true)
  const factory CostBreakdownResponse({
    @Default(<CostBreakdownItem>[]) List<CostBreakdownItem> byMaterial,
  }) = _CostBreakdownResponse;

  factory CostBreakdownResponse.fromJson(Map<String, dynamic> json) =>
      _$CostBreakdownResponseFromJson(json);
}

// ─── Settings Models ────────────────────────────────────────────────────────

@freezed
abstract class SettingsCreate with _$SettingsCreate {
  const factory SettingsCreate({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0.10)
    double lowStockThreshold,
    @Default(3) int analyticsWindowMonths,
    @Default(12) int historyRetentionMonths,
    @Default(true) bool autoArchiveEmpty,
    @Default(false) bool externalCatalogEnabled,
  }) = _SettingsCreate;

  factory SettingsCreate.fromJson(Map<String, dynamic> json) =>
      _$SettingsCreateFromJson(json);
}

@freezed
abstract class SettingsUpdate with _$SettingsUpdate {
  const factory SettingsUpdate({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? lowStockThreshold,
    int? analyticsWindowMonths,
    int? historyRetentionMonths,
    @JsonKey(includeIfNull: false) bool? autoArchiveEmpty,
    @JsonKey(includeIfNull: false) bool? externalCatalogEnabled,
  }) = _SettingsUpdate;

  factory SettingsUpdate.fromJson(Map<String, dynamic> json) =>
      _$SettingsUpdateFromJson(json);
}

@freezed
abstract class SettingsOut with _$SettingsOut {
  const factory SettingsOut({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0.10)
    double lowStockThreshold,
    @Default(3) int analyticsWindowMonths,
    @Default(12) int historyRetentionMonths,
    @Default(true) bool autoArchiveEmpty,
    @Default(false) bool externalCatalogEnabled,
  }) = _SettingsOut;

  factory SettingsOut.fromJson(Map<String, dynamic> json) =>
      _$SettingsOutFromJson(json);
}

// ─── External Catalog Models (Phases 152, 155) ────────────────────────────────

@freezed
abstract class CatalogCandidate with _$CatalogCandidate {
  const factory CatalogCandidate({
    required String externalId,
    required String manufacturerExternalId,
    required String manufacturerName,
    required String name,
    required String material,
    required double density,
    required double diameter,
    required String colorName,
    @Default(<String>[]) List<String> colors,
    double? netWeight,
    double? spoolWeight,
    String? spoolType,
    int? printTempMin,
    int? printTempMax,
    int? bedTempMin,
    int? bedTempMax,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Finish? finish,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    MultiColorDirection? multiColorDirection,
    @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
    Pattern? pattern,
    @Default(false) bool translucent,
    @Default(false) bool glow,
    String? sourceId,
  }) = _CatalogCandidate;

  factory CatalogCandidate.fromJson(Map<String, dynamic> json) =>
      _$CatalogCandidateFromJson(json);
}

@freezed
abstract class CatalogPreview with _$CatalogPreview {
  const factory CatalogPreview({
    required String sourceFormat,
    @Default(<CatalogCandidate>[]) List<CatalogCandidate> items,
    @Default(0) int total,
  }) = _CatalogPreview;

  factory CatalogPreview.fromJson(Map<String, dynamic> json) =>
      _$CatalogPreviewFromJson(json);
}

@freezed
abstract class CatalogImportSuccess with _$CatalogImportSuccess {
  const factory CatalogImportSuccess({
    required String externalId,
    required String id,
  }) = _CatalogImportSuccess;

  factory CatalogImportSuccess.fromJson(Map<String, dynamic> json) =>
      _$CatalogImportSuccessFromJson(json);
}

@freezed
abstract class CatalogImportSkip with _$CatalogImportSkip {
  const factory CatalogImportSkip({
    required String externalId,
    required String reason,
  }) = _CatalogImportSkip;

  factory CatalogImportSkip.fromJson(Map<String, dynamic> json) =>
      _$CatalogImportSkipFromJson(json);
}

@freezed
abstract class CatalogImportError with _$CatalogImportError {
  const factory CatalogImportError({
    required String externalId,
    required String error,
    // PRT9: `validation_failed` | `invalid_filament` | `import_failed`.
    @Default('') String code,
  }) = _CatalogImportError;

  factory CatalogImportError.fromJson(Map<String, dynamic> json) =>
      _$CatalogImportErrorFromJson(json);
}

@freezed
abstract class CatalogBulkImportResult with _$CatalogBulkImportResult {
  const factory CatalogBulkImportResult({
    @Default(<CatalogImportSuccess>[]) List<CatalogImportSuccess> imported,
    @Default(<CatalogImportSkip>[]) List<CatalogImportSkip> skipped,
    @Default(<CatalogImportError>[]) List<CatalogImportError> errors,
    @Default(<CatalogConflict>[]) List<CatalogConflict> conflicts,
  }) = _CatalogBulkImportResult;

  factory CatalogBulkImportResult.fromJson(Map<String, dynamic> json) =>
      _$CatalogBulkImportResultFromJson(json);
}

@freezed
abstract class CatalogImportRowError with _$CatalogImportRowError {
  const factory CatalogImportRowError({
    @Default(0) int row,
    int? family,
    int? color,
    @Default('') String message,
  }) = _CatalogImportRowError;

  factory CatalogImportRowError.fromJson(Map<String, dynamic> json) =>
      _$CatalogImportRowErrorFromJson(json);
}

@freezed
abstract class CatalogSyncResult with _$CatalogSyncResult {
  const factory CatalogSyncResult({
    @Default(0) int synced,
    int? skipped,
    @Default(<CatalogImportRowError>[]) List<CatalogImportRowError> errors,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: apiDateTimeOrNull)
    required DateTime fetchedAt,
  }) = _CatalogSyncResult;

  factory CatalogSyncResult.fromJson(Map<String, dynamic> json) =>
      _$CatalogSyncResultFromJson(json);
}

// ─── Catalog Facets + Sources (Vue parity) ────────────────────────────────────

@freezed
abstract class CatalogFacets with _$CatalogFacets {
  const factory CatalogFacets({
    @Default(<String>[]) List<String> materials,
    @Default(<String>[]) List<String> manufacturers,
    @Default(<double>[]) List<double> diameters,
    @Default(<String>[]) List<String> colors,
    double? densityMin,
    double? densityMax,
  }) = _CatalogFacets;

  factory CatalogFacets.fromJson(Map<String, dynamic> json) =>
      _$CatalogFacetsFromJson(json);
}

@freezed
abstract class CatalogSource with _$CatalogSource {
  @JsonSerializable(explicitToJson: true)
  const factory CatalogSource({
    required String id,
    required String name,
    required CatalogSourceKind kind,
    required String url,
    String? branch,
    String? path,
    @Default(true) bool enabled,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? fetchedAt,
    String? lastError,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _CatalogSource;

  factory CatalogSource.fromJson(Map<String, dynamic> json) =>
      _$CatalogSourceFromJson(json);
}

@freezed
abstract class CatalogSourceCreate with _$CatalogSourceCreate {
  const factory CatalogSourceCreate({
    required String name,
    required CatalogSourceKind kind,
    required String url,
    String? branch,
    String? path,
  }) = _CatalogSourceCreate;

  factory CatalogSourceCreate.fromJson(Map<String, dynamic> json) =>
      _$CatalogSourceCreateFromJson(json);
}

@freezed
abstract class CatalogSourceUpdate with _$CatalogSourceUpdate {
  const factory CatalogSourceUpdate({
    String? name,
    String? url,
    String? branch,
    String? path,
    bool? enabled,
  }) = _CatalogSourceUpdate;

  factory CatalogSourceUpdate.fromJson(Map<String, dynamic> json) =>
      _$CatalogSourceUpdateFromJson(json);
}

@freezed
abstract class ExistingFilamentSummary with _$ExistingFilamentSummary {
  @JsonSerializable(explicitToJson: true)
  const factory ExistingFilamentSummary({
    required String id,
    @Default('') String name,
    @Default('') String material,
    @Default(0) double density,
    double? diameter,
    @Default(<String>[]) List<String> colors,
    @Default('') String colorName,
    double? netWeight,
    double? spoolWeight,
    Finish? finish,
    int? printTempMin,
    int? printTempMax,
  }) = _ExistingFilamentSummary;

  factory ExistingFilamentSummary.fromJson(Map<String, dynamic> json) =>
      _$ExistingFilamentSummaryFromJson(json);
}

@freezed
abstract class CatalogConflict with _$CatalogConflict {
  @JsonSerializable(explicitToJson: true)
  const factory CatalogConflict({
    required String externalId,
    required ExistingFilamentSummary existing,
    required CatalogCandidate candidate,
  }) = _CatalogConflict;

  factory CatalogConflict.fromJson(Map<String, dynamic> json) =>
      _$CatalogConflictFromJson(json);
}

@freezed
abstract class ConflictResolutionOut with _$ConflictResolutionOut {
  @JsonSerializable(explicitToJson: true)
  const factory ConflictResolutionOut({
    required String externalId,
    required CatalogCandidate candidate,
    required ConflictAction action,
    String? renameTo,
    @Default(<String, dynamic>{}) Map<String, dynamic> mergeFields,
  }) = _ConflictResolutionOut;

  factory ConflictResolutionOut.fromJson(Map<String, dynamic> json) =>
      _$ConflictResolutionOutFromJson(json);
}

// Backend authoritative source: `flutter-handoff-v1.3.md § Phase 22`. Wire
// envelope from the cached, global filament catalog: `{items, total, page,
// pageSize, totalPages}`. The first screen uses the `/external/filaments`
// path; `/external/materials` is the per-spec alias path that future phases
// may route through. `manufacturer` is already resolved server-side (string,
// not a nested Manufacturer). DTOs preserve backend field names and the
// nullable behavior on `colorHex`/`density`/`diameter` (D-01).

@freezed
abstract class ExternalFilament with _$ExternalFilament {
  @JsonSerializable(explicitToJson: true)
  const factory ExternalFilament({
    required String id,

    /// Upstream SKU identifier (e.g. SpoolmanDB `3dxtech_asa_3dxmaxblack_*`).
    /// Distinct from [id], which is the catalog DB row UUID. The import
    /// endpoint at `/external/filaments/{externalId}/import` expects this
    /// SKU — passing [id] would target the wrong row. Nullable for legacy
    /// catalog rows that pre-date the upstream mirror.
    String? externalId,
    required String name,
    required String manufacturer,
    required String material,
    double? density,
    double? diameter,
    @Default(<String>[]) List<String> colors,
    String? colorHex,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? fetchedAt,
    String? sourceId,
    CatalogSourceKind? sourceKind,
  }) = _ExternalFilament;

  factory ExternalFilament.fromJson(Map<String, dynamic> json) =>
      _$ExternalFilamentFromJson(json);
}

/// Phase-local page envelope. Uses `items` as the canonical list key so the
/// repository helpers (`_parseListOrEnvelope`) round-trip cleanly, and adds
/// `totalPages` for explicit pagination chrome (D-03).
@freezed
abstract class ExternalFilamentPage with _$ExternalFilamentPage {
  const factory ExternalFilamentPage({
    @Default(<ExternalFilament>[]) List<ExternalFilament> items,
    @Default(0) int total,
    @Default(1) int page,
    @Default(20) int pageSize,
    @Default(0) int totalPages,
  }) = _ExternalFilamentPage;

  factory ExternalFilamentPage.fromJson(Map<String, dynamic> json) =>
      _$ExternalFilamentPageFromJson(json);
}

/// Catalog-import request body. Built by the import sheet from a
/// [CatalogImportOverrides] value object; the repository helper
/// [externalFilamentImportToJson] omits fields that the user did not touch so
/// the backend keeps its catalog defaults. Colors are always emitted as a
/// list (replace, never a single `colorHex` prefill) per D-08.
@freezed
abstract class ExternalFilamentImportRequest
    with _$ExternalFilamentImportRequest {
  const factory ExternalFilamentImportRequest({
    String? name,
    String? material,
    double? density,
    double? diameter,
    @Default(<String>[]) List<String> colors,
  }) = _ExternalFilamentImportRequest;

  factory ExternalFilamentImportRequest.fromJson(Map<String, dynamic> json) =>
      _$ExternalFilamentImportRequestFromJson(json);
}

/// In-memory value object that the import sheet edits before producing an
/// [ExternalFilamentImportRequest]. `null`/empty fields mean "use catalog
/// default" — they are omitted from the wire body, never serialized as
/// explicit clears (D-08).
class CatalogImportOverrides {
  const CatalogImportOverrides({
    this.name,
    this.material,
    this.density,
    this.diameter,
    this.colors = const <String>[],
  });

  final String? name;
  final String? material;
  final double? density;
  final double? diameter;
  final List<String> colors;
}

// ─── Dashboard Config Models ─────────────────────────────────────────────────

@freezed
abstract class WidgetConfig with _$WidgetConfig {
  const factory WidgetConfig({
    required String id,
    @Default(true) bool visible,
    @Default(0) int order,
  }) = _WidgetConfig;

  factory WidgetConfig.fromJson(Map<String, dynamic> json) =>
      _$WidgetConfigFromJson(json);
}

@freezed
abstract class DashboardConfigOut with _$DashboardConfigOut {
  @JsonSerializable(explicitToJson: true)
  const factory DashboardConfigOut({
    @Default(<WidgetConfig>[]) List<WidgetConfig> widgets,
  }) = _DashboardConfigOut;

  factory DashboardConfigOut.fromJson(Map<String, dynamic> json) =>
      _$DashboardConfigOutFromJson(json);
}

@freezed
abstract class DashboardConfigUpdate with _$DashboardConfigUpdate {
  @JsonSerializable(explicitToJson: true)
  const factory DashboardConfigUpdate({required List<WidgetConfig> widgets}) =
      _DashboardConfigUpdate;

  factory DashboardConfigUpdate.fromJson(Map<String, dynamic> json) =>
      _$DashboardConfigUpdateFromJson(json);
}

// ─── Weight History Models ───────────────────────────────────────────────────
// Backend authoritative source: `repo_weight_history.go`. Drops the legacy
// `reason` field, adds `printJobId` (nullable UUID). `source` is one of
// `manual` | `print_job` (enum defined server-side; not enforced client-side
// in this phase). Response wraps items in the standard pagination envelope
// (items/total/page/pageSize) — see `PaginatedResult<T>`.

@freezed
abstract class WeightHistoryEntry with _$WeightHistoryEntry {
  const factory WeightHistoryEntry({
    required String id,
    @Default('manual') String source,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double delta,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double resultingWeight,
    String? printJobId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  }) = _WeightHistoryEntry;

  factory WeightHistoryEntry.fromJson(Map<String, dynamic> json) =>
      _$WeightHistoryEntryFromJson(json);
}

/// Typed view of the standard pagination envelope used by every list endpoint
/// that returns `PaginationResult[T]`. Convenience only — most call sites use
/// `_parseListOrEnvelope` and skip this model. Generic classes with
/// `genericArgumentFactories: true` require a custom `fromJson` and don't
/// tolerate `@Default(<T>[])`, so callers construct the model directly via
/// the constructor below (or via the `_parseListOrEnvelope` repository helper).
@Freezed(genericArgumentFactories: true)
abstract class PaginatedResult<T> with _$PaginatedResult<T> {
  const factory PaginatedResult({
    required List<T> items,
    int? total,
    int? page,
    int? pageSize,
  }) = _PaginatedResult<T>;

  factory PaginatedResult.fromJson(
    Map<String, dynamic> json,
    T Function(Object?) fromJsonT,
  ) => PaginatedResult<T>(
    items:
        (json['items'] as List?)?.map(fromJsonT).toList(growable: false) ??
        <T>[],
    total: json['total'] as int?,
    page: json['page'] as int?,
    pageSize: json['pageSize'] as int?,
  );
}

/// Kept as a thin shell so the existing call sites compile — the real
/// backend payload is the pagination envelope, not a `{entries: [...]}` shape.
/// Repositories should call `WeightHistoryEntry.fromJson` on each item of
/// the envelope's `items` list. This model is left in place as a no-op.
@freezed
abstract class WeightHistoryList with _$WeightHistoryList {
  @JsonSerializable(explicitToJson: true)
  const factory WeightHistoryList({
    @Default(<WeightHistoryEntry>[]) List<WeightHistoryEntry> entries,
  }) = _WeightHistoryList;

  factory WeightHistoryList.fromJson(Map<String, dynamic> json) =>
      _$WeightHistoryListFromJson(json);
}

// ─── Bulk Operation Models ───────────────────────────────────────────────────
// Backend authoritative source: `docs/api/backup-and-bulk.md`. Body key is
/// `ids` (NOT `spoolIds` — divergence from the prior client implementation).
/// `action` is one of `archive` | `unarchive` | `delete`.

@freezed
abstract class BulkSpoolRequest with _$BulkSpoolRequest {
  const factory BulkSpoolRequest({
    required String action,
    @Default(<String>[]) List<String> ids,
  }) = _BulkSpoolRequest;

  factory BulkSpoolRequest.fromJson(Map<String, dynamic> json) =>
      _$BulkSpoolRequestFromJson(json);
}

@freezed
abstract class BulkSpoolAction with _$BulkSpoolAction {
  const factory BulkSpoolAction({
    /// One of `delete`, `archive`, `unarchive`.
    required String action,
  }) = _BulkSpoolAction;

  factory BulkSpoolAction.fromJson(Map<String, dynamic> json) =>
      _$BulkSpoolActionFromJson(json);
}

@freezed
abstract class BulkOperationResult with _$BulkOperationResult {
  const factory BulkOperationResult({
    @Default(0) int affected,
    @Default(0) int requested,
  }) = _BulkOperationResult;

  factory BulkOperationResult.fromJson(Map<String, dynamic> json) =>
      _$BulkOperationResultFromJson(json);
}

// ─── Printer Models ──────────────────────────────────────────────────────────
// Source: docs/api/printers.md (per divergence mapping — see 89-CONTEXT.md).
// Three-state apiKey (divergence #5) and clearActiveSpool (divergence #6) are
// expanded by the top-level `printerUpdateToJson` helper below; the auto
// generated `PrinterUpdate.toJson` is intentionally NOT used for write paths.

/// Printer software the backend talks to. JSON value is the lowercase name;
/// anything unknown reads as [moonraker].
enum PrinterKind { moonraker, octoprint, prusalink, bambu, sdcp }

PrinterKind printerKindFromJson(Object? raw) => PrinterKind.values.firstWhere(
  (k) => k.name == raw,
  orElse: () => PrinterKind.moonraker,
);

String printerKindToJson(PrinterKind kind) => kind.name;

@freezed
abstract class PrinterCreate with _$PrinterCreate {
  const factory PrinterCreate({
    required String name,
    required String moonrakerUrl,
    @JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson)
    @Default(PrinterKind.moonraker)
    PrinterKind kind,

    /// Bambu: serial (required). SDCP: optional mainboard id.
    String? deviceSerial,
    @Default('') String apiKey,
    String? activeSpoolId,
    @Default(true) bool enabled,
  }) = _PrinterCreate;

  factory PrinterCreate.fromJson(Map<String, dynamic> json) =>
      _$PrinterCreateFromJson(json);
}

@freezed
abstract class PrinterUpdate with _$PrinterUpdate {
  const factory PrinterUpdate({
    @Default('') String name,
    @Default('') String moonrakerUrl,

    /// null = unchanged.
    PrinterKind? kind,

    /// null = unchanged, `''` = clear (send when leaving bambu/sdcp).
    String? deviceSerial,

    /// Three-state apiKey discriminator (divergence #5):
    /// - empty + [clearApiKey] = false → omit from request (keep existing)
    /// - empty + [clearApiKey] = true → emit `apiKey: ""` (clear)
    /// - non-empty → emit value (set new)
    /// The repository wraps this in `printerUpdateToJson` below so callers
    /// never have to interact with `clearApiKey` themselves.
    @Default('') String apiKey,
    String? activeSpoolId,
    @Default(false) bool clearApiKey,

    /// Explicit unassign flag (divergence #6). When true, the serialization
    /// helper emits `activeSpoolId: null` + `clearActiveSpool: true`.
    @Default(false) bool clearActiveSpool,
    bool? enabled,
  }) = _PrinterUpdate;

  factory PrinterUpdate.fromJson(Map<String, dynamic> json) =>
      _$PrinterUpdateFromJson(json);
}

@freezed
abstract class PrinterOut with _$PrinterOut {
  const factory PrinterOut({
    required String id,
    @Default('') String name,

    /// The printer's address, whatever its [kind] (legacy field name).
    @Default('') String moonrakerUrl,
    @JsonKey(fromJson: printerKindFromJson, toJson: printerKindToJson)
    @Default(PrinterKind.moonraker)
    PrinterKind kind,
    String? deviceSerial,

    /// True iff an API key is stored. The key itself is NEVER returned by
    /// the server (divergence #5 — Sensitive flag). Editing the printer uses
    /// the three-state picker driven by [PrinterUpdate.clearApiKey].
    @Default(false) bool hasApiKey,
    @Default(true) bool enabled,

    /// One of: disconnected, connecting, ready, printing, paused, error.
    /// `status` and `lastError` are overlaid from the live PrinterManager on
    /// every GET (divergence #8) so they may briefly read `disconnected`
    /// after a host restart until the WebSocket reconnects.
    @Default('disconnected') String status,
    @Default('') String lastError,
    String? activeSpoolId,
    @Default('') String activeSpoolName,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _PrinterOut;

  factory PrinterOut.fromJson(Map<String, dynamic> json) =>
      _$PrinterOutFromJson(json);
}

@freezed
abstract class PrinterTestResult with _$PrinterTestResult {
  /// POST /printers/test and POST /printers/{id}/test ALWAYS return HTTP 200
  /// (divergence #4). Callers MUST inspect [success] before treating the
  /// call as OK — a `success: false` with a verbatim `message` is the
  /// signal for SSRF rejection, connection failure, or non-200 upstream.
  const factory PrinterTestResult({
    @Default(false) bool success,
    @Default('') String message,
    @Default('') String version,
  }) = _PrinterTestResult;

  factory PrinterTestResult.fromJson(Map<String, dynamic> json) =>
      _$PrinterTestResultFromJson(json);
}

/// Usage a printer reported that could not be charged to any spool. Exactly
/// one of [weightG] / [volumeMl] / [lengthMm] is normally non-zero; the server
/// converts units on assign, so the client never does.
@freezed
abstract class PendingUsage with _$PendingUsage {
  const factory PendingUsage({
    required String id,
    @Default('') String printerId,
    @Default('') String printerName,
    @Default('') String externalId,
    @Default('') String name,
    @Default('completed') String status,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double weightG,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double lengthMm,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double volumeMl,
    @Default(0) int durationMins,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? printedAt,
    @Default('') String materialHint,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  }) = _PendingUsage;

  factory PendingUsage.fromJson(Map<String, dynamic> json) =>
      _$PendingUsageFromJson(json);
}

/// `slotIndex` of the external spool holder on a Bambu printer.
const int kExternalSlotIndex = 254;

/// One tray of a multi-slot printer (Bambu AMS): what the printer reports
/// plus which Hoomi spool the user says is in it.
@freezed
abstract class PrinterSlot with _$PrinterSlot {
  const PrinterSlot._();

  const factory PrinterSlot({
    required int slotIndex,
    String? spoolId,
    String? spoolName,
    @Default('') String externalRef,
    @Default('') String reportedMaterial,

    /// `RRGGBB` without `#`; may be empty.
    @Default('') String reportedColor,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? updatedAt,
  }) = _PrinterSlot;

  factory PrinterSlot.fromJson(Map<String, dynamic> json) =>
      _$PrinterSlotFromJson(json);

  bool get isExternal => slotIndex == kExternalSlotIndex;
  int get amsUnit => slotIndex ~/ 4 + 1;
  int get tray => slotIndex % 4 + 1;

  /// Display color, or null when the printer reported none / garbage.
  int? get colorValue {
    if (reportedColor.length != 6) return null;
    final v = int.tryParse(reportedColor, radix: 16);
    return v == null ? null : 0xFF000000 | v;
  }
}

// ─── Backup Models (Phase 92) ────────────────────────────────────────────────

@freezed
abstract class BackupExportResponse with _$BackupExportResponse {
  const factory BackupExportResponse({
    @Default(1) int version,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? exportedAt,
    @Default(<dynamic>[]) List<dynamic> filaments,
    @Default(<dynamic>[]) List<dynamic> spools,
    @Default(<dynamic>[]) List<dynamic> printJobs,
    @Default(<dynamic>[]) List<dynamic> manufacturers,
    @Default(<String, dynamic>{}) Map<String, dynamic> settings,
    @Default(<dynamic>[]) List<dynamic> extraFieldDefs,
  }) = _BackupExportResponse;

  factory BackupExportResponse.fromJson(Map<String, dynamic> json) =>
      _$BackupExportResponseFromJson(json);
}

@freezed
abstract class BackupImportResult with _$BackupImportResult {
  const factory BackupImportResult({
    @Default(0) int imported,
    @Default(0) int skipped,
    @Default(<String>[]) List<String> errors,
  }) = _BackupImportResult;

  factory BackupImportResult.fromJson(Map<String, dynamic> json) =>
      _$BackupImportResultFromJson(json);
}

// ─── Extra Field Definition Models (Phase 96) ────────────────────────────────
// Backend authoritative source: `repo_extra_field_defs.go`. The `entityType`
// is a literal string on the wire — the backend's inline validator accepts
// `manufacturer` | `filament` | `spool` (divergence #21). `fieldType` is open
// (any non-empty string); the admin UI narrows it client-side.

@freezed
abstract class ExtraFieldDefCreate with _$ExtraFieldDefCreate {
  const factory ExtraFieldDefCreate({
    @JsonKey(name: 'entityType') required String entityType,
    required String name,
    @JsonKey(name: 'fieldType') required String fieldType,
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    @Default(<String>[]) List<String> choices,
    @Default(false) bool multiChoice,
    @JsonKey(name: 'sortOrder') @Default(0) int sortOrder,
  }) = _ExtraFieldDefCreate;

  factory ExtraFieldDefCreate.fromJson(Map<String, dynamic> json) =>
      _$ExtraFieldDefCreateFromJson(json);
}

@freezed
abstract class ExtraFieldDefUpdate with _$ExtraFieldDefUpdate {
  const factory ExtraFieldDefUpdate({
    required String name,
    @JsonKey(name: 'fieldType') required String fieldType,
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    @Default(<String>[]) List<String> choices,
    @Default(false) bool multiChoice,
    @JsonKey(name: 'sortOrder') @Default(0) int sortOrder,
  }) = _ExtraFieldDefUpdate;

  factory ExtraFieldDefUpdate.fromJson(Map<String, dynamic> json) =>
      _$ExtraFieldDefUpdateFromJson(json);
}

@freezed
abstract class ExtraFieldDefOut with _$ExtraFieldDefOut {
  const factory ExtraFieldDefOut({
    required String id,
    @JsonKey(name: 'entityType') required String entityType,
    required String name,
    @JsonKey(name: 'fieldType') required String fieldType,
    String? unit,
    @JsonKey(name: 'defaultValue') String? defaultValue,
    @Default(<String>[]) List<String> choices,
    @Default(false) bool multiChoice,
    @JsonKey(name: 'sortOrder') @Default(0) int sortOrder,
    @JsonKey(name: 'createdAt') required DateTime createdAt,
    @JsonKey(name: 'updatedAt') required DateTime updatedAt,
  }) = _ExtraFieldDefOut;

  factory ExtraFieldDefOut.fromJson(Map<String, dynamic> json) =>
      _$ExtraFieldDefOutFromJson(json);
}

// ─── Private Serialization Helpers ───────────────────────────────────────────

DateTime _dateTimeFromJson(Object? value) => DateTime.parse(value as String);

DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) return null;
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty || trimmed.startsWith('0001-01-01')) return null;
    return DateTime.parse(trimmed);
  }
  return null;
}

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

// ─── Custom JSON Serializers (Triple-State Patterns) ─────────────────────────

/// Serializes a [ManufacturerUpdate] for the wire. Implements the triple-state
/// for `emptySpoolWeight` and `extraFields` (omit = keep, present-null map =
/// clear). Pass-through for `name` and `comment`.
Map<String, dynamic> manufacturerUpdateToJson(ManufacturerUpdate u) {
  final json = <String, dynamic>{'name': u.name, 'comment': u.comment};

  if (u.clearEmptySpoolWeight) {
    json['emptySpoolWeight'] = null;
  } else if (u.emptySpoolWeight != null) {
    json['emptySpoolWeight'] = u.emptySpoolWeight;
  }

  if (u.clearExtraFields) {
    json['extraFields'] = null;
  } else if (u.extraFields != null) {
    json['extraFields'] = u.extraFields;
  }

  json['externalId'] = u.externalId;

  return json;
}

/// Serializes a [SpoolUpdate] for the wire. Implements the triple-state
/// rules from `repo_spool.go:352-422`:
/// - `weightTotal`, `price`, `purchaseDate`, `openedAt`, `archived`,
///   `lotNumber`, `notes`, `visibility`, `materialId`, `volumeTotal`,
///   `volumeUsed`, `emptySpoolWeight`: omit if null, emit if set.
/// - `locationId` (PRT3): omitted key = unchanged, `null` = clear. The
///   [SpoolUpdate.clearLocationId] flag drives it: omit → no key; set →
///   the uuid; clear → `locationId: null`.
/// - `extraFields`: triple-state via [SpoolUpdate.clearExtraFields].
Map<String, dynamic> spoolUpdateToJson(SpoolUpdate u) {
  final json = <String, dynamic>{};

  if (u.weightTotal != null) json['weightTotal'] = u.weightTotal;
  if (u.price != null) json['price'] = u.price;
  // Raw DateTime values are not JSON-encodable (Dio throws); Go wants
  // RFC 3339, so the calendar date goes out as midnight UTC.
  if (u.purchaseDate != null) {
    json['purchaseDate'] = apiDateWithMidnightUTC(u.purchaseDate!);
  }
  if (u.openedAt != null) json['openedAt'] = apiDateTime(u.openedAt!);
  if (u.archived != null) json['archived'] = u.archived;
  if (u.lotNumber != null) json['lotNumber'] = u.lotNumber;
  if (u.notes != null) json['notes'] = u.notes;
  if (u.visibility != null) json['visibility'] = u.visibility;
  if (u.materialId != null) json['materialId'] = u.materialId;

  if (u.clearLocationId) {
    json['locationId'] = null;
  } else if (u.locationId != null) {
    json['locationId'] = u.locationId;
  }

  if (u.volumeTotal != null) json['volumeTotal'] = u.volumeTotal;
  if (u.volumeUsed != null) json['volumeUsed'] = u.volumeUsed;
  if (u.emptySpoolWeight != null) json['emptySpoolWeight'] = u.emptySpoolWeight;

  // Backend `*map` pointer: JSON null decodes to "don't touch", so a clear
  // must send an empty map.
  if (u.clearExtraFields) {
    json['extraFields'] = <String, dynamic>{};
  } else if (u.extraFields != null) {
    json['extraFields'] = u.extraFields;
  }

  return json;
}

// ─── Printer Helpers (Phase 89) ──────────────────────────────────────────────

/// Serializes a [PrinterCreate] for the wire. Omits `apiKey` when empty so
/// the backend stores no key (parallels the `keep` branch of divergence #5
/// for the create path). Use this instead of the auto-generated
/// `PrinterCreate.toJson` for POST requests.
Map<String, dynamic> printerCreateToJson(PrinterCreate c) {
  final json = <String, dynamic>{
    'name': c.name,
    'moonrakerUrl': c.moonrakerUrl,
    'kind': c.kind.name,
  };
  final serial = c.deviceSerial?.trim() ?? '';
  if (serial.isNotEmpty) json['deviceSerial'] = serial;
  if (c.apiKey.isNotEmpty) json['apiKey'] = c.apiKey;
  if (c.activeSpoolId != null) json['activeSpoolId'] = c.activeSpoolId;
  // PRT8: `false` creates the printer unmonitored; omitted = monitored.
  if (!c.enabled) json['enabled'] = false;
  return json;
}

/// Serializes a [PrinterUpdate] for the wire. Implements the three-state
/// apiKey (divergence #5) and explicit clearActiveSpool (divergence #6)
/// expansion — used by `PrintingRepository.updatePrinter`. Never call the
/// auto-generated `PrinterUpdate.toJson` for PUT requests.
Map<String, dynamic> printerUpdateToJson(PrinterUpdate u) {
  final json = <String, dynamic>{};

  if (u.name.isNotEmpty) json['name'] = u.name;
  if (u.moonrakerUrl.isNotEmpty) json['moonrakerUrl'] = u.moonrakerUrl;
  if (u.kind != null) json['kind'] = u.kind!.name;
  // null = unchanged; '' = clear (needed when leaving bambu/sdcp).
  if (u.deviceSerial != null) json['deviceSerial'] = u.deviceSerial!.trim();

  if (u.clearApiKey) {
    json['apiKey'] = '';
  } else if (u.apiKey.isNotEmpty) {
    json['apiKey'] = u.apiKey;
  }

  if (u.clearActiveSpool) {
    json['activeSpoolId'] = null;
    json['clearActiveSpool'] = true;
  } else if (u.activeSpoolId != null) {
    json['activeSpoolId'] = u.activeSpoolId;
  }

  if (u.enabled != null) json['enabled'] = u.enabled;

  return json;
}

// ─── External Catalog Helpers (Phase 152) ───────────────────────────────────

/// Serializes an [ExternalFilamentImportRequest] for the wire. Mirrors the
/// omit-if-null discipline used by [manufacturerUpdateToJson] — null fields
/// are omitted, an empty `colors` list is omitted (so the backend keeps the
/// catalog's color set when the user did not edit colors). Use this instead
/// of the auto-generated `request.toJson()` for import POSTs.
Map<String, dynamic> externalFilamentImportToJson(
  ExternalFilamentImportRequest r,
) {
  final json = <String, dynamic>{};
  if (r.name != null) json['name'] = r.name;
  if (r.material != null) json['material'] = r.material;
  if (r.density != null) json['density'] = r.density;
  if (r.diameter != null) json['diameter'] = r.diameter;
  if (r.colors.isNotEmpty) json['colors'] = r.colors;
  return json;
}

// ─── Label Presets (Phase 153 / backend 23) ──────────────────────────────────
// docs/api/label-presets.md (flutter-handoff-v1.3.md § Phase 23). Group-scoped:
// one group cannot read or modify another's presets. Same (group, name)
// uniqueness — duplicate name returns 422 with
// "label preset name already exists in this group". `paperSize=custom`
// requires `widthMm` + `heightMm` on create + PUT; omitted → 422. `template`
// is a free-form string ≤ 50 chars. `qrDisplayMode` is one of the four
// values defined below (consumed by Phase 154 for label rendering).

enum PaperSize {
  @JsonValue('A4')
  a4,
  @JsonValue('Letter')
  letter,
  @JsonValue('62mm')
  mm62,
  @JsonValue('custom')
  custom,
}

enum QRDisplayMode {
  @JsonValue('url')
  url,
  @JsonValue('webscheme')
  webscheme,
  @JsonValue('both')
  both,
  @JsonValue('none')
  none,
}

@freezed
abstract class LabelPresetCreate with _$LabelPresetCreate {
  const factory LabelPresetCreate({
    required String name,
    @Default(PaperSize.a4) PaperSize paperSize,
    double? widthMm,
    double? heightMm,
    @Default(1) int columns,
    @Default(8) int rows,
    @Default(5.0) double marginTopMm,
    @Default(5.0) double marginRightMm,
    @Default(5.0) double marginBottomMm,
    @Default(5.0) double marginLeftMm,
    @Default(1) int perItemCopies,
    @Default('default') String template,
    @Default(QRDisplayMode.both) QRDisplayMode qrDisplayMode,
  }) = _LabelPresetCreate;

  factory LabelPresetCreate.fromJson(Map<String, dynamic> json) =>
      _$LabelPresetCreateFromJson(json);
}

@freezed
abstract class LabelPresetUpdate with _$LabelPresetUpdate {
  const factory LabelPresetUpdate({
    required String name,
    @Default(PaperSize.a4) PaperSize paperSize,
    double? widthMm,
    double? heightMm,
    @Default(1) int columns,
    @Default(8) int rows,
    @Default(5.0) double marginTopMm,
    @Default(5.0) double marginRightMm,
    @Default(5.0) double marginBottomMm,
    @Default(5.0) double marginLeftMm,
    @Default(1) int perItemCopies,
    @Default('default') String template,
    @Default(QRDisplayMode.both) QRDisplayMode qrDisplayMode,
  }) = _LabelPresetUpdate;

  factory LabelPresetUpdate.fromJson(Map<String, dynamic> json) =>
      _$LabelPresetUpdateFromJson(json);
}

@freezed
abstract class LabelPreset with _$LabelPreset {
  const factory LabelPreset({
    required String id,
    required String name,
    @Default(PaperSize.a4) PaperSize paperSize,
    double? widthMm,
    double? heightMm,
    @Default(1) int columns,
    @Default(8) int rows,
    @Default(5.0) double marginTopMm,
    @Default(5.0) double marginRightMm,
    @Default(5.0) double marginBottomMm,
    @Default(5.0) double marginLeftMm,
    @Default(1) int perItemCopies,
    @Default('default') String template,
    @Default(QRDisplayMode.both) QRDisplayMode qrDisplayMode,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _LabelPreset;

  factory LabelPreset.fromJson(Map<String, dynamic> json) =>
      _$LabelPresetFromJson(json);
}
