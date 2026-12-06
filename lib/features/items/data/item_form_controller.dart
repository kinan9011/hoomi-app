import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/analytics_service.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/client_id_generator.dart';
import '../../../core/pantry/widgets/pantry_batch_form_sheet.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

enum ItemFormMode { create, edit }

enum ItemFormStatus { initial, loading, ready, submitting, success, failure }

enum ItemFormValidationError {
  requiredName,
  requiredLocation,
  requiredQuantity,
  invalidWholeNumber,
  invalidNumber,
  invalidAssetId,
  dateBeforePurchase,
  dateBeforeStart,
}

/// Fields that can carry a validation error, in on-screen order so the form
/// can scroll to the first one.
enum ItemFormField {
  name,
  quantity,
  value,
  lowStockThreshold,
  location,
  assetId,
  warrantyExpires,
  insuranceValue,
  insuranceEndDate,
  soldPrice,
  soldDate,
}

/// Parses a user-typed amount in any app locale ("12,50" in de, "١٢٫٥" in ar).
/// Returns null for blank or unparseable input.
num? parseItemFormNumber(String raw, String locale) =>
    parsePantryNumber(raw, locale);

/// Like [parseItemFormNumber] but only accepts whole numbers.
int? parseItemFormWholeNumber(String raw, String locale) {
  final value = parsePantryNumber(raw, locale);
  if (value == null || value != value.truncate()) return null;
  return value.toInt();
}

String _foldDigits(String raw) => raw.replaceAllMapped(RegExp('[٠-٩۰-۹]'), (m) {
  final c = m[0]!.codeUnitAt(0);
  return String.fromCharCode(0x30 + c - (c >= 0x06F0 ? 0x06F0 : 0x0660));
});

class ItemFormArgs {
  const ItemFormArgs.create({
    this.initialBarcode,
    this.parentId,
    this.parentName,
    this.initialLocationId,
  }) : mode = ItemFormMode.create,
       itemId = null;

  const ItemFormArgs.edit(this.itemId)
    : mode = ItemFormMode.edit,
      initialBarcode = null,
      parentId = null,
      parentName = null,
      initialLocationId = null;

  final ItemFormMode mode;
  final String? itemId;
  final String? initialBarcode;
  final String? parentId;
  final String? parentName;

  /// Pre-selected location (e.g. "Add item" on a room page).
  final String? initialLocationId;

  bool get isEdit => mode == ItemFormMode.edit;

  @override
  bool operator ==(Object other) {
    return other is ItemFormArgs &&
        other.mode == mode &&
        other.itemId == itemId &&
        other.initialBarcode == initialBarcode &&
        other.parentId == parentId &&
        other.parentName == parentName &&
        other.initialLocationId == initialLocationId;
  }

  @override
  int get hashCode => Object.hash(
    mode,
    itemId,
    initialBarcode,
    parentId,
    parentName,
    initialLocationId,
  );
}

class ItemFormValidationErrors {
  const ItemFormValidationErrors([this.byField = const {}]);

  final Map<ItemFormField, ItemFormValidationError> byField;

  ItemFormValidationError? operator [](ItemFormField field) => byField[field];

  ItemFormValidationError? get name => byField[ItemFormField.name];
  ItemFormValidationError? get locationId => byField[ItemFormField.location];
  ItemFormValidationError? get quantity => byField[ItemFormField.quantity];
  ItemFormValidationError? get value => byField[ItemFormField.value];

  bool get hasAny => byField.isNotEmpty;

  /// The first field with an error, in on-screen order.
  ItemFormField? get first {
    for (final field in ItemFormField.values) {
      if (byField.containsKey(field)) return field;
    }
    return null;
  }

  ItemFormValidationErrors without(Iterable<ItemFormField> fields) {
    final remaining = {...byField}..removeWhere((k, _) => fields.contains(k));
    return remaining.length == byField.length
        ? this
        : ItemFormValidationErrors(remaining);
  }
}

class ItemFormState {
  const ItemFormState({
    required this.args,
    required this.status,
    this.itemId,
    required this.name,
    required this.locationId,
    required this.quantityText,
    required this.valueText,
    required this.tagIds,
    required this.condition,
    required this.description,
    required this.barcode,
    required this.notes,
    required this.purchaseFrom,
    this.purchaseTime,
    required this.serialNumber,
    required this.modelNumber,
    required this.manufacturer,
    required this.itemType,
    required this.lowStockThresholdText,
    required this.insured,
    required this.insuranceProvider,
    required this.insurancePolicyNumber,
    this.insuranceStartDate,
    this.insuranceEndDate,
    required this.insuranceValueText,
    required this.insuranceNotes,
    required this.lifetimeWarranty,
    this.warrantyExpires,
    required this.warrantyDetails,
    required this.archived,
    required this.syncChildItemsLocations,
    required this.customFields,
    required this.queuedMedia,
    required this.validationErrors,
    this.savedItemId,
    this.error,
    required this.hasPartialMediaFailure,
    required this.failedMedia,
    this.parentId,
    this.parentName,
    required this.assetId,
    required this.soldTo,
    required this.soldPriceText,
    this.soldDate,
    required this.soldNotes,
    this.duplicateMatches,
    this.offlineCreateQueued = false,
    required this.queuedMediaByCategory,
    required this.savedAttachments,
    required this.uploadingDraftIds,
    this.ocrFillApplied = false,
    this.preOcrPurchasePrice,
    this.preOcrVendor,
    this.preOcrPurchaseDate,
    this.ocrSuccessResult,
    this.ocrFailed = false,
    this.ocrChangedPurchaseDate = false,
  });

  ItemFormState.initial(this.args)
    : status = ItemFormStatus.initial,
      itemId = null,
      name = '',
      locationId = args.initialLocationId ?? '',
      quantityText = args.isEdit ? '' : '1',
      valueText = '',
      tagIds = const <String>[],
      condition = '',
      description = '',
      barcode = args.initialBarcode ?? '',
      notes = '',
      purchaseFrom = '',
      purchaseTime = null,
      serialNumber = '',
      modelNumber = '',
      manufacturer = '',
      itemType = 'durable',
      lowStockThresholdText = '',
      insured = false,
      insuranceProvider = '',
      insurancePolicyNumber = '',
      insuranceStartDate = null,
      insuranceEndDate = null,
      insuranceValueText = '',
      insuranceNotes = '',
      lifetimeWarranty = false,
      warrantyExpires = null,
      warrantyDetails = '',
      archived = false,
      syncChildItemsLocations = false,
      customFields = const <ItemCustomField>[],
      queuedMedia = const <ItemMediaUploadDraft>[],
      validationErrors = const ItemFormValidationErrors(),
      savedItemId = null,
      error = null,
      hasPartialMediaFailure = false,
      failedMedia = const <ItemMediaUploadDraft>[],
      parentId = args.parentId,
      parentName = args.parentName,
      assetId = '',
      soldTo = '',
      soldPriceText = '',
      soldDate = null,
      soldNotes = '',
      duplicateMatches = null,
      offlineCreateQueued = false,
      queuedMediaByCategory = const <String, List<ItemMediaUploadDraft>>{},
      savedAttachments = const <ItemAttachment>[],
      uploadingDraftIds = const <String>{},
      ocrFillApplied = false,
      preOcrPurchasePrice = null,
      preOcrVendor = null,
      preOcrPurchaseDate = null,
      ocrSuccessResult = null,
      ocrFailed = false,
      ocrChangedPurchaseDate = false;

  final ItemFormArgs args;
  final ItemFormStatus status;
  final String? itemId;
  final String name;
  final String locationId;
  final String quantityText;
  final String valueText;
  final List<String> tagIds;
  final String condition;
  final String description;
  final String barcode;
  final String notes;
  final String purchaseFrom;
  final DateTime? purchaseTime;
  final String serialNumber;
  final String modelNumber;
  final String manufacturer;
  final String itemType;
  final String lowStockThresholdText;
  final bool insured;
  final String insuranceProvider;
  final String insurancePolicyNumber;
  final DateTime? insuranceStartDate;
  final DateTime? insuranceEndDate;
  final String insuranceValueText;
  final String insuranceNotes;
  final bool lifetimeWarranty;
  final DateTime? warrantyExpires;
  final String warrantyDetails;
  final bool archived;
  final bool syncChildItemsLocations;
  final List<ItemCustomField> customFields;
  final List<ItemMediaUploadDraft> queuedMedia;
  final ItemFormValidationErrors validationErrors;
  final String? savedItemId;
  final Object? error;
  final bool hasPartialMediaFailure;
  final List<ItemMediaUploadDraft> failedMedia;
  final String? parentId;
  final String? parentName;
  final String assetId;
  final String soldTo;
  final String soldPriceText;
  final DateTime? soldDate;
  final String soldNotes;

  /// Set when the backend rejected the save as a possible duplicate (409).
  final List<ItemDuplicateMatch>? duplicateMatches;

  /// True when a create was only queued in the offline outbox (client id):
  /// attachments and the extended fields could not be sent yet.
  final bool offlineCreateQueued;

  // Phase 14 fields
  final Map<String, List<ItemMediaUploadDraft>> queuedMediaByCategory;
  final List<ItemAttachment> savedAttachments;
  final Set<String> uploadingDraftIds;
  final bool ocrFillApplied;
  final String? preOcrPurchasePrice;
  final String? preOcrVendor;
  final DateTime? preOcrPurchaseDate;
  final OcrReceiptResult? ocrSuccessResult;

  /// Transient failure signal: set true when OCR call fails; consumer should
  /// reset to false immediately after observing via clearOcrFailed().
  final bool ocrFailed;

  /// True when OCR actually filled the purchaseDate field (was previously null
  /// before the OCR call). Used by undoOcrFill to distinguish "OCR changed it"
  /// from "OCR did not touch it" without relying on preOcrPurchaseDate nullability.
  final bool ocrChangedPurchaseDate;

  /// Derived flat list of all queued media across categories. Used for backward
  /// compat with setQueuedMedia and _uploadQueuedMedia iteration.
  List<ItemMediaUploadDraft> get queuedMediaDerived =>
      queuedMediaByCategory.values.expand((l) => l).toList();

  /// Alias for purchaseFrom — used by OCR fill/undo and test assertions.
  String get vendor => purchaseFrom;

  /// Alias for purchaseTime — used by OCR fill/undo and test assertions.
  DateTime? get purchaseDate => purchaseTime;

  bool get isCreateMode => args.mode == ItemFormMode.create;
  bool get isEditMode => args.mode == ItemFormMode.edit;

  ItemFormState copyWith({
    ItemFormStatus? status,
    String? itemId,
    String? name,
    String? locationId,
    String? quantityText,
    String? valueText,
    List<String>? tagIds,
    String? condition,
    String? description,
    String? barcode,
    String? notes,
    String? purchaseFrom,
    DateTime? purchaseTime,
    bool setPurchaseTime = false,
    String? serialNumber,
    String? modelNumber,
    String? manufacturer,
    String? itemType,
    String? lowStockThresholdText,
    bool? insured,
    String? insuranceProvider,
    String? insurancePolicyNumber,
    DateTime? insuranceStartDate,
    bool setInsuranceStartDate = false,
    DateTime? insuranceEndDate,
    bool setInsuranceEndDate = false,
    String? insuranceValueText,
    String? insuranceNotes,
    bool? lifetimeWarranty,
    DateTime? warrantyExpires,
    bool setWarrantyExpires = false,
    String? warrantyDetails,
    bool? archived,
    bool? syncChildItemsLocations,
    List<ItemCustomField>? customFields,
    List<ItemMediaUploadDraft>? queuedMedia,
    ItemFormValidationErrors? validationErrors,
    String? savedItemId,
    bool clearSavedItemId = false,
    Object? error,
    bool clearError = false,
    bool? hasPartialMediaFailure,
    List<ItemMediaUploadDraft>? failedMedia,
    String? parentId,
    bool clearParentId = false,
    String? parentName,
    bool clearParentName = false,
    String? assetId,
    String? soldTo,
    String? soldPriceText,
    DateTime? soldDate,
    bool setSoldDate = false,
    String? soldNotes,
    List<ItemDuplicateMatch>? duplicateMatches,
    bool clearDuplicateMatches = false,
    bool? offlineCreateQueued,
    Map<String, List<ItemMediaUploadDraft>>? queuedMediaByCategory,
    List<ItemAttachment>? savedAttachments,
    Set<String>? uploadingDraftIds,
    bool? ocrFillApplied,
    String? preOcrPurchasePrice,
    bool clearPreOcrPurchasePrice = false,
    String? preOcrVendor,
    bool clearPreOcrVendor = false,
    DateTime? preOcrPurchaseDate,
    bool clearPreOcrPurchaseDate = false,
    OcrReceiptResult? ocrSuccessResult,
    bool clearOcrSuccessResult = false,
    bool? ocrFailed,
    bool? ocrChangedPurchaseDate,
  }) {
    return ItemFormState(
      args: args,
      status: status ?? this.status,
      itemId: itemId ?? this.itemId,
      name: name ?? this.name,
      locationId: locationId ?? this.locationId,
      quantityText: quantityText ?? this.quantityText,
      valueText: valueText ?? this.valueText,
      tagIds: tagIds ?? this.tagIds,
      condition: condition ?? this.condition,
      description: description ?? this.description,
      barcode: barcode ?? this.barcode,
      notes: notes ?? this.notes,
      purchaseFrom: purchaseFrom ?? this.purchaseFrom,
      purchaseTime: setPurchaseTime
          ? purchaseTime
          : (purchaseTime ?? this.purchaseTime),
      serialNumber: serialNumber ?? this.serialNumber,
      modelNumber: modelNumber ?? this.modelNumber,
      manufacturer: manufacturer ?? this.manufacturer,
      itemType: itemType ?? this.itemType,
      lowStockThresholdText:
          lowStockThresholdText ?? this.lowStockThresholdText,
      insured: insured ?? this.insured,
      insuranceProvider: insuranceProvider ?? this.insuranceProvider,
      insurancePolicyNumber:
          insurancePolicyNumber ?? this.insurancePolicyNumber,
      insuranceStartDate: setInsuranceStartDate
          ? insuranceStartDate
          : (insuranceStartDate ?? this.insuranceStartDate),
      insuranceEndDate: setInsuranceEndDate
          ? insuranceEndDate
          : (insuranceEndDate ?? this.insuranceEndDate),
      insuranceValueText: insuranceValueText ?? this.insuranceValueText,
      insuranceNotes: insuranceNotes ?? this.insuranceNotes,
      lifetimeWarranty: lifetimeWarranty ?? this.lifetimeWarranty,
      warrantyExpires: setWarrantyExpires
          ? warrantyExpires
          : (warrantyExpires ?? this.warrantyExpires),
      warrantyDetails: warrantyDetails ?? this.warrantyDetails,
      archived: archived ?? this.archived,
      syncChildItemsLocations:
          syncChildItemsLocations ?? this.syncChildItemsLocations,
      customFields: customFields ?? this.customFields,
      queuedMedia: queuedMedia ?? this.queuedMedia,
      validationErrors: validationErrors ?? this.validationErrors,
      savedItemId: clearSavedItemId ? null : (savedItemId ?? this.savedItemId),
      error: clearError ? null : (error ?? this.error),
      hasPartialMediaFailure:
          hasPartialMediaFailure ?? this.hasPartialMediaFailure,
      failedMedia: failedMedia ?? this.failedMedia,
      parentId: clearParentId ? null : (parentId ?? this.parentId),
      parentName: clearParentName ? null : (parentName ?? this.parentName),
      assetId: assetId ?? this.assetId,
      soldTo: soldTo ?? this.soldTo,
      soldPriceText: soldPriceText ?? this.soldPriceText,
      soldDate: setSoldDate ? soldDate : (soldDate ?? this.soldDate),
      soldNotes: soldNotes ?? this.soldNotes,
      duplicateMatches: clearDuplicateMatches
          ? null
          : (duplicateMatches ?? this.duplicateMatches),
      offlineCreateQueued: offlineCreateQueued ?? this.offlineCreateQueued,
      queuedMediaByCategory:
          queuedMediaByCategory ?? this.queuedMediaByCategory,
      savedAttachments: savedAttachments ?? this.savedAttachments,
      uploadingDraftIds: uploadingDraftIds ?? this.uploadingDraftIds,
      ocrFillApplied: ocrFillApplied ?? this.ocrFillApplied,
      preOcrPurchasePrice: clearPreOcrPurchasePrice
          ? null
          : (preOcrPurchasePrice ?? this.preOcrPurchasePrice),
      preOcrVendor: clearPreOcrVendor
          ? null
          : (preOcrVendor ?? this.preOcrVendor),
      preOcrPurchaseDate: clearPreOcrPurchaseDate
          ? null
          : (preOcrPurchaseDate ?? this.preOcrPurchaseDate),
      ocrSuccessResult: clearOcrSuccessResult
          ? null
          : (ocrSuccessResult ?? this.ocrSuccessResult),
      ocrFailed: ocrFailed ?? this.ocrFailed,
      ocrChangedPurchaseDate:
          ocrChangedPurchaseDate ?? this.ocrChangedPurchaseDate,
    );
  }
}

final itemFormControllerProvider = StateNotifierProvider.autoDispose
    .family<ItemFormController, ItemFormState, ItemFormArgs>((ref, args) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ItemFormController(
        args: args,
        repository: ref.read(itemsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class ItemFormController extends StateNotifier<ItemFormState> {
  ItemFormController({
    required ItemFormArgs args,
    required ItemsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(ItemFormState.initial(args)) {
    _baseline = _snapshot(state);
  }

  final ItemsRepository _repository;
  final CancelToken _cancelToken;

  /// Form values as last loaded/saved; drives [hasUnsavedChanges].
  late List<Object?> _baseline;

  /// Asset ID as loaded; only a value the user typed is validated.
  String _loadedAssetId = '';

  /// Locale used to parse numbers typed in the form; set by [save].
  String _locale = 'en';

  /// A sub-item opened from a route only knows its parent's id: fetch the
  /// name for the "Sub-item of" banner. Best effort; the id stays usable.
  Future<void> _loadParentName() async {
    final parentId = state.args.parentId;
    if (parentId == null || (state.parentName?.isNotEmpty ?? false)) return;
    try {
      final parent = await _repository.fetchItem(
        parentId,
        cancelToken: _cancelToken,
      );
      if (mounted) state = state.copyWith(parentName: parent.name);
    } catch (e) {
      printLog('[ItemFormController] parent name lookup failed: $e');
    }
  }

  Future<void> load() async {
    if (!state.isEditMode || state.args.itemId == null) {
      state = state.copyWith(status: ItemFormStatus.ready, clearError: true);
      await _loadParentName();
      return;
    }

    state = state.copyWith(status: ItemFormStatus.loading, clearError: true);

    try {
      final detail = await _repository.fetchItem(
        state.args.itemId!,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = _stateFromDetail(detail);
      _loadedAssetId = state.assetId;
      _baseline = _snapshot(state);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[ItemFormController] load failed');
      state = state.copyWith(status: ItemFormStatus.failure, error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ItemFormController] load failed');
      state = state.copyWith(status: ItemFormStatus.failure, error: error);
    }
  }

  void updateForm({
    String? name,
    String? locationId,
    String? quantityText,
    String? valueText,
    List<String>? tagIds,
    String? condition,
    String? description,
    String? barcode,
    String? notes,
    String? purchaseFrom,
    DateTime? purchaseTime,
    bool setPurchaseTime = false,
    String? serialNumber,
    String? modelNumber,
    String? manufacturer,
    String? itemType,
    String? lowStockThresholdText,
    bool? insured,
    String? insuranceProvider,
    String? insurancePolicyNumber,
    DateTime? insuranceStartDate,
    bool setInsuranceStartDate = false,
    DateTime? insuranceEndDate,
    bool setInsuranceEndDate = false,
    String? insuranceValueText,
    String? insuranceNotes,
    bool? lifetimeWarranty,
    DateTime? warrantyExpires,
    bool setWarrantyExpires = false,
    String? warrantyDetails,
    bool? archived,
    bool? syncChildItemsLocations,
    List<ItemCustomField>? customFields,
    String? parentId,
    bool clearParentId = false,
    String? parentName,
    bool clearParentName = false,
    String? assetId,
    String? soldTo,
    String? soldPriceText,
    DateTime? soldDate,
    bool setSoldDate = false,
    String? soldNotes,
  }) {
    state = state.copyWith(
      name: name,
      locationId: locationId,
      quantityText: quantityText,
      valueText: valueText,
      tagIds: tagIds,
      condition: condition,
      description: description,
      barcode: barcode,
      notes: notes,
      purchaseFrom: purchaseFrom,
      purchaseTime: purchaseTime,
      setPurchaseTime: setPurchaseTime,
      serialNumber: serialNumber,
      modelNumber: modelNumber,
      manufacturer: manufacturer,
      itemType: itemType,
      lowStockThresholdText: lowStockThresholdText,
      insured: insured,
      insuranceProvider: insuranceProvider,
      insurancePolicyNumber: insurancePolicyNumber,
      insuranceStartDate: insuranceStartDate,
      setInsuranceStartDate: setInsuranceStartDate,
      insuranceEndDate: insuranceEndDate,
      setInsuranceEndDate: setInsuranceEndDate,
      insuranceValueText: insuranceValueText,
      insuranceNotes: insuranceNotes,
      lifetimeWarranty: lifetimeWarranty,
      warrantyExpires: warrantyExpires,
      setWarrantyExpires: setWarrantyExpires,
      warrantyDetails: warrantyDetails,
      archived: archived,
      syncChildItemsLocations: syncChildItemsLocations,
      customFields: customFields,
      parentId: parentId,
      clearParentId: clearParentId,
      parentName: parentName,
      clearParentName: clearParentName,
      assetId: assetId,
      soldTo: soldTo,
      soldPriceText: soldPriceText,
      soldDate: soldDate,
      setSoldDate: setSoldDate,
      soldNotes: soldNotes,
      validationErrors: state.validationErrors.without([
        if (name != null) ItemFormField.name,
        if (locationId != null) ItemFormField.location,
        if (quantityText != null) ItemFormField.quantity,
        if (valueText != null) ItemFormField.value,
        if (lowStockThresholdText != null || itemType != null)
          ItemFormField.lowStockThreshold,
        if (assetId != null) ItemFormField.assetId,
        if (insuranceValueText != null) ItemFormField.insuranceValue,
        if (soldPriceText != null) ItemFormField.soldPrice,
        if (setPurchaseTime || setWarrantyExpires || lifetimeWarranty != null)
          ItemFormField.warrantyExpires,
        if (setPurchaseTime || setSoldDate) ItemFormField.soldDate,
        if (setInsuranceStartDate || setInsuranceEndDate)
          ItemFormField.insuranceEndDate,
      ]),
      clearError: true,
      clearDuplicateMatches: true,
      hasPartialMediaFailure: false,
      failedMedia: const <ItemMediaUploadDraft>[],
    );
  }

  void setQueuedMedia(List<ItemMediaUploadDraft> drafts) {
    state = state.copyWith(
      queuedMedia: drafts,
      hasPartialMediaFailure: false,
      failedMedia: const <ItemMediaUploadDraft>[],
    );
  }

  // --- Phase 14 methods ---

  /// ATT-01: Append a draft to the given category, assigning draftId if absent.
  void addQueuedMedia(String category, ItemMediaUploadDraft draft) {
    final withId = draft.draftId == null
        ? draft.copyWith(
            draftId: DateTime.now().microsecondsSinceEpoch.toString(),
          )
        : draft;
    final current = Map<String, List<ItemMediaUploadDraft>>.from(
      state.queuedMediaByCategory,
    );
    current[category] = List<ItemMediaUploadDraft>.from(
      current[category] ?? const <ItemMediaUploadDraft>[],
    )..add(withId);
    state = state.copyWith(queuedMediaByCategory: current);
  }

  /// ATT-02: Remove a draft by draftId from the given category list.
  void removeQueuedMedia(String category, String draftId) {
    final current = Map<String, List<ItemMediaUploadDraft>>.from(
      state.queuedMediaByCategory,
    );
    final list = current[category];
    if (list == null) return;
    current[category] = list.where((d) => d.draftId != draftId).toList();
    state = state.copyWith(queuedMediaByCategory: current);
  }

  /// ATT-03: Reorder photo category list only; other categories unchanged.
  /// Uses direct insert-at-newIndex semantics (item is removed first, then
  /// inserted at the target index, which may now be at the end of the list).
  void reorderQueuedPhotos(int oldIndex, int newIndex) {
    final photos = List<ItemMediaUploadDraft>.from(
      state.queuedMediaByCategory['photo'] ?? const <ItemMediaUploadDraft>[],
    );
    if (oldIndex < 0 || oldIndex >= photos.length) return;
    final item = photos.removeAt(oldIndex);
    photos.insert(newIndex.clamp(0, photos.length), item);
    final current = Map<String, List<ItemMediaUploadDraft>>.from(
      state.queuedMediaByCategory,
    );
    current['photo'] = photos;
    state = state.copyWith(queuedMediaByCategory: current);
  }

  /// Rename a queued draft by draftId within its category.
  void renameQueuedMedia(String category, String draftId, String newTitle) {
    final current = Map<String, List<ItemMediaUploadDraft>>.from(
      state.queuedMediaByCategory,
    );
    final list = current[category];
    if (list == null) return;
    current[category] = list
        .map((d) => d.draftId == draftId ? d.copyWith(name: newTitle) : d)
        .toList();
    state = state.copyWith(queuedMediaByCategory: current);
  }

  /// Rename a saved attachment via the repository.
  Future<void> renameSavedAttachment(
    String itemId,
    String attachmentId,
    String newTitle,
  ) async {
    // Use nullable lookup to avoid throwing StateError into an uncaught Future.
    final att = state.savedAttachments.cast<ItemAttachment?>().firstWhere(
      (a) => a?.id == attachmentId,
      orElse: () => null,
    );
    if (att == null) return;
    final detail = await _repository.updateAttachment(
      itemId,
      attachmentId,
      ItemAttachmentUpdateRequest(type: att.type, title: newTitle),
      cancelToken: _cancelToken,
    );
    if (!mounted) return;
    // updateAttachment returns the updated ItemDetail; extract updated attachment
    final updatedAtt = detail.attachments.firstWhere(
      (a) => a.id == attachmentId,
      orElse: () => att.copyWith(title: newTitle),
    );
    final list = state.savedAttachments
        .map<ItemAttachment>((a) => a.id == attachmentId ? updatedAtt : a)
        .toList();
    state = state.copyWith(savedAttachments: list);
  }

  /// ATT-07: Delete a saved attachment. Uses itemId from state when only
  /// attachmentId is provided (edit-mode shorthand).
  Future<void> deleteSavedAttachment(String attachmentId) async {
    final itemId = state.itemId ?? state.args.itemId;
    if (itemId == null) return;
    final list = state.savedAttachments;
    final index = list.indexWhere((a) => a.id == attachmentId);
    if (index < 0) return;
    await _repository.deleteAttachment(
      itemId,
      attachmentId,
      cancelToken: _cancelToken,
    );
    if (!mounted) return;
    final updated = List<ItemAttachment>.from(list)..removeAt(index);
    state = state.copyWith(savedAttachments: updated);
  }

  /// ATT-05 / ATT-06: Call OCR on a receipt attachment. Auto-fills empty
  /// purchasePrice/vendor/purchaseDate fields and stores pre-fill snapshots.
  Future<void> _ocrReceiptSilent(String itemId, String attachmentId) async {
    try {
      final result = await _repository.ocrReceipt(
        itemId,
        attachmentId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;

      // purchasePrice: always overwrite if OCR has a value (receipt is authoritative)
      // vendor/purchaseDate: only fill if currently empty (T-14-04 guard)
      String? newValueText = state.valueText;
      String? newPurchaseFrom = state.purchaseFrom;
      DateTime? newPurchaseTime = state.purchaseTime;
      String? snapshotPrice;
      String? snapshotVendor;
      DateTime? snapshotDate;

      if (result.purchasePrice != null) {
        snapshotPrice = state.valueText;
        newValueText = result.purchasePrice;
      }
      if (state.purchaseFrom.isEmpty && result.vendor != null) {
        snapshotVendor = state.purchaseFrom; // empty string as snapshot
        newPurchaseFrom = result.vendor;
      }
      bool changedDate = false;
      if (state.purchaseTime == null && result.purchaseDate != null) {
        snapshotDate = state.purchaseTime; // null as snapshot
        newPurchaseTime = result.purchaseDate;
        changedDate = true;
      }

      state = state.copyWith(
        valueText: newValueText,
        purchaseFrom: newPurchaseFrom,
        purchaseTime: newPurchaseTime,
        setPurchaseTime: newPurchaseTime != state.purchaseTime,
        ocrFillApplied: true,
        preOcrPurchasePrice: snapshotPrice,
        preOcrVendor: snapshotVendor,
        preOcrPurchaseDate: snapshotDate,
        ocrSuccessResult: result,
        ocrChangedPurchaseDate: changedDate,
      );
    } catch (e) {
      printLog('[ItemFormController] _ocrReceiptSilent: $e');
      if (!mounted) return;
      // Signal failure — UI listens for ocrFailed to show a toast.
      state = state.copyWith(clearOcrSuccessResult: true, ocrFailed: true);
    }
  }

  /// Public wrapper for OCR on a receipt attachment.
  Future<void> ocrReceipt(String itemId, String attachmentId) =>
      _ocrReceiptSilent(itemId, attachmentId);

  /// ATT-06: Restore pre-OCR snapshots and set ocrFillApplied = false.
  void undoOcrFill() {
    // Only restore purchaseTime when OCR actually changed it (i.e. the field
    // was null before OCR ran). Using the boolean flag avoids the ambiguity of
    // null meaning "no snapshot taken" vs "snapshot was null".
    state = state.copyWith(
      valueText: state.preOcrPurchasePrice ?? state.valueText,
      purchaseFrom: state.preOcrVendor ?? state.purchaseFrom,
      purchaseTime: state.ocrChangedPurchaseDate
          ? state.preOcrPurchaseDate
          : state.purchaseTime,
      setPurchaseTime: state.ocrChangedPurchaseDate,
      ocrFillApplied: false,
      ocrChangedPurchaseDate: false,
      clearPreOcrPurchasePrice: true,
      clearPreOcrVendor: true,
      clearPreOcrPurchaseDate: true,
      clearOcrSuccessResult: true,
    );
  }

  /// Clear the OCR success result (dismiss banner without undoing fill).
  void clearOcrResult() {
    state = state.copyWith(clearOcrSuccessResult: true);
  }

  /// Reset the transient OCR failure signal after the UI has consumed it.
  void clearOcrFailed() {
    state = state.copyWith(ocrFailed: false);
  }

  // --- End Phase 14 methods ---

  void setDraftPrimary(String draftName) {
    final nextDrafts = <ItemMediaUploadDraft>[];
    for (final draft in state.queuedMedia) {
      if (draft.type != 'photo') {
        nextDrafts.add(draft);
        continue;
      }

      nextDrafts.add(draft.copyWith(primary: draft.name == draftName));
    }

    state = state.copyWith(queuedMedia: nextDrafts);
  }

  /// True when the user changed anything since the form was loaded, or has
  /// attachments queued that were not uploaded yet.
  bool get hasUnsavedChanges =>
      !listEquals(_snapshot(state), _baseline) ||
      state.queuedMediaDerived.isNotEmpty ||
      state.queuedMedia.isNotEmpty;

  List<Object?> _snapshot(ItemFormState s) => [
    s.name,
    s.locationId,
    s.quantityText,
    s.valueText,
    s.tagIds.join(','),
    s.condition,
    s.description,
    s.barcode,
    s.notes,
    s.purchaseFrom,
    s.purchaseTime,
    s.serialNumber,
    s.modelNumber,
    s.manufacturer,
    s.itemType,
    s.lowStockThresholdText,
    s.insured,
    s.insuranceProvider,
    s.insurancePolicyNumber,
    s.insuranceStartDate,
    s.insuranceEndDate,
    s.insuranceValueText,
    s.insuranceNotes,
    s.lifetimeWarranty,
    s.warrantyExpires,
    s.warrantyDetails,
    s.archived,
    s.syncChildItemsLocations,
    s.customFields.length,
    ...s.customFields,
    s.parentId,
    s.assetId,
    s.soldTo,
    s.soldPriceText,
    s.soldDate,
    s.soldNotes,
  ];

  /// Validates and saves. [locale] is the UI locale used to parse typed
  /// numbers ("12,50" in de). [skipDuplicateCheck] is set when the user
  /// confirmed a 409 duplicate warning (create, or an edit that renamed).
  Future<void> save({
    String locale = 'en',
    bool skipDuplicateCheck = false,
  }) async {
    // Double-submit guard: a second tap / Ctrl+S while a save is in flight
    // must not create a second item.
    if (state.status == ItemFormStatus.submitting) return;
    _locale = locale;

    final validationErrors = _validate();
    if (validationErrors.hasAny) {
      state = state.copyWith(
        validationErrors: validationErrors,
        clearDuplicateMatches: true,
      );
      return;
    }

    state = state.copyWith(
      status: ItemFormStatus.submitting,
      validationErrors: const ItemFormValidationErrors(),
      clearError: true,
      clearSavedItemId: true,
      clearDuplicateMatches: true,
      hasPartialMediaFailure: false,
      failedMedia: const <ItemMediaUploadDraft>[],
    );

    try {
      // A create whose POST already succeeded (and a later step failed) has
      // its server id in state.itemId: a retry must update that item rather
      // than create a duplicate.
      final isCreate = state.isCreateMode && state.itemId == null;
      final savedItemId = isCreate
          ? await _createThenUpload(skipDuplicateCheck)
          : await _updateThenUpload(skipDuplicateCheck);
      if (!mounted) return;

      if (isCreate) {
        AnalyticsService.instance.logEvent('item_create');
      }

      _baseline = _snapshot(state);
      state = state.copyWith(
        status: ItemFormStatus.success,
        savedItemId: savedItemId,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ItemFormController] save failed');
      state = state.copyWith(
        status: ItemFormStatus.failure,
        error: error,
        duplicateMatches: ItemDuplicateMatch.fromError(error),
      );
    }
  }

  Future<String> _createThenUpload(bool skipDuplicateCheck) async {
    // No cancel token: a create must not be aborted half-way because the
    // user navigated away (the POST is not idempotent).
    final ItemSummary created;
    try {
      created = await _repository.createItem(
        ItemCreateRequest(
          name: state.name.trim(),
          quantity: _parseInt(state.quantityText) ?? 0,
          description: state.description.trim(),
          locationId: state.locationId.trim(),
          tagIds: state.tagIds,
          serialNumber: state.serialNumber.trim(),
          itemType: _normalizeItemType(state.itemType),
          condition: _normalizeCondition(state.condition),
          barcode: state.barcode.trim().isEmpty ? null : state.barcode.trim(),
          parentId: state.parentId,
          skipDuplicateCheck: skipDuplicateCheck,
        ),
      );
    } on QueuedOfflineException catch (e) {
      // Never-sent create parked in the outbox: saved, will sync. There is
      // no id to attach files / extended fields to yet.
      if (mounted) {
        state = state.copyWith(offlineCreateQueued: true, error: e);
      }
      return '';
    }
    if (!mounted) return created.id;

    // The offline outbox handed back a placeholder (client id): the server
    // row does not exist yet, so attachments and the PUT with the extended
    // fields cannot target it. Report it instead of failing on a bogus id.
    if (ClientIdGenerator.isClientId(created.id)) {
      state = state.copyWith(
        itemId: created.id,
        offlineCreateQueued: true,
        error: const QueuedOfflineException(),
      );
      return created.id;
    }

    state = state.copyWith(itemId: created.id);

    // Upload media (including OCR receipt scan) first so the OCR-detected
    // purchase price/vendor/date land in `state` BEFORE the PUT body is built.
    await _uploadQueuedMedia(created.id);

    // Same name as the POST, so the server skips its duplicate check.
    return _putItem(
      created.id,
      _buildUpdateRequest(createdAssetId: created.assetId),
    );
  }

  Future<String> _updateThenUpload(bool skipDuplicateCheck) async {
    final itemId = state.itemId ?? state.args.itemId;
    if (itemId == null) {
      throw StateError('Edit mode requires an item ID.');
    }

    // Upload media first so OCR auto-fill mutates state before the PUT body
    // is built; otherwise OCR-derived values would be silently dropped on save.
    await _uploadQueuedMedia(itemId);

    return _putItem(
      itemId,
      _buildUpdateRequest(skipDuplicateCheck: skipDuplicateCheck),
    );
  }

  /// PUTs [request] and returns the saved item's id. A write that was queued
  /// in the offline outbox counts as saved: the [QueuedOfflineException] is
  /// kept on `state.error` (alongside the success status set by [save]) so the
  /// UI can tell the user it will sync later.
  Future<String> _putItem(String itemId, ItemUpdateRequest request) async {
    try {
      final updated = await _repository.updateItem(itemId, request);
      return updated.id.isEmpty ? itemId : updated.id;
    } on QueuedOfflineException catch (e) {
      if (mounted) state = state.copyWith(error: e);
      return itemId;
    }
  }

  ItemUpdateRequest _buildUpdateRequest({
    String? createdAssetId,
    bool skipDuplicateCheck = false,
  }) {
    final typedAssetId = _foldDigits(state.assetId.trim());
    final assetId = typedAssetId.isNotEmpty
        ? typedAssetId
        : (createdAssetId?.isNotEmpty ?? false)
        ? createdAssetId
        : null;
    final consumable = _normalizeItemType(state.itemType) == 'consumable';
    return ItemUpdateRequest(
      // The server checks only a changed name/serial (IT8): a rename may
      // answer 409 with matches, then "Save anyway" retries with true.
      skipDuplicateCheck: skipDuplicateCheck,
      assetId: assetId,
      parentId: state.parentId,
      name: state.name.trim(),
      description: state.description.trim(),
      quantity: _parseInt(state.quantityText) ?? 0,
      insured: state.insured,
      insuranceProvider: state.insuranceProvider.trim(),
      insurancePolicyNumber: state.insurancePolicyNumber.trim(),
      insuranceStartDate: state.insuranceStartDate,
      insuranceEndDate: state.insuranceEndDate,
      insuranceValue: _parseNum(state.insuranceValueText),
      insuranceNotes: state.insuranceNotes.trim(),
      archived: state.archived,
      syncChildItemsLocations: state.syncChildItemsLocations,
      locationId: state.locationId.trim(),
      tagIds: state.tagIds,
      serialNumber: state.serialNumber.trim(),
      modelNumber: state.modelNumber.trim(),
      manufacturer: state.manufacturer.trim(),
      lifetimeWarranty: state.lifetimeWarranty,
      // An expiry hidden behind "lifetime warranty" must not be persisted.
      warrantyExpires: state.lifetimeWarranty ? null : state.warrantyExpires,
      warrantyDetails: state.warrantyDetails.trim(),
      purchaseTime: state.purchaseTime,
      purchaseFrom: state.purchaseFrom.trim(),
      purchasePrice: _parseNum(state.valueText),
      notes: state.notes.trim(),
      fields: state.customFields,
      itemType: _normalizeItemType(state.itemType),
      condition: _normalizeCondition(state.condition),
      lowStockThreshold: consumable
          ? _parseInt(state.lowStockThresholdText) ?? 0
          : 0,
      // PUT: omitted/null keeps the stored barcode, "" clears it — always
      // send the field so clearing it in the form sticks.
      barcode: state.barcode.trim(),
      soldTo: state.soldTo.trim(),
      soldPrice: _parseNum(state.soldPriceText),
      soldTime: state.soldDate,
      soldNotes: state.soldNotes.trim(),
    );
  }

  Future<void> _uploadQueuedMedia(String itemId) async {
    // Use queuedMediaDerived (flat list from per-category map) when present;
    // fall back to the legacy queuedMedia list for backward compat.
    final allDrafts = state.queuedMediaDerived.isNotEmpty
        ? state.queuedMediaDerived
        : state.queuedMedia;
    if (allDrafts.isEmpty) {
      return;
    }

    final failed = <ItemMediaUploadDraft>[];
    final uploaded = <ItemMediaUploadDraft>[];
    final drafts = _resolvePrimaryDrafts(allDrafts);

    for (var i = 0; i < drafts.length; i++) {
      if (!mounted) return;
      final draft = drafts[i];
      // Emit uploadingDraftIds for per-draft progress
      if (draft.draftId != null) {
        state = state.copyWith(
          uploadingDraftIds: {...state.uploadingDraftIds, draft.draftId!},
        );
      }
      try {
        final detail = await _repository.uploadAttachment(
          itemId,
          draft,
          cancelToken: _cancelToken,
        );
        if (!mounted) return;
        uploaded.add(allDrafts[i]);
        // Refresh saved attachments so the UI reflects the just-uploaded
        // file without needing to leave and re-enter the form.
        state = state.copyWith(savedAttachments: detail.attachments);
        // After successful receipt upload, trigger OCR silently
        if (draft.type == 'receipt') {
          final uploadedAtt = detail.attachments
              .where((a) => a.type == 'receipt')
              .lastOrNull;
          if (uploadedAtt != null) {
            await _ocrReceiptSilent(itemId, uploadedAtt.id);
          }
        }
      } catch (e) {
        printLog('[ItemFormController] _uploadQueuedMedia: $e');
        failed.add(draft);
      } finally {
        if (draft.draftId != null && mounted) {
          state = state.copyWith(
            uploadingDraftIds: Set<String>.from(state.uploadingDraftIds)
              ..remove(draft.draftId),
          );
        }
      }
    }
    if (!mounted) return;

    // Drop what reached the server so a retry only re-sends the failures.
    if (uploaded.isNotEmpty) {
      bool wasUploaded(ItemMediaUploadDraft d) => uploaded.any(
        (u) => u.draftId != null ? u.draftId == d.draftId : identical(u, d),
      );
      state = state.copyWith(
        queuedMediaByCategory: {
          for (final entry in state.queuedMediaByCategory.entries)
            entry.key: entry.value.where((d) => !wasUploaded(d)).toList(),
        },
        queuedMedia: state.queuedMedia.where((d) => !wasUploaded(d)).toList(),
      );
    }

    if (failed.isNotEmpty) {
      state = state.copyWith(
        hasPartialMediaFailure: true,
        failedMedia: failed,
        savedItemId: itemId,
      );
    }
  }

  List<ItemMediaUploadDraft> _resolvePrimaryDrafts(
    List<ItemMediaUploadDraft> drafts,
  ) {
    // Never steal the cover from a photo the item already has.
    final hasPrimaryPhoto =
        drafts.any((draft) => draft.type == 'photo' && draft.primary) ||
        state.savedAttachments.any((a) => a.isPhoto && a.primary);
    if (hasPrimaryPhoto) {
      return drafts;
    }

    var promoted = false;
    return drafts
        .map((draft) {
          if (draft.type != 'photo' || promoted) {
            return draft;
          }

          promoted = true;
          return draft.copyWith(primary: true);
        })
        .toList(growable: false);
  }

  ItemFormValidationErrors _validate() {
    final errors = <ItemFormField, ItemFormValidationError>{};

    if (state.name.trim().isEmpty) {
      errors[ItemFormField.name] = ItemFormValidationError.requiredName;
    }

    if (state.quantityText.trim().isEmpty) {
      errors[ItemFormField.quantity] = ItemFormValidationError.requiredQuantity;
    } else if ((_parseInt(state.quantityText) ?? -1) < 0) {
      errors[ItemFormField.quantity] =
          ItemFormValidationError.invalidWholeNumber;
    }

    void checkAmount(ItemFormField field, String text) {
      if (text.trim().isEmpty) return;
      final value = _parseNum(text);
      if (value == null || value < 0) {
        errors[field] = ItemFormValidationError.invalidNumber;
      }
    }

    checkAmount(ItemFormField.value, state.valueText);

    if (_normalizeItemType(state.itemType) == 'consumable' &&
        state.lowStockThresholdText.trim().isNotEmpty &&
        (_parseInt(state.lowStockThresholdText) ?? -1) < 0) {
      errors[ItemFormField.lowStockThreshold] =
          ItemFormValidationError.invalidWholeNumber;
    }

    if (state.locationId.trim().isEmpty) {
      errors[ItemFormField.location] = ItemFormValidationError.requiredLocation;
    }

    // Backend parses asset IDs as digits with optional dashes (000-123).
    final assetId = _foldDigits(state.assetId.trim());
    if (assetId.isNotEmpty &&
        state.assetId != _loadedAssetId &&
        !RegExp(r'^[0-9-]*[0-9][0-9-]*$').hasMatch(assetId)) {
      errors[ItemFormField.assetId] = ItemFormValidationError.invalidAssetId;
    }

    final purchase = state.purchaseTime;
    bool before(DateTime? date, DateTime? reference) =>
        date != null &&
        reference != null &&
        DateTime(
          date.year,
          date.month,
          date.day,
        ).isBefore(DateTime(reference.year, reference.month, reference.day));

    if (!state.lifetimeWarranty && before(state.warrantyExpires, purchase)) {
      errors[ItemFormField.warrantyExpires] =
          ItemFormValidationError.dateBeforePurchase;
    }
    checkAmount(ItemFormField.insuranceValue, state.insuranceValueText);
    if (before(state.insuranceEndDate, state.insuranceStartDate)) {
      errors[ItemFormField.insuranceEndDate] =
          ItemFormValidationError.dateBeforeStart;
    }
    checkAmount(ItemFormField.soldPrice, state.soldPriceText);
    if (before(state.soldDate, purchase)) {
      errors[ItemFormField.soldDate] =
          ItemFormValidationError.dateBeforePurchase;
    }

    return ItemFormValidationErrors(errors);
  }

  int? _parseInt(String value) => parseItemFormWholeNumber(value, _locale);

  num? _parseNum(String value) => parseItemFormNumber(value, _locale);

  String _normalizeItemType(String? value) {
    return value?.trim() == 'consumable' ? 'consumable' : 'durable';
  }

  // Backend stores condition as a lowercase enum string ('new'|'good'|'fair'|
  // 'poor'). Form segment values are normalized to lowercase on save, and any
  // value loaded from the backend is normalized to the same lowercase form so
  // the SegmentedButton can match it on initial render.
  static const _allowedConditions = {'new', 'good', 'fair', 'poor'};

  String _normalizeCondition(String? value) {
    if (value == null) return '';
    final lower = value.trim().toLowerCase();
    if (lower.isEmpty) return '';
    return _allowedConditions.contains(lower) ? lower : value.trim();
  }

  /// The backend stores "no price" as 0, so show it as an empty field.
  /// Prices are nullable (IT15): null = unknown (empty field), 0 is a real
  /// zero and stays visible.
  static String _amountText(num? value) => value?.toString() ?? '';

  ItemFormState _stateFromDetail(ItemDetail detail) {
    return state.copyWith(
      status: ItemFormStatus.ready,
      itemId: detail.id,
      name: detail.name,
      locationId: detail.location?.id ?? '',
      quantityText: detail.quantity.toString(),
      valueText: _amountText(detail.purchasePrice),
      tagIds: detail.tags.map((tag) => tag.id).toList(growable: false),
      condition: _normalizeCondition(detail.condition),
      description: detail.description ?? '',
      barcode: detail.barcode ?? '',
      notes: detail.notes ?? '',
      purchaseFrom: detail.purchaseFrom ?? '',
      purchaseTime: detail.purchaseTime,
      setPurchaseTime: true,
      serialNumber: detail.serialNumber ?? '',
      modelNumber: detail.modelNumber ?? '',
      manufacturer: detail.manufacturer ?? '',
      itemType: _normalizeItemType(detail.itemType),
      lowStockThresholdText: detail.lowStockThreshold == 0
          ? ''
          : detail.lowStockThreshold.toString(),
      insured: detail.insured,
      insuranceProvider: detail.insuranceProvider ?? '',
      insurancePolicyNumber: detail.insurancePolicyNumber ?? '',
      insuranceStartDate: detail.insuranceStartDate,
      setInsuranceStartDate: true,
      insuranceEndDate: detail.insuranceEndDate,
      setInsuranceEndDate: true,
      insuranceValueText: _amountText(detail.insuranceValue),
      insuranceNotes: detail.insuranceNotes ?? '',
      lifetimeWarranty: detail.lifetimeWarranty,
      warrantyExpires: detail.warrantyExpires,
      setWarrantyExpires: true,
      warrantyDetails: detail.warrantyDetails ?? '',
      archived: detail.archived,
      syncChildItemsLocations: detail.syncChildItemsLocations,
      customFields: detail.fields,
      validationErrors: const ItemFormValidationErrors(),
      clearError: true,
      hasPartialMediaFailure: false,
      failedMedia: const <ItemMediaUploadDraft>[],
      parentId: detail.parent?.id,
      parentName: detail.parent?.name,
      assetId: detail.assetId,
      soldTo: detail.soldTo ?? '',
      soldPriceText: _amountText(detail.soldPrice),
      soldDate: detail.soldTime,
      setSoldDate: true,
      soldNotes: detail.soldNotes ?? '',
      savedAttachments: detail.attachments,
    );
  }
}
