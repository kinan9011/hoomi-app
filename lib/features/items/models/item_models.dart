// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_models.freezed.dart';
part 'item_models.g.dart';

@freezed
class ItemLocationSummary with _$ItemLocationSummary {
  const factory ItemLocationSummary({
    required String id,
    required String name,
  }) = _ItemLocationSummary;

  factory ItemLocationSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemLocationSummaryFromJson(json);
}

@freezed
class ItemTagSummary with _$ItemTagSummary {
  const factory ItemTagSummary({
    required String id,
    required String name,
    String? color,
  }) = _ItemTagSummary;

  factory ItemTagSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemTagSummaryFromJson(json);
}

@freezed
class ItemSummary with _$ItemSummary {
  const factory ItemSummary({
    required String id,
    required String assetId,
    required String name,
    String? description,
    required int quantity,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? purchasePrice,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? insuranceValue,
    @Default(false) bool archived,
    String? itemType,
    String? condition,
    @Default(0) int lowStockThreshold,
    ItemLocationSummary? location,
    @Default(<ItemTagSummary>[]) List<ItemTagSummary> tags,
    String? imageId,
    @JsonKey(name: 'thumbnailId') String? thumbnailId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? warrantyExpires,
    String? barcode,
  }) = _ItemSummary;

  factory ItemSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemSummaryFromJson(json);
}

@freezed
class ItemCustomField with _$ItemCustomField {
  const factory ItemCustomField({
    String? id,
    required String type,
    required String name,
    @Default('') String textValue,
    @Default(0) int numberValue,
    @Default(false) bool booleanValue,
  }) = _ItemCustomField;

  factory ItemCustomField.fromJson(Map<String, dynamic> json) =>
      _$ItemCustomFieldFromJson(json);
}

@freezed
class ItemAttachmentThumbnail with _$ItemAttachmentThumbnail {
  const factory ItemAttachmentThumbnail({
    required String id,
    required String path,
    String? title,
    String? mimeType,
  }) = _ItemAttachmentThumbnail;

  factory ItemAttachmentThumbnail.fromJson(Map<String, dynamic> json) =>
      _$ItemAttachmentThumbnailFromJson(json);
}

@freezed
class ItemAttachment with _$ItemAttachment {
  const ItemAttachment._();

  const factory ItemAttachment({
    required String id,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String type,
    @Default(false) bool primary,
    required String path,
    required String title,
    String? mimeType,
    ItemAttachmentThumbnail? thumbnail,
  }) = _ItemAttachment;

  factory ItemAttachment.fromJson(Map<String, dynamic> json) =>
      _$ItemAttachmentFromJson(json);

  bool get isPhoto => type == 'photo';
}

@freezed
class ItemDetail with _$ItemDetail {
  const ItemDetail._();

  const factory ItemDetail({
    required String id,
    required String assetId,
    required String name,
    String? description,
    required int quantity,
    required DateTime createdAt,
    required DateTime updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? purchasePrice,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? purchaseTime,
    String? purchaseFrom,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? insuranceValue,
    @Default(false) bool insured,
    String? insuranceProvider,
    String? insurancePolicyNumber,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? insuranceStartDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? insuranceEndDate,
    String? insuranceNotes,
    @Default(false) bool lifetimeWarranty,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? warrantyExpires,
    String? warrantyDetails,
    String? serialNumber,
    String? modelNumber,
    String? manufacturer,
    String? itemType,
    String? condition,
    @Default(0) int lowStockThreshold,
    String? notes,
    ItemLocationSummary? location,
    @Default(<ItemTagSummary>[]) List<ItemTagSummary> tags,
    ItemSummary? parent,
    @Default(<ItemAttachment>[]) List<ItemAttachment> attachments,
    @Default(<ItemCustomField>[]) List<ItemCustomField> fields,
    @Default(false) bool archived,
    @Default(false) bool syncChildItemsLocations,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? soldTime,
    String? soldTo,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? soldPrice,
    String? soldNotes,
    String? barcode,
  }) = _ItemDetail;

  factory ItemDetail.fromJson(Map<String, dynamic> json) =>
      _$ItemDetailFromJson(json);

  List<ItemAttachment> get photos => attachments
      .where((attachment) => attachment.isPhoto)
      .toList(growable: false);

  List<ItemAttachment> get nonPhotoAttachments => attachments
      .where((attachment) => !attachment.isPhoto)
      .toList(growable: false);

  ItemAttachment? get primaryPhoto {
    for (final attachment in photos) {
      if (attachment.primary) {
        return attachment;
      }
    }
    return photos.isEmpty ? null : photos.first;
  }
}

@freezed
class ItemsPage with _$ItemsPage {
  const factory ItemsPage({
    required int page,
    required int pageSize,
    required int total,
    required List<ItemSummary> items,
  }) = _ItemsPage;

  factory ItemsPage.fromJson(Map<String, dynamic> json) =>
      _$ItemsPageFromJson(json);
}

enum ItemsSort { newest, updated, name, valueHigh, valueLow }

extension ItemsSortX on ItemsSort {
  String? get backendOrderBy => switch (this) {
    ItemsSort.newest => 'createdAt',
    ItemsSort.updated => 'updatedAt',
    ItemsSort.name || ItemsSort.valueHigh || ItemsSort.valueLow => null,
  };
}

enum PhotoFilter { any, withPhoto, withoutPhoto }

@freezed
class ItemsQuery with _$ItemsQuery {
  const ItemsQuery._();

  const factory ItemsQuery({
    @Default('') String search,
    @Default(<String>[]) List<String> locationIds,
    @Default(<String>[]) List<String> tagIds,
    @Default(false) bool includeArchived,
    @Default(PhotoFilter.any) PhotoFilter photoFilter,
    @Default(ItemsSort.newest) ItemsSort sort,
    @Default(1) int page,
    @Default(25) int pageSize,
    @JsonKey(includeIfNull: false) String? parentId,
    @Default(false) bool negateTags,
    @Default(<String>[]) List<String> customFieldFilters,
  }) = _ItemsQuery;

  Map<String, dynamic> toQueryParameters() {
    final query = <String, dynamic>{'page': page, 'pageSize': pageSize};

    final trimmedSearch = search.trim();
    if (trimmedSearch.isNotEmpty) {
      query['q'] = trimmedSearch;
    }
    if (locationIds.isNotEmpty) {
      query['locations'] = locationIds;
    }
    if (tagIds.isNotEmpty) {
      query['tags'] = tagIds;
      if (negateTags) {
        query['negateTags'] = true;
      }
    }
    if (customFieldFilters.isNotEmpty) {
      query['fields'] = customFieldFilters;
    }
    if (includeArchived) {
      query['includeArchived'] = true;
    }

    switch (photoFilter) {
      case PhotoFilter.any:
        break;
      case PhotoFilter.withPhoto:
        query['onlyWithPhoto'] = true;
      case PhotoFilter.withoutPhoto:
        query['onlyWithoutPhoto'] = true;
    }

    final orderBy = sort.backendOrderBy;
    if (orderBy != null) {
      query['orderBy'] = orderBy;
    }

    if (parentId != null) query['parentId'] = parentId!;

    return query;
  }
}

enum BulkEditAction {
  @JsonValue('set_location')
  setLocation,
  @JsonValue('add_tags')
  addTags,
  @JsonValue('remove_tags')
  removeTags,
  @JsonValue('set_field')
  setField,
}

@freezed
class BulkEditRequest with _$BulkEditRequest {
  const factory BulkEditRequest({
    required List<String> itemIds,
    required BulkEditAction action,
    required String value,
  }) = _BulkEditRequest;

  factory BulkEditRequest.fromJson(Map<String, dynamic> json) =>
      _$BulkEditRequestFromJson(json);
}

@freezed
class BulkEditResult with _$BulkEditResult {
  const factory BulkEditResult({
    @Default(0) int updated,
    @Default(<String>[]) List<String> errors,
  }) = _BulkEditResult;

  factory BulkEditResult.fromJson(Map<String, dynamic> json) =>
      _$BulkEditResultFromJson(json);
}

enum ItemPathEntryType {
  @JsonValue('location')
  location,
  @JsonValue('item')
  item,
}

@freezed
class ItemPathEntry with _$ItemPathEntry {
  const factory ItemPathEntry({
    required ItemPathEntryType type,
    required String id,
    required String name,
  }) = _ItemPathEntry;

  factory ItemPathEntry.fromJson(Map<String, dynamic> json) =>
      _$ItemPathEntryFromJson(json);
}

@freezed
class MaintenanceEntrySummary with _$MaintenanceEntrySummary {
  const factory MaintenanceEntrySummary({
    required String id,
    required String itemId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? completedDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? scheduledDate,
    required String name,
    String? description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num cost,
    @Default(0) int recurringIntervalDays,
    String? itemName,
    String? itemID,
  }) = _MaintenanceEntrySummary;

  factory MaintenanceEntrySummary.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceEntrySummaryFromJson(json);
}

@freezed
class MaintenancePage with _$MaintenancePage {
  const factory MaintenancePage({
    @Default([]) List<MaintenanceEntrySummary> items,
    @Default(0) int total,
    @Default(1) int page,
    @Default(25) int pageSize,
  }) = _MaintenancePage;

  factory MaintenancePage.fromJson(Map<String, dynamic> json) =>
      _$MaintenancePageFromJson(json);
}

@freezed
class ItemCreateRequest with _$ItemCreateRequest {
  const factory ItemCreateRequest({
    @JsonKey(includeIfNull: false) String? parentId,
    required String name,
    @Default(1) int quantity,
    @Default('') String description,
    required String locationId,
    @Default(<String>[]) List<String> tagIds,
    @Default('') String serialNumber,
    @Default('') String itemType,
    @Default('') String condition,
    @Default(false) bool skipDuplicateCheck,
    @JsonKey(includeIfNull: false) String? barcode,
  }) = _ItemCreateRequest;

  factory ItemCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$ItemCreateRequestFromJson(json);
}

@freezed
class ItemUpdateRequest with _$ItemUpdateRequest {
  @JsonSerializable(explicitToJson: true)
  const factory ItemUpdateRequest({
    @JsonKey(includeIfNull: false) String? parentId,
    @JsonKey(includeIfNull: false) String? assetId,
    required String name,
    @Default('') String description,
    @Default(1) int quantity,
    @Default(false) bool insured,
    @Default('') String insuranceProvider,
    @Default('') String insurancePolicyNumber,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
      includeIfNull: false,
    )
    DateTime? insuranceStartDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
      includeIfNull: false,
    )
    DateTime? insuranceEndDate,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    num? insuranceValue,
    @Default('') String insuranceNotes,
    @Default(false) bool archived,
    @Default(false) bool syncChildItemsLocations,
    required String locationId,
    @Default(<String>[]) List<String> tagIds,
    @Default('') String serialNumber,
    @Default('') String modelNumber,
    @Default('') String manufacturer,
    @Default(false) bool lifetimeWarranty,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
      includeIfNull: false,
    )
    DateTime? warrantyExpires,
    @Default('') String warrantyDetails,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
      includeIfNull: false,
    )
    DateTime? purchaseTime,
    @Default('') String purchaseFrom,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    num? purchasePrice,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
      includeIfNull: false,
    )
    DateTime? soldTime,
    @Default('') String soldTo,
    @JsonKey(
      fromJson: _nullableNumFromJson,
      toJson: _nullableNumToJson,
      includeIfNull: false,
    )
    num? soldPrice,
    @Default('') String soldNotes,
    @Default('') String notes,
    @Default(<ItemCustomField>[]) List<ItemCustomField> fields,
    @Default('') String itemType,
    @Default('') String condition,
    @Default(0) int lowStockThreshold,
    @Default(false) bool skipDuplicateCheck,
    @JsonKey(includeIfNull: false) String? barcode,
  }) = _ItemUpdateRequest;

  factory ItemUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$ItemUpdateRequestFromJson(json);
}

@freezed
class ItemPatchRequest with _$ItemPatchRequest {
  const factory ItemPatchRequest({
    int? quantity,
    @JsonKey(includeIfNull: false) String? locationId,
    @JsonKey(includeIfNull: false) List<String>? tagIds,
  }) = _ItemPatchRequest;

  factory ItemPatchRequest.fromJson(Map<String, dynamic> json) =>
      _$ItemPatchRequestFromJson(json);
}

@freezed
class ItemAttachmentUpdateRequest with _$ItemAttachmentUpdateRequest {
  const factory ItemAttachmentUpdateRequest({
    required String type,
    required String title,
    @Default(false) bool primary,
    @JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false) String? name,
  }) = _ItemAttachmentUpdateRequest;

  factory ItemAttachmentUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$ItemAttachmentUpdateRequestFromJson(json);
}

@freezed
class ItemMediaUploadDraft with _$ItemMediaUploadDraft {
  const factory ItemMediaUploadDraft({
    required String name,
    required String filePath,
    @Default('attachment') String type,
    @Default(false) bool primary,
    String? mimeType,
    @JsonKey(includeFromJson: false, includeToJson: false) List<int>? bytes,
    @JsonKey(includeFromJson: false, includeToJson: false) String? draftId,
  }) = _ItemMediaUploadDraft;

  factory ItemMediaUploadDraft.fromJson(Map<String, dynamic> json) =>
      _$ItemMediaUploadDraftFromJson(json);
}

@freezed
class LendingRecord with _$LendingRecord {
  const LendingRecord._();

  const factory LendingRecord({
    required String id,
    required String itemId,
    required String borrowerName,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? lentDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? expectedReturnDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? returnedDate,
    String? notes,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? createdAt,
  }) = _LendingRecord;

  factory LendingRecord.fromJson(Map<String, dynamic> json) =>
      _$LendingRecordFromJson(json);

  bool get isReturned => returnedDate != null;
}

@freezed
class LendingRecordCreate with _$LendingRecordCreate {
  const factory LendingRecordCreate({
    required String borrowerName,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
      includeIfNull: false,
    )
    DateTime? lentDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
      includeIfNull: false,
    )
    DateTime? expectedReturnDate,
    @JsonKey(includeIfNull: false) String? notes,
  }) = _LendingRecordCreate;

  factory LendingRecordCreate.fromJson(Map<String, dynamic> json) =>
      _$LendingRecordCreateFromJson(json);
}

@freezed
class LendingReturnBody with _$LendingReturnBody {
  const factory LendingReturnBody({
    @JsonKey(includeIfNull: false) String? notes,
  }) = _LendingReturnBody;

  factory LendingReturnBody.fromJson(Map<String, dynamic> json) =>
      _$LendingReturnBodyFromJson(json);
}

@freezed
class ActivityLogEntry with _$ActivityLogEntry {
  const factory ActivityLogEntry({
    required String id,
    required String itemId,
    required String eventType,
    String? fieldName,
    String? oldValue,
    String? newValue,
    String? userId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? createdAt,
  }) = _ActivityLogEntry;

  factory ActivityLogEntry.fromJson(Map<String, dynamic> json) =>
      _$ActivityLogEntryFromJson(json);
}

@freezed
class ActivityLogPage with _$ActivityLogPage {
  const factory ActivityLogPage({
    required int page,
    required int pageSize,
    required int total,
    required List<ActivityLogEntry> items,
  }) = _ActivityLogPage;

  factory ActivityLogPage.fromJson(Map<String, dynamic> json) =>
      _$ActivityLogPageFromJson(json);
}

@freezed
class ConditionEntry with _$ConditionEntry {
  const factory ConditionEntry({
    required String id,
    @JsonKey(name: 'item_id') String? itemId,
    required String condition,
    String? notes,
    String? userId,
    String? userName,
    @JsonKey(
      name: 'created_at',
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      name: 'updated_at',
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? updatedAt,
  }) = _ConditionEntry;

  factory ConditionEntry.fromJson(Map<String, dynamic> json) =>
      _$ConditionEntryFromJson(json);
}

@freezed
class MaintenanceEntryCreate with _$MaintenanceEntryCreate {
  const factory MaintenanceEntryCreate({
    required String name,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
      includeIfNull: false,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
      includeIfNull: false,
    )
    DateTime? completedDate,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)
    @Default(0)
    num cost,
    @JsonKey(includeIfNull: false) String? description,
    @Default(0) int recurringIntervalDays,
  }) = _MaintenanceEntryCreate;

  factory MaintenanceEntryCreate.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceEntryCreateFromJson(json);
}

@freezed
class MaintenanceEntryUpdate with _$MaintenanceEntryUpdate {
  const factory MaintenanceEntryUpdate({
    required String name,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
      includeIfNull: false,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
      includeIfNull: false,
    )
    DateTime? completedDate,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJsonAsString)
    @Default(0)
    num cost,
    @JsonKey(includeIfNull: false) String? description,
    @Default(0) int recurringIntervalDays,
  }) = _MaintenanceEntryUpdate;

  factory MaintenanceEntryUpdate.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceEntryUpdateFromJson(json);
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

// ponytail: helper name says "date only" but now emits full RFC3339 — rename when convenient.
String? _utcDateOnlyToJson(DateTime? value) {
  if (value == null) return null;
  return value.toUtc().toIso8601String();
}

num? _nullableNumFromJson(Object? value) {
  if (value == null) {
    return null;
  }

  if (value is num) {
    return value;
  }

  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    return num.tryParse(trimmed);
  }

  return null;
}

Object? _nullableNumToJson(num? value) => value;

num _numFromJson(Object? value) => _nullableNumFromJson(value) ?? 0;

Object _numToJson(num value) => value;

String _numToJsonAsString(num value) => value.toString();

// Phase 12: Actions

@freezed
class ItemDuplicateRequest with _$ItemDuplicateRequest {
  const factory ItemDuplicateRequest({
    @Default(true) bool copyMaintenance,
    @Default(true) bool copyAttachments,
    @Default(true) bool copyCustomFields,
    @JsonKey(includeIfNull: false) bool? copyChildren,
    @JsonKey(includeIfNull: false) String? nameSuffix,
    @JsonKey(includeIfNull: false) String? quantityBehavior,
  }) = _ItemDuplicateRequest;

  factory ItemDuplicateRequest.fromJson(Map<String, dynamic> json) =>
      _$ItemDuplicateRequestFromJson(json);
}

@freezed
class TemplateCreateRequest with _$TemplateCreateRequest {
  const factory TemplateCreateRequest({required String itemId}) =
      _TemplateCreateRequest;

  factory TemplateCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$TemplateCreateRequestFromJson(json);
}

// Phase 18: Templates

@freezed
class ItemTemplateSummary with _$ItemTemplateSummary {
  const factory ItemTemplateSummary({
    required String id,
    required String name,
    String? description,
    int? itemCount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ItemTemplateSummary;

  factory ItemTemplateSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemTemplateSummaryFromJson(json);
}

@freezed
class ItemTemplateOut with _$ItemTemplateOut {
  const factory ItemTemplateOut({
    required String id,
    required String name,
    String? description,
    int? itemCount,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ItemTemplateOut;

  factory ItemTemplateOut.fromJson(Map<String, dynamic> json) =>
      _$ItemTemplateOutFromJson(json);
}

@freezed
class TemplatesPage with _$TemplatesPage {
  const factory TemplatesPage({
    @Default(<ItemTemplateSummary>[]) List<ItemTemplateSummary> items,
    @Default(0) int total,
    @Default(1) int page,
    @Default(25) int pageSize,
  }) = _TemplatesPage;

  factory TemplatesPage.fromJson(Map<String, dynamic> json) =>
      _$TemplatesPageFromJson(json);
}

@freezed
class TemplateCreateBody with _$TemplateCreateBody {
  const factory TemplateCreateBody({
    required String name,
    @JsonKey(includeIfNull: false) String? description,
  }) = _TemplateCreateBody;

  factory TemplateCreateBody.fromJson(Map<String, dynamic> json) =>
      _$TemplateCreateBodyFromJson(json);
}

@freezed
class TemplateUpdateBody with _$TemplateUpdateBody {
  const factory TemplateUpdateBody({
    required String name,
    @JsonKey(includeIfNull: false) String? description,
  }) = _TemplateUpdateBody;

  factory TemplateUpdateBody.fromJson(Map<String, dynamic> json) =>
      _$TemplateUpdateBodyFromJson(json);
}

// Phase 14: OCR

@freezed
class OcrReceiptResult with _$OcrReceiptResult {
  const factory OcrReceiptResult({
    String? purchasePrice,
    String? vendor,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? purchaseDate,
  }) = _OcrReceiptResult;

  factory OcrReceiptResult.fromJson(Map<String, dynamic> json) =>
      _$OcrReceiptResultFromJson(json);
}

// Phase 116: Trash, Barcode, Active Lending

@freezed
class ItemTrashOut with _$ItemTrashOut {
  const factory ItemTrashOut({
    required String id,
    required String name,
    String? description,
    @Default(0) int quantity,
    String? condition,
    @Default(false) bool archived,
    String? assetId,
    String? itemType,
    @Default(false) bool insured,
    String? insuranceProvider,
    String? insurancePolicyNumber,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? insuranceValue,
    @Default(0) int lowStockThreshold,
    String? imageId,
    String? thumbnailId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? warrantyExpires,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? soldTime,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? deletedAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? expiresAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _utcDateOnlyToJson,
    )
    DateTime? updatedAt,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? purchasePrice,
    ItemLocationSummary? location,
    @Default(<ItemTagSummary>[]) List<ItemTagSummary> tags,
  }) = _ItemTrashOut;

  factory ItemTrashOut.fromJson(Map<String, dynamic> json) =>
      _$ItemTrashOutFromJson(json);
}

@freezed
class TrashItemsResult with _$TrashItemsResult {
  const factory TrashItemsResult({
    @Default(<ItemTrashOut>[]) List<ItemTrashOut> items,
  }) = _TrashItemsResult;

  factory TrashItemsResult.fromJson(Map<String, dynamic> json) =>
      _$TrashItemsResultFromJson(json);
}

@freezed
class BarcodeProduct with _$BarcodeProduct {
  const factory BarcodeProduct({
    String? barcode,
    String? imageBase64,
    @JsonKey(name: 'imageURL') String? imageUrl,
    String? manufacturer,
    String? modelNumber,
    String? notes,
    @JsonKey(name: 'search_engine_name') String? searchEngineName,
    // The nested item field matches repo.ItemCreate — modeled as raw map to
    // avoid deep duplication of ItemCreateRequest.
    @JsonKey(includeIfNull: false) Map<String, dynamic>? item,
  }) = _BarcodeProduct;

  factory BarcodeProduct.fromJson(Map<String, dynamic> json) =>
      _$BarcodeProductFromJson(json);
}

@freezed
class ActiveLendingResponse with _$ActiveLendingResponse {
  const factory ActiveLendingResponse({
    @Default(0) int count,
    @Default(<LendingRecord>[]) List<LendingRecord> items,
  }) = _ActiveLendingResponse;

  factory ActiveLendingResponse.fromJson(Map<String, dynamic> json) =>
      _$ActiveLendingResponseFromJson(json);
}
