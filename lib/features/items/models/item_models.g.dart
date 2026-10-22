// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ItemLocationSummaryImpl _$$ItemLocationSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$ItemLocationSummaryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
);

Map<String, dynamic> _$$ItemLocationSummaryImplToJson(
  _$ItemLocationSummaryImpl instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};

_$ItemTagSummaryImpl _$$ItemTagSummaryImplFromJson(Map<String, dynamic> json) =>
    _$ItemTagSummaryImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      color: json['color'] as String?,
    );

Map<String, dynamic> _$$ItemTagSummaryImplToJson(
  _$ItemTagSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'color': instance.color,
};

_$ItemSummaryImpl _$$ItemSummaryImplFromJson(Map<String, dynamic> json) =>
    _$ItemSummaryImpl(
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
          : ItemLocationSummary.fromJson(
              json['location'] as Map<String, dynamic>,
            ),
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

Map<String, dynamic> _$$ItemSummaryImplToJson(_$ItemSummaryImpl instance) =>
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

_$ItemCustomFieldImpl _$$ItemCustomFieldImplFromJson(
  Map<String, dynamic> json,
) => _$ItemCustomFieldImpl(
  id: json['id'] as String?,
  type: json['type'] as String,
  name: json['name'] as String,
  textValue: json['textValue'] as String? ?? '',
  numberValue: (json['numberValue'] as num?)?.toInt() ?? 0,
  booleanValue: json['booleanValue'] as bool? ?? false,
);

Map<String, dynamic> _$$ItemCustomFieldImplToJson(
  _$ItemCustomFieldImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'name': instance.name,
  'textValue': instance.textValue,
  'numberValue': instance.numberValue,
  'booleanValue': instance.booleanValue,
};

_$ItemAttachmentThumbnailImpl _$$ItemAttachmentThumbnailImplFromJson(
  Map<String, dynamic> json,
) => _$ItemAttachmentThumbnailImpl(
  id: json['id'] as String,
  path: json['path'] as String? ?? '',
  title: json['title'] as String?,
  mimeType: _readThumbnailMimeType(json, 'mimeType') as String?,
);

Map<String, dynamic> _$$ItemAttachmentThumbnailImplToJson(
  _$ItemAttachmentThumbnailImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'path': instance.path,
  'title': instance.title,
  'mimeType': instance.mimeType,
};

_$ItemAttachmentImpl _$$ItemAttachmentImplFromJson(Map<String, dynamic> json) =>
    _$ItemAttachmentImpl(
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

Map<String, dynamic> _$$ItemAttachmentImplToJson(
  _$ItemAttachmentImpl instance,
) => <String, dynamic>{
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

_$ItemDetailImpl _$$ItemDetailImplFromJson(
  Map<String, dynamic> json,
) => _$ItemDetailImpl(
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

Map<String, dynamic> _$$ItemDetailImplToJson(_$ItemDetailImpl instance) =>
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

_$ItemsPageImpl _$$ItemsPageImplFromJson(Map<String, dynamic> json) =>
    _$ItemsPageImpl(
      page: (json['page'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 0,
      total: (json['total'] as num?)?.toInt() ?? 0,
      items:
          (json['items'] as List<dynamic>?)
              ?.map((e) => ItemSummary.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <ItemSummary>[],
    );

Map<String, dynamic> _$$ItemsPageImplToJson(_$ItemsPageImpl instance) =>
    <String, dynamic>{
      'page': instance.page,
      'pageSize': instance.pageSize,
      'total': instance.total,
      'items': instance.items,
    };

_$BulkEditRequestImpl _$$BulkEditRequestImplFromJson(
  Map<String, dynamic> json,
) => _$BulkEditRequestImpl(
  itemIds: (json['itemIds'] as List<dynamic>).map((e) => e as String).toList(),
  action: $enumDecode(_$BulkEditActionEnumMap, json['action']),
  value: json['value'] as String,
);

Map<String, dynamic> _$$BulkEditRequestImplToJson(
  _$BulkEditRequestImpl instance,
) => <String, dynamic>{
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

_$BulkEditResultImpl _$$BulkEditResultImplFromJson(Map<String, dynamic> json) =>
    _$BulkEditResultImpl(
      updated: (json['updated'] as num?)?.toInt() ?? 0,
      requested: (json['requested'] as num?)?.toInt() ?? 0,
      errors:
          (json['errors'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$$BulkEditResultImplToJson(
  _$BulkEditResultImpl instance,
) => <String, dynamic>{
  'updated': instance.updated,
  'requested': instance.requested,
  'errors': instance.errors,
};

_$ItemPathEntryImpl _$$ItemPathEntryImplFromJson(Map<String, dynamic> json) =>
    _$ItemPathEntryImpl(
      type: $enumDecode(_$ItemPathEntryTypeEnumMap, json['type']),
      id: json['id'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$$ItemPathEntryImplToJson(_$ItemPathEntryImpl instance) =>
    <String, dynamic>{
      'type': _$ItemPathEntryTypeEnumMap[instance.type]!,
      'id': instance.id,
      'name': instance.name,
    };

const _$ItemPathEntryTypeEnumMap = {
  ItemPathEntryType.location: 'location',
  ItemPathEntryType.item: 'item',
};

_$MaintenanceEntrySummaryImpl _$$MaintenanceEntrySummaryImplFromJson(
  Map<String, dynamic> json,
) => _$MaintenanceEntrySummaryImpl(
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

Map<String, dynamic> _$$MaintenanceEntrySummaryImplToJson(
  _$MaintenanceEntrySummaryImpl instance,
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

_$MaintenancePageImpl _$$MaintenancePageImplFromJson(
  Map<String, dynamic> json,
) => _$MaintenancePageImpl(
  items:
      (json['items'] as List<dynamic>?)
          ?.map(
            (e) => MaintenanceEntrySummary.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  total: (json['total'] as num?)?.toInt() ?? 0,
  page: (json['page'] as num?)?.toInt() ?? 1,
  pageSize: (json['pageSize'] as num?)?.toInt() ?? 25,
);

Map<String, dynamic> _$$MaintenancePageImplToJson(
  _$MaintenancePageImpl instance,
) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$ItemCreateRequestImpl _$$ItemCreateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$ItemCreateRequestImpl(
  parentId: json['parentId'] as String?,
  name: json['name'] as String,
  quantity: (json['quantity'] as num?)?.toInt() ?? 1,
  description: json['description'] as String? ?? '',
  locationId: json['locationId'] as String,
  tagIds:
      (json['tagIds'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  serialNumber: json['serialNumber'] as String? ?? '',
  itemType: json['itemType'] as String? ?? '',
  condition: json['condition'] as String? ?? '',
  skipDuplicateCheck: json['skipDuplicateCheck'] as bool? ?? false,
  barcode: json['barcode'] as String?,
);

Map<String, dynamic> _$$ItemCreateRequestImplToJson(
  _$ItemCreateRequestImpl instance,
) => <String, dynamic>{
  if (instance.parentId case final value?) 'parentId': value,
  'name': instance.name,
  'quantity': instance.quantity,
  'description': instance.description,
  'locationId': instance.locationId,
  'tagIds': instance.tagIds,
  'serialNumber': instance.serialNumber,
  'itemType': instance.itemType,
  'condition': instance.condition,
  'skipDuplicateCheck': instance.skipDuplicateCheck,
  if (instance.barcode case final value?) 'barcode': value,
};

_$ItemUpdateRequestImpl _$$ItemUpdateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$ItemUpdateRequestImpl(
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

Map<String, dynamic> _$$ItemUpdateRequestImplToJson(
  _$ItemUpdateRequestImpl instance,
) => <String, dynamic>{
  if (instance.parentId case final value?) 'parentId': value,
  if (instance.assetId case final value?) 'assetId': value,
  'name': instance.name,
  'description': instance.description,
  'quantity': instance.quantity,
  'insured': instance.insured,
  'insuranceProvider': instance.insuranceProvider,
  'insurancePolicyNumber': instance.insurancePolicyNumber,
  if (apiDateOnlyOrNull(instance.insuranceStartDate) case final value?)
    'insuranceStartDate': value,
  if (apiDateOnlyOrNull(instance.insuranceEndDate) case final value?)
    'insuranceEndDate': value,
  if (_nullableNumToJson(instance.insuranceValue) case final value?)
    'insuranceValue': value,
  'insuranceNotes': instance.insuranceNotes,
  'archived': instance.archived,
  'syncChildItemsLocations': instance.syncChildItemsLocations,
  'locationId': instance.locationId,
  'tagIds': instance.tagIds,
  'serialNumber': instance.serialNumber,
  'modelNumber': instance.modelNumber,
  'manufacturer': instance.manufacturer,
  'lifetimeWarranty': instance.lifetimeWarranty,
  if (apiDateOnlyOrNull(instance.warrantyExpires) case final value?)
    'warrantyExpires': value,
  'warrantyDetails': instance.warrantyDetails,
  if (apiDateOnlyOrNull(instance.purchaseTime) case final value?)
    'purchaseTime': value,
  'purchaseFrom': instance.purchaseFrom,
  if (_nullableNumToJson(instance.purchasePrice) case final value?)
    'purchasePrice': value,
  if (apiDateOnlyOrNull(instance.soldTime) case final value?) 'soldTime': value,
  'soldTo': instance.soldTo,
  if (_nullableNumToJson(instance.soldPrice) case final value?)
    'soldPrice': value,
  'soldNotes': instance.soldNotes,
  'notes': instance.notes,
  'fields': instance.fields.map((e) => e.toJson()).toList(),
  'itemType': instance.itemType,
  'condition': instance.condition,
  'lowStockThreshold': instance.lowStockThreshold,
  'skipDuplicateCheck': instance.skipDuplicateCheck,
  if (instance.barcode case final value?) 'barcode': value,
};

_$ItemPatchRequestImpl _$$ItemPatchRequestImplFromJson(
  Map<String, dynamic> json,
) => _$ItemPatchRequestImpl(
  quantity: (json['quantity'] as num?)?.toInt(),
  locationId: json['locationId'] as String?,
  tagIds: (json['tagIds'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$$ItemPatchRequestImplToJson(
  _$ItemPatchRequestImpl instance,
) => <String, dynamic>{
  'quantity': instance.quantity,
  if (instance.locationId case final value?) 'locationId': value,
  if (instance.tagIds case final value?) 'tagIds': value,
};

_$ItemAttachmentUpdateRequestImpl _$$ItemAttachmentUpdateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$ItemAttachmentUpdateRequestImpl(
  type: json['type'] as String,
  title: json['title'] as String,
  primary: json['primary'] as bool? ?? false,
);

Map<String, dynamic> _$$ItemAttachmentUpdateRequestImplToJson(
  _$ItemAttachmentUpdateRequestImpl instance,
) => <String, dynamic>{
  'type': instance.type,
  'title': instance.title,
  'primary': instance.primary,
};

_$ItemMediaUploadDraftImpl _$$ItemMediaUploadDraftImplFromJson(
  Map<String, dynamic> json,
) => _$ItemMediaUploadDraftImpl(
  name: json['name'] as String,
  filePath: json['filePath'] as String,
  type: json['type'] as String? ?? 'attachment',
  primary: json['primary'] as bool? ?? false,
  mimeType: json['mimeType'] as String?,
);

Map<String, dynamic> _$$ItemMediaUploadDraftImplToJson(
  _$ItemMediaUploadDraftImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'filePath': instance.filePath,
  'type': instance.type,
  'primary': instance.primary,
  'mimeType': instance.mimeType,
};

_$LendingRecordImpl _$$LendingRecordImplFromJson(Map<String, dynamic> json) =>
    _$LendingRecordImpl(
      id: json['id'] as String,
      itemId: json['itemId'] as String,
      borrowerName: json['borrowerName'] as String,
      lentDate: _nullableDateOnlyFromJson(json['lentDate']),
      expectedReturnDate: _nullableDateOnlyFromJson(json['expectedReturnDate']),
      returnedDate: _nullableDateTimeFromJson(json['returnedDate']),
      notes: json['notes'] as String?,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
    );

Map<String, dynamic> _$$LendingRecordImplToJson(_$LendingRecordImpl instance) =>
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

_$LendingRecordCreateImpl _$$LendingRecordCreateImplFromJson(
  Map<String, dynamic> json,
) => _$LendingRecordCreateImpl(
  borrowerName: json['borrowerName'] as String,
  lentDate: _nullableDateOnlyFromJson(json['lentDate']),
  expectedReturnDate: _nullableDateOnlyFromJson(json['expectedReturnDate']),
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$$LendingRecordCreateImplToJson(
  _$LendingRecordCreateImpl instance,
) => <String, dynamic>{
  'borrowerName': instance.borrowerName,
  'lentDate': _lentDateToJson(instance.lentDate),
  if (apiDateOnlyOrNull(instance.expectedReturnDate) case final value?)
    'expectedReturnDate': value,
  if (instance.notes case final value?) 'notes': value,
};

_$LendingReturnBodyImpl _$$LendingReturnBodyImplFromJson(
  Map<String, dynamic> json,
) => _$LendingReturnBodyImpl(notes: json['notes'] as String?);

Map<String, dynamic> _$$LendingReturnBodyImplToJson(
  _$LendingReturnBodyImpl instance,
) => <String, dynamic>{if (instance.notes case final value?) 'notes': value};

_$ActivityLogEntryImpl _$$ActivityLogEntryImplFromJson(
  Map<String, dynamic> json,
) => _$ActivityLogEntryImpl(
  id: json['id'] as String,
  itemId: json['itemId'] as String,
  eventType: json['eventType'] as String,
  fieldName: json['fieldName'] as String?,
  oldValue: json['oldValue'] as String?,
  newValue: json['newValue'] as String?,
  userId: json['userId'] as String?,
  createdAt: _nullableDateTimeFromJson(json['createdAt']),
);

Map<String, dynamic> _$$ActivityLogEntryImplToJson(
  _$ActivityLogEntryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'itemId': instance.itemId,
  'eventType': instance.eventType,
  'fieldName': instance.fieldName,
  'oldValue': instance.oldValue,
  'newValue': instance.newValue,
  'userId': instance.userId,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
};

_$ActivityLogPageImpl _$$ActivityLogPageImplFromJson(
  Map<String, dynamic> json,
) => _$ActivityLogPageImpl(
  page: (json['page'] as num?)?.toInt() ?? 1,
  pageSize: (json['pageSize'] as num?)?.toInt() ?? 0,
  total: (json['total'] as num?)?.toInt() ?? 0,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ActivityLogEntry.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ActivityLogEntry>[],
);

Map<String, dynamic> _$$ActivityLogPageImplToJson(
  _$ActivityLogPageImpl instance,
) => <String, dynamic>{
  'page': instance.page,
  'pageSize': instance.pageSize,
  'total': instance.total,
  'items': instance.items,
};

_$ConditionEntryImpl _$$ConditionEntryImplFromJson(Map<String, dynamic> json) =>
    _$ConditionEntryImpl(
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

Map<String, dynamic> _$$ConditionEntryImplToJson(
  _$ConditionEntryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'itemId': instance.itemId,
  'condition': instance.condition,
  'notes': instance.notes,
  'userId': instance.userId,
  'userName': instance.userName,
  'createdAt': apiDateTimeOrNull(instance.createdAt),
  'updatedAt': apiDateTimeOrNull(instance.updatedAt),
};

_$MaintenanceEntryCreateImpl _$$MaintenanceEntryCreateImplFromJson(
  Map<String, dynamic> json,
) => _$MaintenanceEntryCreateImpl(
  name: json['name'] as String,
  scheduledDate: _nullableDateOnlyFromJson(json['scheduledDate']),
  completedDate: _nullableDateOnlyFromJson(json['completedDate']),
  cost: json['cost'] == null ? 0 : _numFromJson(json['cost']),
  description: json['description'] as String?,
  recurringIntervalDays: (json['recurringIntervalDays'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$MaintenanceEntryCreateImplToJson(
  _$MaintenanceEntryCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  if (apiDateOnlyOrNull(instance.scheduledDate) case final value?)
    'scheduledDate': value,
  if (apiDateOnlyOrNull(instance.completedDate) case final value?)
    'completedDate': value,
  'cost': _numToJsonAsString(instance.cost),
  if (instance.description case final value?) 'description': value,
  'recurringIntervalDays': instance.recurringIntervalDays,
};

_$MaintenanceEntryUpdateImpl _$$MaintenanceEntryUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$MaintenanceEntryUpdateImpl(
  name: json['name'] as String,
  scheduledDate: _nullableDateOnlyFromJson(json['scheduledDate']),
  completedDate: _nullableDateOnlyFromJson(json['completedDate']),
  cost: json['cost'] == null ? 0 : _numFromJson(json['cost']),
  description: json['description'] as String?,
  recurringIntervalDays: (json['recurringIntervalDays'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$MaintenanceEntryUpdateImplToJson(
  _$MaintenanceEntryUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  if (apiDateOnlyOrNull(instance.scheduledDate) case final value?)
    'scheduledDate': value,
  if (apiDateOnlyOrNull(instance.completedDate) case final value?)
    'completedDate': value,
  'cost': _numToJsonAsString(instance.cost),
  if (instance.description case final value?) 'description': value,
  'recurringIntervalDays': instance.recurringIntervalDays,
};

_$ItemDuplicateRequestImpl _$$ItemDuplicateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$ItemDuplicateRequestImpl(
  copyMaintenance: json['copyMaintenance'] as bool? ?? true,
  copyAttachments: json['copyAttachments'] as bool? ?? true,
  copyCustomFields: json['copyCustomFields'] as bool? ?? true,
  copyPrefix: json['copyPrefix'] as String?,
  nameSuffix: json['nameSuffix'] as String?,
  quantity: (json['quantity'] as num?)?.toInt(),
);

Map<String, dynamic> _$$ItemDuplicateRequestImplToJson(
  _$ItemDuplicateRequestImpl instance,
) => <String, dynamic>{
  'copyMaintenance': instance.copyMaintenance,
  'copyAttachments': instance.copyAttachments,
  'copyCustomFields': instance.copyCustomFields,
  if (instance.copyPrefix case final value?) 'copyPrefix': value,
  if (instance.nameSuffix case final value?) 'nameSuffix': value,
  if (instance.quantity case final value?) 'quantity': value,
};

_$ItemDuplicateMatchImpl _$$ItemDuplicateMatchImplFromJson(
  Map<String, dynamic> json,
) => _$ItemDuplicateMatchImpl(
  id: json['id'] as String? ?? '',
  name: json['name'] as String? ?? '',
);

Map<String, dynamic> _$$ItemDuplicateMatchImplToJson(
  _$ItemDuplicateMatchImpl instance,
) => <String, dynamic>{'id': instance.id, 'name': instance.name};

_$TemplateCreateRequestImpl _$$TemplateCreateRequestImplFromJson(
  Map<String, dynamic> json,
) => _$TemplateCreateRequestImpl(itemId: json['itemId'] as String);

Map<String, dynamic> _$$TemplateCreateRequestImplToJson(
  _$TemplateCreateRequestImpl instance,
) => <String, dynamic>{'itemId': instance.itemId};

_$ItemTemplateSummaryImpl _$$ItemTemplateSummaryImplFromJson(
  Map<String, dynamic> json,
) => _$ItemTemplateSummaryImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  usageCount: (json['usageCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$ItemTemplateSummaryImplToJson(
  _$ItemTemplateSummaryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'usageCount': instance.usageCount,
};

_$TemplateRefImpl _$$TemplateRefImplFromJson(Map<String, dynamic> json) =>
    _$TemplateRefImpl(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
    );

Map<String, dynamic> _$$TemplateRefImplToJson(_$TemplateRefImpl instance) =>
    <String, dynamic>{'id': instance.id, 'name': instance.name};

_$TemplateFieldImpl _$$TemplateFieldImplFromJson(Map<String, dynamic> json) =>
    _$TemplateFieldImpl(
      id: json['id'] as String?,
      type: json['type'] as String? ?? 'text',
      name: json['name'] as String? ?? '',
      textValue: json['textValue'] as String? ?? '',
    );

Map<String, dynamic> _$$TemplateFieldImplToJson(_$TemplateFieldImpl instance) =>
    <String, dynamic>{
      if (instance.id case final value?) 'id': value,
      'type': instance.type,
      'name': instance.name,
      'textValue': instance.textValue,
    };

_$ItemTemplateOutImpl _$$ItemTemplateOutImplFromJson(
  Map<String, dynamic> json,
) => _$ItemTemplateOutImpl(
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

Map<String, dynamic> _$$ItemTemplateOutImplToJson(
  _$ItemTemplateOutImpl instance,
) => <String, dynamic>{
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

_$TemplatesPageImpl _$$TemplatesPageImplFromJson(Map<String, dynamic> json) =>
    _$TemplatesPageImpl(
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

Map<String, dynamic> _$$TemplatesPageImplToJson(_$TemplatesPageImpl instance) =>
    <String, dynamic>{
      'items': instance.items,
      'total': instance.total,
      'page': instance.page,
      'pageSize': instance.pageSize,
    };

_$TemplateCreateBodyImpl _$$TemplateCreateBodyImplFromJson(
  Map<String, dynamic> json,
) => _$TemplateCreateBodyImpl(
  name: json['name'] as String,
  description: json['description'] as String? ?? '',
  notes: json['notes'] as String? ?? '',
  defaultQuantity: (json['defaultQuantity'] as num?)?.toInt() ?? 1,
  defaultInsured: json['defaultInsured'] as bool? ?? false,
  defaultName: json['defaultName'] as String? ?? '',
  defaultDescription: json['defaultDescription'] as String? ?? '',
  defaultManufacturer: json['defaultManufacturer'] as String? ?? '',
  defaultModelNumber: json['defaultModelNumber'] as String? ?? '',
  defaultLifetimeWarranty: json['defaultLifetimeWarranty'] as bool? ?? false,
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

Map<String, dynamic> _$$TemplateCreateBodyImplToJson(
  _$TemplateCreateBodyImpl instance,
) => <String, dynamic>{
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
  if (instance.defaultLocationId case final value?) 'defaultLocationId': value,
  'defaultTagIds': instance.defaultTagIds,
  'includeWarrantyFields': instance.includeWarrantyFields,
  'includePurchaseFields': instance.includePurchaseFields,
  'includeSoldFields': instance.includeSoldFields,
  'fields': instance.fields.map((e) => e.toJson()).toList(),
};

_$OcrReceiptResultImpl _$$OcrReceiptResultImplFromJson(
  Map<String, dynamic> json,
) => _$OcrReceiptResultImpl(
  purchasePrice: _ocrPriceFromJson(_readOcrPrice(json, 'purchasePrice')),
  vendor: json['vendor'] as String?,
  purchaseDate: _nullableDateOnlyFromJson(json['purchaseDate']),
);

Map<String, dynamic> _$$OcrReceiptResultImplToJson(
  _$OcrReceiptResultImpl instance,
) => <String, dynamic>{
  'purchasePrice': instance.purchasePrice,
  'vendor': instance.vendor,
  'purchaseDate': apiDateOnlyOrNull(instance.purchaseDate),
};

_$ItemTrashOutImpl _$$ItemTrashOutImplFromJson(Map<String, dynamic> json) =>
    _$ItemTrashOutImpl(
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

Map<String, dynamic> _$$ItemTrashOutImplToJson(_$ItemTrashOutImpl instance) =>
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

_$TrashItemsResultImpl _$$TrashItemsResultImplFromJson(
  Map<String, dynamic> json,
) => _$TrashItemsResultImpl(
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => ItemTrashOut.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ItemTrashOut>[],
  page: (json['page'] as num?)?.toInt() ?? 1,
  pageSize: (json['pageSize'] as num?)?.toInt() ?? 0,
  total: (json['total'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$$TrashItemsResultImplToJson(
  _$TrashItemsResultImpl instance,
) => <String, dynamic>{
  'items': instance.items,
  'page': instance.page,
  'pageSize': instance.pageSize,
  'total': instance.total,
};

_$BarcodeProductImpl _$$BarcodeProductImplFromJson(Map<String, dynamic> json) =>
    _$BarcodeProductImpl(
      barcode: json['barcode'] as String?,
      imageBase64: json['imageBase64'] as String?,
      imageUrl: json['imageURL'] as String?,
      manufacturer: json['manufacturer'] as String?,
      modelNumber: json['modelNumber'] as String?,
      notes: json['notes'] as String?,
      searchEngineName: json['search_engine_name'] as String?,
      item: json['item'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$BarcodeProductImplToJson(
  _$BarcodeProductImpl instance,
) => <String, dynamic>{
  'barcode': instance.barcode,
  'imageBase64': instance.imageBase64,
  'imageURL': instance.imageUrl,
  'manufacturer': instance.manufacturer,
  'modelNumber': instance.modelNumber,
  'notes': instance.notes,
  'search_engine_name': instance.searchEngineName,
  if (instance.item case final value?) 'item': value,
};

_$ActiveLendingResponseImpl _$$ActiveLendingResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ActiveLendingResponseImpl(
  count: (json['count'] as num?)?.toInt() ?? 0,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => LendingRecord.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <LendingRecord>[],
);

Map<String, dynamic> _$$ActiveLendingResponseImplToJson(
  _$ActiveLendingResponseImpl instance,
) => <String, dynamic>{'count': instance.count, 'items': instance.items};
