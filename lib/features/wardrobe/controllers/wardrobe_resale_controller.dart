// Wardrobe resale controller (Phase 5) — `/wardrobe/items/:id/resale`.
//
// Manages item resale listing lifecycle, price reductions, below-floor
// confirmation warnings, sold/unmark state, and marketplace description previews.

import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../data/wardrobe_resale_repository.dart';
import '../models/wardrobe_secondary_models.dart';
import 'wardrobe_dashboard_controller.dart';
import 'wardrobe_item_detail_controller.dart';
import 'wardrobe_items_controller.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_ws_reload.dart';

enum WardrobeResaleControllerStatus { initial, loading, loaded, failure }

class WardrobeResaleState {
  const WardrobeResaleState({
    required this.status,
    this.listing,
    required this.priceHistory,
    required this.isRefreshing,
    this.error,
    required this.createStatus,
    this.createError,
    required this.updateStatus,
    this.updateError,
    required this.reducePriceStatus,
    this.reducePriceError,
    required this.markSoldStatus,
    this.markSoldError,
    this.pendingWarning,
    required this.unmarkSoldStatus,
    this.unmarkSoldError,
    required this.delistStatus,
    this.delistError,
    required this.addPhotoStatus,
    this.addPhotoError,
    required this.removePhotoStatus,
    this.removePhotoError,
  });

  const WardrobeResaleState.initial()
    : status = WardrobeResaleControllerStatus.initial,
      listing = null,
      priceHistory = const <WardrobeResalePriceEvent>[],
      isRefreshing = false,
      error = null,
      createStatus = WardrobeMutationStatus.idle,
      createError = null,
      updateStatus = WardrobeMutationStatus.idle,
      updateError = null,
      reducePriceStatus = WardrobeMutationStatus.idle,
      reducePriceError = null,
      markSoldStatus = WardrobeMutationStatus.idle,
      markSoldError = null,
      pendingWarning = null,
      unmarkSoldStatus = WardrobeMutationStatus.idle,
      unmarkSoldError = null,
      delistStatus = WardrobeMutationStatus.idle,
      delistError = null,
      addPhotoStatus = WardrobeMutationStatus.idle,
      addPhotoError = null,
      removePhotoStatus = WardrobeMutationStatus.idle,
      removePhotoError = null;

  final WardrobeResaleControllerStatus status;
  final WardrobeResaleListing? listing;
  final List<WardrobeResalePriceEvent> priceHistory;
  final bool isRefreshing;
  final Object? error;
  final WardrobeMutationStatus createStatus;
  final Object? createError;
  final WardrobeMutationStatus updateStatus;
  final Object? updateError;
  final WardrobeMutationStatus reducePriceStatus;
  final Object? reducePriceError;
  final WardrobeMutationStatus markSoldStatus;
  final Object? markSoldError;
  final WardrobeResaleWarning? pendingWarning;
  final WardrobeMutationStatus unmarkSoldStatus;
  final Object? unmarkSoldError;
  final WardrobeMutationStatus delistStatus;
  final Object? delistError;
  final WardrobeMutationStatus addPhotoStatus;
  final Object? addPhotoError;
  final WardrobeMutationStatus removePhotoStatus;
  final Object? removePhotoError;

  WardrobeResaleState copyWith({
    WardrobeResaleControllerStatus? status,
    WardrobeResaleListing? listing,
    bool clearListing = false,
    List<WardrobeResalePriceEvent>? priceHistory,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    WardrobeMutationStatus? createStatus,
    Object? createError,
    bool clearCreateError = false,
    WardrobeMutationStatus? updateStatus,
    Object? updateError,
    bool clearUpdateError = false,
    WardrobeMutationStatus? reducePriceStatus,
    Object? reducePriceError,
    bool clearReducePriceError = false,
    WardrobeMutationStatus? markSoldStatus,
    Object? markSoldError,
    bool clearMarkSoldError = false,
    WardrobeResaleWarning? pendingWarning,
    bool clearPendingWarning = false,
    WardrobeMutationStatus? unmarkSoldStatus,
    Object? unmarkSoldError,
    bool clearUnmarkSoldError = false,
    WardrobeMutationStatus? delistStatus,
    Object? delistError,
    bool clearDelistError = false,
    WardrobeMutationStatus? addPhotoStatus,
    Object? addPhotoError,
    bool clearAddPhotoError = false,
    WardrobeMutationStatus? removePhotoStatus,
    Object? removePhotoError,
    bool clearRemovePhotoError = false,
  }) {
    return WardrobeResaleState(
      status: status ?? this.status,
      listing: clearListing ? null : (listing ?? this.listing),
      priceHistory: priceHistory ?? this.priceHistory,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      createStatus: createStatus ?? this.createStatus,
      createError: clearCreateError ? null : (createError ?? this.createError),
      updateStatus: updateStatus ?? this.updateStatus,
      updateError: clearUpdateError ? null : (updateError ?? this.updateError),
      reducePriceStatus: reducePriceStatus ?? this.reducePriceStatus,
      reducePriceError: clearReducePriceError
          ? null
          : (reducePriceError ?? this.reducePriceError),
      markSoldStatus: markSoldStatus ?? this.markSoldStatus,
      markSoldError: clearMarkSoldError
          ? null
          : (markSoldError ?? this.markSoldError),
      pendingWarning: clearPendingWarning
          ? null
          : (pendingWarning ?? this.pendingWarning),
      unmarkSoldStatus: unmarkSoldStatus ?? this.unmarkSoldStatus,
      unmarkSoldError: clearUnmarkSoldError
          ? null
          : (unmarkSoldError ?? this.unmarkSoldError),
      delistStatus: delistStatus ?? this.delistStatus,
      delistError: clearDelistError ? null : (delistError ?? this.delistError),
      addPhotoStatus: addPhotoStatus ?? this.addPhotoStatus,
      addPhotoError: clearAddPhotoError
          ? null
          : (addPhotoError ?? this.addPhotoError),
      removePhotoStatus: removePhotoStatus ?? this.removePhotoStatus,
      removePhotoError: clearRemovePhotoError
          ? null
          : (removePhotoError ?? this.removePhotoError),
    );
  }
}

final wardrobeResaleControllerProvider = StateNotifierProvider.autoDispose
    .family<WardrobeResaleController, WardrobeResaleState, String>((
      ref,
      itemId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeResaleController(
        itemId: itemId,
        repository: ref.watch(wardrobeResaleRepositoryProvider),
        cancelToken: cancelToken,
        ref: ref,
      )..load();
      wardrobeReloadOnEvents(
        ref,
        (e) => wardrobeMutationOf(e, const {'resale'}, id: itemId),
        controller.refresh,
      );
      return controller;
    });

class WardrobeResaleController extends StateNotifier<WardrobeResaleState> {
  WardrobeResaleController({
    required this.itemId,
    required WardrobeResaleRepository repository,
    required CancelToken cancelToken,
    required Ref ref,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _ref = ref,
       super(const WardrobeResaleState.initial());

  final String itemId;
  final WardrobeResaleRepository _repository;
  final CancelToken _cancelToken;
  final Ref _ref;

  Future<void> load() => _fetch(showLoading: true);

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _fetch(showLoading: state.listing == null);
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  Future<void> _fetch({required bool showLoading}) async {
    if (showLoading) {
      state = state.copyWith(
        status: WardrobeResaleControllerStatus.loading,
        clearError: true,
      );
    }
    try {
      final response = await _repository.fetchListing(
        itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: WardrobeResaleControllerStatus.loaded,
        listing: response.listing,
        priceHistory: response.priceHistory,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeResaleController] load failed');
      state = state.copyWith(
        status: WardrobeResaleControllerStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeResaleController] load failed');
      state = state.copyWith(
        status: WardrobeResaleControllerStatus.failure,
        error: error,
      );
    }
  }

  Future<bool> createListing(WardrobeResaleCreateListingRequest request) async {
    state = state.copyWith(
      createStatus: WardrobeMutationStatus.submitting,
      clearCreateError: true,
    );
    try {
      final created = await _repository.createListing(
        itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        createStatus: WardrobeMutationStatus.success,
        listing: created,
      );
      _invalidateItemSources();
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeResaleController] createListing failed',
      );
      state = state.copyWith(
        createStatus: WardrobeMutationStatus.failure,
        createError: error,
      );
      // 409: the item already has a listing (WR18) — show it.
      if (error is ConflictException) await _fetch(showLoading: false);
      return false;
    }
  }

  Future<bool> updateListing(WardrobeResaleUpdateListingRequest request) async {
    state = state.copyWith(
      updateStatus: WardrobeMutationStatus.submitting,
      clearUpdateError: true,
    );
    try {
      final updated = await _repository.updateListing(
        itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        updateStatus: WardrobeMutationStatus.success,
        listing: updated,
      );
      _invalidateItemSources();
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeResaleController] updateListing failed',
      );
      state = state.copyWith(
        updateStatus: WardrobeMutationStatus.failure,
        updateError: error,
      );
      return false;
    }
  }

  Future<bool> reducePrice(int newAskingPriceMinor, String reason) async {
    state = state.copyWith(
      reducePriceStatus: WardrobeMutationStatus.submitting,
      clearReducePriceError: true,
    );
    try {
      final event = await _repository.reducePrice(
        itemId,
        WardrobeResaleReducePriceRequest(
          newAskingPriceMinor: newAskingPriceMinor,
          reason: reason,
        ),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        reducePriceStatus: WardrobeMutationStatus.success,
        priceHistory: [event, ...state.priceHistory],
        listing: state.listing?.copyWith(
          currentAskingPriceMinor: newAskingPriceMinor,
        ),
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeResaleController] reducePrice failed');
      state = state.copyWith(
        reducePriceStatus: WardrobeMutationStatus.failure,
        reducePriceError: error,
      );
      return false;
    }
  }

  /// Attempts mark sold. If below floor warning is returned, state holds
  /// [pendingWarning] so UI can show the confirmation dialog.
  Future<bool> markSold(WardrobeResaleMarkSoldRequest request) async {
    state = state.copyWith(
      markSoldStatus: WardrobeMutationStatus.submitting,
      clearMarkSoldError: true,
      clearPendingWarning: true,
    );
    try {
      final response = await _repository.markSold(
        itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      if (response.warnings.isNotEmpty) {
        state = state.copyWith(
          markSoldStatus: WardrobeMutationStatus.idle,
          pendingWarning: response.warnings.first,
        );
        return false;
      }
      state = state.copyWith(
        markSoldStatus: WardrobeMutationStatus.success,
        listing: response.listing,
      );
      _invalidateItemSources();
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeResaleController] markSold failed');
      state = state.copyWith(
        markSoldStatus: WardrobeMutationStatus.failure,
        markSoldError: error,
      );
      return false;
    }
  }

  Future<bool> unmarkSold() async {
    state = state.copyWith(
      unmarkSoldStatus: WardrobeMutationStatus.submitting,
      clearUnmarkSoldError: true,
    );
    try {
      final updated = await _repository.unmarkSold(
        itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        unmarkSoldStatus: WardrobeMutationStatus.success,
        listing: updated,
      );
      _invalidateItemSources();
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeResaleController] unmarkSold failed');
      state = state.copyWith(
        unmarkSoldStatus: WardrobeMutationStatus.failure,
        unmarkSoldError: error,
      );
      return false;
    }
  }

  Future<bool> delist() async {
    state = state.copyWith(
      delistStatus: WardrobeMutationStatus.submitting,
      clearDelistError: true,
    );
    try {
      final updated = await _repository.delist(
        itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        delistStatus: WardrobeMutationStatus.success,
        listing: updated,
      );
      _invalidateItemSources();
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeResaleController] delist failed');
      state = state.copyWith(
        delistStatus: WardrobeMutationStatus.failure,
        delistError: error,
      );
      return false;
    }
  }

  /// Moves a draft or delisted listing to `listed` (WR19).
  Future<bool> relist() =>
      updateListing(const WardrobeResaleUpdateListingRequest(status: 'listed'));

  Future<String> fetchDescription(String shape) {
    return _repository.fetchDescription(
      itemId,
      shape: shape,
      cancelToken: _cancelToken,
    );
  }

  Future<bool> addPhoto(String photoMetaId) async {
    state = state.copyWith(
      addPhotoStatus: WardrobeMutationStatus.submitting,
      clearAddPhotoError: true,
    );
    try {
      await _repository.addPhoto(
        itemId,
        WardrobeResaleAddPhotoRequest(photoMetaId: photoMetaId),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(addPhotoStatus: WardrobeMutationStatus.success);
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeResaleController] addPhoto failed');
      state = state.copyWith(
        addPhotoStatus: WardrobeMutationStatus.failure,
        addPhotoError: error,
      );
      return false;
    }
  }

  Future<bool> removePhoto(String photoId) async {
    state = state.copyWith(
      removePhotoStatus: WardrobeMutationStatus.submitting,
      clearRemovePhotoError: true,
    );
    try {
      await _repository.removePhoto(itemId, photoId, cancelToken: _cancelToken);
      if (!mounted) return true;
      state = state.copyWith(removePhotoStatus: WardrobeMutationStatus.success);
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeResaleController] removePhoto failed');
      state = state.copyWith(
        removePhotoStatus: WardrobeMutationStatus.failure,
        removePhotoError: error,
      );
      return false;
    }
  }

  Future<Uint8List> exportPackage({
    required String shape,
    required List<String> photoIds,
  }) {
    return _repository.exportPackage(
      itemId,
      shape: shape,
      photoIds: photoIds,
      cancelToken: _cancelToken,
    );
  }

  /// A sale / unmark / delist flips the item's lifecycle status server-side.
  /// The open detail screen is *refreshed* in place (invalidating it would
  /// drop the loaded item and flash the whole screen back to a spinner);
  /// list summaries are invalidated so they refetch when next shown.
  void _invalidateItemSources() {
    final detail = wardrobeItemDetailControllerProvider(itemId);
    if (_ref.exists(detail)) {
      _ref.read(detail.notifier).refresh();
    }
    _ref.invalidate(wardrobeItemsControllerProvider);
    _ref.invalidate(wardrobeDashboardControllerProvider);
  }

  void clearCreateFeedback() {
    state = state.copyWith(
      createStatus: WardrobeMutationStatus.idle,
      clearCreateError: true,
    );
  }

  void clearUpdateFeedback() {
    state = state.copyWith(
      updateStatus: WardrobeMutationStatus.idle,
      clearUpdateError: true,
    );
  }

  void clearReducePriceFeedback() {
    state = state.copyWith(
      reducePriceStatus: WardrobeMutationStatus.idle,
      clearReducePriceError: true,
    );
  }

  void clearMarkSoldFeedback() {
    state = state.copyWith(
      markSoldStatus: WardrobeMutationStatus.idle,
      clearMarkSoldError: true,
      clearPendingWarning: true,
    );
  }

  void clearUnmarkSoldFeedback() {
    state = state.copyWith(
      unmarkSoldStatus: WardrobeMutationStatus.idle,
      clearUnmarkSoldError: true,
    );
  }

  void clearDelistFeedback() {
    state = state.copyWith(
      delistStatus: WardrobeMutationStatus.idle,
      clearDelistError: true,
    );
  }
}
