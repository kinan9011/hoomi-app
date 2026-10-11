import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/analytics_service.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

enum ItemFormMode { create, edit }

enum ItemFormStatus { initial, loading, ready, submitting, success, failure }

enum ItemFormValidationError {
  requiredName,
  requiredLocation,
  requiredQuantity,
  requiredValue,
}

class ItemFormArgs {
  const ItemFormArgs.create({
    this.initialBarcode,
    this.parentId,
    this.parentName,
  }) : mode = ItemFormMode.create,
       itemId = null;

  const ItemFormArgs.edit(this.itemId)
    : mode = ItemFormMode.edit,
      initialBarcode = null,
      parentId = null,
      parentName = null;

  final ItemFormMode mode;
  final String? itemId;
  final String? initialBarcode;
  final String? parentId;
  final String? parentName;

  bool get isEdit => mode == ItemFormMode.edit;

  @override
  bool operator ==(Object other) {
    return other is ItemFormArgs &&
        other.mode == mode &&
        other.itemId == itemId &&
        other.initialBarcode == initialBarcode &&
        other.parentId == parentId &&
        other.parentName == parentName;
  }

  @override
  int get hashCode =>
      Object.hash(mode, itemId, initialBarcode, parentId, parentName);
}

class ItemFormValidationErrors {
  const ItemFormValidationErrors({
    this.name,
    this.locationId,
    this.quantity,
    this.value,
  });

  final ItemFormValidationError? name;
  final ItemFormValidationError? locationId;
  final ItemFormValidationError? quantity;
  final ItemFormValidationError? value;

  bool get hasAny =>
      name != null || locationId != null || quantity != null || value != null;

  ItemFormValidationErrors copyWith({
    ItemFormValidationError? name,
    bool clearName = false,
    ItemFormValidationError? locationId,
    bool clearLocationId = false,
    ItemFormValidationError? quantity,
    bool clearQuantity = false,
    ItemFormValidationError? value,
    bool clearValue = false,
  }) {
    return ItemFormValidationErrors(
      name: clearName ? null : (name ?? this.name),
      locationId: clearLocationId ? null : (locationId ?? this.locationId),
      quantity: clearQuantity ? null : (quantity ?? this.quantity),
      value: clearValue ? null : (value ?? this.value),
    );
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
    this.conflictItemId,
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
      locationId = '',
      quantityText = '',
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
      conflictItemId = null,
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
  final String? conflictItemId;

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
    String? conflictItemId,
    bool clearConflictItemId = false,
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
      conflictItemId: clearConflictItemId
          ? null
          : (conflictItemId ?? this.conflictItemId),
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
       super(ItemFormState.initial(args));

  final ItemsRepository _repository;
  final CancelToken _cancelToken;

  // Undo support for deleted saved attachments.
  // Keyed by attachmentId so that sequential deletes each preserve the
  // correct original index for their own undo (WR-05).
  final Map<String, int> _deletedAttachmentIndices = {};

  Future<void> load() async {
    if (!state.isEditMode || state.args.itemId == null) {
      state = state.copyWith(status: ItemFormStatus.ready, clearError: true);
      return;
    }

    state = state.copyWith(status: ItemFormStatus.loading, clearError: true);

    try {
      final detail = await _repository.fetchItem(
        state.args.itemId!,
        cancelToken: _cancelToken,
      );
      state = _stateFromDetail(detail);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[ItemFormController] load failed');
      state = state.copyWith(status: ItemFormStatus.failure, error: e);
    } catch (error) {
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
      validationErrors: state.validationErrors.copyWith(
        clearName: name != null,
        clearLocationId: locationId != null,
        clearQuantity: quantityText != null,
        clearValue: valueText != null,
      ),
      clearError: true,
      clearConflictItemId: true,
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
    // Capture index only after the network call succeeds so that a failed
    // delete does not poison the undo index for a subsequent undo.
    await _repository.deleteAttachment(
      itemId,
      attachmentId,
      cancelToken: _cancelToken,
    );
    _deletedAttachmentIndices[attachmentId] = index;
    final updated = List<ItemAttachment>.from(list)..removeAt(index);
    state = state.copyWith(savedAttachments: updated);
  }

  /// Re-insert a previously deleted attachment at its original position (undo).
  void undoDeleteAttachment(String itemId, ItemAttachment deleted) {
    final index =
        _deletedAttachmentIndices[deleted.id] ?? state.savedAttachments.length;
    _deletedAttachmentIndices.remove(deleted.id);
    final updated = List<ItemAttachment>.from(state.savedAttachments)
      ..insert(index.clamp(0, state.savedAttachments.length), deleted);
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

  Future<void> save() async {
    final validationErrors = _validate();
    if (validationErrors.hasAny) {
      state = state.copyWith(validationErrors: validationErrors);
      return;
    }

    state = state.copyWith(
      status: ItemFormStatus.submitting,
      validationErrors: const ItemFormValidationErrors(),
      clearError: true,
      clearSavedItemId: true,
      clearConflictItemId: true,
      hasPartialMediaFailure: false,
      failedMedia: const <ItemMediaUploadDraft>[],
    );

    try {
      final isCreate = state.isCreateMode;
      final savedItemId = isCreate
          ? await _createThenUpload()
          : await _updateThenUpload();

      if (isCreate) {
        AnalyticsService.instance.logEvent('item_create');
      }

      state = state.copyWith(
        status: ItemFormStatus.success,
        savedItemId: savedItemId,
      );
    } catch (error) {
      printError(error, null, '[ItemFormController] save failed');
      if (error is DioException) {
        printLog(
          '[ItemFormController] save response body: '
          '${error.response?.data}',
        );
      }
      String? conflictId;
      if (error is DioException && error.response?.statusCode == 409) {
        final data = error.response?.data;
        if (data is Map<String, dynamic>) {
          final rawId = data['itemId'] ?? data['id'];
          conflictId = rawId is String ? rawId : null;
        }
      }
      state = state.copyWith(
        status: ItemFormStatus.failure,
        error: error,
        conflictItemId: conflictId,
      );
    }
  }

  Future<String> _createThenUpload() async {
    final created = await _repository.createItem(
      ItemCreateRequest(
        name: state.name.trim(),
        quantity: int.tryParse(state.quantityText.trim()) ?? 0,
        description: state.description.trim(),
        locationId: state.locationId.trim(),
        tagIds: state.tagIds,
        serialNumber: state.serialNumber.trim(),
        itemType: _normalizeItemType(state.itemType),
        condition: _normalizeCondition(state.condition),
        barcode: state.barcode.trim().isEmpty ? null : state.barcode.trim(),
        parentId: state.parentId,
      ),
      cancelToken: _cancelToken,
    );

    // Upload media (including OCR receipt scan) first so the OCR-detected
    // purchase price/vendor/date land in `state` BEFORE the PUT body is built.
    await _uploadQueuedMedia(created.id);

    return _putItem(
      created.id,
      _buildUpdateRequest(itemId: created.id, assetId: created.assetId),
    );
  }

  Future<String> _updateThenUpload() async {
    final itemId = state.itemId ?? state.args.itemId;
    if (itemId == null) {
      throw StateError('Edit mode requires an item ID.');
    }

    // Upload media first so OCR auto-fill mutates state before the PUT body
    // is built; otherwise OCR-derived values would be silently dropped on save.
    await _uploadQueuedMedia(itemId);

    return _putItem(itemId, _buildUpdateRequest(itemId: itemId));
  }

  /// PUTs [request] and returns the saved item's id. A write that was queued
  /// in the offline outbox counts as saved: the [QueuedOfflineException] is
  /// kept on `state.error` (alongside the success status set by [save]) so the
  /// UI can tell the user it will sync later.
  Future<String> _putItem(String itemId, ItemUpdateRequest request) async {
    try {
      final updated = await _repository.updateItem(
        itemId,
        request,
        cancelToken: _cancelToken,
      );
      return updated.id;
    } on QueuedOfflineException catch (e) {
      state = state.copyWith(error: e);
      return itemId;
    }
  }

  ItemUpdateRequest _buildUpdateRequest({
    required String itemId,
    String? assetId,
  }) {
    return ItemUpdateRequest(
      assetId:
          assetId ??
          (state.assetId.trim().isEmpty ? null : state.assetId.trim()),
      parentId: state.parentId,
      name: state.name.trim(),
      description: state.description.trim(),
      quantity: int.tryParse(state.quantityText.trim()) ?? 0,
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
      warrantyExpires: state.warrantyExpires,
      warrantyDetails: state.warrantyDetails.trim(),
      purchaseTime: state.purchaseTime,
      purchaseFrom: state.purchaseFrom.trim(),
      purchasePrice: _parseNum(state.valueText),
      notes: state.notes.trim(),
      fields: state.customFields,
      itemType: _normalizeItemType(state.itemType),
      condition: _normalizeCondition(state.condition),
      lowStockThreshold: _parseInt(state.lowStockThresholdText) ?? 0,
      barcode: state.barcode.trim().isEmpty ? null : state.barcode.trim(),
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
    final drafts = _resolvePrimaryDrafts(allDrafts);

    for (final draft in drafts) {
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
        if (draft.draftId != null) {
          state = state.copyWith(
            uploadingDraftIds: Set<String>.from(state.uploadingDraftIds)
              ..remove(draft.draftId),
          );
        }
      }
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
    final hasPrimaryPhoto = drafts.any(
      (draft) => draft.type == 'photo' && draft.primary,
    );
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
    final quantity = _parseInt(state.quantityText);
    final value = _parseNum(state.valueText);

    return ItemFormValidationErrors(
      name: state.name.trim().isEmpty
          ? ItemFormValidationError.requiredName
          : null,
      locationId: state.locationId.trim().isEmpty
          ? ItemFormValidationError.requiredLocation
          : null,
      quantity: quantity == null
          ? ItemFormValidationError.requiredQuantity
          : null,
      value: value == null ? ItemFormValidationError.requiredValue : null,
    );
  }

  int? _parseInt(String value) => int.tryParse(value.trim());

  num? _parseNum(String value) => num.tryParse(value.trim());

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

  ItemFormState _stateFromDetail(ItemDetail detail) {
    return state.copyWith(
      status: ItemFormStatus.ready,
      itemId: detail.id,
      name: detail.name,
      locationId: detail.location?.id ?? '',
      quantityText: detail.quantity.toString(),
      valueText: detail.purchasePrice?.toString() ?? '',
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
      insuranceValueText: detail.insuranceValue?.toString() ?? '',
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
      soldPriceText: detail.soldPrice?.toString() ?? '',
      soldDate: detail.soldTime,
      setSoldDate: true,
      soldNotes: detail.soldNotes ?? '',
      savedAttachments: detail.attachments,
    );
  }
}
