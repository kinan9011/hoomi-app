// ignore_for_file: invalid_annotation_target

import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_tracker_models.freezed.dart';
part 'subscription_tracker_models.g.dart';

// ─── Visibility ───────────────────────────────────────────────────────────────

enum SubscriptionVisibility {
  @JsonValue('home')
  home,
  @JsonValue('hidden')
  hidden,
  @JsonValue('shared')
  shared,
}

// ─── Create ──────────────────────────────────────────────────────────────────

@freezed
class TrackedSubscriptionCreate with _$TrackedSubscriptionCreate {
  const factory TrackedSubscriptionCreate({
    required String name,
    @Default('') String provider,
    String? url,
    String? icon,
    required String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double amount,
    required String currency,
    required String billingCycle,
    int? customDays,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime nextBilling,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime startedAt,
    @Default(true) bool autoRenew,
    String? paymentMethod,
    @Default('') String contractDuration,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? cancelBy,
    @Default('') String notes,
    @Default(<String>[]) List<String> tags,
    @Default(SubscriptionVisibility.home) SubscriptionVisibility visibility,
  }) = _TrackedSubscriptionCreate;

  factory TrackedSubscriptionCreate.fromJson(Map<String, dynamic> json) =>
      _$TrackedSubscriptionCreateFromJson(json);
}

// ─── Update ──────────────────────────────────────────────────────────────────

@freezed
class TrackedSubscriptionUpdate with _$TrackedSubscriptionUpdate {
  const factory TrackedSubscriptionUpdate({
    String? name,
    String? provider,
    String? url,
    bool? clearUrl,
    String? icon,
    bool? clearIcon,
    String? category,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? amount,
    String? currency,
    String? billingCycle,
    int? customDays,
    bool? clearCustomDays,
    DateTime? nextBilling,
    DateTime? startedAt,
    bool? autoRenew,
    String? paymentMethod,
    bool? clearPaymentMethod,
    String? contractDuration,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? cancelBy,
    bool? clearCancelBy,
    String? notes,
    List<String>? tags,
    SubscriptionVisibility? visibility,
  }) = _TrackedSubscriptionUpdate;

  factory TrackedSubscriptionUpdate.fromJson(Map<String, dynamic> json) =>
      _$TrackedSubscriptionUpdateFromJson(json);
}

// ─── Out ─────────────────────────────────────────────────────────────────────

@freezed
class TrackedSubscriptionOut with _$TrackedSubscriptionOut {
  const factory TrackedSubscriptionOut({
    required String id,
    required String name,
    @Default('') String provider,
    String? url,
    String? icon,
    required String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double amount,
    @Default('USD') String currency,
    @Default('monthly') String billingCycle,
    int? customDays,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime nextBilling,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime startedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? cancelledAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? pausedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? pausedUntil,
    @Default(false) bool isPaused,
    @Default(true) bool autoRenew,
    String? paymentMethod,
    @Default('') String contractDuration,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? cancelBy,
    @Default('') String notes,
    @Default(<String>[]) List<String> tags,
    @Default(SubscriptionVisibility.home) SubscriptionVisibility visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyAmount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
  }) = _TrackedSubscriptionOut;

  factory TrackedSubscriptionOut.fromJson(Map<String, dynamic> json) =>
      _$TrackedSubscriptionOutFromJson(json);
}

// ─── Pause Input ─────────────────────────────────────────────────────────────

@freezed
class TrackedSubscriptionPauseInput with _$TrackedSubscriptionPauseInput {
  const factory TrackedSubscriptionPauseInput({
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? pauseUntil,
  }) = _TrackedSubscriptionPauseInput;

  factory TrackedSubscriptionPauseInput.fromJson(Map<String, dynamic> json) =>
      _$TrackedSubscriptionPauseInputFromJson(json);
}

// ─── Paginated envelope ──────────────────────────────────────────────────────

@freezed
class PaginatedSubscriptions with _$PaginatedSubscriptions {
  const factory PaginatedSubscriptions({
    @Default(<TrackedSubscriptionOut>[]) List<TrackedSubscriptionOut> data,
    @Default(0) int total,
  }) = _PaginatedSubscriptions;

  factory PaginatedSubscriptions.fromJson(Map<String, dynamic> json) =>
      _$PaginatedSubscriptionsFromJson(json);
}

// ─── List query ──────────────────────────────────────────────────────────────

class SubscriptionListQuery {
  const SubscriptionListQuery({
    this.search,
    this.category,
    this.tag,
    this.status,
    this.due,
    this.active,
    this.pausedOnly,
    this.risk,
    this.sortKey,
    this.sortAsc,
    this.visibility,
    this.limit,
    this.offset,
    this.unbounded = false,
  });

  final String? search;
  final String? category;
  final String? tag;
  final String? status; // all | active | cancelled
  final String? due; // 7d | 30d | none
  final bool? active;
  final bool? pausedOnly;
  final bool? risk;
  final String? sortKey;
  final bool? sortAsc;
  final SubscriptionVisibility? visibility;
  final int? limit;
  final int? offset;
  final bool unbounded;

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    if (search != null && search!.isNotEmpty) params['search'] = search;
    if (category != null) params['category'] = category;
    if (tag != null) params['tag'] = tag;
    if (status != null) params['status'] = status;
    if (due != null) params['due'] = due;
    if (active != null) params['active'] = active;
    if (risk != null) params['risk'] = risk;
    if (sortKey != null) params['sortKey'] = sortKey;
    if (sortAsc != null) params['sortAsc'] = sortAsc;
    if (visibility != null) params['visibility'] = visibility!.name;
    if (limit != null) params['limit'] = limit;
    if (offset != null) params['offset'] = offset;
    if (unbounded) params['unbounded'] = 'true';
    return params;
  }
}

// ─── Stats ───────────────────────────────────────────────────────────────────

@freezed
class SubscriptionTrackerStats with _$SubscriptionTrackerStats {
  @JsonSerializable(explicitToJson: true)
  const factory SubscriptionTrackerStats({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double yearlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double lastMonthTotal,
    TrackedSubscriptionOut? nextPayment,
    @Default(<CategoryTotal>[]) List<CategoryTotal> byCategory,
    @Default(<CurrencyTotal>[]) List<CurrencyTotal> byCurrency,
    @Default(0) int activeCount,
    @Default(0) int cancelledCount,
  }) = _SubscriptionTrackerStats;

  factory SubscriptionTrackerStats.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionTrackerStatsFromJson(json);
}

@freezed
class CategoryTotal with _$CategoryTotal {
  const factory CategoryTotal({
    required String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyTotal,
    @Default(0) int count,
  }) = _CategoryTotal;

  factory CategoryTotal.fromJson(Map<String, dynamic> json) =>
      _$CategoryTotalFromJson(json);
}

@freezed
class CurrencyTotal with _$CurrencyTotal {
  const factory CurrencyTotal({
    required String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyTotal,
    @Default(0) int count,
  }) = _CurrencyTotal;

  factory CurrencyTotal.fromJson(Map<String, dynamic> json) =>
      _$CurrencyTotalFromJson(json);
}

@freezed
class MonthlySpend with _$MonthlySpend {
  const factory MonthlySpend({
    required String month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double total,
  }) = _MonthlySpend;

  factory MonthlySpend.fromJson(Map<String, dynamic> json) =>
      _$MonthlySpendFromJson(json);
}

// ─── Detail Insights ─────────────────────────────────────────────────────────

@freezed
class SubscriptionRenewalForecast with _$SubscriptionRenewalForecast {
  const factory SubscriptionRenewalForecast({
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? nextBilling,
    @Default(0) int daysUntil,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyAmount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double annualizedAmount,
  }) = _SubscriptionRenewalForecast;

  factory SubscriptionRenewalForecast.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionRenewalForecastFromJson(json);
}

@freezed
class SubscriptionPriceEventOut with _$SubscriptionPriceEventOut {
  const factory SubscriptionPriceEventOut({
    required String id,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double amount,
    @Default('USD') String currency,
    @Default('monthly') String billingCycle,
    int? customDays,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
  }) = _SubscriptionPriceEventOut;

  factory SubscriptionPriceEventOut.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPriceEventOutFromJson(json);
}

@freezed
class SubscriptionActivityEventOut
    with _$SubscriptionActivityEventOut {
  const factory SubscriptionActivityEventOut({
    required String id,
    required String eventType,
    @Default('') String message,
    @JsonKey(fromJson: _activityMetadataFromJson, toJson: _activityMetadataToJson)
    @Default(<String, dynamic>{})
    Map<String, dynamic> metadata,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
  }) = _SubscriptionActivityEventOut;

  factory SubscriptionActivityEventOut.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionActivityEventOutFromJson(json);
}

@freezed
class SubscriptionDetailInsights with _$SubscriptionDetailInsights {
  const factory SubscriptionDetailInsights({
    @Default(SubscriptionRenewalForecast())
    SubscriptionRenewalForecast renewalForecast,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? cancelReminder,
    @Default('') String paymentHealth,
    @Default(SubscriptionDocumentsSummary())
    SubscriptionDocumentsSummary documents,
    @Default(<SubscriptionPriceEventOut>[])
    List<SubscriptionPriceEventOut> priceHistory,
    @Default(<SubscriptionActivityEventOut>[])
    List<SubscriptionActivityEventOut> activity,
  }) = _SubscriptionDetailInsights;

  factory SubscriptionDetailInsights.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDetailInsightsFromJson(json);
}

// ─── Documents ───────────────────────────────────────────────────────────────

@freezed
class SubscriptionDocumentOut with _$SubscriptionDocumentOut {
  const factory SubscriptionDocumentOut({
    required String id,
    required String title,
    @Default('document') String documentType,
    String? url,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? documentDate,
    @Default('') String notes,
  }) = _SubscriptionDocumentOut;

  factory SubscriptionDocumentOut.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDocumentOutFromJson(json);
}

@freezed
class SubscriptionDocumentCreate with _$SubscriptionDocumentCreate {
  const factory SubscriptionDocumentCreate({
    required String title,
    @Default('document') String documentType,
    String? url,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? documentDate,
    @Default('') String notes,
  }) = _SubscriptionDocumentCreate;

  factory SubscriptionDocumentCreate.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDocumentCreateFromJson(json);
}

@freezed
class SubscriptionDocumentsSummary with _$SubscriptionDocumentsSummary {
  const factory SubscriptionDocumentsSummary({
    @Default(0) int count,
    SubscriptionDocumentOut? latest,
    @Default(<SubscriptionDocumentOut>[])
    List<SubscriptionDocumentOut> documents,
  }) = _SubscriptionDocumentsSummary;

  factory SubscriptionDocumentsSummary.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDocumentsSummaryFromJson(json);
}

// ─── Dashboard Insights ─────────────────────────────────────────────────────

@freezed
class SubscriptionRadarBucket with _$SubscriptionRadarBucket {
  const factory SubscriptionRadarBucket({
    @Default(0) int days,
    @Default(0) int count,
    @Default(<CurrencyTotal>[]) List<CurrencyTotal> byCurrency,
  }) = _SubscriptionRadarBucket;

  factory SubscriptionRadarBucket.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionRadarBucketFromJson(json);
}

@freezed
class SubscriptionPaymentExposure with _$SubscriptionPaymentExposure {
  const factory SubscriptionPaymentExposure({
    @Default('') String method,
    @Default(0) int count,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double percent,
  }) = _SubscriptionPaymentExposure;

  factory SubscriptionPaymentExposure.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPaymentExposureFromJson(json);
}

@freezed
class SubscriptionSavingsOpportunity
    with _$SubscriptionSavingsOpportunity {
  const factory SubscriptionSavingsOpportunity({
    @Default('') String key,
    @Default('') String label,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double estimatedAnnual,
    String? subscriptionId,
  }) = _SubscriptionSavingsOpportunity;

  factory SubscriptionSavingsOpportunity.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionSavingsOpportunityFromJson(json);
}

@freezed
class SubscriptionContractEndingOut
    with _$SubscriptionContractEndingOut {
  const factory SubscriptionContractEndingOut({
    required String id,
    required String name,
    @Default('') String provider,
    String? url,
    String? icon,
    required String category,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double amount,
    @Default('USD') String currency,
    @Default('monthly') String billingCycle,
    int? customDays,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime nextBilling,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime startedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? cancelledAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? pausedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? pausedUntil,
    @Default(false) bool isPaused,
    @Default(true) bool autoRenew,
    String? paymentMethod,
    @Default('') String contractDuration,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? cancelBy,
    @Default('') String notes,
    @Default(<String>[]) List<String> tags,
    @Default(SubscriptionVisibility.home) SubscriptionVisibility visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyAmount,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? updatedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? contractEndDate,
  }) = _SubscriptionContractEndingOut;

  factory SubscriptionContractEndingOut.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionContractEndingOutFromJson(json);
}

@freezed
class SubscriptionDashboardInsights
    with _$SubscriptionDashboardInsights {
  const factory SubscriptionDashboardInsights({
    @Default(<SubscriptionRadarBucket>[])
    List<SubscriptionRadarBucket> renewalRadar,
    @Default(<MonthlySpend>[]) List<MonthlySpend> spendTrend,
    @Default(<SubscriptionPaymentExposure>[])
    List<SubscriptionPaymentExposure> paymentExposure,
    @Default(<SubscriptionSavingsOpportunity>[])
    List<SubscriptionSavingsOpportunity> savingsOpportunities,
    @Default(<TrackedSubscriptionOut>[])
    List<TrackedSubscriptionOut> cancellationDeadlines,
    @Default(<SubscriptionContractEndingOut>[])
    List<SubscriptionContractEndingOut> contractsEnding,
    @Default(<TrackedSubscriptionOut>[])
    List<TrackedSubscriptionOut> pausedSubscriptions,
  }) = _SubscriptionDashboardInsights;

  factory SubscriptionDashboardInsights.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDashboardInsightsFromJson(json);
}

// ─── Calendar ────────────────────────────────────────────────────────────────

@freezed
class SubscriptionCalendarOut with _$SubscriptionCalendarOut {
  const factory SubscriptionCalendarOut({
    @Default(<String, List<TrackedSubscriptionOut>>{})
    Map<String, List<TrackedSubscriptionOut>> days,
  }) = _SubscriptionCalendarOut;

  factory SubscriptionCalendarOut.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionCalendarOutFromJson(json);
}

// ─── Categories (managed) ────────────────────────────────────────────────────

@freezed
class ManagedCategory with _$ManagedCategory {
  const factory ManagedCategory({
    required String name,
    @Default(0) int count,
    @Default(false) bool isCustom,
    @Default('') String color,
  }) = _ManagedCategory;

  factory ManagedCategory.fromJson(Map<String, dynamic> json) =>
      _$ManagedCategoryFromJson(json);
}

// ─── Budgets ─────────────────────────────────────────────────────────────────

@freezed
class BudgetStatusOut with _$BudgetStatusOut {
  const factory BudgetStatusOut({
    @Default(false) bool set,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double limit,
    @Default('USD') String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double spent,
    @Default(<String>[]) List<String> excludedCurrencies,
  }) = _BudgetStatusOut;

  factory BudgetStatusOut.fromJson(Map<String, dynamic> json) =>
      _$BudgetStatusOutFromJson(json);
}

@freezed
class BudgetsStatusOut with _$BudgetsStatusOut {
  const factory BudgetsStatusOut({
    @Default(<BudgetStatusOut>[]) List<BudgetStatusOut> budgets,
  }) = _BudgetsStatusOut;

  factory BudgetsStatusOut.fromJson(Map<String, dynamic> json) =>
      _$BudgetsStatusOutFromJson(json);
}

@freezed
class BudgetSetInput with _$BudgetSetInput {
  const factory BudgetSetInput({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double monthlyLimit,
    required String currency,
  }) = _BudgetSetInput;

  factory BudgetSetInput.fromJson(Map<String, dynamic> json) =>
      _$BudgetSetInputFromJson(json);
}

@freezed
class BudgetsSetInput with _$BudgetsSetInput {
  const factory BudgetsSetInput({
    @Default(<BudgetSetInput>[]) List<BudgetSetInput> budgets,
  }) = _BudgetsSetInput;

  factory BudgetsSetInput.fromJson(Map<String, dynamic> json) =>
      _$BudgetsSetInputFromJson(json);
}

// ─── Saved Views ─────────────────────────────────────────────────────────────

@freezed
class SubscriptionSavedView with _$SubscriptionSavedView {
  const factory SubscriptionSavedView({
    required String key,
    required String label,
    @Default('') String search,
    @Default('') String category,
    @Default('all') String status,
    @Default('') String due,
    @Default(false) bool risk,
    @Default('nextBilling') String sortKey,
    @Default(true) bool sortAsc,
  }) = _SubscriptionSavedView;

  factory SubscriptionSavedView.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionSavedViewFromJson(json);
}

// ─── Bulk Reminder ───────────────────────────────────────────────────────────

@freezed
class SubscriptionBulkReminderRequest
    with _$SubscriptionBulkReminderRequest {
  const factory SubscriptionBulkReminderRequest({
    required List<String> subscriptionIds,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? reminderAt,
    @Default('') String note,
  }) = _SubscriptionBulkReminderRequest;

  factory SubscriptionBulkReminderRequest.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionBulkReminderRequestFromJson(json);
}

@freezed
class SubscriptionBulkReminderResponse
    with _$SubscriptionBulkReminderResponse {
  const factory SubscriptionBulkReminderResponse({
    @Default(0) int count,
  }) = _SubscriptionBulkReminderResponse;

  factory SubscriptionBulkReminderResponse.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionBulkReminderResponseFromJson(json);
}

// ─── Export ──────────────────────────────────────────────────────────────────

enum SubscriptionExportFormat { csv, json }

@freezed
class SubscriptionExportRequest with _$SubscriptionExportRequest {
  const factory SubscriptionExportRequest({
    @Default(SubscriptionExportFormat.csv) SubscriptionExportFormat format,
    String? presetKey,
    @Default(<String>[]) List<String> subscriptionIds,
    String? search,
    String? category,
    String? status,
    String? due,
    bool? risk,
  }) = _SubscriptionExportRequest;

  factory SubscriptionExportRequest.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionExportRequestFromJson(json);
}

@freezed
class SubscriptionExportResponse with _$SubscriptionExportResponse {
  const factory SubscriptionExportResponse({
    required String filename,
    required String mimeType,
    required String content,
  }) = _SubscriptionExportResponse;

  factory SubscriptionExportResponse.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionExportResponseFromJson(json);
}

// ─── Import ──────────────────────────────────────────────────────────────────

@freezed
class ImportPreview with _$ImportPreview {
  const factory ImportPreview({
    @Default(<String>[]) List<String> headers,
    @Default(<List<String>>[]) List<List<String>> rows,
    @Default(0) int totalRows,
    @Default(<String, String>{}) Map<String, String> autoMapping,
  }) = _ImportPreview;

  factory ImportPreview.fromJson(Map<String, dynamic> json) =>
      _$ImportPreviewFromJson(json);
}

@freezed
class ImportError with _$ImportError {
  const factory ImportError({
    required int row,
    required String message,
  }) = _ImportError;

  factory ImportError.fromJson(Map<String, dynamic> json) =>
      _$ImportErrorFromJson(json);
}

@freezed
class SubscriptionsImportResult with _$SubscriptionsImportResult {
  const factory SubscriptionsImportResult({
    @Default(0) int created,
    @Default(0) int failed,
    @Default(<ImportError>[]) List<ImportError> errors,
  }) = _SubscriptionsImportResult;

  factory SubscriptionsImportResult.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionsImportResultFromJson(json);
}

// ─── Serialization helpers ──────────────────────────────────────────────────

DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) return null;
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

String? _nullableDateTimeToJson(DateTime? value) =>
    value?.toUtc().toIso8601String();

DateTime _dateTimeFromJson(Object? value) {
  final parsed = _nullableDateTimeFromJson(value);
  if (parsed == null) {
    throw FormatException(
      'Expected non-null ISO-8601 datetime string, got: $value',
    );
  }
  return parsed;
}

String _dateTimeToJson(DateTime value) => value.toUtc().toIso8601String();

double _doubleFromJson(Object? value) {
  if (value == null) return 0;
  if (value is num) return value.toDouble();
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 0;
    return double.tryParse(trimmed) ?? 0;
  }
  return 0;
}

Object _doubleToJson(double value) => value;

double? _nullableDoubleFromJson(Object? value) {
  if (value == null) return null;
  if (value is num) return value.toDouble();
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return double.tryParse(trimmed);
  }
  return null;
}

Object? _nullableDoubleToJson(double? value) => value;

// ponytail: divergence #12 — server returns metadata as JSON-encoded string.
// Decode defensively: dict / list / string-of-json / null.
Map<String, dynamic> _activityMetadataFromJson(Object? value) {
  if (value == null) return <String, dynamic>{};
  if (value is Map) return Map<String, dynamic>.from(value);
  if (value is String && value.trim().isNotEmpty) {
    try {
      final decoded = jsonDecode(value);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } catch (_) {
      // fall through
    }
  }
  return <String, dynamic>{};
}

String _activityMetadataToJson(Map<String, dynamic> value) =>
    jsonEncode(value);
