import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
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

  const ItemDetailState.initial(this.itemId)
    : status = ItemDetailStatus.initial,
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

final itemDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<ItemDetailController, ItemDetailState, String>((ref, itemId) {
      // Re-fetch after a collection switch: the item may not exist in the new
      // group, which then surfaces as the not-found state instead of stale data.
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ItemDetailController(
        itemId: itemId,
        repository: ref.read(itemsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class ItemDetailController extends StateNotifier<ItemDetailState> {
  ItemDetailController({
    required String itemId,
    required ItemsRepository repository,
    required CancelToken cancelToken,
  }) : _itemId = itemId,
       _repository = repository,
       _cancelToken = cancelToken,
       super(ItemDetailState.initial(itemId));

  final String _itemId;
  final ItemsRepository _repository;
  final CancelToken _cancelToken;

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
      await _repository.deleteItem(state.itemId, cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(deleteStatus: ItemDeleteStatus.success);
    } on QueuedOfflineException catch (e) {
      if (!mounted) return;
      // Queued in the offline outbox (already removed from the local cache):
      // treat as success, keeping the exception so the UI can say so.
      state = state.copyWith(
        deleteStatus: ItemDeleteStatus.success,
        deleteError: e,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[ItemDetailController] deleteItem failed');
      state = state.copyWith(
        deleteStatus: ItemDeleteStatus.failure,
        deleteError: e,
      );
    } catch (error) {
      printError(error, null, '[ItemDetailController] deleteItem failed');
      if (!mounted) return;
      state = state.copyWith(
        deleteStatus: ItemDeleteStatus.failure,
        deleteError: error,
      );
    }
  }

  /// Undo for [deleteItem]: the server soft-deletes into the trash, so the
  /// item can be restored. Safe to call after this controller is disposed
  /// (the detail screen is usually gone by the time the user taps Undo).
  Future<bool> restoreItem() async {
    try {
      await _repository.restoreTrashItem(_itemId);
      return true;
    } catch (error) {
      printError(error, null, '[ItemDetailController] restoreItem failed');
      return false;
    }
  }

  Future<void> uploadPhoto(ItemMediaUploadDraft draft) {
    return _runMediaMutation(() async {
      final detail = await _repository.uploadAttachment(
        state.itemId,
        draft,
        cancelToken: _cancelToken,
      );
      return detail;
    });
  }

  /// Alias for [uploadPhoto] that signals intent at call sites (any attachment
  /// type, not only photos). Delegates to the same repository call.
  Future<void> uploadAttachment(ItemMediaUploadDraft draft) =>
      uploadPhoto(draft);

  Future<void> updateAttachment(
    String attachmentId,
    ItemAttachmentUpdateRequest request,
  ) {
    return _runMediaMutation(() async {
      final detail = await _repository.updateAttachment(
        state.itemId,
        attachmentId,
        request,
        cancelToken: _cancelToken,
      );
      return detail;
    });
  }

  /// Replace an attachment's bytes. The server's PUT endpoint only accepts
  /// JSON metadata, so the bytes are replaced by uploading a new attachment
  /// and deleting the old one in sequence. Returns `true` only when both
  /// mutations reach the success state — callers use that to decide whether
  /// to keep the locally cropped bytes (apply) or restore the pre-edit
  /// bytes (revert). On partial failure the orphan attachment (the new
  /// upload if delete fails, or the old one if upload fails) is left in
  /// place to avoid losing data.
  Future<bool> replaceAttachmentBytes(
    String attachmentId, {
    required String type,
    required String title,
    required List<int> bytes,
    required String filename,
    bool primary = false,
  }) async {
    await uploadAttachment(
      ItemMediaUploadDraft(
        name: filename,
        filePath: '',
        type: type,
        bytes: bytes,
        primary: primary,
      ),
    );
    if (state.mediaMutationStatus != ItemMediaMutationStatus.success) {
      return false;
    }
    await deleteAttachment(attachmentId);
    return state.mediaMutationStatus == ItemMediaMutationStatus.success;
  }

  Future<void> deleteAttachment(String attachmentId) {
    return _runMediaMutation(() async {
      await _repository.deleteAttachment(
        state.itemId,
        attachmentId,
        cancelToken: _cancelToken,
      );
      return _repository.fetchItem(state.itemId, cancelToken: _cancelToken);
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
      final newItem = await _repository.duplicateItem(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (mounted) {
        state = state.copyWith(actionStatus: ItemActionStatus.success);
      }
      return newItem;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return null;
      printError(e, null, '[ItemDetailController] duplicateItem failed');
      state = state.copyWith(
        actionStatus: ItemActionStatus.failure,
        actionError: e,
      );
      return null;
    } catch (error) {
      printError(error, null, '[ItemDetailController] duplicateItem failed');
      if (!mounted) return null;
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
      await _repository.saveAsTemplate(state.itemId, cancelToken: _cancelToken);
      if (mounted) {
        state = state.copyWith(actionStatus: ItemActionStatus.success);
      }
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return false;
      printError(e, null, '[ItemDetailController] saveAsTemplate failed');
      state = state.copyWith(
        actionStatus: ItemActionStatus.failure,
        actionError: e,
      );
      return false;
    } catch (error) {
      printError(error, null, '[ItemDetailController] saveAsTemplate failed');
      if (!mounted) return false;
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
    final attachment = previousAttachments
        .where((a) => a.id == attachmentId)
        .firstOrNull;
    if (attachment == null || attachment.primary) return;
    final optimisticList = previousAttachments
        .map((a) => a.copyWith(primary: a.id == attachmentId))
        .toList(growable: false);

    state = state.copyWith(
      detail: detail.copyWith(attachments: optimisticList),
      primaryPhotoStatus: ItemPrimaryPhotoStatus.submitting,
    );

    try {
      await _repository.updateAttachment(
        state.itemId,
        attachmentId,
        ItemAttachmentUpdateRequest(
          type: attachment.type,
          title: attachment.title,
          primary: true,
        ),
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(primaryPhotoStatus: ItemPrimaryPhotoStatus.idle);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[ItemDetailController] setPrimaryPhoto failed');
      state = state.copyWith(
        detail: detail.copyWith(attachments: previousAttachments),
        primaryPhotoStatus: ItemPrimaryPhotoStatus.failure,
        primaryPhotoError: e,
      );
    } catch (error) {
      printError(error, null, '[ItemDetailController] setPrimaryPhoto failed');
      if (!mounted) return;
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
      await _repository.patchItem(
        state.itemId,
        ItemPatchRequest(quantity: newQty),
        cancelToken: _cancelToken,
      );
    } on QueuedOfflineException {
      // Saved to the offline outbox — keep the optimistic quantity.
    } catch (e) {
      printLog('[ItemDetailController] patchQuantity: $e');
      if (!mounted) return;
      final latest = state.detail;
      // Only roll back if no newer edit replaced the optimistic value.
      if (latest != null && latest.quantity == newQty) {
        state = state.copyWith(detail: latest.copyWith(quantity: current));
      }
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
      final detail = await _repository.fetchItem(
        state.itemId,
        cancelToken: _cancelToken,
      );
      final path = await _repository.fetchItemPath(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;

      state = state.copyWith(
        status: ItemDetailStatus.loaded,
        detail: detail,
        path: path,
        isRefreshing: false,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[ItemDetailController] _loadDetail failed');
      if (e is NotFoundException) {
        state = state.copyWith(
          status: ItemDetailStatus.notFound,
          clearDetail: !refreshing,
          path: refreshing ? state.path : const <ItemPathEntry>[],
          error: e,
          isRefreshing: false,
        );
        return;
      }
      state = state.copyWith(
        status: state.detail == null ? ItemDetailStatus.failure : state.status,
        error: e,
        isRefreshing: false,
      );
    } catch (error) {
      printError(error, null, '[ItemDetailController] _loadDetail failed');
      if (!mounted) return;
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

  Future<void> _runMediaMutation(Future<ItemDetail> Function() action) async {
    state = state.copyWith(
      mediaMutationStatus: ItemMediaMutationStatus.submitting,
      clearMediaMutationError: true,
    );

    try {
      final detail = await action();
      if (!mounted) return;
      state = state.copyWith(
        detail: detail,
        mediaMutationStatus: ItemMediaMutationStatus.success,
      );
    } catch (error) {
      printError(
        error,
        null,
        '[ItemDetailController] _runMediaMutation failed',
      );
      if (!mounted) return;
      state = state.copyWith(
        mediaMutationStatus: ItemMediaMutationStatus.failure,
        mediaMutationError: error,
      );
    }
  }
}
