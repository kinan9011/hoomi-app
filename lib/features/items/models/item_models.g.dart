// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ItemLocationSummary _$ItemLocationSummaryFromJson(Map<String, dynamic> json) =>
    _ItemLocationSummary(
      id: json['id'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$ItemLocationSummaryToJson(
  _ItemLocationSummary instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};

_ItemTagSummary _$ItemTagSummaryFromJson(Map<String, dynamic> json) =>
    _ItemTagSummary(
      id: json['id'] as String,
      name: json['name'] as String,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$ItemTagSummaryToJson(_ItemTagSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': instance.color,
    };

_ItemSummary _$ItemSummaryFromJson(Map<String, dynamic> json) => _ItemSummary(
  id: json['id'] as String,
  assetId: json['assetId'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  quantity: (json['quantity'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  purchasePrice: _nullableNumFromJson(json['purchasePrice']),
  insuranceValue: _nullableNumFromJson(json['insuranceValue']),
  archived: json['archived'] as bool? ?? false,
  itemType: json['itemType'] as String?,
  condition: json['condition'] as String?,
  lowStockThreshold: (json['lowStockThreshold'] as num?)?.toInt() ?? 0,
  location: json['location'] == null
      ? null
      : ItemLocationSummary.fromJson(json['location'] as Map<String, dynamic>),
  tags:
      (json['tags'] as List<dynamic>?)
          ?.map((e) => ItemTagSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemTagSummary>[],
  imageId: json['imageId'] as String?,
  thumbnailId: json['thumbnailId'] as String?,
  warrantyExpires: _nullableDateOnlyFromJson(json['warrantyExpires']),
  barcode: json['barcode'] as String?,
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$ItemSummaryToJson(_ItemSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'assetId': instance.assetId,
      'name': instance.name,
      'description': instance.description,
      'quantity': instance.quantity,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'purchasePrice': _nullableNumToJson(instance.purchasePrice),
      'insuranceValue': _nullableNumToJson(instance.insuranceValue),
      'archived': instance.archived,
      'itemType': instance.itemType,
      'condition': instance.condition,
      'lowStockThreshold': instance.lowStockThreshold,
      'location': instance.location,
      'tags': instance.tags,
      'imageId': instance.imageId,
      'thumbnailId': instance.thumbnailId,
      'warrantyExpires': apiDateOnlyOrNull(instance.warrantyExpires),
      'barcode': instance.barcode,
      'version': instance.version,
    };

_ItemCustomField _$ItemCustomFieldFromJson(Map<String, dynamic> json) =>
    _ItemCustomField(
      id: json['id'] as String?,
      type: json['type'] as String,
      name: json['name'] as String,
      textValue: json['textValue'] as String? ?? '',
      numberValue: (json['numberValue'] as num?)?.toInt() ?? 0,
      booleanValue: json['booleanValue'] as bool? ?? false,
    );

Map<String, dynamic> _$ItemCustomFieldToJson(_ItemCustomField instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'name': instance.name,
      'textValue': instance.textValue,
      'numberValue': instance.numberValue,
      'booleanValue': instance.booleanValue,
    };

_ItemAttachmentThumbnail _$ItemAttachmentThumbnailFromJson(
  Map<String, dynamic> json,
) => _ItemAttachmentThumbnail(
  id: json['id'] as String,
  path: json['path'] as String? ?? '',
  title: json['title'] as String?,
  mimeType: _readThumbnailMimeType(json, 'mimeType') as String?,
);

Map<String, dynamic> _$ItemAttachmentThumbnailToJson(
  _ItemAttachmentThumbnail instance,
) => <String, dynamic>{
  'id': instance.id,
  'path': instance.path,
  'title': instance.title,
  'mimeType': instance.mimeType,
};

_ItemAttachment _$ItemAttachmentFromJson(Map<String, dynamic> json) =>
    _ItemAttachment(
      id: json['id'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      type: json['type'] as String,
      primary: json['primary'] as bool? ?? false,
      path: json['path'] as String,
      title: json['title'] as String,
      mimeType: json['mimeType'] as String?,
      thumbnail: json['thumbnail'] == null
          ? null
          : ItemAttachmentThumbnail.fromJson(
              json['thumbnail'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ItemAttachmentToJson(_ItemAttachment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'type': instance.type,
      'primary': instance.primary,
      'path': instance.path,
      'title': instance.title,
      'mimeType': instance.mimeType,
      'thumbnail': instance.thumbnail,
    };

_ItemDetail _$ItemDetailFromJson(Map<String, dynamic> json) => _ItemDetail(
  id: json['id'] as String,
  assetId: json['assetId'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  quantity: (json['quantity'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  purchasePrice: _nullableNumFromJson(json['purchasePrice']),
  purchaseTime: _nullableDateOnlyFromJson(json['purchaseTime']),
  purchaseFrom: json['purchaseFrom'] as String?,
  insuranceValue: _nullableNumFromJson(json['insuranceValue']),
  insured: json['insured'] as bool? ?? false,
  insuranceProvider: json['insuranceProvider'] as String?,
  insurancePolicyNumber: json['insurancePolicyNumber'] as String?,
  insuranceStartDate: _nullableDateOnlyFromJson(json['insuranceStartDate']),
  insuranceEndDate: _nullableDateOnlyFromJson(json['insuranceEndDate']),
  insuranceNotes: json['insuranceNotes'] as String?,
  lifetimeWarranty: json['lifetimeWarranty'] as bool? ?? false,
  warrantyExpires: _nullableDateOnlyFromJson(json['warrantyExpires']),
  warrantyDetails: json['warrantyDetails'] as String?,
  serialNumber: json['serialNumber'] as String?,
  modelNumber: json['modelNumber'] as String?,
  manufacturer: json['manufacturer'] as String?,
  itemType: json['itemType'] as String?,
  condition: json['condition'] as String?,
  lowStockThreshold: (json['lowStockThreshold'] as num?)?.toInt() ?? 0,
  notes: json['notes'] as String?,
  location: json['location'] == null
      ? null
      : ItemLocationSummary.fromJson(json['location'] as Map<String, dynamic>),
  tags:
      (json['tags'] as List<dynamic>?)
          ?.map((e) => ItemTagSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemTagSummary>[],
  parent: json['parent'] == null
      ? null
      : ItemSummary.fromJson(json['parent'] as Map<String, dynamic>),
  attachments:
      (json['attachments'] as List<dynamic>?)
          ?.map((e) => ItemAttachment.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemAttachment>[],
  fields:
      (json['fields'] as List<dynamic>?)
          ?.map((e) => ItemCustomField.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemCustomField>[],
  archived: json['archived'] as bool? ?? false,
  syncChildItemsLocations: json['syncChildItemsLocations'] as bool? ?? false,
  soldTime: _nullableDateOnlyFromJson(json['soldTime']),
  soldTo: json['soldTo'] as String?,
  soldPrice: _nullableNumFromJson(json['soldPrice']),
  soldNotes: json['soldNotes'] as String?,
  barcode: json['barcode'] as String?,
  templateId: json['templateId'] as String?,
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$ItemDetailToJson(_ItemDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'assetId': instance.assetId,
      'name': instance.name,
      'description': instance.description,
      'quantity': instance.quantity,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'purchasePrice': _nullableNumToJson(instance.purchasePrice),
      'purchaseTime': apiDateOnlyOrNull(instance.purchaseTime),
      'purchaseFrom': instance.purchaseFrom,
      'insuranceValue': _nullableNumToJson(instance.insuranceValue),
      'insured': instance.insured,
      'insuranceProvider': instance.insuranceProvider,
      'insurancePolicyNumber': instance.insurancePolicyNumber,
      'insuranceStartDate': apiDateOnlyOrNull(instance.insuranceStartDate),
      'insuranceEndDate': apiDateOnlyOrNull(instance.insuranceEndDate),
      'insuranceNotes': instance.insuranceNotes,
      'lifetimeWarranty': instance.lifetimeWarranty,
      'warrantyExpires': apiDateOnlyOrNull(instance.warrantyExpires),
      'warrantyDetails': instance.warrantyDetails,
      'serialNumber': instance.serialNumber,
      'modelNumber': instance.modelNumber,
      'manufacturer': instance.manufacturer,
      'itemType': instance.itemType,
      'condition': instance.condition,
      'lowStockThreshold': instance.lowStockThreshold,
      'notes': instance.notes,
      'location': instance.location,
      'tags': instance.tags,
      'parent': instance.parent,
      'attachments': instance.attachments,
      'fields': instance.fields,
      'archived': instance.archived,
      'syncChildItemsLocations': instance.syncChildItemsLocations,
      'soldTime': apiDateOnlyOrNull(instance.soldTime),
      'soldTo': instance.soldTo,
      'soldPrice': _nullableNumToJson(instance.soldPrice),
      'soldNotes': instance.soldNotes,
      'barcode': instance.barcode,
      'templateId': instance.templateId,
      'version': instance.version,
    };

_ItemsPage _$ItemsPageFromJson(Map<String, dynamic> json) => _ItemsPage(
  page: (json['page'] as num?)?.toInt() ?? 1,
  pageSize: (json['pageSize'] as num?)?.toInt() ?? 0,
  total: (json['total'] as num?)?.toInt() ?? 0,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ItemSummary.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemSummary>[],
);

Map<String, dynamic> _$ItemsPageToJson(_ItemsPage instance) =>
    <String, dynamic>{
      'page': instance.page,
      'pageSize': instance.pageSize,
      'total': instance.total,
      'items': instance.items,
    };

_BulkEditRequest _$BulkEditRequestFromJson(Map<String, dynamic> json) =>
    _BulkEditRequest(
      itemIds: (json['itemIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      action: $enumDecode(_$BulkEditActionEnumMap, json['action']),
      value: json['value'] as String,
    );

Map<String, dynamic> _$BulkEditRequestToJson(_BulkEditRequest instance) =>
    <String, dynamic>{
      'itemIds': instance.itemIds,
      'action': _$BulkEditActionEnumMap[instance.action]!,
      'value': instance.value,
    };

const _$BulkEditActionEnumMap = {
  BulkEditAction.setLocation: 'set_location',
  BulkEditAction.addTags: 'add_tags',
  BulkEditAction.removeTags: 'remove_tags',
  BulkEditAction.setField: 'set_field',
  BulkEditAction.setArchived: 'set_archived',
  BulkEditAction.delete: 'delete',
};

_BulkEditResult _$BulkEditResultFromJson(Map<String, dynamic> json) =>
    _BulkEditResult(
      updated: (json['updated'] as num?)?.toInt() ?? 0,
      requested: (json['requested'] as num?)?.toInt() ?? 0,
      errors:
          (json['errors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$BulkEditResultToJson(_BulkEditResult instance) =>
    <String, dynamic>{
      'updated': instance.updated,
      'requested': instance.requested,
      'errors': instance.errors,
    };

_ItemPathEntry _$ItemPathEntryFromJson(Map<String, dynamic> json) =>
    _ItemPathEntry(
      type: $enumDecode(_$ItemPathEntryTypeEnumMap, json['type']),
      id: json['id'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$ItemPathEntryToJson(_ItemPathEntry instance) =>
    <String, dynamic>{
      'type': _$ItemPathEntryTypeEnumMap[instance.type]!,
      'id': instance.id,
      'name': instance.name,
    };

const _$ItemPathEntryTypeEnumMap = {
  ItemPathEntryType.location: 'location',
  ItemPathEntryType.item: 'item',
};

_MaintenanceEntrySummary _$MaintenanceEntrySummaryFromJson(
  Map<String, dynamic> json,
) => _MaintenanceEntrySummary(
  id: json['id'] as String,
  itemId: json['itemId'] as String,
  completedDate: _nullableDateOnlyFromJson(json['completedDate']),
  scheduledDate: _nullableDateOnlyFromJson(json['scheduledDate']),
  name: json['name'] as String,
  description: json['description'] as String?,
  cost: json['cost'] == null ? 0 : _numFromJson(json['cost']),
  recurringIntervalDays: (json['recurringIntervalDays'] as num?)?.toInt() ?? 0,
  itemName: json['itemName'] as String?,
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$MaintenanceEntrySummaryToJson(
  _MaintenanceEntrySummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'itemId': instance.itemId,
  'completedDate': apiDateOnlyOrNull(instance.completedDate),
  'scheduledDate': apiDateOnlyOrNull(instance.scheduledDate),
  'name': instance.name,
  'description': instance.description,
  'cost': _numToJson(instance.cost),
  'recurringIntervalDays': instance.recurringIntervalDays,
  'itemName': instance.itemName,
  'version': instance.version,
};

_MaintenancePage _$MaintenancePageFromJson(Map<String, dynamic> json) =>
    _MaintenancePage(
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) =>
                    MaintenanceEntrySummary.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
      total: (json['total'] as num?)?.toInt() ?? 0,
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 25,
    );

Map<String, dynamic> _$MaintenancePageToJson(_MaintenancePage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'total': instance.total,
      'page': instance.page,
      'pageSize': instance.pageSize,
    };

_ItemCreateRequest _$ItemCreateRequestFromJson(Map<String, dynamic> json) =>
    _ItemCreateRequest(
      parentId: json['parentId'] as String?,
      name: json['name'] as String,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      description: json['description'] as String? ?? '',
      locationId: json['locationId'] as String,
      tagIds:
          (json['tagIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      serialNumber: json['serialNumber'] as String? ?? '',
      itemType: json['itemType'] as String? ?? '',
      condition: json['condition'] as String? ?? '',
      skipDuplicateCheck: json['skipDuplicateCheck'] as bool? ?? false,
      barcode: json['barcode'] as String?,
    );

Map<String, dynamic> _$ItemCreateRequestToJson(_ItemCreateRequest instance) =>
    <String, dynamic>{
      'parentId': ?instance.parentId,
      'name': instance.name,
      'quantity': instance.quantity,
      'description': instance.description,
      'locationId': instance.locationId,
      'tagIds': instance.tagIds,
      'serialNumber': instance.serialNumber,
      'itemType': instance.itemType,
      'condition': instance.condition,
      'skipDuplicateCheck': instance.skipDuplicateCheck,
      'barcode': ?instance.barcode,
    };

_ItemUpdateRequest _$ItemUpdateRequestFromJson(
  Map<String, dynamic> json,
) => _ItemUpdateRequest(
  parentId: json['parentId'] as String?,
  assetId: json['assetId'] as String?,
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  quantity: (json['quantity'] as num?)?.toInt() ?? 1,
  insured: json['insured'] as bool? ?? false,
  insuranceProvider: json['insuranceProvider'] as String? ?? '',
  insurancePolicyNumber: json['insurancePolicyNumber'] as String? ?? '',
  insuranceStartDate: _nullableDateOnlyFromJson(json['insuranceStartDate']),
  insuranceEndDate: _nullableDateOnlyFromJson(json['insuranceEndDate']),
  insuranceValue: _nullableNumFromJson(json['insuranceValue']),
  insuranceNotes: json['insuranceNotes'] as String? ?? '',
  archived: json['archived'] as bool? ?? false,
  syncChildItemsLocations: json['syncChildItemsLocations'] as bool? ?? false,
  locationId: json['locationId'] as String,
  tagIds:
      (json['tagIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  serialNumber: json['serialNumber'] as String? ?? '',
  modelNumber: json['modelNumber'] as String? ?? '',
  manufacturer: json['manufacturer'] as String? ?? '',
  lifetimeWarranty: json['lifetimeWarranty'] as bool? ?? false,
  warrantyExpires: _nullableDateOnlyFromJson(json['warrantyExpires']),
  warrantyDetails: json['warrantyDetails'] as String? ?? '',
  purchaseTime: _nullableDateOnlyFromJson(json['purchaseTime']),
  purchaseFrom: json['purchaseFrom'] as String? ?? '',
  purchasePrice: _nullableNumFromJson(json['purchasePrice']),
  soldTime: _nullableDateOnlyFromJson(json['soldTime']),
  soldTo: json['soldTo'] as String? ?? '',
  soldPrice: _nullableNumFromJson(json['soldPrice']),
  soldNotes: json['soldNotes'] as String? ?? '',
  notes: json['notes'] as String? ?? '',
  fields:
      (json['fields'] as List<dynamic>?)
          ?.map((e) => ItemCustomField.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemCustomField>[],
  itemType: json['itemType'] as String? ?? '',
  condition: json['condition'] as String? ?? '',
  lowStockThreshold: (json['lowStockThreshold'] as num?)?.toInt() ?? 0,
  skipDuplicateCheck: json['skipDuplicateCheck'] as bool? ?? false,
  barcode: json['barcode'] as String?,
);

Map<String, dynamic> _$ItemUpdateRequestToJson(_ItemUpdateRequest instance) =>
    <String, dynamic>{
      'parentId': ?instance.parentId,
      'assetId': ?instance.assetId,
      'name': instance.name,
      'description': instance.description,
      'quantity': instance.quantity,
      'insured': instance.insured,
      'insuranceProvider': instance.insuranceProvider,
      'insurancePolicyNumber': instance.insurancePolicyNumber,
      'insuranceStartDate': ?apiDateOnlyOrNull(instance.insuranceStartDate),
      'insuranceEndDate': ?apiDateOnlyOrNull(instance.insuranceEndDate),
      'insuranceValue': ?_nullableNumToJson(instance.insuranceValue),
      'insuranceNotes': instance.insuranceNotes,
      'archived': instance.archived,
      'syncChildItemsLocations': instance.syncChildItemsLocations,
      'locationId': instance.locationId,
      'tagIds': instance.tagIds,
      'serialNumber': instance.serialNumber,
      'modelNumber': instance.modelNumber,
      'manufacturer': instance.manufacturer,
      'lifetimeWarranty': instance.lifetimeWarranty,
      'warrantyExpires': ?apiDateOnlyOrNull(instance.warrantyExpires),
      'warrantyDetails': instance.warrantyDetails,
      'purchaseTime': ?apiDateOnlyOrNull(instance.purchaseTime),
      'purchaseFrom': instance.purchaseFrom,
      'purchasePrice': ?_nullableNumToJson(instance.purchasePrice),
      'soldTime': ?apiDateOnlyOrNull(instance.soldTime),
      'soldTo': instance.soldTo,
      'soldPrice': ?_nullableNumToJson(instance.soldPrice),
      'soldNotes': instance.soldNotes,
      'notes': instance.notes,
      'fields': instance.fields.map((e) => e.toJson()).toList(),
      'itemType': instance.itemType,
      'condition': instance.condition,
      'lowStockThreshold': instance.lowStockThreshold,
      'skipDuplicateCheck': instance.skipDuplicateCheck,
      'barcode': ?instance.barcode,
    };

_ItemPatchRequest _$ItemPatchRequestFromJson(Map<String, dynamic> json) =>
    _ItemPatchRequest(
      quantity: (json['quantity'] as num?)?.toInt(),
      locationId: json['locationId'] as String?,
      tagIds: (json['tagIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$ItemPatchRequestToJson(_ItemPatchRequest instance) =>
    <String, dynamic>{
      'quantity': instance.quantity,
      'locationId': ?instance.locationId,
      'tagIds': ?instance.tagIds,
    };

_ItemAttachmentUpdateRequest _$ItemAttachmentUpdateRequestFromJson(
  Map<String, dynamic> json,
) => _ItemAttachmentUpdateRequest(
  type: json['type'] as String,
  title: json['title'] as String,
  primary: json['primary'] as bool? ?? false,
);

Map<String, dynamic> _$ItemAttachmentUpdateRequestToJson(
  _ItemAttachmentUpdateRequest instance,
) => <String, dynamic>{
  'type': instance.type,
  'title': instance.title,
  'primary': instance.primary,
};

_ItemMediaUploadDraft _$ItemMediaUploadDraftFromJson(
  Map<String, dynamic> json,
) => _ItemMediaUploadDraft(
  name: json['name'] as String,
  filePath: json['filePath'] as String,
  type: json['type'] as String? ?? 'attachment',
  primary: json['primary'] as bool? ?? false,
  mimeType: json['mimeType'] as String?,
);

Map<String, dynamic> _$ItemMediaUploadDraftToJson(
  _ItemMediaUploadDraft instance,
) => <String, dynamic>{
  'name': instance.name,
  'filePath': instance.filePath,
  'type': instance.type,
  'primary': instance.primary,
  'mimeType': instance.mimeType,
};

_LendingRecord _$LendingRecordFromJson(Map<String, dynamic> json) =>
    _LendingRecord(
      id: json['id'] as String,
      itemId: json['itemId'] as String,
      borrowerName: json['borrowerName'] as String,
      lentDate: _nullableDateOnlyFromJson(json['lentDate']),
      expectedReturnDate: _nullableDateOnlyFromJson(json['expectedReturnDate']),
      returnedDate: _nullableDateTimeFromJson(json['returnedDate']),
      notes: json['notes'] as String?,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
    );

Map<String, dynamic> _$LendingRecordToJson(_LendingRecord instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemId': instance.itemId,
      'borrowerName': instance.borrowerName,
      'lentDate': apiDateOnlyOrNull(instance.lentDate),
      'expectedReturnDate': apiDateOnlyOrNull(instance.expectedReturnDate),
      'returnedDate': apiDateTimeOrNull(instance.returnedDate),
      'notes': instance.notes,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
    };

_LendingRecordCreate _$LendingRecordCreateFromJson(Map<String, dynamic> json) =>
    _LendingRecordCreate(
      borrowerName: json['borrowerName'] as String,
      lentDate: _nullableDateOnlyFromJson(json['lentDate']),
      expectedReturnDate: _nullableDateOnlyFromJson(json['expectedReturnDate']),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$LendingRecordCreateToJson(
  _LendingRecordCreate instance,
) => <String, dynamic>{
  'borrowerName': instance.borrowerName,
  'lentDate': _lentDateToJson(instance.lentDate),
  'expectedReturnDate': ?apiDateOnlyOrNull(instance.expectedReturnDate),
  'notes': ?instance.notes,
};

_LendingReturnBody _$LendingReturnBodyFromJson(Map<String, dynamic> json) =>
    _LendingReturnBody(notes: json['notes'] as String?);

Map<String, dynamic> _$LendingReturnBodyToJson(_LendingReturnBody instance) =>
    <String, dynamic>{'notes': ?instance.notes};

_ActivityLogEntry _$ActivityLogEntryFromJson(Map<String, dynamic> json) =>
    _ActivityLogEntry(
      id: json['id'] as String,
      itemId: json['itemId'] as String,
      eventType: json['eventType'] as String,
      fieldName: json['fieldName'] as String?,
      oldValue: json['oldValue'] as String?,
      newValue: json['newValue'] as String?,
      userId: json['userId'] as String?,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
    );

Map<String, dynamic> _$ActivityLogEntryToJson(_ActivityLogEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemId': instance.itemId,
      'eventType': instance.eventType,
      'fieldName': instance.fieldName,
      'oldValue': instance.oldValue,
      'newValue': instance.newValue,
      'userId': instance.userId,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
    };

_ActivityLogPage _$ActivityLogPageFromJson(Map<String, dynamic> json) =>
    _ActivityLogPage(
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toInt() ?? 0,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => ActivityLogEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ActivityLogEntry>[],
    );

Map<String, dynamic> _$ActivityLogPageToJson(_ActivityLogPage instance) =>
    <String, dynamic>{
      'page': instance.page,
      'pageSize': instance.pageSize,
      'total': instance.total,
      'items': instance.items,
    };

_ConditionEntry _$ConditionEntryFromJson(Map<String, dynamic> json) =>
    _ConditionEntry(
      id: json['id'] as String,
      itemId: _readConditionItemId(json, 'itemId') as String?,
      condition: json['condition'] as String,
      notes: json['notes'] as String?,
      userId: json['userId'] as String?,
      userName: json['userName'] as String?,
      createdAt: _nullableDateTimeFromJson(
        _readConditionCreatedAt(json, 'createdAt'),
      ),
      updatedAt: _nullableDateTimeFromJson(
        _readConditionUpdatedAt(json, 'updatedAt'),
      ),
    );

Map<String, dynamic> _$ConditionEntryToJson(_ConditionEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'itemId': instance.itemId,
      'condition': instance.condition,
      'notes': instance.notes,
      'userId': instance.userId,
      'userName': instance.userName,
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
    };

_MaintenanceEntryCreate _$MaintenanceEntryCreateFromJson(
  Map<String, dynamic> json,
) => _MaintenanceEntryCreate(
  name: json['name'] as String,
  scheduledDate: _nullableDateOnlyFromJson(json['scheduledDate']),
  completedDate: _nullableDateOnlyFromJson(json['completedDate']),
  cost: json['cost'] == null ? 0 : _numFromJson(json['cost']),
  description: json['description'] as String?,
  recurringIntervalDays: (json['recurringIntervalDays'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$MaintenanceEntryCreateToJson(
  _MaintenanceEntryCreate instance,
) => <String, dynamic>{
  'name': instance.name,
  'scheduledDate': ?apiDateOnlyOrNull(instance.scheduledDate),
  'completedDate': ?apiDateOnlyOrNull(instance.completedDate),
  'cost': _numToJsonAsString(instance.cost),
  'description': ?instance.description,
  'recurringIntervalDays': instance.recurringIntervalDays,
};

_MaintenanceEntryUpdate _$MaintenanceEntryUpdateFromJson(
  Map<String, dynamic> json,
) => _MaintenanceEntryUpdate(
  name: json['name'] as String,
  scheduledDate: _nullableDateOnlyFromJson(json['scheduledDate']),
  completedDate: _nullableDateOnlyFromJson(json['completedDate']),
  cost: json['cost'] == null ? 0 : _numFromJson(json['cost']),
  description: json['description'] as String?,
  recurringIntervalDays: (json['recurringIntervalDays'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$MaintenanceEntryUpdateToJson(
  _MaintenanceEntryUpdate instance,
) => <String, dynamic>{
  'name': instance.name,
  'scheduledDate': ?apiDateOnlyOrNull(instance.scheduledDate),
  'completedDate': ?apiDateOnlyOrNull(instance.completedDate),
  'cost': _numToJsonAsString(instance.cost),
  'description': ?instance.description,
  'recurringIntervalDays': instance.recurringIntervalDays,
};

_ItemDuplicateRequest _$ItemDuplicateRequestFromJson(
  Map<String, dynamic> json,
) => _ItemDuplicateRequest(
  copyMaintenance: json['copyMaintenance'] as bool? ?? true,
  copyAttachments: json['copyAttachments'] as bool? ?? true,
  copyCustomFields: json['copyCustomFields'] as bool? ?? true,
  copyPrefix: json['copyPrefix'] as String?,
  nameSuffix: json['nameSuffix'] as String?,
  quantity: (json['quantity'] as num?)?.toInt(),
);

Map<String, dynamic> _$ItemDuplicateRequestToJson(
  _ItemDuplicateRequest instance,
) => <String, dynamic>{
  'copyMaintenance': instance.copyMaintenance,
  'copyAttachments': instance.copyAttachments,
  'copyCustomFields': instance.copyCustomFields,
  'copyPrefix': ?instance.copyPrefix,
  'nameSuffix': ?instance.nameSuffix,
  'quantity': ?instance.quantity,
};

_ItemDuplicateMatch _$ItemDuplicateMatchFromJson(Map<String, dynamic> json) =>
    _ItemDuplicateMatch(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$ItemDuplicateMatchToJson(_ItemDuplicateMatch instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_TemplateCreateRequest _$TemplateCreateRequestFromJson(
  Map<String, dynamic> json,
) => _TemplateCreateRequest(itemId: json['itemId'] as String);

Map<String, dynamic> _$TemplateCreateRequestToJson(
  _TemplateCreateRequest instance,
) => <String, dynamic>{'itemId': instance.itemId};

_ItemTemplateSummary _$ItemTemplateSummaryFromJson(Map<String, dynamic> json) =>
    _ItemTemplateSummary(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      usageCount: (json['usageCount'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ItemTemplateSummaryToJson(
  _ItemTemplateSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'usageCount': instance.usageCount,
};

_TemplateRef _$TemplateRefFromJson(Map<String, dynamic> json) =>
    _TemplateRef(id: json['id'] as String, name: json['name'] as String? ?? '');

Map<String, dynamic> _$TemplateRefToJson(_TemplateRef instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_TemplateField _$TemplateFieldFromJson(Map<String, dynamic> json) =>
    _TemplateField(
      id: json['id'] as String?,
      type: json['type'] as String? ?? 'text',
      name: json['name'] as String? ?? '',
      textValue: json['textValue'] as String? ?? '',
    );

Map<String, dynamic> _$TemplateFieldToJson(_TemplateField instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'type': instance.type,
      'name': instance.name,
      'textValue': instance.textValue,
    };

_ItemTemplateOut _$ItemTemplateOutFromJson(
  Map<String, dynamic> json,
) => _ItemTemplateOut(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  notes: json['notes'] as String? ?? '',
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  defaultQuantity: (json['defaultQuantity'] as num?)?.toInt() ?? 1,
  defaultInsured: json['defaultInsured'] as bool? ?? false,
  defaultName: json['defaultName'] as String? ?? '',
  defaultDescription: json['defaultDescription'] as String? ?? '',
  defaultManufacturer: json['defaultManufacturer'] as String? ?? '',
  defaultModelNumber: json['defaultModelNumber'] as String? ?? '',
  defaultLifetimeWarranty: json['defaultLifetimeWarranty'] as bool? ?? false,
  defaultWarrantyDetails: json['defaultWarrantyDetails'] as String? ?? '',
  defaultLocation: json['defaultLocation'] == null
      ? null
      : TemplateRef.fromJson(json['defaultLocation'] as Map<String, dynamic>),
  defaultTags:
      (json['defaultTags'] as List<dynamic>?)
          ?.map((e) => TemplateRef.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TemplateRef>[],
  includeWarrantyFields: json['includeWarrantyFields'] as bool? ?? false,
  includePurchaseFields: json['includePurchaseFields'] as bool? ?? false,
  includeSoldFields: json['includeSoldFields'] as bool? ?? false,
  fields:
      (json['fields'] as List<dynamic>?)
          ?.map((e) => TemplateField.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <TemplateField>[],
  usageCount: (json['usageCount'] as num?)?.toInt() ?? 0,
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$ItemTemplateOutToJson(_ItemTemplateOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'notes': instance.notes,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'defaultQuantity': instance.defaultQuantity,
      'defaultInsured': instance.defaultInsured,
      'defaultName': instance.defaultName,
      'defaultDescription': instance.defaultDescription,
      'defaultManufacturer': instance.defaultManufacturer,
      'defaultModelNumber': instance.defaultModelNumber,
      'defaultLifetimeWarranty': instance.defaultLifetimeWarranty,
      'defaultWarrantyDetails': instance.defaultWarrantyDetails,
      'defaultLocation': instance.defaultLocation?.toJson(),
      'defaultTags': instance.defaultTags.map((e) => e.toJson()).toList(),
      'includeWarrantyFields': instance.includeWarrantyFields,
      'includePurchaseFields': instance.includePurchaseFields,
      'includeSoldFields': instance.includeSoldFields,
      'fields': instance.fields.map((e) => e.toJson()).toList(),
      'usageCount': instance.usageCount,
      'version': instance.version,
    };

_TemplatesPage _$TemplatesPageFromJson(Map<String, dynamic> json) =>
    _TemplatesPage(
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) => ItemTemplateSummary.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ItemTemplateSummary>[],
      total: (json['total'] as num?)?.toInt() ?? 0,
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 25,
    );

Map<String, dynamic> _$TemplatesPageToJson(_TemplatesPage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'total': instance.total,
      'page': instance.page,
      'pageSize': instance.pageSize,
    };

_TemplateCreateBody _$TemplateCreateBodyFromJson(Map<String, dynamic> json) =>
    _TemplateCreateBody(
      name: json['name'] as String,
      description: json['description'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      defaultQuantity: (json['defaultQuantity'] as num?)?.toInt() ?? 1,
      defaultInsured: json['defaultInsured'] as bool? ?? false,
      defaultName: json['defaultName'] as String? ?? '',
      defaultDescription: json['defaultDescription'] as String? ?? '',
      defaultManufacturer: json['defaultManufacturer'] as String? ?? '',
      defaultModelNumber: json['defaultModelNumber'] as String? ?? '',
      defaultLifetimeWarranty:
          json['defaultLifetimeWarranty'] as bool? ?? false,
      defaultWarrantyDetails: json['defaultWarrantyDetails'] as String? ?? '',
      defaultLocationId: json['defaultLocationId'] as String?,
      defaultTagIds:
          (json['defaultTagIds'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      includeWarrantyFields: json['includeWarrantyFields'] as bool? ?? false,
      includePurchaseFields: json['includePurchaseFields'] as bool? ?? false,
      includeSoldFields: json['includeSoldFields'] as bool? ?? false,
      fields:
          (json['fields'] as List<dynamic>?)
              ?.map((e) => TemplateField.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <TemplateField>[],
    );

Map<String, dynamic> _$TemplateCreateBodyToJson(_TemplateCreateBody instance) =>
    <String, dynamic>{
      'name': instance.name,
      'description': instance.description,
      'notes': instance.notes,
      'defaultQuantity': instance.defaultQuantity,
      'defaultInsured': instance.defaultInsured,
      'defaultName': instance.defaultName,
      'defaultDescription': instance.defaultDescription,
      'defaultManufacturer': instance.defaultManufacturer,
      'defaultModelNumber': instance.defaultModelNumber,
      'defaultLifetimeWarranty': instance.defaultLifetimeWarranty,
      'defaultWarrantyDetails': instance.defaultWarrantyDetails,
      'defaultLocationId': ?instance.defaultLocationId,
      'defaultTagIds': instance.defaultTagIds,
      'includeWarrantyFields': instance.includeWarrantyFields,
      'includePurchaseFields': instance.includePurchaseFields,
      'includeSoldFields': instance.includeSoldFields,
      'fields': instance.fields.map((e) => e.toJson()).toList(),
    };

_OcrReceiptResult _$OcrReceiptResultFromJson(Map<String, dynamic> json) =>
    _OcrReceiptResult(
      purchasePrice: _ocrPriceFromJson(_readOcrPrice(json, 'purchasePrice')),
      vendor: json['vendor'] as String?,
      purchaseDate: _nullableDateOnlyFromJson(json['purchaseDate']),
    );

Map<String, dynamic> _$OcrReceiptResultToJson(_OcrReceiptResult instance) =>
    <String, dynamic>{
      'purchasePrice': instance.purchasePrice,
      'vendor': instance.vendor,
      'purchaseDate': apiDateOnlyOrNull(instance.purchaseDate),
    };

_ItemTrashOut _$ItemTrashOutFromJson(Map<String, dynamic> json) =>
    _ItemTrashOut(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      quantity: (json['quantity'] as num?)?.toInt() ?? 0,
      condition: json['condition'] as String?,
      archived: json['archived'] as bool? ?? false,
      assetId: json['assetId'] as String?,
      itemType: json['itemType'] as String?,
      insured: json['insured'] as bool? ?? false,
      insuranceProvider: json['insuranceProvider'] as String?,
      insurancePolicyNumber: json['insurancePolicyNumber'] as String?,
      insuranceValue: _nullableNumFromJson(json['insuranceValue']),
      lowStockThreshold: (json['lowStockThreshold'] as num?)?.toInt() ?? 0,
      imageId: json['imageId'] as String?,
      thumbnailId: json['thumbnailId'] as String?,
      warrantyExpires: _nullableDateOnlyFromJson(json['warrantyExpires']),
      soldTime: _nullableDateOnlyFromJson(json['soldTime']),
      deletedAt: _nullableDateTimeFromJson(json['deletedAt']),
      expiresAt: _nullableDateTimeFromJson(json['expiresAt']),
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
      purchasePrice: _nullableNumFromJson(json['purchasePrice']),
      location: json['location'] == null
          ? null
          : ItemLocationSummary.fromJson(
              json['location'] as Map<String, dynamic>,
            ),
      tags:
          (json['tags'] as List<dynamic>?)
              ?.map((e) => ItemTagSummary.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ItemTagSummary>[],
    );

Map<String, dynamic> _$ItemTrashOutToJson(_ItemTrashOut instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'quantity': instance.quantity,
      'condition': instance.condition,
      'archived': instance.archived,
      'assetId': instance.assetId,
      'itemType': instance.itemType,
      'insured': instance.insured,
      'insuranceProvider': instance.insuranceProvider,
      'insurancePolicyNumber': instance.insurancePolicyNumber,
      'insuranceValue': _nullableNumToJson(instance.insuranceValue),
      'lowStockThreshold': instance.lowStockThreshold,
      'imageId': instance.imageId,
      'thumbnailId': instance.thumbnailId,
      'warrantyExpires': apiDateOnlyOrNull(instance.warrantyExpires),
      'soldTime': apiDateOnlyOrNull(instance.soldTime),
      'deletedAt': apiDateTimeOrNull(instance.deletedAt),
      'expiresAt': apiDateTimeOrNull(instance.expiresAt),
      'createdAt': apiDateTimeOrNull(instance.createdAt),
      'updatedAt': apiDateTimeOrNull(instance.updatedAt),
      'purchasePrice': _nullableNumToJson(instance.purchasePrice),
      'location': instance.location,
      'tags': instance.tags,
    };

_TrashItemsResult _$TrashItemsResultFromJson(Map<String, dynamic> json) =>
    _TrashItemsResult(
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => ItemTrashOut.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ItemTrashOut>[],
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$TrashItemsResultToJson(_TrashItemsResult instance) =>
    <String, dynamic>{
      'items': instance.items,
      'page': instance.page,
      'pageSize': instance.pageSize,
      'total': instance.total,
    };

_BarcodeProduct _$BarcodeProductFromJson(Map<String, dynamic> json) =>
    _BarcodeProduct(
      barcode: json['barcode'] as String?,
      imageBase64: json['imageBase64'] as String?,
      imageUrl: json['imageURL'] as String?,
      manufacturer: json['manufacturer'] as String?,
      modelNumber: json['modelNumber'] as String?,
      notes: json['notes'] as String?,
      searchEngineName: json['search_engine_name'] as String?,
      item: json['item'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$BarcodeProductToJson(_BarcodeProduct instance) =>
    <String, dynamic>{
      'barcode': instance.barcode,
      'imageBase64': instance.imageBase64,
      'imageURL': instance.imageUrl,
      'manufacturer': instance.manufacturer,
      'modelNumber': instance.modelNumber,
      'notes': instance.notes,
      'search_engine_name': instance.searchEngineName,
      'item': ?instance.item,
    };

_ActiveLendingResponse _$ActiveLendingResponseFromJson(
  Map<String, dynamic> json,
) => _ActiveLendingResponse(
  count: (json['count'] as num?)?.toInt() ?? 0,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => LendingRecord.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LendingRecord>[],
);

Map<String, dynamic> _$ActiveLendingResponseToJson(
  _ActiveLendingResponse instance,
) => <String, dynamic>{'count': instance.count, 'items': instance.items};
