import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

enum ItemDetailStatus { initial, loading, loaded, notFound, failure }

enum ItemDeleteStatus { idle, submitting, success, failure }

enum ItemMediaMutationStatus { idle, submitting, success, failure }

enum ItemActionStatus { idle, submitting, success, failure }

enum ItemPrimaryPhotoStatus { idle, submitting, failure }

class ItemDetailState {
  const ItemDetailState({
    required this.itemId,
    required this.status,
    this.detail,
    required this.path,
    required this.isRefreshing,
    this.error,
    required this.deleteStatus,
    this.deleteError,
    required this.mediaMutationStatus,
    this.mediaMutationError,
    required this.actionStatus,
    this.actionError,
    required this.primaryPhotoStatus,
    this.primaryPhotoError,
  });

  const ItemDetailState.initial(String itemId)
    : itemId = itemId,
      status = ItemDetailStatus.initial,
      detail = null,
      path = const <ItemPathEntry>[],
      isRefreshing = false,
      error = null,
      deleteStatus = ItemDeleteStatus.idle,
      deleteError = null,
      mediaMutationStatus = ItemMediaMutationStatus.idle,
      mediaMutationError = null,
      actionStatus = ItemActionStatus.idle,
      actionError = null,
      primaryPhotoStatus = ItemPrimaryPhotoStatus.idle,
      primaryPhotoError = null;

  final String itemId;
  final ItemDetailStatus status;
  final ItemDetail? detail;
  final List<ItemPathEntry> path;
  final bool isRefreshing;
  final Object? error;
  final ItemDeleteStatus deleteStatus;
  final Object? deleteError;
  final ItemMediaMutationStatus mediaMutationStatus;
  final Object? mediaMutationError;
  final ItemActionStatus actionStatus;
  final Object? actionError;
  final ItemPrimaryPhotoStatus primaryPhotoStatus;
  final Object? primaryPhotoError;

  bool get hasLoadedDetail => detail != null;

  ItemDetailState copyWith({
    ItemDetailStatus? status,
    ItemDetail? detail,
    bool clearDetail = false,
    List<ItemPathEntry>? path,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    ItemDeleteStatus? deleteStatus,
    Object? deleteError,
    bool clearDeleteError = false,
    ItemMediaMutationStatus? mediaMutationStatus,
    Object? mediaMutationError,
    bool clearMediaMutationError = false,
    ItemActionStatus? actionStatus,
    Object? actionError,
    bool clearActionError = false,
    ItemPrimaryPhotoStatus? primaryPhotoStatus,
    Object? primaryPhotoError,
    bool clearPrimaryPhotoError = false,
  }) {
    return ItemDetailState(
      itemId: itemId,
      status: status ?? this.status,
      detail: clearDetail ? null : (detail ?? this.detail),
      path: path ?? this.path,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      deleteStatus: deleteStatus ?? this.deleteStatus,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
      mediaMutationStatus: mediaMutationStatus ?? this.mediaMutationStatus,
      mediaMutationError: clearMediaMutationError
          ? null
          : (mediaMutationError ?? this.mediaMutationError),
      actionStatus: actionStatus ?? this.actionStatus,
      actionError: clearActionError ? null : (actionError ?? this.actionError),
      primaryPhotoStatus: primaryPhotoStatus ?? this.primaryPhotoStatus,
      primaryPhotoError: clearPrimaryPhotoError
          ? null
          : (primaryPhotoError ?? this.primaryPhotoError),
    );
  }
}

final itemDetailControllerProvider = StateNotifierProvider.autoDispose.family
    <ItemDetailController, ItemDetailState, String>((ref, itemId) {
      return ItemDetailController(
        itemId: itemId,
        repository: ref.read(itemsRepositoryProvider),
      )..load();
    });

class ItemDetailController extends StateNotifier<ItemDetailState> {
  ItemDetailController({
    required String itemId,
    required ItemsRepository repository,
  }) : _repository = repository,
       super(ItemDetailState.initial(itemId));

  final ItemsRepository _repository;

  Future<void> load() async {
    state = state.copyWith(
      status: state.detail == null ? ItemDetailStatus.loading : state.status,
      clearError: true,
    );

    await _loadDetail(refreshing: false);
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    await _loadDetail(refreshing: true);
  }

  Future<void> retry() => load();

  Future<void> deleteItem() async {
    state = state.copyWith(
      deleteStatus: ItemDeleteStatus.submitting,
      clearDeleteError: true,
    );

    try {
      await _repository.deleteItem(state.itemId);
      state = state.copyWith(deleteStatus: ItemDeleteStatus.success);
    } catch (error) {
      printError(error, null, '[ItemDetailController] deleteItem failed');
      state = state.copyWith(
        deleteStatus: ItemDeleteStatus.failure,
        deleteError: error,
      );
    }
  }

  Future<void> uploadPhoto(ItemMediaUploadDraft draft) {
    return _runMediaMutation(() async {
      final detail = await _repository.uploadAttachment(state.itemId, draft);
      return detail;
    });
  }

  Future<void> updateAttachment(
    String attachmentId,
    ItemAttachmentUpdateRequest request,
  ) {
    return _runMediaMutation(() async {
      final detail = await _repository.updateAttachment(
        state.itemId,
        attachmentId,
        request,
      );
      return detail;
    });
  }

  Future<void> deleteAttachment(String attachmentId) {
    return _runMediaMutation(() async {
      await _repository.deleteAttachment(state.itemId, attachmentId);
      return _repository.fetchItem(state.itemId);
    });
  }

  void clearDeleteFeedback() {
    state = state.copyWith(
      deleteStatus: ItemDeleteStatus.idle,
      clearDeleteError: true,
    );
  }

  void clearMediaMutationFeedback() {
    state = state.copyWith(
      mediaMutationStatus: ItemMediaMutationStatus.idle,
      clearMediaMutationError: true,
    );
  }

  // Phase 12: Actions

  Future<ItemDetail?> duplicateItem(ItemDuplicateRequest request) async {
    state = state.copyWith(
      actionStatus: ItemActionStatus.submitting,
      clearActionError: true,
    );

    try {
      final newItem = await _repository.duplicateItem(state.itemId, request);
      state = state.copyWith(actionStatus: ItemActionStatus.success);
      return newItem;
    } catch (error) {
      printError(error, null, '[ItemDetailController] duplicateItem failed');
      state = state.copyWith(
        actionStatus: ItemActionStatus.failure,
        actionError: error,
      );
      return null;
    }
  }

  Future<bool> saveAsTemplate() async {
    state = state.copyWith(
      actionStatus: ItemActionStatus.submitting,
      clearActionError: true,
    );

    try {
      await _repository.saveAsTemplate(state.itemId);
      state = state.copyWith(actionStatus: ItemActionStatus.success);
      return true;
    } catch (error) {
      printError(error, null, '[ItemDetailController] saveAsTemplate failed');
      state = state.copyWith(
        actionStatus: ItemActionStatus.failure,
        actionError: error,
      );
      return false;
    }
  }

  Future<void> setPrimaryPhoto(String attachmentId) async {
    if (state.detail == null) return;
    final detail = state.detail!;

    final previousAttachments = detail.attachments;
    final optimisticList = previousAttachments
        .map((a) => a.copyWith(primary: a.id == attachmentId))
        .toList(growable: false);

    state = state.copyWith(
      detail: detail.copyWith(attachments: optimisticList),
      primaryPhotoStatus: ItemPrimaryPhotoStatus.submitting,
    );

    final attachment = previousAttachments.firstWhere((a) => a.id == attachmentId);

    try {
      await _repository.updateAttachment(
        state.itemId,
        attachmentId,
        ItemAttachmentUpdateRequest(
          type: attachment.type,
          title: attachment.title,
          primary: true,
        ),
      );
      state = state.copyWith(primaryPhotoStatus: ItemPrimaryPhotoStatus.idle);
    } catch (error) {
      printError(error, null, '[ItemDetailController] setPrimaryPhoto failed');
      state = state.copyWith(
        detail: detail.copyWith(attachments: previousAttachments),
        primaryPhotoStatus: ItemPrimaryPhotoStatus.failure,
        primaryPhotoError: error,
      );
    }
  }

  // Phase 42: Inline quantity control

  Future<void> patchQuantity(int delta) async {
    if (state.detail == null) return;
    final detail = state.detail!;
    final current = detail.quantity;
    final newQty = (current + delta).clamp(1, 9999);
    state = state.copyWith(detail: detail.copyWith(quantity: newQty));
    try {
      await _repository.patchItem(state.itemId, ItemPatchRequest(quantity: newQty));
    } catch (e) {
      printLog('[ItemDetailController] patchQuantity: $e');
      state = state.copyWith(detail: detail.copyWith(quantity: current));
    }
  }

  void clearActionFeedback() {
    state = state.copyWith(
      actionStatus: ItemActionStatus.idle,
      clearActionError: true,
    );
  }

  void clearPrimaryPhotoFeedback() {
    state = state.copyWith(
      primaryPhotoStatus: ItemPrimaryPhotoStatus.idle,
      clearPrimaryPhotoError: true,
    );
  }

  Future<void> _loadDetail({required bool refreshing}) async {
    try {
      final detail = await _repository.fetchItem(state.itemId);
      final path = await _repository.fetchItemPath(state.itemId);

      state = state.copyWith(
        status: ItemDetailStatus.loaded,
        detail: detail,
        path: path,
        isRefreshing: false,
        clearError: true,
      );
    } catch (error) {
      printError(error, null, '[ItemDetailController] _loadDetail failed');
      if (error is NotFoundException) {
        state = state.copyWith(
          status: ItemDetailStatus.notFound,
          clearDetail: !refreshing,
          path: refreshing ? state.path : const <ItemPathEntry>[],
          error: error,
          isRefreshing: false,
        );
        return;
      }

      state = state.copyWith(
        status: state.detail == null ? ItemDetailStatus.failure : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }

  Future<void> _runMediaMutation(
    Future<ItemDetail> Function() action,
  ) async {
    state = state.copyWith(
      mediaMutationStatus: ItemMediaMutationStatus.submitting,
      clearMediaMutationError: true,
    );

    try {
      final detail = await action();
      state = state.copyWith(
        detail: detail,
        mediaMutationStatus: ItemMediaMutationStatus.success,
      );
    } catch (error) {
      printError(error, null, '[ItemDetailController] _runMediaMutation failed');
      state = state.copyWith(
        mediaMutationStatus: ItemMediaMutationStatus.failure,
        mediaMutationError: error,
      );
    }
  }
}
