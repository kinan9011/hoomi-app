// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_models.freezed.dart';
part 'dashboard_models.g.dart';

@freezed
class GroupStatistics with _$GroupStatistics {
  const factory GroupStatistics({
    required int totalUsers,
    required int totalItems,
    required int totalLocations,
    required int totalTags,
    required num totalItemPrice,
    required int totalWithWarranty,
  }) = _GroupStatistics;

  factory GroupStatistics.fromJson(Map<String, dynamic> json) =>
      _$GroupStatisticsFromJson(json);
}

@freezed
class DashboardLocationSummary with _$DashboardLocationSummary {
  const factory DashboardLocationSummary({
    required String id,
    required String name,
  }) = _DashboardLocationSummary;

  factory DashboardLocationSummary.fromJson(Map<String, dynamic> json) =>
      _$DashboardLocationSummaryFromJson(json);
}

@freezed
class RecentDashboardItem with _$RecentDashboardItem {
  const factory RecentDashboardItem({
    required String id,
    required String assetId,
    required String name,
    String? description,
    required int quantity,
    num? purchasePrice,
    num? insuranceValue,
    required DateTime createdAt,
    required DateTime updatedAt,
    DashboardLocationSummary? location,
    String? thumbnailId,
    String? imageId,
  }) = _RecentDashboardItem;

  factory RecentDashboardItem.fromJson(Map<String, dynamic> json) =>
      _$RecentDashboardItemFromJson(json);
}

@freezed
class RecentItemsPage with _$RecentItemsPage {
  const factory RecentItemsPage({
    required int page,
    required int pageSize,
    required int total,
    required List<RecentDashboardItem> items,
  }) = _RecentItemsPage;

  factory RecentItemsPage.fromJson(Map<String, dynamic> json) =>
      _$RecentItemsPageFromJson(json);
}

@freezed
class MaintenanceAlert with _$MaintenanceAlert {
  const factory MaintenanceAlert({
    required String id,
    required String itemId,
    required String itemName,
    required String name,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? completedDate,
    String? description,
    @Default(0) @JsonKey(fromJson: _numFromJson) num cost,
    @Default(0) int recurringIntervalDays,
  }) = _MaintenanceAlert;

  factory MaintenanceAlert.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceAlertFromJson(json);
}

num _numFromJson(dynamic value) {
  if (value == null) return 0;
  if (value is num) return value;
  return num.tryParse(value.toString()) ?? 0;
}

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
