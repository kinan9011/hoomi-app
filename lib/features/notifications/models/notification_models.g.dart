// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AppNotificationImpl _$$AppNotificationImplFromJson(
  Map<String, dynamic> json,
) => _$AppNotificationImpl(
  id: json['id'] as String,
  title: json['title'] as String,
  message: json['body'] as String? ?? '',
  isRead: json['read'] as bool? ?? false,
  createdAt: DateTime.parse(json['createdAt'] as String),
  payload:
      json['payload'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  type: json['eventTopic'] as String?,
);

Map<String, dynamic> _$$AppNotificationImplToJson(
  _$AppNotificationImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'body': instance.message,
  'read': instance.isRead,
  'createdAt': instance.createdAt.toIso8601String(),
  'payload': instance.payload,
  'eventTopic': instance.type,
};

_$PaginatedNotificationsImpl _$$PaginatedNotificationsImplFromJson(
  Map<String, dynamic> json,
) => _$PaginatedNotificationsImpl(
  items: (json['items'] as List<dynamic>)
      .map((e) => AppNotification.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num?)?.toInt() ?? 1,
  pageSize: (json['pageSize'] as num?)?.toInt() ?? 20,
);

Map<String, dynamic> _$$PaginatedNotificationsImplToJson(
  _$PaginatedNotificationsImpl instance,
) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$NotificationPreferenceImpl _$$NotificationPreferenceImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationPreferenceImpl(
  id: json['id'] as String?,
  eventTopic: json['eventTopic'] as String,
  enabled: json['enabled'] as bool? ?? true,
  externalEnabled: json['externalEnabled'] as bool? ?? true,
  inAppEnabled: json['inAppEnabled'] as bool? ?? true,
);

Map<String, dynamic> _$$NotificationPreferenceImplToJson(
  _$NotificationPreferenceImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'eventTopic': instance.eventTopic,
  'enabled': instance.enabled,
  'externalEnabled': instance.externalEnabled,
  'inAppEnabled': instance.inAppEnabled,
};

_$NotificationTriggerImpl _$$NotificationTriggerImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationTriggerImpl(
  id: json['id'] as String?,
  eventTopic: json['eventTopic'] as String,
  notifierId: json['notifierId'] as String,
  enabled: json['enabled'] as bool? ?? false,
);

Map<String, dynamic> _$$NotificationTriggerImplToJson(
  _$NotificationTriggerImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'eventTopic': instance.eventTopic,
  'notifierId': instance.notifierId,
  'enabled': instance.enabled,
};

_$NotificationChannelSettingsImpl _$$NotificationChannelSettingsImplFromJson(
  Map<String, dynamic> json,
) => _$NotificationChannelSettingsImpl(
  pushEnabled: json['pushEnabled'] as bool? ?? true,
  emailDigestEnabled: json['emailDigestEnabled'] as bool? ?? false,
  quietHoursStart: json['quietHoursStart'] as String?,
  quietHoursEnd: json['quietHoursEnd'] as String?,
  timeZone: json['timeZone'] as String?,
);

Map<String, dynamic> _$$NotificationChannelSettingsImplToJson(
  _$NotificationChannelSettingsImpl instance,
) => <String, dynamic>{
  'pushEnabled': instance.pushEnabled,
  'emailDigestEnabled': instance.emailDigestEnabled,
  'quietHoursStart': instance.quietHoursStart,
  'quietHoursEnd': instance.quietHoursEnd,
  'timeZone': instance.timeZone,
};
