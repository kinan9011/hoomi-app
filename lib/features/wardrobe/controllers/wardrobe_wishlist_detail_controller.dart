// Wardrobe wishlist detail controller (Phase 5) — `/wardrobe/wishlist/:id`.
//
// Manages single wishlist item, price event history, purchase advice,
// updates, deletion and fulfilment. Changes are pushed into the wishlist
// list (when it is alive) instead of invalidating it, which used to flash
// the list back to its loading state.

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../data/wardrobe_wishlist_repository.dart';
import '../models/wardrobe_secondary_models.dart';
import 'wardrobe_dashboard_controller.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_wishlist_controller.dart';
import 'wardrobe_ws_reload.dart';

enum WardrobeWishlistDetailStatus {
  initial,
  loading,
  loaded,
  notFound,
  failure,
}

class WardrobeWishlistDetailState {
  const WardrobeWishlistDetailState({
    required this.status,
    this.item,
    required this.priceEvents,
    required this.advice,
    required this.isRefreshing,
    this.error,
    required this.updateStatus,
    this.updateError,
    required this.addPriceEventStatus,
    this.addPriceEventError,
    required this.fulfillStatus,
    this.fulfillError,
    this.deleteStatus = WardrobeMutationStatus.idle,
  });

  const WardrobeWishlistDetailState.initial()
    : status = WardrobeWishlistDetailStatus.initial,
      item = null,
      priceEvents = const <WardrobePriceEvent>[],
      advice = const <WardrobeRuleFinding>[],
      isRefreshing = false,
      error = null,
      updateStatus = WardrobeMutationStatus.idle,
      updateError = null,
      addPriceEventStatus = WardrobeMutationStatus.idle,
      addPriceEventError = null,
      fulfillStatus = WardrobeMutationStatus.idle,
      fulfillError = null,
      deleteStatus = WardrobeMutationStatus.idle;

  final WardrobeWishlistDetailStatus status;
  final WardrobeWishlistItem? item;
  final List<WardrobePriceEvent> priceEvents;
  final List<WardrobeRuleFinding> advice;
  final bool isRefreshing;
  final Object? error;
  final WardrobeMutationStatus updateStatus;
  final Object? updateError;
  final WardrobeMutationStatus addPriceEventStatus;
  final Object? addPriceEventError;
  final WardrobeMutationStatus fulfillStatus;
  final Object? fulfillError;
  final WardrobeMutationStatus deleteStatus;

  WardrobeWishlistDetailState copyWith({
    WardrobeWishlistDetailStatus? status,
    WardrobeWishlistItem? item,
    bool clearItem = false,
    List<WardrobePriceEvent>? priceEvents,
    List<WardrobeRuleFinding>? advice,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    WardrobeMutationStatus? updateStatus,
    Object? updateError,
    bool clearUpdateError = false,
    WardrobeMutationStatus? addPriceEventStatus,
    Object? addPriceEventError,
    bool clearAddPriceEventError = false,
    WardrobeMutationStatus? fulfillStatus,
    Object? fulfillError,
    bool clearFulfillError = false,
    WardrobeMutationStatus? deleteStatus,
  }) {
    return WardrobeWishlistDetailState(
      status: status ?? this.status,
      item: clearItem ? null : (item ?? this.item),
      priceEvents: priceEvents ?? this.priceEvents,
      advice: advice ?? this.advice,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      updateStatus: updateStatus ?? this.updateStatus,
      updateError: clearUpdateError ? null : (updateError ?? this.updateError),
      addPriceEventStatus: addPriceEventStatus ?? this.addPriceEventStatus,
      addPriceEventError: clearAddPriceEventError
          ? null
          : (addPriceEventError ?? this.addPriceEventError),
      fulfillStatus: fulfillStatus ?? this.fulfillStatus,
      fulfillError: clearFulfillError
          ? null
          : (fulfillError ?? this.fulfillError),
      deleteStatus: deleteStatus ?? this.deleteStatus,
    );
  }
}

final wardrobeWishlistDetailControllerProvider = StateNotifierProvider
    .autoDispose
    .family<
      WardrobeWishlistDetailController,
      WardrobeWishlistDetailState,
      String
    >((ref, wishlistItemId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeWishlistDetailController(
        wishlistItemId: wishlistItemId,
        repository: ref.watch(wardrobeWishlistRepositoryProvider),
        cancelToken: cancelToken,
        ref: ref,
      )..load();
      wardrobeReloadOnEvents(
        ref,
        (e) =>
            e is WsEventWardrobeWishlistMutation &&
            wardrobeEventIsFor(e.id, wishlistItemId),
        controller.refresh,
      );
      return controller;
    });

class WardrobeWishlistDetailController
    extends StateNotifier<WardrobeWishlistDetailState> {
  WardrobeWishlistDetailController({
    required this.wishlistItemId,
    required WardrobeWishlistRepository repository,
    required CancelToken cancelToken,
    required Ref ref,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _ref = ref,
       super(const WardrobeWishlistDetailState.initial());

  final String wishlistItemId;
  final WardrobeWishlistRepository _repository;
  final CancelToken _cancelToken;
  final Ref _ref;

  Future<void> load() => _fetch(showLoading: true);

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _fetch(showLoading: state.item == null);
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
        status: WardrobeWishlistDetailStatus.loading,
        clearError: true,
      );
    }
    try {
      final response = await _repository.fetchWishlistItem(
        wishlistItemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: WardrobeWishlistDetailStatus.loaded,
        item: response.item,
        priceEvents: response.priceLog,
        advice: response.advice,
        clearError: true,
      );
    } on NotFoundException catch (e) {
      if (!mounted) return;
      state = state.copyWith(
        status: WardrobeWishlistDetailStatus.notFound,
        error: e,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeWishlistDetailController] load failed');
      _failLoad(e, showLoading: showLoading);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeWishlistDetailController] load failed');
      _failLoad(error, showLoading: showLoading);
    }
  }

  /// A failed pull-to-refresh keeps the loaded item on screen.
  void _failLoad(Object error, {required bool showLoading}) {
    final keep = !showLoading && state.item != null;
    state = state.copyWith(
      status: keep ? state.status : WardrobeWishlistDetailStatus.failure,
      error: error,
    );
  }

  void _pushToList(WardrobeWishlistItem item) {
    if (_ref.exists(wardrobeWishlistControllerProvider)) {
      _ref.read(wardrobeWishlistControllerProvider.notifier).upsertItem(item);
    }
  }

  /// Saves the item. `PUT /wishlist/{id}` replaces every field, so the
  /// complete item is always sent.
  Future<bool> updateItem(WardrobeWishlistWriteRequest request) async {
    state = state.copyWith(
      updateStatus: WardrobeMutationStatus.submitting,
      clearUpdateError: true,
    );
    try {
      final updated = await _repository.updateWishlistItem(
        wishlistItemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        updateStatus: WardrobeMutationStatus.success,
        item: updated,
      );
      _pushToList(updated);
      // Price/colour edits can change the purchase advice.
      unawaited(_refetchAdvice());
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeWishlistDetailController] updateItem failed',
      );
      state = state.copyWith(
        updateStatus: WardrobeMutationStatus.failure,
        updateError: error,
      );
      return false;
    }
  }

  Future<bool> addPriceEvent(WardrobeAddPriceEventRequest request) async {
    state = state.copyWith(
      addPriceEventStatus: WardrobeMutationStatus.submitting,
      clearAddPriceEventError: true,
    );
    try {
      final event = await _repository.addPriceEvent(
        wishlistItemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      // The backend returns price events oldest-first (observed_at asc);
      // keep the local list in that order rather than just prepending the
      // new one, so the chart doesn't need to re-sort.
      final sortedEvents = [event, ...state.priceEvents]
        ..sort((a, b) => a.observedAt.compareTo(b.observedAt));
      state = state.copyWith(
        addPriceEventStatus: WardrobeMutationStatus.success,
        priceEvents: sortedEvents,
      );
      // A new price observation can flip the deterministic advice checks
      // (e.g. "price dropped below target") — refetch rather than let the
      // advice section go stale.
      unawaited(_refetchAdvice());
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeWishlistDetailController] addPriceEvent failed',
      );
      state = state.copyWith(
        addPriceEventStatus: WardrobeMutationStatus.failure,
        addPriceEventError: error,
      );
      return false;
    }
  }

  Future<void> _refetchAdvice() async {
    try {
      final response = await _repository.fetchAdvice(
        wishlistItemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(advice: response.advice);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      // Non-fatal — the price event itself already succeeded; a stale
      // advice list is a minor cosmetic issue, not worth surfacing an error.
      printError(
        e,
        null,
        '[WardrobeWishlistDetailController] _refetchAdvice failed',
      );
    } catch (error) {
      printError(
        error,
        null,
        '[WardrobeWishlistDetailController] _refetchAdvice failed',
      );
    }
  }

  Future<bool> fulfillItem(String sourceItemId) async {
    state = state.copyWith(
      fulfillStatus: WardrobeMutationStatus.submitting,
      clearFulfillError: true,
    );
    try {
      final updated = await _repository.markFulfilled(
        wishlistItemId,
        WardrobeWishlistFulfillRequest(sourceItemId: sourceItemId),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        fulfillStatus: WardrobeMutationStatus.success,
        item: updated,
      );
      _pushToList(updated);
      // The wardrobe dashboard summarises the wishlist. Fulfilling changes
      // no wardrobe item, so the items list is left alone.
      if (_ref.exists(wardrobeDashboardControllerProvider)) {
        _ref.invalidate(wardrobeDashboardControllerProvider);
      }
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeWishlistDetailController] fulfillItem failed',
      );
      state = state.copyWith(
        fulfillStatus: WardrobeMutationStatus.failure,
        fulfillError: error,
      );
      return false;
    }
  }

  /// Deletes the item and drops it from the list. Returns false on failure.
  Future<bool> deleteItem() async {
    if (state.deleteStatus == WardrobeMutationStatus.submitting) return false;
    state = state.copyWith(deleteStatus: WardrobeMutationStatus.submitting);
    // Resolved before the request: this provider may be disposed by the
    // time it returns.
    final list = _ref.exists(wardrobeWishlistControllerProvider)
        ? _ref.read(wardrobeWishlistControllerProvider.notifier)
        : null;
    try {
      await _repository.deleteWishlistItem(
        wishlistItemId,
        cancelToken: _cancelToken,
      );
      if (list != null && list.mounted) list.removeLocally(wishlistItemId);
      if (mounted) {
        state = state.copyWith(deleteStatus: WardrobeMutationStatus.success);
      }
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeWishlistDetailController] deleteItem failed',
      );
      state = state.copyWith(deleteStatus: WardrobeMutationStatus.failure);
      return false;
    }
  }

  void clearUpdateFeedback() {
    state = state.copyWith(
      updateStatus: WardrobeMutationStatus.idle,
      clearUpdateError: true,
    );
  }

  void clearAddPriceEventFeedback() {
    state = state.copyWith(
      addPriceEventStatus: WardrobeMutationStatus.idle,
      clearAddPriceEventError: true,
    );
  }

  void clearFulfillFeedback() {
    state = state.copyWith(
      fulfillStatus: WardrobeMutationStatus.idle,
      clearFulfillError: true,
    );
  }
}
