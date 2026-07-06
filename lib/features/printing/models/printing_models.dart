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

// ─── Analytics Time + Costs Models (FOUND-07) ───────────────────────────────
// Source: docs/api/analytics.md (per divergence mapping — see 88-CONTEXT.md)
// Note (divergence #24): `byPrinter` in /analytics/time is ALWAYS present
// (possibly empty). Use `hasPrinters` to distinguish "no printers registered"
// from "printers exist but no completed jobs yet".

/// One row of the time-by-material breakdown.
@freezed
class TimeBreakdownItem with _$TimeBreakdownItem {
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

/// One row of the time-by-printer breakdown. `byPrinter` is always present
/// in the /analytics/time response — possibly empty. Use `hasPrinters` to
/// distinguish empty-vs-no-printers (divergence #24).
@freezed
class PrinterTimeBreakdownItem with _$PrinterTimeBreakdownItem {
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

/// Response for `GET /analytics/time`. `byPrinter` is always present
/// (possibly empty); `hasPrinters` is the truth signal.
@freezed
class TimeBreakdownResponse with _$TimeBreakdownResponse {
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

/// One row of the cost-by-material breakdown.
@freezed
class CostBreakdownItem with _$CostBreakdownItem {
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

/// Response for `GET /analytics/costs`.
@freezed
class CostBreakdownResponse with _$CostBreakdownResponse {
  @JsonSerializable(explicitToJson: true)
  const factory CostBreakdownResponse({
    @Default(<CostBreakdownItem>[]) List<CostBreakdownItem> byMaterial,
  }) = _CostBreakdownResponse;

  factory CostBreakdownResponse.fromJson(Map<String, dynamic> json) =>
      _$CostBreakdownResponseFromJson(json);
}

// ─── Settings Models ────────────────────────────────────────────────────────
// Source: docs/api/settings.md (per divergence mapping — see 88-CONTEXT.md)

@freezed
class SettingsCreate with _$SettingsCreate {
  const factory SettingsCreate({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0.10)
    double lowStockThreshold,
    @Default(3) int analyticsWindowMonths,
    @Default(12) int historyRetentionMonths,
  }) = _SettingsCreate;

  factory SettingsCreate.fromJson(Map<String, dynamic> json) =>
      _$SettingsCreateFromJson(json);
}

@freezed
class SettingsUpdate with _$SettingsUpdate {
  const factory SettingsUpdate({
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? lowStockThreshold,
    int? analyticsWindowMonths,
    int? historyRetentionMonths,
  }) = _SettingsUpdate;

  factory SettingsUpdate.fromJson(Map<String, dynamic> json) =>
      _$SettingsUpdateFromJson(json);
}

@freezed
class SettingsOut with _$SettingsOut {
  const factory SettingsOut({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0.10)
    double lowStockThreshold,
    @Default(3) int analyticsWindowMonths,
    @Default(12) int historyRetentionMonths,
  }) = _SettingsOut;

  factory SettingsOut.fromJson(Map<String, dynamic> json) =>
      _$SettingsOutFromJson(json);
}

// ─── Dashboard Config Models ─────────────────────────────────────────────────
// Source: docs/api/dashboard-config.md (per divergence mapping — see 88-CONTEXT.md).
// Backend wire format uses `{id, visible, order}` — field names match here so the
// auto-generated freezed serializer round-trips with the server verbatim.

@freezed
class WidgetConfig with _$WidgetConfig {
  const factory WidgetConfig({
    required String id,
    @Default(true) bool visible,
    @Default(0) int order,
  }) = _WidgetConfig;

  factory WidgetConfig.fromJson(Map<String, dynamic> json) =>
      _$WidgetConfigFromJson(json);
}

@freezed
class DashboardConfigOut with _$DashboardConfigOut {
  @JsonSerializable(explicitToJson: true)
  const factory DashboardConfigOut({
    @Default(<WidgetConfig>[]) List<WidgetConfig> widgets,
  }) = _DashboardConfigOut;

  factory DashboardConfigOut.fromJson(Map<String, dynamic> json) =>
      _$DashboardConfigOutFromJson(json);
}

@freezed
class DashboardConfigUpdate with _$DashboardConfigUpdate {
  @JsonSerializable(explicitToJson: true)
  const factory DashboardConfigUpdate({
    required List<WidgetConfig> widgets,
  }) = _DashboardConfigUpdate;

  factory DashboardConfigUpdate.fromJson(Map<String, dynamic> json) =>
      _$DashboardConfigUpdateFromJson(json);
}

// ─── Weight History Models ───────────────────────────────────────────────────
// Source: docs/api/weight-history.md (per divergence mapping — see 88-CONTEXT.md)

@freezed
class WeightHistoryEntry with _$WeightHistoryEntry {
  const factory WeightHistoryEntry({
    required String id,
    @Default('') String source,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double delta,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double resultingWeight,
    @Default('') String reason,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
  }) = _WeightHistoryEntry;

  factory WeightHistoryEntry.fromJson(Map<String, dynamic> json) =>
      _$WeightHistoryEntryFromJson(json);
}

@freezed
class WeightHistoryList with _$WeightHistoryList {
  @JsonSerializable(explicitToJson: true)
  const factory WeightHistoryList({
    @Default(<WeightHistoryEntry>[]) List<WeightHistoryEntry> entries,
  }) = _WeightHistoryList;

  factory WeightHistoryList.fromJson(Map<String, dynamic> json) =>
      _$WeightHistoryListFromJson(json);
}

// ─── Bulk Operation Models ───────────────────────────────────────────────────
// Source: docs/api/backup-and-bulk.md (per divergence mapping — see 88-CONTEXT.md)

@freezed
class SpoolCreateList with _$SpoolCreateList {
  @JsonSerializable(explicitToJson: true)
  const factory SpoolCreateList({
    required List<SpoolCreate> spools,
  }) = _SpoolCreateList;

  factory SpoolCreateList.fromJson(Map<String, dynamic> json) =>
      _$SpoolCreateListFromJson(json);
}

@freezed
class BulkSpoolAction with _$BulkSpoolAction {
  const factory BulkSpoolAction({
    /// One of `delete`, `archive`, `unarchive`.
    required String action,
  }) = _BulkSpoolAction;

  factory BulkSpoolAction.fromJson(Map<String, dynamic> json) =>
      _$BulkSpoolActionFromJson(json);
}

@freezed
class BulkOperationRequest with _$BulkOperationRequest {
  @JsonSerializable(explicitToJson: true)
  const factory BulkOperationRequest({
    required List<String> spoolIds,
    required String action,
  }) = _BulkOperationRequest;

  factory BulkOperationRequest.fromJson(Map<String, dynamic> json) =>
      _$BulkOperationRequestFromJson(json);
}

@freezed
class BulkOperationResult with _$BulkOperationResult {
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

@freezed
class PrinterCreate with _$PrinterCreate {
  const factory PrinterCreate({
    required String name,
    required String moonrakerUrl,
    @Default('') String apiKey,
    String? activeSpoolId,
  }) = _PrinterCreate;

  factory PrinterCreate.fromJson(Map<String, dynamic> json) =>
      _$PrinterCreateFromJson(json);
}

@freezed
class PrinterUpdate with _$PrinterUpdate {
  const factory PrinterUpdate({
    @Default('') String name,
    @Default('') String moonrakerUrl,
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
class PrinterOut with _$PrinterOut {
  const factory PrinterOut({
    required String id,
    @Default('') String name,
    @Default('') String moonrakerUrl,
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
  }) = _PrinterOut;

  factory PrinterOut.fromJson(Map<String, dynamic> json) =>
      _$PrinterOutFromJson(json);
}

@freezed
class PrinterTestResult with _$PrinterTestResult {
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

/// Serializes a [PrinterCreate] for the wire. Omits `apiKey` when empty so
/// the backend stores no key (parallels the `keep` branch of divergence #5
/// for the create path). Use this instead of the auto-generated
/// `PrinterCreate.toJson` for POST requests.
Map<String, dynamic> printerCreateToJson(PrinterCreate c) {
  final json = <String, dynamic>{
    'name': c.name,
    'moonrakerUrl': c.moonrakerUrl,
  };
  if (c.apiKey.isNotEmpty) json['apiKey'] = c.apiKey;
  if (c.activeSpoolId != null) json['activeSpoolId'] = c.activeSpoolId;
  return json;
}

/// Serializes a [PrinterUpdate] for the wire. Implements the three-state
/// apiKey (divergence #5) and explicit clearActiveSpool (divergence #6)
/// expansion — used by `PrintingRepository.updatePrinter`. Never call the
/// auto-generated `PrinterUpdate.toJson` for PUT requests.
///
/// Behavior:
/// - `apiKey`: omitted unless non-empty (set new) or [PrinterUpdate.clearApiKey]
///   is true (clear). The latter expands to `apiKey: ""`.
/// - `activeSpoolId`: omitted unless a uuid was provided (set) or
///   [PrinterUpdate.clearActiveSpool] is true (unassign → `activeSpoolId:
///   null` + `clearActiveSpool: true`).
/// - `name`, `moonrakerUrl`, `enabled` follow normal semantics (omitted
///   only when empty / null).
Map<String, dynamic> printerUpdateToJson(PrinterUpdate u) {
  final json = <String, dynamic>{};

  if (u.name.isNotEmpty) json['name'] = u.name;
  if (u.moonrakerUrl.isNotEmpty) json['moonrakerUrl'] = u.moonrakerUrl;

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

// ─── Backup Models (Phase 92) ────────────────────────────────────────────────
// Source: docs/api/backup-and-bulk.md. The export/import payloads are
// loose JSON — the server uses snake_case backup DTOs (different from the
// camelCase REST DTOs) and includes a `version` + `exportedAt` envelope
// on export. We keep the entity arrays as `List<dynamic>` because their
// shape is not part of the client contract — the client only needs the
// counts for the pre-import preview and the post-import summary
// (divergence #10 informational, #11 25 MiB cap, #12 silent dedup).

@freezed
class BackupExportResponse with _$BackupExportResponse {
  const factory BackupExportResponse({
    @Default(1) int version,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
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
class BackupImportResult with _$BackupImportResult {
  const factory BackupImportResult({
    @Default(0) int imported,
    @Default(0) int skipped,
    @Default(<String>[]) List<String> errors,
  }) = _BackupImportResult;

  factory BackupImportResult.fromJson(Map<String, dynamic> json) =>
      _$BackupImportResultFromJson(json);
}

Object? _nullableDoubleToJson(double? value) => value;

double _doubleFromJson(Object? value) => _nullableDoubleFromJson(value) ?? 0;

Object _doubleToJson(double value) => value;
