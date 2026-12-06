// Wardrobe item detail controller (Phase 3) — attributes/purchase, location,
// photos, timeline/status, and wear/today-count for a single item. Family +
// autoDispose, mirroring FoodDetailController.
//
// Backend blockers this controller is deliberately built around (see
// docs/wardrobe/CONTRACT.md):
//  - GET /items/{id} on a missing or soft-deleted item is 404 (WR16) →
//    `notFound`; a 500 stays a plain retryable failure.
//  - Create/update validation errors are 422 `{error, fields}` (WR17): the
//    shared mapper's ValidationException carries `fieldErrors`, which this
//    controller only forwards.
//  - Photo PATCH is all-or-nothing for private/exportable/aiShareable — the
//    controller always sends the full desired trio, never a partial diff.
//  - wear/today-count 404s vs wear/status 422s for the same underlying
//    "item not in group" condition — both are just surfaced as whatever
//    AppException subtype the repository already mapped them to.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../data/wardrobe_items_repository.dart';
import '../models/wardrobe_core_models.dart';
import 'wardrobe_item_covers_provider.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_ws_reload.dart';

enum WardrobeItemDetailStatus {
  initial,
  loading,
  loaded,
  notFound,
  forbidden,
  failure,
}

class WardrobeItemDetailState {
  const WardrobeItemDetailState({
    required this.itemId,
    required this.status,
    this.item,
    this.location,
    required this.photos,
    this.timeline,
    this.todayWornCount,
    this.costPerWearRow,
    required this.isRefreshing,
    this.error,
    required this.updateStatus,
    this.updateError,
    required this.deleteStatus,
    this.deleteError,
    required this.moveStatus,
    this.moveError,
    required this.photoStatus,
    this.photoError,
    required this.statusChangeStatus,
    this.statusChangeError,
    required this.wearStatus,
    this.wearError,
    this.lastWearResult,
  });

  WardrobeItemDetailState.initial(this.itemId)
    : status = WardrobeItemDetailStatus.initial,
      item = null,
      location = null,
      photos = const <WardrobePhoto>[],
      timeline = null,
      todayWornCount = null,
      costPerWearRow = null,
      isRefreshing = false,
      error = null,
      updateStatus = WardrobeMutationStatus.idle,
      updateError = null,
      deleteStatus = WardrobeMutationStatus.idle,
      deleteError = null,
      moveStatus = WardrobeMutationStatus.idle,
      moveError = null,
      photoStatus = WardrobeMutationStatus.idle,
      photoError = null,
      statusChangeStatus = WardrobeMutationStatus.idle,
      statusChangeError = null,
      wearStatus = WardrobeMutationStatus.idle,
      wearError = null,
      lastWearResult = null;

  final String itemId;
  final WardrobeItemDetailStatus status;
  final WardrobeItem? item;
  final WardrobeLocationCurrent? location;
  final List<WardrobePhoto> photos;
  final WardrobeTimeline? timeline;
  final int? todayWornCount;
  final WardrobeCostPerWearRow? costPerWearRow;
  final bool isRefreshing;
  final Object? error;

  final WardrobeMutationStatus updateStatus;
  final Object? updateError;
  final WardrobeMutationStatus deleteStatus;
  final Object? deleteError;
  final WardrobeMutationStatus moveStatus;
  final Object? moveError;
  final WardrobeMutationStatus photoStatus;
  final Object? photoError;
  final WardrobeMutationStatus statusChangeStatus;
  final Object? statusChangeError;
  final WardrobeMutationStatus wearStatus;
  final Object? wearError;
  final WardrobeLogWearResult? lastWearResult;

  bool get hasLoadedItem => item != null;

  Map<String, List<String>> get updateFieldErrors {
    final err = updateError;
    return err is ValidationException ? err.fieldErrors : const {};
  }

  WardrobeItemDetailState copyWith({
    WardrobeItemDetailStatus? status,
    WardrobeItem? item,
    bool clearItem = false,
    WardrobeLocationCurrent? location,
    List<WardrobePhoto>? photos,
    WardrobeTimeline? timeline,
    int? todayWornCount,
    WardrobeCostPerWearRow? costPerWearRow,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    WardrobeMutationStatus? updateStatus,
    Object? updateError,
    bool clearUpdateError = false,
    WardrobeMutationStatus? deleteStatus,
    Object? deleteError,
    bool clearDeleteError = false,
    WardrobeMutationStatus? moveStatus,
    Object? moveError,
    bool clearMoveError = false,
    WardrobeMutationStatus? photoStatus,
    Object? photoError,
    bool clearPhotoError = false,
    WardrobeMutationStatus? statusChangeStatus,
    Object? statusChangeError,
    bool clearStatusChangeError = false,
    WardrobeMutationStatus? wearStatus,
    Object? wearError,
    bool clearWearError = false,
    WardrobeLogWearResult? lastWearResult,
  }) {
    return WardrobeItemDetailState(
      itemId: itemId,
      status: status ?? this.status,
      item: clearItem ? null : (item ?? this.item),
      location: location ?? this.location,
      photos: photos ?? this.photos,
      timeline: timeline ?? this.timeline,
      todayWornCount: todayWornCount ?? this.todayWornCount,
      costPerWearRow: costPerWearRow ?? this.costPerWearRow,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      updateStatus: updateStatus ?? this.updateStatus,
      updateError: clearUpdateError ? null : (updateError ?? this.updateError),
      deleteStatus: deleteStatus ?? this.deleteStatus,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
      moveStatus: moveStatus ?? this.moveStatus,
      moveError: clearMoveError ? null : (moveError ?? this.moveError),
      photoStatus: photoStatus ?? this.photoStatus,
      photoError: clearPhotoError ? null : (photoError ?? this.photoError),
      statusChangeStatus: statusChangeStatus ?? this.statusChangeStatus,
      statusChangeError: clearStatusChangeError
          ? null
          : (statusChangeError ?? this.statusChangeError),
      wearStatus: wearStatus ?? this.wearStatus,
      wearError: clearWearError ? null : (wearError ?? this.wearError),
      lastWearResult: lastWearResult ?? this.lastWearResult,
    );
  }
}

final wardrobeItemDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<WardrobeItemDetailController, WardrobeItemDetailState, String>((
      ref,
      itemId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeItemDetailController(
        itemId: itemId,
        repository: ref.watch(wardrobeItemsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
      wardrobeReloadOnEvents(
        ref,
        (e) => wardrobeMutationOf(e, const {'photo'}, id: itemId),
        controller.refresh,
      );
      // A photo upload/patch/delete can change the item's cover on the
      // home and look tiles.
      var photoStatus = WardrobeMutationStatus.idle;
      ref.onDispose(
        controller.addListener((state) {
          final previous = photoStatus;
          photoStatus = state.photoStatus;
          if (previous != photoStatus &&
              photoStatus == WardrobeMutationStatus.success) {
            ref.invalidate(wardrobeItemCoversProvider);
          }
        }, fireImmediately: false),
      );
      return controller;
    });

class WardrobeItemDetailController
    extends StateNotifier<WardrobeItemDetailState> {
  WardrobeItemDetailController({
    required String itemId,
    required WardrobeItemsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(WardrobeItemDetailState.initial(itemId));

  final WardrobeItemsRepository _repository;
  final CancelToken _cancelToken;

  // ─── Load / refresh / retry ──────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(
      status: state.item == null
          ? WardrobeItemDetailStatus.loading
          : state.status,
      clearError: true,
    );
    await _loadDetail();
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _loadDetail();
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  Future<bool> _loadDetail() async {
    try {
      final item = await _repository.fetchItem(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return false;

      // The secondary sections are independent — fetch them in parallel so
      // the detail screen isn't five round trips slower than it needs to be.
      final locationFuture = _tolerant(
        () => _repository.fetchItemLocation(
          state.itemId,
          cancelToken: _cancelToken,
        ),
      );
      final photosFuture = _tolerant(
        () => _repository.fetchPhotos(state.itemId, cancelToken: _cancelToken),
      );
      final timelineFuture = _tolerant(
        () =>
            _repository.fetchTimeline(state.itemId, cancelToken: _cancelToken),
      );
      final todayCountFuture = _tolerant(
        () => _repository.fetchTodayCount(
          state.itemId,
          cancelToken: _cancelToken,
        ),
      );
      final costPerWearFuture = _fetchCostPerWearRow();
      final location = await locationFuture;
      final photos = await photosFuture;
      final timeline = await timelineFuture;
      final todayCount = await todayCountFuture;
      final costPerWearRow = await costPerWearFuture;
      if (!mounted) return false;

      state = state.copyWith(
        status: WardrobeItemDetailStatus.loaded,
        item: item,
        location: location,
        photos: photos?.photos ?? state.photos,
        timeline: timeline,
        todayWornCount: todayCount?.count,
        costPerWearRow: costPerWearRow,
        clearError: true,
      );
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      if (!mounted) return false;
      printError(e, null, '[WardrobeItemDetailController] load failed');
      return _handleLoadFailure(e);
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeItemDetailController] load failed');
      return _handleLoadFailure(error);
    }
  }

  bool _handleLoadFailure(Object error) {
    if (error is NotFoundException) {
      state = state.copyWith(
        status: WardrobeItemDetailStatus.notFound,
        error: error,
      );
    } else if (error is ForbiddenException) {
      state = state.copyWith(
        status: WardrobeItemDetailStatus.forbidden,
        error: error,
      );
    } else {
      // Never special-case a 500 as "deleted" — it surfaces as a plain
      // retryable failure.
      state = state.copyWith(
        status: state.item == null
            ? WardrobeItemDetailStatus.failure
            : state.status,
        error: error,
      );
    }
    return false;
  }

  /// Cost-per-wear has no per-item endpoint — the dashboard route returns
  /// every item's row, so this locates the one matching [itemId]. Tolerant
  /// of failure like the other secondary sections.
  Future<WardrobeCostPerWearRow?> _fetchCostPerWearRow() async {
    final dashboard = await _tolerant(
      () => _repository.fetchCostPerWearDashboard(cancelToken: _cancelToken),
    );
    if (dashboard == null) return null;
    for (final row in dashboard.rows) {
      if (row.itemId == state.itemId) return row;
    }
    return null;
  }

  /// Runs a secondary section fetch (location/photos/timeline/today-count)
  /// tolerating failure — the primary item view must not be blocked by one
  /// section erroring (e.g. a today-count 404 for an item not in the group).
  Future<T?> _tolerant<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on DioException catch (e) {
      // A cancel only happens on dispose; swallowing it (instead of
      // rethrowing) keeps the parallel section fetches in [_loadDetail]
      // from leaving unhandled errors behind — callers check `mounted`.
      if (e.type == DioExceptionType.cancel) return null;
      printError(
        e,
        null,
        '[WardrobeItemDetailController] section fetch failed',
      );
      return null;
    } catch (error) {
      printError(
        error,
        null,
        '[WardrobeItemDetailController] section fetch failed',
      );
      return null;
    }
  }

  // ─── Update ──────────────────────────────────────────────────────────────

  Future<bool> updateItem(WardrobeItemWriteRequest request) async {
    state = state.copyWith(
      updateStatus: WardrobeMutationStatus.submitting,
      clearUpdateError: true,
    );
    try {
      final updated = await _repository.updateItem(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        item: updated,
        updateStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeItemDetailController] updateItem failed',
      );
      state = state.copyWith(
        updateStatus: WardrobeMutationStatus.failure,
        updateError: error,
      );
      return false;
    }
  }

  void clearUpdateFeedback() {
    state = state.copyWith(
      updateStatus: WardrobeMutationStatus.idle,
      clearUpdateError: true,
    );
  }

  // ─── Delete (owner-only; soft delete; append-only history preserved) ────

  Future<bool> deleteItem() async {
    state = state.copyWith(
      deleteStatus: WardrobeMutationStatus.submitting,
      clearDeleteError: true,
    );
    try {
      await _repository.deleteItem(state.itemId, cancelToken: _cancelToken);
      if (!mounted) return true;
      // The last loaded item is kept (not cleared) so the screen can keep
      // rendering through the pop transition after a successful delete.
      state = state.copyWith(deleteStatus: WardrobeMutationStatus.success);
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeItemDetailController] deleteItem failed',
      );
      state = state.copyWith(
        deleteStatus: WardrobeMutationStatus.failure,
        deleteError: error,
      );
      return false;
    }
  }

  void clearDeleteFeedback() {
    state = state.copyWith(
      deleteStatus: WardrobeMutationStatus.idle,
      clearDeleteError: true,
    );
  }

  // ─── Location / move ─────────────────────────────────────────────────────

  Future<bool> move(WardrobeMoveRequest request) async {
    state = state.copyWith(
      moveStatus: WardrobeMutationStatus.submitting,
      clearMoveError: true,
    );
    try {
      final location = await _repository.moveItem(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        location: location,
        moveStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeItemDetailController] move failed');
      state = state.copyWith(
        moveStatus: WardrobeMutationStatus.failure,
        moveError: error,
      );
      return false;
    }
  }

  void clearMoveFeedback() {
    state = state.copyWith(
      moveStatus: WardrobeMutationStatus.idle,
      clearMoveError: true,
    );
  }

  // ─── Photos ──────────────────────────────────────────────────────────────
  //
  // NOTE: uploaded bytes are currently discarded server-side — see the
  // media.md headline blocker. This UI is built to the full contract but
  // does not claim viewable photos.

  Future<bool> uploadPhoto(FormData formData) => _runPhotoMutation(
    () => _repository.uploadPhoto(
      state.itemId,
      formData,
      cancelToken: _cancelToken,
    ),
  );

  /// PATCH is all-or-nothing for private/exportable/aiShareable — callers
  /// must always pass the full desired trio, never a partial diff (see
  /// media.md).
  Future<bool> patchPhoto(String photoId, WardrobePhotoPatchRequest request) =>
      _runPhotoMutation(
        () => _repository.patchPhoto(
          state.itemId,
          photoId,
          request,
          cancelToken: _cancelToken,
        ),
      );

  Future<bool> deletePhoto(String photoId) async {
    state = state.copyWith(
      photoStatus: WardrobeMutationStatus.submitting,
      clearPhotoError: true,
    );
    try {
      await _repository.deletePhoto(
        state.itemId,
        photoId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        photos: state.photos
            .where((p) => p.id != photoId)
            .toList(growable: false),
        photoStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeItemDetailController] deletePhoto failed',
      );
      state = state.copyWith(
        photoStatus: WardrobeMutationStatus.failure,
        photoError: error,
      );
      return false;
    }
  }

  Future<bool> saveCutout(String photoId, FormData formData) async {
    state = state.copyWith(
      photoStatus: WardrobeMutationStatus.submitting,
      clearPhotoError: true,
    );
    try {
      await _repository.saveCutout(
        state.itemId,
        photoId,
        formData,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      await _refreshPhotosSilently();
      state = state.copyWith(photoStatus: WardrobeMutationStatus.success);
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeItemDetailController] saveCutout failed',
      );
      state = state.copyWith(
        photoStatus: WardrobeMutationStatus.failure,
        photoError: error,
      );
      return false;
    }
  }

  Future<bool> discardCutout(String photoId) async {
    state = state.copyWith(
      photoStatus: WardrobeMutationStatus.submitting,
      clearPhotoError: true,
    );
    try {
      await _repository.discardCutout(
        state.itemId,
        photoId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      await _refreshPhotosSilently();
      state = state.copyWith(photoStatus: WardrobeMutationStatus.success);
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeItemDetailController] discardCutout failed',
      );
      state = state.copyWith(
        photoStatus: WardrobeMutationStatus.failure,
        photoError: error,
      );
      return false;
    }
  }

  Future<bool> _runPhotoMutation(
    Future<WardrobePhoto> Function() action,
  ) async {
    state = state.copyWith(
      photoStatus: WardrobeMutationStatus.submitting,
      clearPhotoError: true,
    );
    try {
      final photo = await action();
      if (!mounted) return true;
      final existingIndex = state.photos.indexWhere((p) => p.id == photo.id);
      final photos = [...state.photos];
      if (existingIndex >= 0) {
        photos[existingIndex] = photo;
      } else {
        photos.add(photo);
      }
      state = state.copyWith(
        photos: photos,
        photoStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeItemDetailController] photo mutation failed',
      );
      state = state.copyWith(
        photoStatus: WardrobeMutationStatus.failure,
        photoError: error,
      );
      return false;
    }
  }

  Future<void> _refreshPhotosSilently() async {
    final photos = await _tolerant(
      () => _repository.fetchPhotos(state.itemId, cancelToken: _cancelToken),
    );
    if (photos != null && mounted) {
      state = state.copyWith(photos: photos.photos);
    }
  }

  void clearPhotoFeedback() {
    state = state.copyWith(
      photoStatus: WardrobeMutationStatus.idle,
      clearPhotoError: true,
    );
  }

  // ─── Status / timeline ───────────────────────────────────────────────────

  Future<bool> changeStatus(String newStatus, {String? reason}) async {
    state = state.copyWith(
      statusChangeStatus: WardrobeMutationStatus.submitting,
      clearStatusChangeError: true,
    );
    try {
      final result = await _repository.changeStatus(
        state.itemId,
        WardrobeStatusChangeRequest(newStatus: newStatus, reason: reason),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        timeline: result.timeline,
        statusChangeStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeItemDetailController] changeStatus failed',
      );
      state = state.copyWith(
        statusChangeStatus: WardrobeMutationStatus.failure,
        statusChangeError: error,
      );
      return false;
    }
  }

  void clearStatusChangeFeedback() {
    state = state.copyWith(
      statusChangeStatus: WardrobeMutationStatus.idle,
      clearStatusChangeError: true,
    );
  }

  // ─── Wear ────────────────────────────────────────────────────────────────

  Future<bool> logWear(WardrobeWearRequest request) async {
    state = state.copyWith(
      wearStatus: WardrobeMutationStatus.submitting,
      clearWearError: true,
    );
    try {
      final result = await _repository.logWear(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      final todayCount = await _tolerant(
        () => _repository.fetchTodayCount(
          state.itemId,
          cancelToken: _cancelToken,
        ),
      );
      final costPerWearRow = await _fetchCostPerWearRow();
      if (!mounted) return true;
      state = state.copyWith(
        wearStatus: WardrobeMutationStatus.success,
        lastWearResult: result,
        todayWornCount: todayCount?.count ?? state.todayWornCount,
        costPerWearRow: costPerWearRow ?? state.costPerWearRow,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeItemDetailController] logWear failed');
      state = state.copyWith(
        wearStatus: WardrobeMutationStatus.failure,
        wearError: error,
      );
      return false;
    }
  }

  void clearWearFeedback() {
    state = state.copyWith(
      wearStatus: WardrobeMutationStatus.idle,
      clearWearError: true,
    );
  }
}
