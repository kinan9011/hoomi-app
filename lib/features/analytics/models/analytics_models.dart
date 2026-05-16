// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_models.freezed.dart';
part 'analytics_models.g.dart';

DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) return null;
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty ||
        trimmed == '0001-01-01T00:00:00Z' ||
        trimmed == '0001-01-01T00:00:00.000Z' ||
        trimmed == '0001-01-01T00:00:00+00:00' ||
        trimmed == '0001-01-01T00:00:00.000+00:00' ||
        trimmed == '0001-01-01') return null;
    return DateTime.parse(trimmed);
  }
  return null;
}

String? _nullableDateTimeToJson(DateTime? value) => value?.toIso8601String();

@freezed
class TagStat with _$TagStat {
  const factory TagStat({
    required String id,
    required String name,
    required double total,
  }) = _TagStat;

  factory TagStat.fromJson(Map<String, dynamic> json) =>
      _$TagStatFromJson(json);
}

@freezed
class LocationStat with _$LocationStat {
  const factory LocationStat({
    required String id,
    required String name,
    required double total,
  }) = _LocationStat;

  factory LocationStat.fromJson(Map<String, dynamic> json) =>
      _$LocationStatFromJson(json);
}

@freezed
class ValueOverTimeEntry with _$ValueOverTimeEntry {
  const factory ValueOverTimeEntry({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required DateTime? date,
    required double value,
    required String name,
  }) = _ValueOverTimeEntry;

  factory ValueOverTimeEntry.fromJson(Map<String, dynamic> json) =>
      _$ValueOverTimeEntryFromJson(json);
}

@freezed
class ValueOverTime with _$ValueOverTime {
  const factory ValueOverTime({
    @JsonKey(name: 'valueAtStart') required double priceAtStart,
    @JsonKey(name: 'valueAtEnd') required double priceAtEnd,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required DateTime? start,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required DateTime? end,
    @Default([]) List<ValueOverTimeEntry> entries,
  }) = _ValueOverTime;

  factory ValueOverTime.fromJson(Map<String, dynamic> json) =>
      _$ValueOverTimeFromJson(json);
}

@freezed
class MaintenanceCostByPeriod with _$MaintenanceCostByPeriod {
  const factory MaintenanceCostByPeriod({
    required String period,
    required double total,
  }) = _MaintenanceCostByPeriod;

  factory MaintenanceCostByPeriod.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceCostByPeriodFromJson(json);
}

@freezed
class LendingSummary with _$LendingSummary {
  const factory LendingSummary({
    required String id,
    required String itemId,
    required String borrowerName,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required DateTime? lentDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? expectedReturnDate,
    String? notes,
  }) = _LendingSummary;

  factory LendingSummary.fromJson(Map<String, dynamic> json) =>
      _$LendingSummaryFromJson(json);
}

@freezed
class ActiveLendingResponse with _$ActiveLendingResponse {
  const factory ActiveLendingResponse({
    required int count,
    @Default([]) List<LendingSummary> items,
  }) = _ActiveLendingResponse;

  factory ActiveLendingResponse.fromJson(Map<String, dynamic> json) =>
      _$ActiveLendingResponseFromJson(json);
}
