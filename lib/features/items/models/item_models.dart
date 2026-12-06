// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hoomi_app/core/api/api_date.dart';
import 'package:hoomi_app/core/api/app_exception.dart';

part 'item_models.freezed.dart';
part 'item_models.g.dart';

@freezed
abstract class ItemLocationSummary with _$ItemLocationSummary {
  const factory ItemLocationSummary({
    required String id,
    required String name,
  }) = _ItemLocationSummary;

  factory ItemLocationSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemLocationSummaryFromJson(json);
}

@freezed
abstract class ItemTagSummary with _$ItemTagSummary {
  const factory ItemTagSummary({
    required String id,
    required String name,
    String? color,
  }) = _ItemTagSummary;

  factory ItemTagSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemTagSummaryFromJson(json);
}

@freezed
abstract class ItemSummary with _$ItemSummary {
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
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? warrantyExpires,
    String? barcode,

    /// Row version for optimistic concurrency (`If-Match`). Null from a
    /// backend that predates versions.
    int? version,
  }) = _ItemSummary;

  factory ItemSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemSummaryFromJson(json);
}

@freezed
abstract class ItemCustomField with _$ItemCustomField {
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
abstract class ItemAttachmentThumbnail with _$ItemAttachmentThumbnail {
  const factory ItemAttachmentThumbnail({
    required String id,
    // camelCase attachment DTO (IT12). Builds before that embedded a raw
    // `ent.Attachment` (snake_case, optional `path`); cached rows may still
    // carry `mime_type`.
    @Default('') String path,
    String? title,
    @JsonKey(readValue: _readThumbnailMimeType) String? mimeType,
  }) = _ItemAttachmentThumbnail;

  factory ItemAttachmentThumbnail.fromJson(Map<String, dynamic> json) =>
      _$ItemAttachmentThumbnailFromJson(json);
}

Object? _readThumbnailMimeType(Map<dynamic, dynamic> json, String _) =>
    _readEither(json, 'mimeType', 'mime_type');

@freezed
abstract class ItemAttachment with _$ItemAttachment {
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
abstract class ItemDetail with _$ItemDetail {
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
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseTime,
    String? purchaseFrom,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? insuranceValue,
    @Default(false) bool insured,
    String? insuranceProvider,
    String? insurancePolicyNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? insuranceStartDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? insuranceEndDate,
    String? insuranceNotes,
    @Default(false) bool lifetimeWarranty,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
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
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? soldTime,
    String? soldTo,
    @JsonKey(fromJson: _nullableNumFromJson, toJson: _nullableNumToJson)
    num? soldPrice,
    String? soldNotes,
    String? barcode,

    /// Template the item was created from (TPL7); null otherwise.
    String? templateId,

    /// Row version for optimistic concurrency (`If-Match`). Null from a
    /// backend that predates versions.
    int? version,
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
abstract class ItemsPage with _$ItemsPage {
  const factory ItemsPage({
    @Default(1) int page,
    @Default(0) int pageSize,
    @Default(0) int total,
    @Default(<ItemSummary>[]) List<ItemSummary> items,
  }) = _ItemsPage;

  factory ItemsPage.fromJson(Map<String, dynamic> json) =>
      _$ItemsPageFromJson(json);
}

enum ItemsSort { newest, updated, name, valueHigh, valueLow }

extension ItemsSortX on ItemsSort {
  /// Server-side order (IT5): name is case-insensitive, unknown prices sort
  /// last, and `id` breaks ties so paging is stable. "Value" is the purchase
  /// price (the form's value field).
  String get backendOrderBy => switch (this) {
    ItemsSort.newest => 'createdAt',
    ItemsSort.updated => 'updatedAt',
    ItemsSort.name => 'name',
    ItemsSort.valueHigh => 'purchasePrice:desc',
    ItemsSort.valueLow => 'purchasePrice:asc',
  };
}

enum PhotoFilter { any, withPhoto, withoutPhoto }

@freezed
abstract class ItemsQuery with _$ItemsQuery {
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
    @Default(<String>[]) List<String> itemTypes,
    @Default(<String>[]) List<String> assignedModules,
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
    if (itemTypes.isNotEmpty) {
      query['itemTypes'] = itemTypes.join(',');
    }
    if (assignedModules.isNotEmpty) {
      query['assignedModules'] = assignedModules.join(',');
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

    query['orderBy'] = sort.backendOrderBy;

    if (parentId != null) query['parentIds'] = [parentId!];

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

  /// value `"true"` / `"false"`.
  @JsonValue('set_archived')
  setArchived,

  /// Moves the items to the trash; value ignored (needs `items:delete`).
  @JsonValue('delete')
  delete,
}

@freezed
abstract class BulkEditRequest with _$BulkEditRequest {
  const factory BulkEditRequest({
    required List<String> itemIds,
    required BulkEditAction action,
    required String value,
  }) = _BulkEditRequest;

  factory BulkEditRequest.fromJson(Map<String, dynamic> json) =>
      _$BulkEditRequestFromJson(json);
}

@freezed
abstract class BulkEditResult with _$BulkEditResult {
  const factory BulkEditResult({
    @Default(0) int updated,

    /// Ids sent; `requested - updated` matched no item of the collection.
    @Default(0) int requested,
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
abstract class ItemPathEntry with _$ItemPathEntry {
  const factory ItemPathEntry({
    required ItemPathEntryType type,
    required String id,
    required String name,
  }) = _ItemPathEntry;

  factory ItemPathEntry.fromJson(Map<String, dynamic> json) =>
      _$ItemPathEntryFromJson(json);
}

@freezed
abstract class MaintenanceEntrySummary with _$MaintenanceEntrySummary {
  const factory MaintenanceEntrySummary({
    required String id,
    required String itemId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? completedDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? scheduledDate,
    required String name,
    String? description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num cost,
    @Default(0) int recurringIntervalDays,
    String? itemName,

    /// Row version for optimistic concurrency (`If-Match`). Null from a
    /// backend that predates versions.
    int? version,
  }) = _MaintenanceEntrySummary;

  factory MaintenanceEntrySummary.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceEntrySummaryFromJson(json);
}

@freezed
abstract class MaintenancePage with _$MaintenancePage {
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
abstract class ItemCreateRequest with _$ItemCreateRequest {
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
abstract class ItemUpdateRequest with _$ItemUpdateRequest {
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
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? insuranceStartDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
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
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? warrantyExpires,
    @Default('') String warrantyDetails,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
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
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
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
    // The backend only runs its duplicate check when the name or serial
    // changed (IT8), so a rename can answer 409 [ItemDuplicateMatch]es; true
    // after the user chose "Save anyway". Offline replays always skip it.
    @Default(false) bool skipDuplicateCheck,
    @JsonKey(includeIfNull: false) String? barcode,
  }) = _ItemUpdateRequest;

  factory ItemUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$ItemUpdateRequestFromJson(json);
}

@freezed
abstract class ItemPatchRequest with _$ItemPatchRequest {
  const factory ItemPatchRequest({
    int? quantity,
    @JsonKey(includeIfNull: false) String? locationId,
    @JsonKey(includeIfNull: false) List<String>? tagIds,
  }) = _ItemPatchRequest;

  factory ItemPatchRequest.fromJson(Map<String, dynamic> json) =>
      _$ItemPatchRequestFromJson(json);
}

@freezed
abstract class ItemAttachmentUpdateRequest with _$ItemAttachmentUpdateRequest {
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
abstract class ItemMediaUploadDraft with _$ItemMediaUploadDraft {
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
abstract class LendingRecord with _$LendingRecord {
  const LendingRecord._();

  const factory LendingRecord({
    required String id,
    required String itemId,
    required String borrowerName,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? lentDate,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? expectedReturnDate,
    // Set server-side to `time.Now()` — a real timestamp, not a calendar date.
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? returnedDate,
    String? notes,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  }) = _LendingRecord;

  factory LendingRecord.fromJson(Map<String, dynamic> json) =>
      _$LendingRecordFromJson(json);

  bool get isReturned => returnedDate != null;
}

@freezed
abstract class LendingRecordCreate with _$LendingRecordCreate {
  const factory LendingRecordCreate({
    required String borrowerName,
    // Calendar dates "YYYY-MM-DD" (`types.Date`, IT10); the server defaults
    // an empty lent date to today, the app always sends one.
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _lentDateToJson)
    DateTime? lentDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? expectedReturnDate,
    @JsonKey(includeIfNull: false) String? notes,
  }) = _LendingRecordCreate;

  factory LendingRecordCreate.fromJson(Map<String, dynamic> json) =>
      _$LendingRecordCreateFromJson(json);
}

String _lentDateToJson(DateTime? value) => apiDateOnly(value ?? DateTime.now());

@freezed
abstract class LendingReturnBody with _$LendingReturnBody {
  const factory LendingReturnBody({
    @JsonKey(includeIfNull: false) String? notes,
  }) = _LendingReturnBody;

  factory LendingReturnBody.fromJson(Map<String, dynamic> json) =>
      _$LendingReturnBodyFromJson(json);
}

@freezed
abstract class ActivityLogEntry with _$ActivityLogEntry {
  const factory ActivityLogEntry({
    required String id,
    required String itemId,
    required String eventType,
    String? fieldName,
    String? oldValue,
    String? newValue,
    String? userId,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
  }) = _ActivityLogEntry;

  factory ActivityLogEntry.fromJson(Map<String, dynamic> json) =>
      _$ActivityLogEntryFromJson(json);
}

@freezed
abstract class ActivityLogPage with _$ActivityLogPage {
  const factory ActivityLogPage({
    @Default(1) int page,
    @Default(0) int pageSize,
    @Default(0) int total,
    @Default(<ActivityLogEntry>[]) List<ActivityLogEntry> items,
  }) = _ActivityLogPage;

  factory ActivityLogPage.fromJson(Map<String, dynamic> json) =>
      _$ActivityLogPageFromJson(json);
}

@freezed
abstract class ConditionEntry with _$ConditionEntry {
  const factory ConditionEntry({
    required String id,
    // Backend `repo.ConditionEntryOut` is camelCase; the snake_case fallback
    // keeps cache rows written by older builds readable.
    @JsonKey(readValue: _readConditionItemId) String? itemId,
    required String condition,
    String? notes,
    String? userId,
    String? userName,
    @JsonKey(
      readValue: _readConditionCreatedAt,
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? createdAt,
    @JsonKey(
      readValue: _readConditionUpdatedAt,
      fromJson: _nullableDateTimeFromJson,
      toJson: apiDateTimeOrNull,
    )
    DateTime? updatedAt,
  }) = _ConditionEntry;

  factory ConditionEntry.fromJson(Map<String, dynamic> json) =>
      _$ConditionEntryFromJson(json);
}

Object? _readConditionItemId(Map<dynamic, dynamic> json, String _) =>
    _readEither(json, 'itemId', 'item_id');
Object? _readConditionCreatedAt(Map<dynamic, dynamic> json, String _) =>
    _readEither(json, 'createdAt', 'created_at');
Object? _readConditionUpdatedAt(Map<dynamic, dynamic> json, String _) =>
    _readEither(json, 'updatedAt', 'updated_at');

@freezed
abstract class MaintenanceEntryCreate with _$MaintenanceEntryCreate {
  const factory MaintenanceEntryCreate({
    required String name,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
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
abstract class MaintenanceEntryUpdate with _$MaintenanceEntryUpdate {
  const factory MaintenanceEntryUpdate({
    required String name,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
      includeIfNull: false,
    )
    DateTime? scheduledDate,
    @JsonKey(
      fromJson: _nullableDateOnlyFromJson,
      toJson: apiDateOnlyOrNull,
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

/// Parses a backend timestamp. Go's zero time (`0001-01-01…`, any
/// precision/offset), `""`, and unparseable values mean "unset" → null, so one
/// odd value can never fail the whole payload.
DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value is! String) return null;
  final parsed = DateTime.tryParse(value.trim());
  if (parsed == null || parsed.year <= 1) return null;
  return parsed;
}

/// Parses a calendar-date field (`types.Date` "YYYY-MM-DD", or a `time.Time`
/// the app sent as midnight UTC) into a local date with no time part, so
/// `toLocal()`/formatting can never shift it to the previous/next day.
DateTime? _nullableDateOnlyFromJson(Object? value) {
  final parsed = _nullableDateTimeFromJson(value);
  if (parsed == null) return null;
  return DateTime(parsed.year, parsed.month, parsed.day);
}

/// Reads [key] or, for cache rows written before the key was fixed, [legacy].
Object? _readEither(Map<dynamic, dynamic> json, String key, String legacy) =>
    json.containsKey(key) ? json[key] : json[legacy];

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
abstract class ItemDuplicateRequest with _$ItemDuplicateRequest {
  const factory ItemDuplicateRequest({
    @Default(true) bool copyMaintenance,
    @Default(true) bool copyAttachments,
    @Default(true) bool copyCustomFields,
    // `repo.DuplicateOptions`: the server adds no text of its own (IT9), so
    // the copy keeps the original name unless a localized prefix/suffix is
    // sent.
    @JsonKey(includeIfNull: false) String? copyPrefix,
    @JsonKey(includeIfNull: false) String? nameSuffix,

    /// Overrides the copied quantity (e.g. 1 to reset); null keeps it.
    @JsonKey(includeIfNull: false) int? quantity,
  }) = _ItemDuplicateRequest;

  factory ItemDuplicateRequest.fromJson(Map<String, dynamic> json) =>
      _$ItemDuplicateRequestFromJson(json);
}

/// One existing item the backend flagged when a create (or a PUT sent with
/// `skipDuplicateCheck: false`) answered 409 `{"matches": [ItemSummary…]}`.
/// Name matches carry only `id` + `name`; a serial-number hit is a sentinel
/// with the nil UUID and a message as its name.
@freezed
abstract class ItemDuplicateMatch with _$ItemDuplicateMatch {
  const ItemDuplicateMatch._();

  const factory ItemDuplicateMatch({
    @Default('') String id,
    @Default('') String name,
  }) = _ItemDuplicateMatch;

  factory ItemDuplicateMatch.fromJson(Map<String, dynamic> json) =>
      _$ItemDuplicateMatchFromJson(json);

  static const _nilUuid = '00000000-0000-0000-0000-000000000000';

  /// False for the serial-number sentinel, which links to no item.
  bool get isItem => id.isNotEmpty && id != _nilUuid;

  /// The matches of a duplicate-warning 409, or null when [error] is anything
  /// else. Retry the request with `skipDuplicateCheck: true` to save anyway.
  static List<ItemDuplicateMatch>? fromError(Object error) {
    if (error is! ConflictException) return null;
    final details = error.details;
    if (details is! Map || details['matches'] is! List) return null;
    return (details['matches'] as List)
        .whereType<Map<dynamic, dynamic>>()
        .map((m) => ItemDuplicateMatch.fromJson(Map<String, dynamic>.from(m)))
        .toList(growable: false);
  }
}

@freezed
abstract class TemplateCreateRequest with _$TemplateCreateRequest {
  const factory TemplateCreateRequest({required String itemId}) =
      _TemplateCreateRequest;

  factory TemplateCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$TemplateCreateRequestFromJson(json);
}

// Phase 18: Templates (backend repo/repo_item_templates.go)

@freezed
abstract class ItemTemplateSummary with _$ItemTemplateSummary {
  const factory ItemTemplateSummary({
    required String id,
    required String name,
    String? description,
    required DateTime createdAt,
    required DateTime updatedAt,

    /// Live (not trashed) items created from this template (TPL7).
    @Default(0) int usageCount,
  }) = _ItemTemplateSummary;

  factory ItemTemplateSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemTemplateSummaryFromJson(json);
}

/// `{id, name}` of a template's default location or tag.
@freezed
abstract class TemplateRef with _$TemplateRef {
  const factory TemplateRef({required String id, @Default('') String name}) =
      _TemplateRef;

  factory TemplateRef.fromJson(Map<String, dynamic> json) =>
      _$TemplateRefFromJson(json);
}

/// A custom field copied onto every item created from the template.
@freezed
abstract class TemplateField with _$TemplateField {
  const factory TemplateField({
    @JsonKey(includeIfNull: false) String? id,
    @Default('text') String type,
    @Default('') String name,
    @Default('') String textValue,
  }) = _TemplateField;

  factory TemplateField.fromJson(Map<String, dynamic> json) =>
      _$TemplateFieldFromJson(json);
}

@freezed
abstract class ItemTemplateOut with _$ItemTemplateOut {
  @JsonSerializable(explicitToJson: true)
  const factory ItemTemplateOut({
    required String id,
    required String name,
    String? description,
    @Default('') String notes,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(1) int defaultQuantity,
    @Default(false) bool defaultInsured,
    @Default('') String defaultName,
    @Default('') String defaultDescription,
    @Default('') String defaultManufacturer,
    @Default('') String defaultModelNumber,
    @Default(false) bool defaultLifetimeWarranty,
    @Default('') String defaultWarrantyDetails,
    TemplateRef? defaultLocation,
    @Default(<TemplateRef>[]) List<TemplateRef> defaultTags,
    @Default(false) bool includeWarrantyFields,
    @Default(false) bool includePurchaseFields,
    @Default(false) bool includeSoldFields,
    @Default(<TemplateField>[]) List<TemplateField> fields,

    /// Live (not trashed) items created from this template (TPL7).
    @Default(0) int usageCount,

    /// Row version for optimistic concurrency (`If-Match`). Null from a
    /// backend that predates versions.
    int? version,
  }) = _ItemTemplateOut;

  factory ItemTemplateOut.fromJson(Map<String, dynamic> json) =>
      _$ItemTemplateOutFromJson(json);
}

@freezed
abstract class TemplatesPage with _$TemplatesPage {
  const factory TemplatesPage({
    @Default(<ItemTemplateSummary>[]) List<ItemTemplateSummary> items,
    @Default(0) int total,
    @Default(1) int page,
    @Default(25) int pageSize,
  }) = _TemplatesPage;

  factory TemplatesPage.fromJson(Map<String, dynamic> json) =>
      _$TemplatesPageFromJson(json);
}

/// Body of `POST /templates` and `PUT /templates/{id}`. The PUT replaces
/// every column (an omitted location/tag list/field is cleared), so an update
/// must always carry the whole template — build it with
/// [TemplateCreateBody.fromTemplate].
@freezed
abstract class TemplateCreateBody with _$TemplateCreateBody {
  @JsonSerializable(explicitToJson: true)
  const factory TemplateCreateBody({
    required String name,
    @Default('') String description,
    @Default('') String notes,
    @Default(1) int defaultQuantity,
    @Default(false) bool defaultInsured,
    @Default('') String defaultName,
    @Default('') String defaultDescription,
    @Default('') String defaultManufacturer,
    @Default('') String defaultModelNumber,
    @Default(false) bool defaultLifetimeWarranty,
    @Default('') String defaultWarrantyDetails,
    @JsonKey(includeIfNull: false) String? defaultLocationId,
    @Default(<String>[]) List<String> defaultTagIds,
    @Default(false) bool includeWarrantyFields,
    @Default(false) bool includePurchaseFields,
    @Default(false) bool includeSoldFields,
    @Default(<TemplateField>[]) List<TemplateField> fields,
  }) = _TemplateCreateBody;

  /// Every value of [t]; [keepFieldIds] false makes the fields new ones (for
  /// a copy) instead of updating [t]'s in place.
  factory TemplateCreateBody.fromTemplate(
    ItemTemplateOut t, {
    String? name,
    bool keepFieldIds = true,
  }) => TemplateCreateBody(
    name: name ?? t.name,
    description: t.description ?? '',
    notes: t.notes,
    defaultQuantity: t.defaultQuantity,
    defaultInsured: t.defaultInsured,
    defaultName: t.defaultName,
    defaultDescription: t.defaultDescription,
    defaultManufacturer: t.defaultManufacturer,
    defaultModelNumber: t.defaultModelNumber,
    defaultLifetimeWarranty: t.defaultLifetimeWarranty,
    defaultWarrantyDetails: t.defaultWarrantyDetails,
    defaultLocationId: t.defaultLocation?.id,
    defaultTagIds: [for (final tag in t.defaultTags) tag.id],
    includeWarrantyFields: t.includeWarrantyFields,
    includePurchaseFields: t.includePurchaseFields,
    includeSoldFields: t.includeSoldFields,
    fields: [for (final f in t.fields) keepFieldIds ? f : f.copyWith(id: null)],
  );

  factory TemplateCreateBody.fromJson(Map<String, dynamic> json) =>
      _$TemplateCreateBodyFromJson(json);
}

/// Create and update share one body (backend `ItemTemplateCreate` and
/// `ItemTemplateUpdate` are identical apart from the path id).
typedef TemplateUpdateBody = TemplateCreateBody;

// Phase 14: OCR

@freezed
abstract class OcrReceiptResult with _$OcrReceiptResult {
  const factory OcrReceiptResult({
    // Backend `services.ReceiptData` sends the amount as a number under
    // `price`; kept as text because it pre-fills the price input verbatim.
    @JsonKey(readValue: _readOcrPrice, fromJson: _ocrPriceFromJson)
    String? purchasePrice,
    String? vendor,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? purchaseDate,
  }) = _OcrReceiptResult;

  factory OcrReceiptResult.fromJson(Map<String, dynamic> json) =>
      _$OcrReceiptResultFromJson(json);
}

Object? _readOcrPrice(Map<dynamic, dynamic> json, String _) =>
    _readEither(json, 'price', 'purchasePrice');

String? _ocrPriceFromJson(Object? value) =>
    _nullableNumFromJson(value)?.toString();

// Phase 116: Trash, Barcode, Active Lending

@freezed
abstract class ItemTrashOut with _$ItemTrashOut {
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
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? warrantyExpires,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: apiDateOnlyOrNull)
    DateTime? soldTime,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? deletedAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? expiresAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
    DateTime? createdAt,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: apiDateTimeOrNull)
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
abstract class TrashItemsResult with _$TrashItemsResult {
  const factory TrashItemsResult({
    @Default(<ItemTrashOut>[]) List<ItemTrashOut> items,
    @Default(1) int page,
    @Default(0) int pageSize,
    @Default(0) int total,
  }) = _TrashItemsResult;

  factory TrashItemsResult.fromJson(Map<String, dynamic> json) =>
      _$TrashItemsResultFromJson(json);
}

@freezed
abstract class BarcodeProduct with _$BarcodeProduct {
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
abstract class ActiveLendingResponse with _$ActiveLendingResponse {
  const factory ActiveLendingResponse({
    @Default(0) int count,
    @Default(<LendingRecord>[]) List<LendingRecord> items,
  }) = _ActiveLendingResponse;

  factory ActiveLendingResponse.fromJson(Map<String, dynamic> json) =>
      _$ActiveLendingResponseFromJson(json);
}
