// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GroupStatistics _$GroupStatisticsFromJson(Map<String, dynamic> json) =>
    _GroupStatistics(
      totalUsers: (json['totalUsers'] as num).toInt(),
      totalItems: (json['totalItems'] as num).toInt(),
      totalLocations: (json['totalLocations'] as num).toInt(),
      totalTags: (json['totalTags'] as num).toInt(),
      totalItemPrice: json['totalItemPrice'] as num,
      totalWithWarranty: (json['totalWithWarranty'] as num).toInt(),
    );

Map<String, dynamic> _$GroupStatisticsToJson(_GroupStatistics instance) =>
    <String, dynamic>{
      'totalUsers': instance.totalUsers,
      'totalItems': instance.totalItems,
      'totalLocations': instance.totalLocations,
      'totalTags': instance.totalTags,
      'totalItemPrice': instance.totalItemPrice,
      'totalWithWarranty': instance.totalWithWarranty,
    };

_DashboardLocationSummary _$DashboardLocationSummaryFromJson(
  Map<String, dynamic> json,
) => _DashboardLocationSummary(
  id: json['id'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$DashboardLocationSummaryToJson(
  _DashboardLocationSummary instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};

_RecentDashboardItem _$RecentDashboardItemFromJson(Map<String, dynamic> json) =>
    _RecentDashboardItem(
      id: json['id'] as String,
      assetId: json['assetId'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      quantity: (json['quantity'] as num).toInt(),
      purchasePrice: json['purchasePrice'] as num?,
      insuranceValue: json['insuranceValue'] as num?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      location: json['location'] == null
          ? null
          : DashboardLocationSummary.fromJson(
              json['location'] as Map<String, dynamic>,
            ),
      thumbnailId: json['thumbnailId'] as String?,
      imageId: json['imageId'] as String?,
    );

Map<String, dynamic> _$RecentDashboardItemToJson(
  _RecentDashboardItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'assetId': instance.assetId,
  'name': instance.name,
  'description': instance.description,
  'quantity': instance.quantity,
  'purchasePrice': instance.purchasePrice,
  'insuranceValue': instance.insuranceValue,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'location': instance.location,
  'thumbnailId': instance.thumbnailId,
  'imageId': instance.imageId,
};

_RecentItemsPage _$RecentItemsPageFromJson(Map<String, dynamic> json) =>
    _RecentItemsPage(
      page: (json['page'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
      total: (json['total'] as num).toInt(),
      items: (json['items'] as List<dynamic>)
          .map((e) => RecentDashboardItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RecentItemsPageToJson(_RecentItemsPage instance) =>
    <String, dynamic>{
      'page': instance.page,
      'pageSize': instance.pageSize,
      'total': instance.total,
      'items': instance.items,
    };

_MaintenanceAlert _$MaintenanceAlertFromJson(Map<String, dynamic> json) =>
    _MaintenanceAlert(
      id: json['id'] as String,
      itemId: json['itemId'] as String,
      itemName: json['itemName'] as String,
      name: json['name'] as String,
      scheduledDate: _nullableDateTimeFromJson(json['scheduledDate']),
      completedDate: _nullableDateTimeFromJson(json['completedDate']),
      description: json['description'] as String?,
      cost: json['cost'] == null ? 0 : _numFromJson(json['cost']),
      recurringIntervalDays:
          (json['recurringIntervalDays'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$MaintenanceAlertToJson(_MaintenanceAlert instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemId': instance.itemId,
      'itemName': instance.itemName,
      'name': instance.name,
      'scheduledDate': apiDateOnlyOrNull(instance.scheduledDate),
      'completedDate': apiDateOnlyOrNull(instance.completedDate),
      'description': instance.description,
      'cost': instance.cost,
      'recurringIntervalDays': instance.recurringIntervalDays,
    };
