// Wardrobe wishlist controller (Phase 5) — `/wardrobe/wishlist`.
//
// Manages wishlist items list, filtering fulfilled items, and creation/deletion.
// Rebuilt on a collection switch. The detail screen pushes edits, fulfilment
// and deletion back through [WardrobeWishlistController.upsertItem] /
// [WardrobeWishlistController.removeLocally] instead of refetching.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_wishlist_repository.dart';
import '../models/wardrobe_secondary_models.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_ws_reload.dart';

enum WardrobeWishlistStatus { initial, loading, loaded, empty, failure }

class WardrobeWishlistState {
  const WardrobeWishlistState({
    required this.status,
    required this.items,
    required this.includeFulfilled,
    required this.isRefreshing,
    this.error,
    required this.createStatus,
    this.createError,
    this.lastCreatedId,
    required this.pendingDeleteIds,
    this.deleteError,
    this.hasMore = false,
    this.isLoadingMore = false,
  });

  const WardrobeWishlistState.initial()
    : status = WardrobeWishlistStatus.initial,
      items = const <WardrobeWishlistItem>[],
      includeFulfilled = false,
      isRefreshing = false,
      error = null,
      createStatus = WardrobeMutationStatus.idle,
      createError = null,
      lastCreatedId = null,
      pendingDeleteIds = const <String>{},
      deleteError = null,
      hasMore = false,
      isLoadingMore = false;

  final WardrobeWishlistStatus status;
  final List<WardrobeWishlistItem> items;
  final bool includeFulfilled;
  final bool isRefreshing;
  final Object? error;
  final WardrobeMutationStatus createStatus;
  final Object? createError;
  final String? lastCreatedId;
  final Set<String> pendingDeleteIds;
  final Object? deleteError;

  /// WR45: the server pages `GET /wishlist`; true while another page follows.
  final bool hasMore;
  final bool isLoadingMore;

  WardrobeWishlistState copyWith({
    WardrobeWishlistStatus? status,
    List<WardrobeWishlistItem>? items,
    bool? includeFulfilled,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    WardrobeMutationStatus? createStatus,
    Object? createError,
    bool clearCreateError = false,
    String? lastCreatedId,
    bool clearLastCreatedId = false,
    Set<String>? pendingDeleteIds,
    Object? deleteError,
    bool clearDeleteError = false,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return WardrobeWishlistState(
      status: status ?? this.status,
      items: items ?? this.items,
      includeFulfilled: includeFulfilled ?? this.includeFulfilled,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      createStatus: createStatus ?? this.createStatus,
      createError: clearCreateError ? null : (createError ?? this.createError),
      lastCreatedId: clearLastCreatedId
          ? null
          : (lastCreatedId ?? this.lastCreatedId),
      pendingDeleteIds: pendingDeleteIds ?? this.pendingDeleteIds,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

final wardrobeWishlistControllerProvider =
    StateNotifierProvider<WardrobeWishlistController, WardrobeWishlistState>((
      ref,
    ) {
      // A collection switch must not keep showing the old collection's list.
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeWishlistController(
        repository: ref.watch(wardrobeWishlistRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
      wardrobeReloadOnEvents(
        ref,
        (e) => e is WsEventWardrobeWishlistMutation,
        controller.refresh,
      );
      return controller;
    });

class WardrobeWishlistController extends StateNotifier<WardrobeWishlistState> {
  WardrobeWishlistController({
    required WardrobeWishlistRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeWishlistState.initial());

  final WardrobeWishlistRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() => _fetch(showLoading: true);

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _fetch(showLoading: state.items.isEmpty);
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> setIncludeFulfilled(bool value) async {
    if (state.includeFulfilled == value) return;
    state = state.copyWith(includeFulfilled: value);
    await load();
  }

  Future<void> retry() => load();

  Future<void> _fetch({required bool showLoading}) async {
    if (showLoading) {
      state = state.copyWith(
        status: WardrobeWishlistStatus.loading,
        clearError: true,
      );
    }
    try {
      final response = await _repository.fetchWishlist(
        includeFulfilled: state.includeFulfilled,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: response.items.isEmpty
            ? WardrobeWishlistStatus.empty
            : WardrobeWishlistStatus.loaded,
        items: response.items,
        hasMore: response.hasMore,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeWishlistController] load failed');
      _fail(e, showLoading: showLoading);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeWishlistController] load failed');
      _fail(error, showLoading: showLoading);
    }
  }

  /// Appends the next page (WR45). A failure keeps the loaded rows and is
  /// reported through [WardrobeWishlistState.error].
  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoadingMore) return;
    final includeFulfilled = state.includeFulfilled;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    try {
      final response = await _repository.fetchWishlist(
        includeFulfilled: includeFulfilled,
        offset: state.items.length,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      // The filter changed mid-flight: the first-page reload wins.
      if (state.includeFulfilled != includeFulfilled) {
        state = state.copyWith(isLoadingMore: false);
        return;
      }
      final known = {for (final i in state.items) i.id};
      state = state.copyWith(
        items: [
          ...state.items,
          ...response.items.where((i) => !known.contains(i.id)),
        ],
        hasMore: response.hasMore,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[WardrobeWishlistController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeWishlistController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, error: error);
    }
  }

  /// A failed background refresh keeps the items already on screen.
  void _fail(Object error, {required bool showLoading}) {
    final keepList = !showLoading && state.items.isNotEmpty;
    state = state.copyWith(
      status: keepList ? state.status : WardrobeWishlistStatus.failure,
      error: error,
    );
  }

  Future<String?> createWishlistItem(
    WardrobeWishlistWriteRequest request,
  ) async {
    state = state.copyWith(
      createStatus: WardrobeMutationStatus.submitting,
      clearCreateError: true,
      clearLastCreatedId: true,
    );
    try {
      final result = await _repository.createWishlistItem(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return result.id;
      state = state.copyWith(
        createStatus: WardrobeMutationStatus.success,
        lastCreatedId: result.id,
      );
      await _fetch(showLoading: false);
      return result.id;
    } catch (error) {
      if (!mounted) return null;
      printError(
        error,
        null,
        '[WardrobeWishlistController] createWishlistItem failed',
      );
      state = state.copyWith(
        createStatus: WardrobeMutationStatus.failure,
        createError: error,
      );
      return null;
    }
  }

  void clearCreateFeedback() {
    state = state.copyWith(
      createStatus: WardrobeMutationStatus.idle,
      clearCreateError: true,
      clearLastCreatedId: true,
    );
  }

  Future<bool> deleteWishlistItem(String id) async {
    if (state.pendingDeleteIds.contains(id)) return false;
    state = state.copyWith(
      pendingDeleteIds: {...state.pendingDeleteIds, id},
      clearDeleteError: true,
    );
    try {
      await _repository.deleteWishlistItem(id, cancelToken: _cancelToken);
      if (!mounted) return true;
      removeLocally(id);
      state = state.copyWith(
        pendingDeleteIds: {...state.pendingDeleteIds}..remove(id),
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeWishlistController] deleteWishlistItem failed',
      );
      state = state.copyWith(
        pendingDeleteIds: {...state.pendingDeleteIds}..remove(id),
        deleteError: error,
      );
      return false;
    }
  }

  void clearDeleteFeedback() {
    state = state.copyWith(clearDeleteError: true);
  }

  /// Replaces [item] in the list after an edit or fulfilment elsewhere. A
  /// fulfilled item leaves the list unless fulfilled items are shown.
  void upsertItem(WardrobeWishlistItem item) {
    if (item.fulfilledAt != null && !state.includeFulfilled) {
      removeLocally(item.id);
      return;
    }
    final exists = state.items.any((it) => it.id == item.id);
    _setItems(
      exists
          ? state.items
                .map((it) => it.id == item.id ? item : it)
                .toList(growable: false)
          : [item, ...state.items],
    );
  }

  /// Drops [id] from the list (deleted elsewhere, or no longer visible).
  void removeLocally(String id) {
    _setItems(state.items.where((it) => it.id != id).toList(growable: false));
  }

  void _setItems(List<WardrobeWishlistItem> items) {
    final settled =
        state.status == WardrobeWishlistStatus.loaded ||
        state.status == WardrobeWishlistStatus.empty;
    state = state.copyWith(
      items: items,
      status: settled
          ? (items.isEmpty
                ? WardrobeWishlistStatus.empty
                : WardrobeWishlistStatus.loaded)
          : state.status,
    );
  }
}
