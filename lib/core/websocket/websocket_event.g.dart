// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'websocket_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WsEventItemCreatedImpl _$$WsEventItemCreatedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventItemCreatedImpl(
  itemId: json['itemId'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$WsEventItemCreatedImplToJson(
  _$WsEventItemCreatedImpl instance,
) => <String, dynamic>{
  'itemId': instance.itemId,
  'runtimeType': instance.$type,
};

_$WsEventItemUpdatedImpl _$$WsEventItemUpdatedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventItemUpdatedImpl(
  itemId: json['itemId'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$WsEventItemUpdatedImplToJson(
  _$WsEventItemUpdatedImpl instance,
) => <String, dynamic>{
  'itemId': instance.itemId,
  'runtimeType': instance.$type,
};

_$WsEventItemDeletedImpl _$$WsEventItemDeletedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventItemDeletedImpl(
  itemId: json['itemId'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$WsEventItemDeletedImplToJson(
  _$WsEventItemDeletedImpl instance,
) => <String, dynamic>{
  'itemId': instance.itemId,
  'runtimeType': instance.$type,
};

_$WsEventLocationMutatedImpl _$$WsEventLocationMutatedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventLocationMutatedImpl($type: json['runtimeType'] as String?);

Map<String, dynamic> _$$WsEventLocationMutatedImplToJson(
  _$WsEventLocationMutatedImpl instance,
) => <String, dynamic>{'runtimeType': instance.$type};

_$WsEventTagMutatedImpl _$$WsEventTagMutatedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventTagMutatedImpl($type: json['runtimeType'] as String?);

Map<String, dynamic> _$$WsEventTagMutatedImplToJson(
  _$WsEventTagMutatedImpl instance,
) => <String, dynamic>{'runtimeType': instance.$type};

_$WsEventMaintenanceMutatedImpl _$$WsEventMaintenanceMutatedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventMaintenanceMutatedImpl($type: json['runtimeType'] as String?);

Map<String, dynamic> _$$WsEventMaintenanceMutatedImplToJson(
  _$WsEventMaintenanceMutatedImpl instance,
) => <String, dynamic>{'runtimeType': instance.$type};

_$WsEventNotificationReceivedImpl _$$WsEventNotificationReceivedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventNotificationReceivedImpl($type: json['runtimeType'] as String?);

Map<String, dynamic> _$$WsEventNotificationReceivedImplToJson(
  _$WsEventNotificationReceivedImpl instance,
) => <String, dynamic>{'runtimeType': instance.$type};

_$WsEventFoodMutatedImpl _$$WsEventFoodMutatedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventFoodMutatedImpl($type: json['runtimeType'] as String?);

Map<String, dynamic> _$$WsEventFoodMutatedImplToJson(
  _$WsEventFoodMutatedImpl instance,
) => <String, dynamic>{'runtimeType': instance.$type};

_$WsEventSuppliesMutatedImpl _$$WsEventSuppliesMutatedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventSuppliesMutatedImpl($type: json['runtimeType'] as String?);

Map<String, dynamic> _$$WsEventSuppliesMutatedImplToJson(
  _$WsEventSuppliesMutatedImpl instance,
) => <String, dynamic>{'runtimeType': instance.$type};

_$WsEventShoppingMutatedImpl _$$WsEventShoppingMutatedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventShoppingMutatedImpl($type: json['runtimeType'] as String?);

Map<String, dynamic> _$$WsEventShoppingMutatedImplToJson(
  _$WsEventShoppingMutatedImpl instance,
) => <String, dynamic>{'runtimeType': instance.$type};

_$WsEventRecipeMutatedImpl _$$WsEventRecipeMutatedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventRecipeMutatedImpl($type: json['runtimeType'] as String?);

Map<String, dynamic> _$$WsEventRecipeMutatedImplToJson(
  _$WsEventRecipeMutatedImpl instance,
) => <String, dynamic>{'runtimeType': instance.$type};

_$WsEventPrintingSpoolLowImpl _$$WsEventPrintingSpoolLowImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventPrintingSpoolLowImpl(
  spoolId: json['spoolId'] as String,
  filamentName: json['filamentName'] as String,
  percentRemaining: (json['percentRemaining'] as num?)?.toDouble() ?? 0.0,
  weightRemaining: (json['weightRemaining'] as num?)?.toDouble() ?? 0.0,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$WsEventPrintingSpoolLowImplToJson(
  _$WsEventPrintingSpoolLowImpl instance,
) => <String, dynamic>{
  'spoolId': instance.spoolId,
  'filamentName': instance.filamentName,
  'percentRemaining': instance.percentRemaining,
  'weightRemaining': instance.weightRemaining,
  'runtimeType': instance.$type,
};

_$WsEventPrintingSpoolEmptyImpl _$$WsEventPrintingSpoolEmptyImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventPrintingSpoolEmptyImpl(
  spoolId: json['spoolId'] as String,
  filamentName: json['filamentName'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$WsEventPrintingSpoolEmptyImplToJson(
  _$WsEventPrintingSpoolEmptyImpl instance,
) => <String, dynamic>{
  'spoolId': instance.spoolId,
  'filamentName': instance.filamentName,
  'runtimeType': instance.$type,
};

_$WsEventPrintingSpoolUpdatedImpl _$$WsEventPrintingSpoolUpdatedImplFromJson(
  Map<String, dynamic> json,
) => _$WsEventPrintingSpoolUpdatedImpl(
  spoolId: json['spoolId'] as String,
  filamentName: json['filamentName'] as String,
  previousAutoArchived: json['previousAutoArchived'] as bool? ?? false,
  autoArchived: json['autoArchived'] as bool? ?? false,
  autoArchiveEmpty: json['autoArchiveEmpty'] as bool? ?? true,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$$WsEventPrintingSpoolUpdatedImplToJson(
  _$WsEventPrintingSpoolUpdatedImpl instance,
) => <String, dynamic>{
  'spoolId': instance.spoolId,
  'filamentName': instance.filamentName,
  'previousAutoArchived': instance.previousAutoArchived,
  'autoArchived': instance.autoArchived,
  'autoArchiveEmpty': instance.autoArchiveEmpty,
  'runtimeType': instance.$type,
};
