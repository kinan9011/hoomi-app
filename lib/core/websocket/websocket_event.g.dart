// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'websocket_event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WsEventItemCreated _$WsEventItemCreatedFromJson(Map<String, dynamic> json) =>
    WsEventItemCreated(
      itemId: json['itemId'] as String,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$WsEventItemCreatedToJson(WsEventItemCreated instance) =>
    <String, dynamic>{'itemId': instance.itemId, 'runtimeType': instance.$type};

WsEventItemUpdated _$WsEventItemUpdatedFromJson(Map<String, dynamic> json) =>
    WsEventItemUpdated(
      itemId: json['itemId'] as String,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$WsEventItemUpdatedToJson(WsEventItemUpdated instance) =>
    <String, dynamic>{'itemId': instance.itemId, 'runtimeType': instance.$type};

WsEventItemDeleted _$WsEventItemDeletedFromJson(Map<String, dynamic> json) =>
    WsEventItemDeleted(
      itemId: json['itemId'] as String,
      $type: json['runtimeType'] as String?,
    );

Map<String, dynamic> _$WsEventItemDeletedToJson(WsEventItemDeleted instance) =>
    <String, dynamic>{'itemId': instance.itemId, 'runtimeType': instance.$type};

WsEventLocationMutated _$WsEventLocationMutatedFromJson(
  Map<String, dynamic> json,
) => WsEventLocationMutated($type: json['runtimeType'] as String?);

Map<String, dynamic> _$WsEventLocationMutatedToJson(
  WsEventLocationMutated instance,
) => <String, dynamic>{'runtimeType': instance.$type};

WsEventTagMutated _$WsEventTagMutatedFromJson(Map<String, dynamic> json) =>
    WsEventTagMutated($type: json['runtimeType'] as String?);

Map<String, dynamic> _$WsEventTagMutatedToJson(WsEventTagMutated instance) =>
    <String, dynamic>{'runtimeType': instance.$type};

WsEventMaintenanceMutated _$WsEventMaintenanceMutatedFromJson(
  Map<String, dynamic> json,
) => WsEventMaintenanceMutated($type: json['runtimeType'] as String?);

Map<String, dynamic> _$WsEventMaintenanceMutatedToJson(
  WsEventMaintenanceMutated instance,
) => <String, dynamic>{'runtimeType': instance.$type};

WsEventNotificationReceived _$WsEventNotificationReceivedFromJson(
  Map<String, dynamic> json,
) => WsEventNotificationReceived($type: json['runtimeType'] as String?);

Map<String, dynamic> _$WsEventNotificationReceivedToJson(
  WsEventNotificationReceived instance,
) => <String, dynamic>{'runtimeType': instance.$type};

WsEventFoodMutated _$WsEventFoodMutatedFromJson(Map<String, dynamic> json) =>
    WsEventFoodMutated($type: json['runtimeType'] as String?);

Map<String, dynamic> _$WsEventFoodMutatedToJson(WsEventFoodMutated instance) =>
    <String, dynamic>{'runtimeType': instance.$type};

WsEventSuppliesMutated _$WsEventSuppliesMutatedFromJson(
  Map<String, dynamic> json,
) => WsEventSuppliesMutated($type: json['runtimeType'] as String?);

Map<String, dynamic> _$WsEventSuppliesMutatedToJson(
  WsEventSuppliesMutated instance,
) => <String, dynamic>{'runtimeType': instance.$type};

WsEventShoppingMutated _$WsEventShoppingMutatedFromJson(
  Map<String, dynamic> json,
) => WsEventShoppingMutated($type: json['runtimeType'] as String?);

Map<String, dynamic> _$WsEventShoppingMutatedToJson(
  WsEventShoppingMutated instance,
) => <String, dynamic>{'runtimeType': instance.$type};

WsEventRecipeMutated _$WsEventRecipeMutatedFromJson(
  Map<String, dynamic> json,
) => WsEventRecipeMutated($type: json['runtimeType'] as String?);

Map<String, dynamic> _$WsEventRecipeMutatedToJson(
  WsEventRecipeMutated instance,
) => <String, dynamic>{'runtimeType': instance.$type};

WsEventTemplateMutated _$WsEventTemplateMutatedFromJson(
  Map<String, dynamic> json,
) => WsEventTemplateMutated($type: json['runtimeType'] as String?);

Map<String, dynamic> _$WsEventTemplateMutatedToJson(
  WsEventTemplateMutated instance,
) => <String, dynamic>{'runtimeType': instance.$type};

WsEventSubscriptionsMutation _$WsEventSubscriptionsMutationFromJson(
  Map<String, dynamic> json,
) => WsEventSubscriptionsMutation(
  id: json['id'] as String?,
  action: json['action'] as String?,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventSubscriptionsMutationToJson(
  WsEventSubscriptionsMutation instance,
) => <String, dynamic>{
  'id': instance.id,
  'action': instance.action,
  'runtimeType': instance.$type,
};

WsEventWardrobeMutation _$WsEventWardrobeMutationFromJson(
  Map<String, dynamic> json,
) => WsEventWardrobeMutation(
  entity: json['entity'] as String?,
  action: json['action'] as String?,
  id: json['id'] as String?,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventWardrobeMutationToJson(
  WsEventWardrobeMutation instance,
) => <String, dynamic>{
  'entity': instance.entity,
  'action': instance.action,
  'id': instance.id,
  'runtimeType': instance.$type,
};

WsEventWardrobePlanMutation _$WsEventWardrobePlanMutationFromJson(
  Map<String, dynamic> json,
) => WsEventWardrobePlanMutation(
  entity: json['entity'] as String?,
  action: json['action'] as String?,
  id: json['id'] as String?,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventWardrobePlanMutationToJson(
  WsEventWardrobePlanMutation instance,
) => <String, dynamic>{
  'entity': instance.entity,
  'action': instance.action,
  'id': instance.id,
  'runtimeType': instance.$type,
};

WsEventWardrobeTripMutation _$WsEventWardrobeTripMutationFromJson(
  Map<String, dynamic> json,
) => WsEventWardrobeTripMutation(
  entity: json['entity'] as String?,
  action: json['action'] as String?,
  id: json['id'] as String?,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventWardrobeTripMutationToJson(
  WsEventWardrobeTripMutation instance,
) => <String, dynamic>{
  'entity': instance.entity,
  'action': instance.action,
  'id': instance.id,
  'runtimeType': instance.$type,
};

WsEventWardrobeWishlistMutation _$WsEventWardrobeWishlistMutationFromJson(
  Map<String, dynamic> json,
) => WsEventWardrobeWishlistMutation(
  entity: json['entity'] as String?,
  action: json['action'] as String?,
  id: json['id'] as String?,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventWardrobeWishlistMutationToJson(
  WsEventWardrobeWishlistMutation instance,
) => <String, dynamic>{
  'entity': instance.entity,
  'action': instance.action,
  'id': instance.id,
  'runtimeType': instance.$type,
};

WsEventPrintingSpoolLow _$WsEventPrintingSpoolLowFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingSpoolLow(
  spoolId: json['spoolId'] as String,
  filamentName: json['filamentName'] as String,
  percentRemaining: (json['percentRemaining'] as num?)?.toDouble() ?? 0.0,
  weightRemaining: (json['weightRemaining'] as num?)?.toDouble() ?? 0.0,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingSpoolLowToJson(
  WsEventPrintingSpoolLow instance,
) => <String, dynamic>{
  'spoolId': instance.spoolId,
  'filamentName': instance.filamentName,
  'percentRemaining': instance.percentRemaining,
  'weightRemaining': instance.weightRemaining,
  'runtimeType': instance.$type,
};

WsEventPrintingSpoolEmpty _$WsEventPrintingSpoolEmptyFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingSpoolEmpty(
  spoolId: json['spoolId'] as String,
  filamentName: json['filamentName'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingSpoolEmptyToJson(
  WsEventPrintingSpoolEmpty instance,
) => <String, dynamic>{
  'spoolId': instance.spoolId,
  'filamentName': instance.filamentName,
  'runtimeType': instance.$type,
};

WsEventPrintingSpoolUpdated _$WsEventPrintingSpoolUpdatedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingSpoolUpdated(
  spoolId: json['spoolId'] as String,
  filamentName: json['filamentName'] as String,
  previousAutoArchived: json['previousAutoArchived'] as bool? ?? false,
  autoArchived: json['autoArchived'] as bool? ?? false,
  autoArchiveEmpty: json['autoArchiveEmpty'] as bool? ?? true,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingSpoolUpdatedToJson(
  WsEventPrintingSpoolUpdated instance,
) => <String, dynamic>{
  'spoolId': instance.spoolId,
  'filamentName': instance.filamentName,
  'previousAutoArchived': instance.previousAutoArchived,
  'autoArchived': instance.autoArchived,
  'autoArchiveEmpty': instance.autoArchiveEmpty,
  'runtimeType': instance.$type,
};

WsEventPrintingFilamentCreated _$WsEventPrintingFilamentCreatedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingFilamentCreated(
  id: json['id'] as String,
  name: json['name'] as String,
  material: json['material'] as String,
  manufacturerId: json['manufacturerId'] as String?,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingFilamentCreatedToJson(
  WsEventPrintingFilamentCreated instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'material': instance.material,
  'manufacturerId': instance.manufacturerId,
  'runtimeType': instance.$type,
};

WsEventPrintingFilamentUpdated _$WsEventPrintingFilamentUpdatedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingFilamentUpdated(
  id: json['id'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingFilamentUpdatedToJson(
  WsEventPrintingFilamentUpdated instance,
) => <String, dynamic>{'id': instance.id, 'runtimeType': instance.$type};

WsEventPrintingFilamentDeleted _$WsEventPrintingFilamentDeletedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingFilamentDeleted(
  id: json['id'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingFilamentDeletedToJson(
  WsEventPrintingFilamentDeleted instance,
) => <String, dynamic>{'id': instance.id, 'runtimeType': instance.$type};

WsEventPrintingManufacturerCreated _$WsEventPrintingManufacturerCreatedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingManufacturerCreated(
  id: json['id'] as String,
  name: json['name'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingManufacturerCreatedToJson(
  WsEventPrintingManufacturerCreated instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'runtimeType': instance.$type,
};

WsEventPrintingManufacturerUpdated _$WsEventPrintingManufacturerUpdatedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingManufacturerUpdated(
  id: json['id'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingManufacturerUpdatedToJson(
  WsEventPrintingManufacturerUpdated instance,
) => <String, dynamic>{'id': instance.id, 'runtimeType': instance.$type};

WsEventPrintingManufacturerDeleted _$WsEventPrintingManufacturerDeletedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingManufacturerDeleted(
  id: json['id'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingManufacturerDeletedToJson(
  WsEventPrintingManufacturerDeleted instance,
) => <String, dynamic>{'id': instance.id, 'runtimeType': instance.$type};

WsEventPrintingSpoolCreated _$WsEventPrintingSpoolCreatedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingSpoolCreated(
  id: json['id'] as String,
  filamentId: json['filamentId'] as String,
  weightTotal: (json['weightTotal'] as num).toDouble(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingSpoolCreatedToJson(
  WsEventPrintingSpoolCreated instance,
) => <String, dynamic>{
  'id': instance.id,
  'filamentId': instance.filamentId,
  'weightTotal': instance.weightTotal,
  'runtimeType': instance.$type,
};

WsEventPrintingSpoolDeleted _$WsEventPrintingSpoolDeletedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingSpoolDeleted(
  id: json['id'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingSpoolDeletedToJson(
  WsEventPrintingSpoolDeleted instance,
) => <String, dynamic>{'id': instance.id, 'runtimeType': instance.$type};

WsEventPrintingSpoolBatch _$WsEventPrintingSpoolBatchFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingSpoolBatch(
  action: json['action'] as String,
  ids: (json['ids'] as List<dynamic>).map((e) => e as String).toList(),
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingSpoolBatchToJson(
  WsEventPrintingSpoolBatch instance,
) => <String, dynamic>{
  'action': instance.action,
  'ids': instance.ids,
  'runtimeType': instance.$type,
};

WsEventPrintingPrinterCreated _$WsEventPrintingPrinterCreatedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingPrinterCreated(
  id: json['id'] as String,
  name: json['name'] as String,
  moonrakerUrl: json['moonrakerUrl'] as String?,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingPrinterCreatedToJson(
  WsEventPrintingPrinterCreated instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'moonrakerUrl': instance.moonrakerUrl,
  'runtimeType': instance.$type,
};

WsEventPrintingUsageReview _$WsEventPrintingUsageReviewFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingUsageReview(
  kind: json['kind'] as String? ?? '',
  printerId: json['printerId'] as String? ?? '',
  printerName: json['printerName'] as String? ?? '',
  jobName: json['jobName'] as String? ?? '',
  reason: json['reason'] as String? ?? '',
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingUsageReviewToJson(
  WsEventPrintingUsageReview instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'printerId': instance.printerId,
  'printerName': instance.printerName,
  'jobName': instance.jobName,
  'reason': instance.reason,
  'runtimeType': instance.$type,
};

WsEventPrintingPrinterUpdated _$WsEventPrintingPrinterUpdatedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingPrinterUpdated(
  id: json['id'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingPrinterUpdatedToJson(
  WsEventPrintingPrinterUpdated instance,
) => <String, dynamic>{'id': instance.id, 'runtimeType': instance.$type};

WsEventPrintingPrinterDeleted _$WsEventPrintingPrinterDeletedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingPrinterDeleted(
  id: json['id'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingPrinterDeletedToJson(
  WsEventPrintingPrinterDeleted instance,
) => <String, dynamic>{'id': instance.id, 'runtimeType': instance.$type};

WsEventPrintingSettingsUpdated _$WsEventPrintingSettingsUpdatedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingSettingsUpdated(
  groupId: json['groupId'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingSettingsUpdatedToJson(
  WsEventPrintingSettingsUpdated instance,
) => <String, dynamic>{
  'groupId': instance.groupId,
  'runtimeType': instance.$type,
};

WsEventPrintingLabelPresetCreated _$WsEventPrintingLabelPresetCreatedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingLabelPresetCreated(
  id: json['id'] as String,
  name: json['name'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingLabelPresetCreatedToJson(
  WsEventPrintingLabelPresetCreated instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'runtimeType': instance.$type,
};

WsEventPrintingLabelPresetUpdated _$WsEventPrintingLabelPresetUpdatedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingLabelPresetUpdated(
  id: json['id'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingLabelPresetUpdatedToJson(
  WsEventPrintingLabelPresetUpdated instance,
) => <String, dynamic>{'id': instance.id, 'runtimeType': instance.$type};

WsEventPrintingLabelPresetDeleted _$WsEventPrintingLabelPresetDeletedFromJson(
  Map<String, dynamic> json,
) => WsEventPrintingLabelPresetDeleted(
  id: json['id'] as String,
  $type: json['runtimeType'] as String?,
);

Map<String, dynamic> _$WsEventPrintingLabelPresetDeletedToJson(
  WsEventPrintingLabelPresetDeleted instance,
) => <String, dynamic>{'id': instance.id, 'runtimeType': instance.$type};
