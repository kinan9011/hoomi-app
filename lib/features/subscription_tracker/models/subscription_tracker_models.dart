// ignore_for_file: invalid_annotation_target

import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';

part 'subscription_tracker_models.freezed.dart';
part 'subscription_tracker_models.g.dart';

// ─── Visibility ───────────────────────────────────────────────────────────────

/// Backend allow-list (repo.IsValidVisibility): `home` | `hidden`. Any other
/// value is rejected with 400 on write; unknown values read back as [home].
enum SubscriptionVisibility {
  @JsonValue('home')
  home,
  @JsonValue('hidden')
  hidden,
}

// ─── Create ──────────────────────────────────────────────────────────────────

@freezed
abstract class TrackedSubscriptionCreate with _$TrackedSubscriptionCreate {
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
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required DateTime startedAt,
    @Default(true) bool autoRenew,
    String? paymentMethod,
    @Default('') String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    @Default('') String notes,
    @Default(<String>[]) List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    @Default(SubscriptionVisibility.home)
    SubscriptionVisibility visibility,
  }) = _TrackedSubscriptionCreate;

  factory TrackedSubscriptionCreate.fromJson(Map<String, dynamic> json) =>
      _$TrackedSubscriptionCreateFromJson(json);
}

// ─── Update ──────────────────────────────────────────────────────────────────

/// Body for `PUT /subscriptions/{id}`. Despite the verb the backend applies
/// PATCH semantics (every field is a pointer; nil = unchanged), so only the
/// non-null fields are sent. Use the `clear*` flags to null a field.
@freezed
abstract class TrackedSubscriptionUpdate with _$TrackedSubscriptionUpdate {
  @JsonSerializable(includeIfNull: false)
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
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? nextBilling,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? startedAt,
    bool? autoRenew,
    String? paymentMethod,
    bool? clearPaymentMethod,
    String? contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    bool? clearCancelBy,
    String? notes,
    List<String>? tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    SubscriptionVisibility? visibility,
  }) = _TrackedSubscriptionUpdate;

  factory TrackedSubscriptionUpdate.fromJson(Map<String, dynamic> json) =>
      _$TrackedSubscriptionUpdateFromJson(json);
}

// ─── Out ─────────────────────────────────────────────────────────────────────

@freezed
abstract class TrackedSubscriptionOut with _$TrackedSubscriptionOut {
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
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? pausedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? pausedUntil,
    @Default(false) bool isPaused,
    @Default(true) bool autoRenew,
    String? paymentMethod,
    @Default('') String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    @Default('') String notes,
    @Default(<String>[]) List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    @Default(SubscriptionVisibility.home)
    SubscriptionVisibility visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
  }) = _TrackedSubscriptionOut;

  factory TrackedSubscriptionOut.fromJson(Map<String, dynamic> json) =>
      _$TrackedSubscriptionOutFromJson(json);
}

// ─── Pause Input ─────────────────────────────────────────────────────────────

@freezed
abstract class TrackedSubscriptionPauseInput
    with _$TrackedSubscriptionPauseInput {
  const factory TrackedSubscriptionPauseInput({
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
      includeIfNull: false,
    )
    DateTime? pauseUntil,
  }) = _TrackedSubscriptionPauseInput;

  factory TrackedSubscriptionPauseInput.fromJson(Map<String, dynamic> json) =>
      _$TrackedSubscriptionPauseInputFromJson(json);
}

// ─── Paginated envelope ──────────────────────────────────────────────────────

@freezed
abstract class PaginatedSubscriptions with _$PaginatedSubscriptions {
  const factory PaginatedSubscriptions({
    @Default(<TrackedSubscriptionOut>[]) List<TrackedSubscriptionOut> data,
    @Default(0) int total,
  }) = _PaginatedSubscriptions;

  factory PaginatedSubscriptions.fromJson(Map<String, dynamic> json) =>
      _$PaginatedSubscriptionsFromJson(json);
}

// ─── List query ──────────────────────────────────────────────────────────────

/// Query for `GET /subscriptions`.
///
/// Everything is filtered and sorted on the server: `search` (name,
/// provider, category, notes, tags, payment method), `category`, `tag`,
/// `active` (true = not cancelled, paused included), `status` (`active` |
/// `cancelled` | `paused`), `due` (next billing within N days), `risk`
/// (auto-renewing, cancel-by within 30 days), `sortKey` (`name` | `category`
/// | `amount` | `nextBilling` | `cancelBy` | `createdAt`) + `sortAsc`,
/// `visibility`, `limit` (default and max 100), `offset` and `unbounded`.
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
  final String? status; // all | active | cancelled | paused
  final int? due; // days
  final bool? active;
  final bool? pausedOnly; // sent as status=paused
  final bool? risk;
  final String? sortKey;
  final bool? sortAsc;
  final SubscriptionVisibility? visibility;
  final int? limit;
  final int? offset;
  final bool unbounded;

  /// Server-side `status`: [pausedOnly] wins; `all` (or none) is omitted.
  String? get effectiveStatus {
    if (pausedOnly ?? false) return 'paused';
    return switch (status) {
      'active' || 'paused' || 'cancelled' => status,
      'inactive' => 'cancelled',
      _ => null,
    };
  }

  SubscriptionListQuery page({required int limit, required int offset}) {
    return SubscriptionListQuery(
      search: search,
      category: category,
      tag: tag,
      status: status,
      due: due,
      active: active,
      pausedOnly: pausedOnly,
      risk: risk,
      sortKey: sortKey,
      sortAsc: sortAsc,
      visibility: visibility,
      limit: limit,
      offset: offset,
    );
  }

  Map<String, dynamic> toQueryParameters() {
    final params = <String, dynamic>{};
    final trimmedSearch = search?.trim();
    if (trimmedSearch != null && trimmedSearch.isNotEmpty) {
      params['search'] = trimmedSearch;
    }
    if (category != null && category!.isNotEmpty) params['category'] = category;
    if (tag != null && tag!.isNotEmpty) params['tag'] = tag;
    if (active != null) params['active'] = active;
    final statusParam = effectiveStatus;
    if (statusParam != null) params['status'] = statusParam;
    if (due != null && due! > 0) params['due'] = due;
    if (risk ?? false) params['risk'] = true;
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

/// `GET /subscriptions/stats`.
///
/// The backend sends per-currency totals (`byCurrency[]`, largest monthly
/// total first, each with `yearlyTotal` / `lastMonthTotal`) and per
/// (category, currency) totals (`byCategory[]`), but no overall totals: its
/// top-level `lastMonthTotal` adds currencies together. [fromJson] derives
/// from `byCurrency.first`:
/// - [primaryCurrency]: the currency with the largest monthly total, `null`
///   when there is nothing active;
/// - [monthlyTotal], [yearlyTotal], [lastMonthTotal]: that currency's totals
///   (amounts in different currencies are never added together).
///
/// Totals exclude cancelled and currently paused subscriptions (backend).
/// Use [hasMultipleCurrencies] to show the per-currency breakdown.
@freezed
abstract class SubscriptionTrackerStats with _$SubscriptionTrackerStats {
  const SubscriptionTrackerStats._();

  @JsonSerializable(explicitToJson: true)
  const factory SubscriptionTrackerStats({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyTotal,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double yearlyTotal,
    String? primaryCurrency,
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
      _$SubscriptionTrackerStatsFromJson(_withDerivedStatsTotals(json));

  bool get hasMultipleCurrencies => byCurrency.length > 1;
}

double _roundMoney(double value) => (value * 100).roundToDouble() / 100;

/// See [SubscriptionTrackerStats]: the overall totals are the primary
/// currency's.
Map<String, dynamic> _withDerivedStatsTotals(Map<String, dynamic> json) {
  final out = Map<String, dynamic>.of(json);
  final byCurrency = json['byCurrency'] as List?;
  final primary = byCurrency == null || byCurrency.isEmpty
      ? null
      : byCurrency.first;
  final primaryMap = primary is Map ? primary : const {};
  out['primaryCurrency'] ??= primary is Map
      ? '${primary['currency'] ?? ''}'.toUpperCase()
      : null;
  final monthly = _doubleFromJson(primaryMap['monthlyTotal']);
  out['monthlyTotal'] ??= monthly;
  out['yearlyTotal'] ??=
      _nullableDoubleFromJson(primaryMap['yearlyTotal']) ??
      _roundMoney(monthly * 12);
  // The top-level value sums every currency; use the primary one's.
  out['lastMonthTotal'] = _doubleFromJson(primaryMap['lastMonthTotal']);
  return out;
}

/// Monthly equivalent of [amount] billed every [billingCycle], identical to
/// the backend's `normalizeToMonthly` (repo_subscription.go). Prefer the
/// server's `monthlyAmount` on [TrackedSubscriptionOut]; use this only for
/// values the server has not seen yet (e.g. a form preview).
double subscriptionMonthlyAmount(
  double amount,
  String billingCycle, {
  int? customDays,
}) {
  switch (billingCycle.toLowerCase()) {
    case 'weekly':
      return _roundMoney(amount * (52.1775 / 12));
    case 'quarterly':
      return _roundMoney(amount / 3);
    case 'yearly':
      return _roundMoney(amount / 12);
    case 'custom':
      if (customDays != null && customDays > 0) {
        return _roundMoney(amount * (30 / customDays));
      }
      return amount;
    default:
      return amount;
  }
}

@freezed
abstract class CategoryTotal with _$CategoryTotal {
  /// One row per (category, currency).
  const factory CategoryTotal({
    required String category,
    @Default('') String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyTotal,
    @Default(0) int count,
  }) = _CategoryTotal;

  factory CategoryTotal.fromJson(Map<String, dynamic> json) =>
      _$CategoryTotalFromJson(json);
}

@freezed
abstract class CurrencyTotal with _$CurrencyTotal {
  const factory CurrencyTotal({
    required String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyTotal,

    /// Only sent by `GET /subscriptions/stats`.
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? yearlyTotal,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? lastMonthTotal,
    @Default(0) int count,
  }) = _CurrencyTotal;

  factory CurrencyTotal.fromJson(Map<String, dynamic> json) =>
      _$CurrencyTotalFromJson(json);
}

@freezed
abstract class MonthlySpend with _$MonthlySpend {
  const MonthlySpend._();

  /// [total] adds every currency together; [byCurrency] splits it.
  @JsonSerializable(explicitToJson: true)
  const factory MonthlySpend({
    required String month,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double total,
    @Default(<MonthlySpendAmount>[]) List<MonthlySpendAmount> byCurrency,
  }) = _MonthlySpend;

  factory MonthlySpend.fromJson(Map<String, dynamic> json) =>
      _$MonthlySpendFromJson(json);

  /// The month's spend in [currency] (0 when none).
  double totalIn(String currency) {
    final code = currency.toUpperCase();
    for (final amount in byCurrency) {
      if (amount.currency.toUpperCase() == code) return amount.total;
    }
    return 0;
  }
}

@freezed
abstract class MonthlySpendAmount with _$MonthlySpendAmount {
  const factory MonthlySpendAmount({
    required String currency,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double total,
  }) = _MonthlySpendAmount;

  factory MonthlySpendAmount.fromJson(Map<String, dynamic> json) =>
      _$MonthlySpendAmountFromJson(json);
}

// ─── Detail Insights ─────────────────────────────────────────────────────────

@freezed
abstract class SubscriptionRenewalForecast with _$SubscriptionRenewalForecast {
  const factory SubscriptionRenewalForecast({
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? nextBilling,
    @Default(0) int daysUntil,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyAmount,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double annualizedAmount,
    String? currency,
  }) = _SubscriptionRenewalForecast;

  factory SubscriptionRenewalForecast.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionRenewalForecastFromJson(json);
}

@freezed
abstract class SubscriptionPriceEventOut with _$SubscriptionPriceEventOut {
  const factory SubscriptionPriceEventOut({
    required String id,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double amount,
    @Default('USD') String currency,
    @Default('monthly') String billingCycle,
    int? customDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
  }) = _SubscriptionPriceEventOut;

  factory SubscriptionPriceEventOut.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionPriceEventOutFromJson(json);
}

@freezed
abstract class SubscriptionActivityEventOut
    with _$SubscriptionActivityEventOut {
  const factory SubscriptionActivityEventOut({
    required String id,
    required String eventType,
    @Default('') String message,
    @JsonKey(
      fromJson: _activityMetadataFromJson,
      toJson: _activityMetadataToJson,
    )
    @Default(<String, dynamic>{})
    Map<String, dynamic> metadata,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
  }) = _SubscriptionActivityEventOut;

  factory SubscriptionActivityEventOut.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionActivityEventOutFromJson(json);
}

@freezed
abstract class SubscriptionDetailInsights with _$SubscriptionDetailInsights {
  const factory SubscriptionDetailInsights({
    @Default(SubscriptionRenewalForecast())
    SubscriptionRenewalForecast renewalForecast,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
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
abstract class SubscriptionDocumentOut with _$SubscriptionDocumentOut {
  const factory SubscriptionDocumentOut({
    required String id,
    required String title,
    @Default('document') String documentType,
    String? url,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? documentDate,
    @Default('') String notes,
  }) = _SubscriptionDocumentOut;

  factory SubscriptionDocumentOut.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDocumentOutFromJson(json);
}

@freezed
abstract class SubscriptionDocumentCreate with _$SubscriptionDocumentCreate {
  const factory SubscriptionDocumentCreate({
    required String title,
    @Default('document') String documentType,
    String? url,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? documentDate,
    @Default('') String notes,
  }) = _SubscriptionDocumentCreate;

  factory SubscriptionDocumentCreate.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionDocumentCreateFromJson(json);
}

@freezed
abstract class SubscriptionDocumentsSummary
    with _$SubscriptionDocumentsSummary {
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
abstract class SubscriptionRadarBucket with _$SubscriptionRadarBucket {
  const factory SubscriptionRadarBucket({
    @Default(0) int days,
    @Default(0) int count,
    @Default(<CurrencyTotal>[]) List<CurrencyTotal> byCurrency,
  }) = _SubscriptionRadarBucket;

  factory SubscriptionRadarBucket.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionRadarBucketFromJson(json);
}

@freezed
abstract class SubscriptionPaymentExposure with _$SubscriptionPaymentExposure {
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
abstract class SubscriptionSavingsOpportunity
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
abstract class SubscriptionContractEndingOut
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
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required DateTime nextBilling,
    @JsonKey(fromJson: calendarDateFromJson, toJson: calendarDateToJson)
    required DateTime startedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? cancelledAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? pausedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? pausedUntil,
    @Default(false) bool isPaused,
    @Default(true) bool autoRenew,
    String? paymentMethod,
    @Default('') String contractDuration,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? cancelBy,
    @Default('') String notes,
    @Default(<String>[]) List<String> tags,
    @JsonKey(unknownEnumValue: SubscriptionVisibility.home)
    @Default(SubscriptionVisibility.home)
    SubscriptionVisibility visibility,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double monthlyAmount,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
    @JsonKey(
      fromJson: nullableCalendarDateFromJson,
      toJson: nullableCalendarDateToJson,
    )
    DateTime? contractEndDate,
  }) = _SubscriptionContractEndingOut;

  factory SubscriptionContractEndingOut.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionContractEndingOutFromJson(json);
}

@freezed
abstract class SubscriptionDashboardInsights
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
abstract class SubscriptionCalendarOut with _$SubscriptionCalendarOut {
  const factory SubscriptionCalendarOut({
    @Default(<String, List<TrackedSubscriptionOut>>{})
    Map<String, List<TrackedSubscriptionOut>> days,
  }) = _SubscriptionCalendarOut;

  factory SubscriptionCalendarOut.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionCalendarOutFromJson(json);
}

// ─── Categories (managed) ────────────────────────────────────────────────────

@freezed
abstract class ManagedCategory with _$ManagedCategory {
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
abstract class BudgetStatusOut with _$BudgetStatusOut {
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
abstract class BudgetsStatusOut with _$BudgetsStatusOut {
  const factory BudgetsStatusOut({
    @Default(<BudgetStatusOut>[]) List<BudgetStatusOut> budgets,
  }) = _BudgetsStatusOut;

  factory BudgetsStatusOut.fromJson(Map<String, dynamic> json) =>
      _$BudgetsStatusOutFromJson(json);
}

@freezed
abstract class BudgetSetInput with _$BudgetSetInput {
  const factory BudgetSetInput({
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double monthlyLimit,
    required String currency,
  }) = _BudgetSetInput;

  factory BudgetSetInput.fromJson(Map<String, dynamic> json) =>
      _$BudgetSetInputFromJson(json);
}

@freezed
abstract class BudgetsSetInput with _$BudgetsSetInput {
  const factory BudgetsSetInput({
    @Default(<BudgetSetInput>[]) List<BudgetSetInput> budgets,
  }) = _BudgetsSetInput;

  factory BudgetsSetInput.fromJson(Map<String, dynamic> json) =>
      _$BudgetsSetInputFromJson(json);
}

// ─── Saved Views ─────────────────────────────────────────────────────────────

@freezed
abstract class SubscriptionSavedView with _$SubscriptionSavedView {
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
abstract class SubscriptionBulkReminderRequest
    with _$SubscriptionBulkReminderRequest {
  const factory SubscriptionBulkReminderRequest({
    required List<String> subscriptionIds,
    @JsonKey(
      fromJson: _nullableDateTimeFromJsonLocal,
      toJson: apiDateTimeOrNull,
    )
    DateTime? reminderAt,
    @Default('') String note,
  }) = _SubscriptionBulkReminderRequest;

  factory SubscriptionBulkReminderRequest.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionBulkReminderRequestFromJson(json);
}

@freezed
abstract class SubscriptionBulkReminderResponse
    with _$SubscriptionBulkReminderResponse {
  const factory SubscriptionBulkReminderResponse({@Default(0) int count}) =
      _SubscriptionBulkReminderResponse;

  factory SubscriptionBulkReminderResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$SubscriptionBulkReminderResponseFromJson(json);
}

// ─── Export ──────────────────────────────────────────────────────────────────

enum SubscriptionExportFormat { csv, json }

@freezed
abstract class SubscriptionExportRequest with _$SubscriptionExportRequest {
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
abstract class SubscriptionExportResponse with _$SubscriptionExportResponse {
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
abstract class ImportPreview with _$ImportPreview {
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
abstract class ImportError with _$ImportError {
  const factory ImportError({required int row, required String message}) =
      _ImportError;

  factory ImportError.fromJson(Map<String, dynamic> json) =>
      _$ImportErrorFromJson(json);
}

@freezed
abstract class SubscriptionsImportResult with _$SubscriptionsImportResult {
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
  if (value is! String) return null;
  final trimmed = value.trim();
  // Go zero time (`0001-01-01T00:00:00Z`) means "unset".
  if (trimmed.isEmpty || trimmed.startsWith('0001-01-01')) return null;
  return DateTime.tryParse(trimmed);
}

/// Server timestamps (createdAt, cancelledAt, …) as local instants.
DateTime? _nullableDateTimeFromJsonLocal(Object? value) =>
    _nullableDateTimeFromJson(value)?.toLocal();

// ─── Calendar dates ─────────────────────────────────────────────────────────
//
// nextBilling, startedAt, cancelBy, pauseUntil/pausedUntil, documentDate,
// contractEndDate and cancelReminder are calendar days, but the backend
// decodes them into Go `time.Time`, which only accepts RFC3339 (a bare
// `YYYY-MM-DD` fails with 400 "body decoding error"). The web client sends
// UTC midnight of the picked day (`2026-08-01T00:00:00Z`), so we do the same.
//
// On read the value becomes a *local* `DateTime(y, m, d)` so widgets can
// format it directly and day arithmetic against `DateTime.now()` works.
// Never call `.toLocal()` / `.toUtc()` on these before display.

/// Reads a calendar day sent by the backend.
///
/// UTC-midnight values (web client, this app, renewal job) keep their UTC
/// Y/M/D. Legacy values written as "local midnight → UTC" (e.g.
/// `2026-07-31T22:00:00Z` for Aug 1 in UTC+2) use the local Y/M/D instead.
DateTime? nullableCalendarDateFromJson(Object? value) {
  final parsed = _nullableDateTimeFromJson(value);
  if (parsed == null) return null;
  final utc = parsed.toUtc();
  final isUtcMidnight =
      utc.hour == 0 &&
      utc.minute == 0 &&
      utc.second == 0 &&
      utc.millisecond == 0;
  final day = isUtcMidnight ? utc : parsed.toLocal();
  return DateTime(day.year, day.month, day.day);
}

DateTime calendarDateFromJson(Object? value) {
  final parsed = nullableCalendarDateFromJson(value);
  if (parsed == null) {
    throw FormatException('Expected an RFC3339 date, got: $value');
  }
  return parsed;
}

/// Writes a calendar day as UTC midnight of its own Y/M/D (no timezone
/// shift), so `DateTime(2026, 8, 1)` and `DateTime.utc(2026, 8, 1)` both
/// become `2026-08-01T00:00:00Z`.
String calendarDateToJson(DateTime value) => apiDateWithMidnightUTC(value);

String? nullableCalendarDateToJson(DateTime? value) =>
    value == null ? null : calendarDateToJson(value);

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

String _activityMetadataToJson(Map<String, dynamic> value) => jsonEncode(value);
