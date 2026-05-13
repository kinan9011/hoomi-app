import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../models/item_models.dart';
import 'items_repository.dart';

enum ItemDetailStatus { initial, loading, loaded, notFound, failure }

enum ItemDeleteStatus { idle, submitting, success, failure }

enum ItemMediaMutationStatus { idle, submitting, success, failure }

class ItemDetailState {
  const ItemDetailState({
    required this.itemId,
    required this.status,
    this.detail,
    required this.path,
    required this.maintenance,
    required this.isRefreshing,
    this.error,
    required this.deleteStatus,
    this.deleteError,
    required this.mediaMutationStatus,
    this.mediaMutationError,
  });

  const ItemDetailState.initial(String itemId)
    : itemId = itemId,
      status = ItemDetailStatus.initial,
      detail = null,
      path = const <ItemPathEntry>[],
      maintenance = const <MaintenanceEntrySummary>[],
      isRefreshing = false,
      error = null,
      deleteStatus = ItemDeleteStatus.idle,
      deleteError = null,
      mediaMutationStatus = ItemMediaMutationStatus.idle,
      mediaMutationError = null;

  final String itemId;
  final ItemDetailStatus status;
  final ItemDetail? detail;
  final List<ItemPathEntry> path;
  final List<MaintenanceEntrySummary> maintenance;
  final bool isRefreshing;
  final Object? error;
  final ItemDeleteStatus deleteStatus;
  final Object? deleteError;
  final ItemMediaMutationStatus mediaMutationStatus;
  final Object? mediaMutationError;

  bool get hasLoadedDetail => detail != null;

  ItemDetailState copyWith({
    ItemDetailStatus? status,
    ItemDetail? detail,
    bool clearDetail = false,
    List<ItemPathEntry>? path,
    List<MaintenanceEntrySummary>? maintenance,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    ItemDeleteStatus? deleteStatus,
    Object? deleteError,
    bool clearDeleteError = false,
    ItemMediaMutationStatus? mediaMutationStatus,
    Object? mediaMutationError,
    bool clearMediaMutationError = false,
  }) {
    return ItemDetailState(
      itemId: itemId,
      status: status ?? this.status,
      detail: clearDetail ? null : (detail ?? this.detail),
      path: path ?? this.path,
      maintenance: maintenance ?? this.maintenance,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      deleteStatus: deleteStatus ?? this.deleteStatus,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
      mediaMutationStatus: mediaMutationStatus ?? this.mediaMutationStatus,
      mediaMutationError: clearMediaMutationError
          ? null
          : (mediaMutationError ?? this.mediaMutationError),
    );
  }
}

final itemDetailControllerProvider = StateNotifierProvider.family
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

  Future<void> _loadDetail({required bool refreshing}) async {
    try {
      final detail = await _repository.fetchItem(state.itemId);
      final path = await _repository.fetchItemPath(state.itemId);
      final maintenance = await _repository.fetchItemMaintenance(state.itemId);

      state = state.copyWith(
        status: ItemDetailStatus.loaded,
        detail: detail,
        path: path,
        maintenance: maintenance,
        isRefreshing: false,
        clearError: true,
      );
    } catch (error) {
      if (error is NotFoundException) {
        state = state.copyWith(
          status: ItemDetailStatus.notFound,
          clearDetail: !refreshing,
          path: refreshing ? state.path : const <ItemPathEntry>[],
          maintenance: refreshing
              ? state.maintenance
              : const <MaintenanceEntrySummary>[],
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
      state = state.copyWith(
        mediaMutationStatus: ItemMediaMutationStatus.failure,
        mediaMutationError: error,
      );
    }
  }
}
