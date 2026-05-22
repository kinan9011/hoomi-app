// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_tracker_models.freezed.dart';
part 'subscription_tracker_models.g.dart';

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
    required DateTime nextBilling,
    required DateTime startedAt,
    @Default(true) bool autoRenew,
    String? paymentMethod,
    @Default('') String contractDuration,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? cancelBy,
    @Default('') String notes,
    @Default('home') String visibility,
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
    String? icon,
    String? category,
    @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
    double? amount,
    String? currency,
    String? billingCycle,
    int? customDays,
    DateTime? nextBilling,
    DateTime? startedAt,
    bool? autoRenew,
    String? paymentMethod,
    String? contractDuration,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? cancelBy,
    String? notes,
    String? visibility,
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
    @Default('usd') String currency,
    @Default('monthly') String billingCycle,
    int? customDays,
    required DateTime nextBilling,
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
    @Default('home') String visibility,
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

// ─── Category Total ──────────────────────────────────────────────────────────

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

// ─── Currency Total ──────────────────────────────────────────────────────────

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

// ─── Monthly Spend ───────────────────────────────────────────────────────────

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

// ─── Query (plain Dart) ──────────────────────────────────────────────────────

class TrackedSubscriptionQuery {
  const TrackedSubscriptionQuery({
    this.category,
    this.active,
    this.pausedOnly,
  });

  final String? category;
  final bool? active;
  final bool? pausedOnly;

  TrackedSubscriptionQuery copyWith({
    String? category,
    bool? active,
    bool? pausedOnly,
  }) {
    return TrackedSubscriptionQuery(
      category: category ?? this.category,
      active: active ?? this.active,
      pausedOnly: pausedOnly ?? this.pausedOnly,
    );
  }
}

// ─── Serialization Helpers ───────────────────────────────────────────────────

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

String? _nullableDateTimeToJson(DateTime? value) => value?.toIso8601String();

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
