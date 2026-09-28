// Wardrobe items list controller (Phase 3). `GET /items` returns a bare,
// unpaginated array (see items.md) — there is no server-side filter/search
// query on that route, so the base list/type-filter here is deterministic
// client-side filtering over the one fetched snapshot. Text search is a
// distinct, race-safe path against `POST /search` (which IS cursor-paginated
// and returns card-ready hits — see search.md; never add a per-hit detail
// fetch here).

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../data/wardrobe_items_repository.dart';
import '../models/wardrobe_core_models.dart';
import 'wardrobe_mutation_status.dart';

enum WardrobeItemsStatus { initial, loading, loaded, empty, failure }

enum WardrobeSearchStatus { idle, loading, loaded, empty, failure }

class WardrobeItemsState {
  const WardrobeItemsState({
    required this.status,
    required this.items,
    required this.typeFilter,
    required this.isRefreshing,
    this.error,
    required this.pendingDeleteIds,
    this.deleteError,
    required this.createStatus,
    this.createError,
    required this.searchQuery,
    required this.searchStatus,
    required this.searchHits,
    this.searchCursor,
    required this.isSearchingMore,
    this.searchError,
    required this.savedViews,
    required this.savedViewsLoading,
    required this.savedViewMutationStatus,
    this.savedViewError,
    this.appliedSavedViewId,
  });

  const WardrobeItemsState.initial()
    : status = WardrobeItemsStatus.initial,
      items = const <WardrobeItem>[],
      typeFilter = null,
      isRefreshing = false,
      error = null,
      pendingDeleteIds = const <String>{},
      deleteError = null,
      createStatus = WardrobeMutationStatus.idle,
      createError = null,
      searchQuery = '',
      searchStatus = WardrobeSearchStatus.idle,
      searchHits = const <WardrobeSearchHit>[],
      searchCursor = null,
      isSearchingMore = false,
      searchError = null,
      savedViews = const <WardrobeSavedView>[],
      savedViewsLoading = false,
      savedViewMutationStatus = WardrobeMutationStatus.idle,
      savedViewError = null,
      appliedSavedViewId = null;

  final WardrobeItemsStatus status;
  final List<WardrobeItem> items;
  final String? typeFilter;
  final bool isRefreshing;
  final Object? error;
  final Set<String> pendingDeleteIds;
  final Object? deleteError;
  final WardrobeMutationStatus createStatus;
  final Object? createError;

  final String searchQuery;
  final WardrobeSearchStatus searchStatus;
  final List<WardrobeSearchHit> searchHits;
  final String? searchCursor;
  final bool isSearchingMore;
  final Object? searchError;

  final List<WardrobeSavedView> savedViews;
  final bool savedViewsLoading;
  final WardrobeMutationStatus savedViewMutationStatus;
  final Object? savedViewError;
  final String? appliedSavedViewId;

  bool get isSearching =>
      searchQuery.trim().isNotEmpty || appliedSavedViewId != null;

  bool get hasMoreSearchResults => searchCursor != null;

  /// Deterministic client-side filter over the one fetched snapshot.
  List<WardrobeItem> get visibleItems {
    if (typeFilter == null) return items;
    return items
        .where((item) => item.attributes.wardrobeType == typeFilter)
        .toList(growable: false);
  }

  WardrobeItemsState copyWith({
    WardrobeItemsStatus? status,
    List<WardrobeItem>? items,
    String? typeFilter,
    bool clearTypeFilter = false,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    Set<String>? pendingDeleteIds,
    Object? deleteError,
    bool clearDeleteError = false,
    WardrobeMutationStatus? createStatus,
    Object? createError,
    bool clearCreateError = false,
    String? searchQuery,
    WardrobeSearchStatus? searchStatus,
    List<WardrobeSearchHit>? searchHits,
    String? searchCursor,
    bool clearSearchCursor = false,
    bool? isSearchingMore,
    Object? searchError,
    bool clearSearchError = false,
    List<WardrobeSavedView>? savedViews,
    bool? savedViewsLoading,
    WardrobeMutationStatus? savedViewMutationStatus,
    Object? savedViewError,
    bool clearSavedViewError = false,
    String? appliedSavedViewId,
    bool clearAppliedSavedViewId = false,
  }) {
    return WardrobeItemsState(
      status: status ?? this.status,
      items: items ?? this.items,
      typeFilter: clearTypeFilter ? null : (typeFilter ?? this.typeFilter),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      pendingDeleteIds: pendingDeleteIds ?? this.pendingDeleteIds,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
      createStatus: createStatus ?? this.createStatus,
      createError: clearCreateError ? null : (createError ?? this.createError),
      searchQuery: searchQuery ?? this.searchQuery,
      searchStatus: searchStatus ?? this.searchStatus,
      searchHits: searchHits ?? this.searchHits,
      searchCursor: clearSearchCursor
          ? null
          : (searchCursor ?? this.searchCursor),
      isSearchingMore: isSearchingMore ?? this.isSearchingMore,
      searchError: clearSearchError ? null : (searchError ?? this.searchError),
      savedViews: savedViews ?? this.savedViews,
      savedViewsLoading: savedViewsLoading ?? this.savedViewsLoading,
      savedViewMutationStatus:
          savedViewMutationStatus ?? this.savedViewMutationStatus,
      savedViewError: clearSavedViewError
          ? null
          : (savedViewError ?? this.savedViewError),
      appliedSavedViewId: clearAppliedSavedViewId
          ? null
          : (appliedSavedViewId ?? this.appliedSavedViewId),
    );
  }
}

final wardrobeItemsControllerProvider =
    StateNotifierProvider<WardrobeItemsController, WardrobeItemsState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeItemsController(
        repository: ref.watch(wardrobeItemsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
      return controller;
    });

class WardrobeItemsController extends StateNotifier<WardrobeItemsState> {
  WardrobeItemsController({
    required WardrobeItemsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeItemsState.initial());

  final WardrobeItemsRepository _repository;
  final CancelToken _cancelToken;

  Timer? _searchDebounce;
  CancelToken? _searchCancelToken;
  int _searchRequestId = 0;
  int _listRequestId = 0;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchCancelToken?.cancel();
    super.dispose();
  }

  // ─── Base list ────────────────────────────────────────────────────────────

  Future<void> load() => _loadItems(showLoading: true);

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _loadItems(showLoading: state.items.isEmpty);
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  void setTypeFilter(String? type) {
    state = state.copyWith(typeFilter: type, clearTypeFilter: type == null);
  }

  Future<void> _loadItems({required bool showLoading}) async {
    final requestId = ++_listRequestId;
    if (showLoading) {
      state = state.copyWith(
        status: state.items.isEmpty
            ? WardrobeItemsStatus.loading
            : state.status,
        clearError: true,
      );
    }

    try {
      final items = await _repository.fetchItems(cancelToken: _cancelToken);
      if (!mounted || requestId != _listRequestId) return;
      state = state.copyWith(
        status: items.isEmpty
            ? WardrobeItemsStatus.empty
            : WardrobeItemsStatus.loaded,
        items: items,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted || requestId != _listRequestId) return;
      printError(e, null, '[WardrobeItemsController] load failed');
      state = state.copyWith(
        status: state.items.isEmpty
            ? WardrobeItemsStatus.failure
            : state.status,
        error: e,
      );
    } catch (error) {
      if (!mounted || requestId != _listRequestId) return;
      printError(error, null, '[WardrobeItemsController] load failed');
      state = state.copyWith(
        status: state.items.isEmpty
            ? WardrobeItemsStatus.failure
            : state.status,
        error: error,
      );
    }
  }

  // ─── Delete (owner-gated by the caller; backend 403 is still final) ──────

  Future<bool> deleteItem(String id) async {
    if (state.pendingDeleteIds.contains(id)) return false;
    state = state.copyWith(
      pendingDeleteIds: {...state.pendingDeleteIds, id},
      clearDeleteError: true,
    );
    try {
      await _repository.deleteItem(id, cancelToken: _cancelToken);
      if (!mounted) return true;
      final remaining = state.items
          .where((i) => i.id != id)
          .toList(growable: false);
      state = state.copyWith(
        items: remaining,
        status: remaining.isEmpty
            ? WardrobeItemsStatus.empty
            : WardrobeItemsStatus.loaded,
        pendingDeleteIds: {...state.pendingDeleteIds}..remove(id),
      );
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      if (!mounted) return false;
      printError(e, null, '[WardrobeItemsController] deleteItem failed');
      state = state.copyWith(
        pendingDeleteIds: {...state.pendingDeleteIds}..remove(id),
        deleteError: e,
      );
      return false;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeItemsController] deleteItem failed');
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

  // ─── Bulk (owner-gated by the caller; backend 403 is still final) ────────

  /// Applies `move` or `soft_delete` to a set of items in one request, then
  /// reloads the list. Returns `null` only on a hard failure (cancel or
  /// exception) — a partial result (some skipped/errored) is still a
  /// non-null [WardrobeBulkResult], since the backend applies each item
  /// independently.
  Future<WardrobeBulkResult?> bulkApply(
    String op,
    List<String> itemIds, {
    WardrobeMoveRequest? move,
  }) async {
    try {
      final result = await _repository.bulk(
        WardrobeBulkRequest(
          op: op,
          itemIds: itemIds,
          args: move != null ? {'move': move.toJson()} : null,
        ),
        cancelToken: _cancelToken,
      );
      await _loadItems(showLoading: false);
      return result;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return null;
      printError(e, null, '[WardrobeItemsController] bulkApply failed');
      return null;
    } catch (error) {
      printError(error, null, '[WardrobeItemsController] bulkApply failed');
      return null;
    }
  }

  /// Undo a bulk op within its 10s window. A move-undo's response lists its
  /// items under `errors` even though it genuinely reversed the move — a
  /// backend bug (see the Wave 5 plan doc) — so callers should treat any
  /// non-null return here as success and just reload, not branch on
  /// `errors`.
  Future<WardrobeBulkResult?> undoBulk(String undoId) async {
    try {
      final result = await _repository.undoBulk(
        undoId,
        cancelToken: _cancelToken,
      );
      await _loadItems(showLoading: false);
      return result;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return null;
      printError(e, null, '[WardrobeItemsController] undoBulk failed');
      return null;
    } catch (error) {
      printError(error, null, '[WardrobeItemsController] undoBulk failed');
      return null;
    }
  }

  // ─── Create ───────────────────────────────────────────────────────────────

  Future<WardrobeItem?> createItem(WardrobeItemWriteRequest request) async {
    state = state.copyWith(
      createStatus: WardrobeMutationStatus.submitting,
      clearCreateError: true,
    );
    try {
      final created = await _repository.createItem(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return created;
      state = state.copyWith(
        items: [...state.items, created],
        status: WardrobeItemsStatus.loaded,
        createStatus: WardrobeMutationStatus.success,
      );
      return created;
    } catch (error) {
      if (!mounted) return null;
      printError(error, null, '[WardrobeItemsController] createItem failed');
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
    );
  }

  // ─── Search (race-safe: debounced, superseded via CancelToken + request id)

  void setSearchQuery(String query) {
    _searchDebounce?.cancel();
    final trimmed = query;
    state = state.copyWith(searchQuery: trimmed);

    if (trimmed.trim().isEmpty) {
      _searchCancelToken?.cancel();
      state = state.copyWith(
        searchStatus: WardrobeSearchStatus.idle,
        searchHits: const <WardrobeSearchHit>[],
        clearSearchCursor: true,
        clearAppliedSavedViewId: true,
      );
      return;
    }

    _searchDebounce = Timer(
      const Duration(milliseconds: Env.searchDebounceMsec),
      () => unawaited(_runSearch(trimmed.trim())),
    );
  }

  Future<void> _runSearch(String query) async {
    // Supersede any in-flight search before starting a new one.
    _searchCancelToken?.cancel();
    final searchCancelToken = CancelToken();
    _searchCancelToken = searchCancelToken;
    final requestId = ++_searchRequestId;

    state = state.copyWith(
      searchStatus: WardrobeSearchStatus.loading,
      clearSearchError: true,
      clearAppliedSavedViewId: true,
    );

    try {
      final result = await _repository.search(
        WardrobeSearchRequest(query: query, limit: 25),
        cancelToken: searchCancelToken,
      );
      if (requestId != _searchRequestId || !mounted) return;
      state = state.copyWith(
        searchStatus: result.hits.isEmpty
            ? WardrobeSearchStatus.empty
            : WardrobeSearchStatus.loaded,
        searchHits: result.hits,
        searchCursor: result.nextCursor,
        clearSearchCursor: result.nextCursor == null,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _searchRequestId || !mounted) return;
      printError(e, null, '[WardrobeItemsController] search failed');
      state = state.copyWith(
        searchStatus: WardrobeSearchStatus.failure,
        searchError: e,
      );
    } catch (error) {
      if (requestId != _searchRequestId || !mounted) return;
      printError(error, null, '[WardrobeItemsController] search failed');
      state = state.copyWith(
        searchStatus: WardrobeSearchStatus.failure,
        searchError: error,
      );
    }
  }

  Future<void> loadMoreSearchResults() async {
    final cursor = state.searchCursor;
    if (cursor == null || state.isSearchingMore) return;

    final requestId = _searchRequestId;
    state = state.copyWith(isSearchingMore: true);
    try {
      // `/saved-views/{id}/apply` takes no cursor — paging through an
      // applied view means resending its filter spec to `/search` with the
      // cursor attached.
      final appliedId = state.appliedSavedViewId;
      final request = appliedId != null
          ? _searchRequestForAppliedView(appliedId, cursor: cursor)
          : WardrobeSearchRequest(
              query: state.searchQuery.trim(),
              limit: 25,
              cursor: cursor,
            );
      final result = await _repository.search(
        request,
        cancelToken: _searchCancelToken,
      );
      if (requestId != _searchRequestId || !mounted) return;
      state = state.copyWith(
        searchHits: [...state.searchHits, ...result.hits],
        searchCursor: result.nextCursor,
        clearSearchCursor: result.nextCursor == null,
        isSearchingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _searchRequestId || !mounted) return;
      printError(
        e,
        null,
        '[WardrobeItemsController] loadMoreSearchResults failed',
      );
      state = state.copyWith(isSearchingMore: false, searchError: e);
    } catch (error) {
      if (requestId != _searchRequestId || !mounted) return;
      printError(
        error,
        null,
        '[WardrobeItemsController] loadMoreSearchResults failed',
      );
      state = state.copyWith(isSearchingMore: false, searchError: error);
    }
  }

  /// A saved view's `filterSpec` is a search-request body verbatim
  /// (`viewsvc.Apply` marshals it straight into `searchsvc.SearchInput`) —
  /// reuse it here to page an applied view past its first, cursor-less
  /// `/apply` response.
  WardrobeSearchRequest _searchRequestForAppliedView(
    String viewId, {
    required String cursor,
  }) {
    WardrobeSavedView? view;
    for (final v in state.savedViews) {
      if (v.id == viewId) {
        view = v;
        break;
      }
    }
    final spec = Map<String, dynamic>.from(view?.filterSpec ?? const {});
    spec['cursor'] = cursor;
    spec['limit'] = 25;
    return WardrobeSearchRequest.fromJson(spec);
  }

  void clearSearch() {
    _searchDebounce?.cancel();
    _searchCancelToken?.cancel();
    state = state.copyWith(
      searchQuery: '',
      searchStatus: WardrobeSearchStatus.idle,
      searchHits: const <WardrobeSearchHit>[],
      clearSearchCursor: true,
      clearSearchError: true,
      clearAppliedSavedViewId: true,
    );
  }

  // ─── Saved views ───────────────────────────────────────────────────────────
  //
  // NOTE (search.md headline blocker): almost every non-2xx status on the
  // saved-view write routes surfaces as a generic 500 today. This controller
  // does not attempt to distinguish bad-request/conflict/not-found for these
  // — only success vs failure.

  Future<void> loadSavedViews() async {
    state = state.copyWith(savedViewsLoading: true);
    try {
      final views = await _repository.fetchSavedViews(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(savedViews: views, savedViewsLoading: false);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeItemsController] loadSavedViews failed');
      state = state.copyWith(savedViewsLoading: false);
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[WardrobeItemsController] loadSavedViews failed',
      );
      state = state.copyWith(savedViewsLoading: false);
    }
  }

  /// Builds the currently-active filter spec (type filter + free-text query)
  /// so a saved view actually captures what the user is looking at, rather
  /// than an empty view that matches everything.
  Map<String, dynamic>? _currentFilterSpec() {
    final filters = <String, dynamic>{};
    if (state.typeFilter != null) {
      filters['item_type'] = {'op': 'eq', 'value': state.typeFilter};
    }
    final spec = <String, dynamic>{};
    if (state.searchQuery.trim().isNotEmpty) {
      spec['query'] = state.searchQuery.trim();
    }
    if (filters.isNotEmpty) spec['filters'] = filters;
    return spec.isEmpty ? null : spec;
  }

  Future<bool> createSavedView(String name) async {
    state = state.copyWith(
      savedViewMutationStatus: WardrobeMutationStatus.submitting,
      clearSavedViewError: true,
    );
    try {
      final created = await _repository.createSavedView(
        WardrobeSavedViewCreateRequest(
          name: name,
          filterSpec: _currentFilterSpec(),
        ),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        savedViews: [...state.savedViews, created],
        savedViewMutationStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeItemsController] createSavedView failed',
      );
      state = state.copyWith(
        savedViewMutationStatus: WardrobeMutationStatus.failure,
        savedViewError: error,
      );
      return false;
    }
  }

  Future<bool> deleteSavedView(String id) async {
    state = state.copyWith(
      savedViewMutationStatus: WardrobeMutationStatus.submitting,
      clearSavedViewError: true,
    );
    try {
      await _repository.deleteSavedView(id, cancelToken: _cancelToken);
      if (!mounted) return true;
      state = state.copyWith(
        savedViews: state.savedViews
            .where((v) => v.id != id)
            .toList(growable: false),
        savedViewMutationStatus: WardrobeMutationStatus.success,
        clearAppliedSavedViewId: state.appliedSavedViewId == id,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeItemsController] deleteSavedView failed',
      );
      state = state.copyWith(
        savedViewMutationStatus: WardrobeMutationStatus.failure,
        savedViewError: error,
      );
      return false;
    }
  }

  void clearSavedViewFeedback() {
    state = state.copyWith(
      savedViewMutationStatus: WardrobeMutationStatus.idle,
      clearSavedViewError: true,
    );
  }

  Future<bool> updateSavedView(
    String id, {
    String? name,
    String? icon,
    Map<String, dynamic>? filterSpec,
  }) async {
    state = state.copyWith(
      savedViewMutationStatus: WardrobeMutationStatus.submitting,
      clearSavedViewError: true,
    );
    try {
      final updated = await _repository.updateSavedView(
        id,
        WardrobeSavedViewUpdateRequest(
          name: name,
          icon: icon,
          filterSpec: filterSpec,
        ),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        savedViews: [
          for (final v in state.savedViews)
            if (v.id == id) updated else v,
        ],
        savedViewMutationStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeItemsController] updateSavedView failed',
      );
      state = state.copyWith(
        savedViewMutationStatus: WardrobeMutationStatus.failure,
        savedViewError: error,
      );
      return false;
    }
  }

  /// Pin cap is enforced server-side (`ErrPinLimit`, max 4) — a failure here
  /// is most likely that limit, surfaced only as a generic error today (see
  /// the search.md headline blocker note above).
  Future<bool> pinSavedView(String id, bool pinned) async {
    state = state.copyWith(
      savedViewMutationStatus: WardrobeMutationStatus.submitting,
      clearSavedViewError: true,
    );
    try {
      await _repository.pinSavedView(id, pinned, cancelToken: _cancelToken);
      if (!mounted) return true;
      state = state.copyWith(
        savedViews: [
          for (final v in state.savedViews)
            if (v.id == id) v.copyWith(pinned: pinned) else v,
        ],
        savedViewMutationStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeItemsController] pinSavedView failed');
      state = state.copyWith(
        savedViewMutationStatus: WardrobeMutationStatus.failure,
        savedViewError: error,
      );
      return false;
    }
  }

  Future<bool> reorderSavedViews(List<String> ids) async {
    final previous = state.savedViews;
    final byId = {for (final v in previous) v.id: v};
    final reordered = [
      for (final id in ids)
        if (byId[id] != null) byId[id]!,
    ];
    // Optimistic — the reorder bar should feel instant.
    state = state.copyWith(savedViews: reordered, clearSavedViewError: true);
    try {
      await _repository.reorderSavedViews(ids, cancelToken: _cancelToken);
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeItemsController] reorderSavedViews failed',
      );
      state = state.copyWith(savedViews: previous, savedViewError: error);
      return false;
    }
  }

  void clearAppliedSavedView() {
    clearSearch();
  }

  Future<void> applySavedView(String id) async {
    _searchDebounce?.cancel();
    _searchCancelToken?.cancel();
    final searchCancelToken = CancelToken();
    _searchCancelToken = searchCancelToken;
    final requestId = ++_searchRequestId;

    state = state.copyWith(
      searchStatus: WardrobeSearchStatus.loading,
      clearSearchError: true,
      appliedSavedViewId: id,
    );

    try {
      final result = await _repository.applySavedView(
        id,
        cancelToken: searchCancelToken,
      );
      if (requestId != _searchRequestId || !mounted) return;
      state = state.copyWith(
        searchStatus: result.hits.isEmpty
            ? WardrobeSearchStatus.empty
            : WardrobeSearchStatus.loaded,
        searchHits: result.hits,
        searchCursor: result.nextCursor,
        clearSearchCursor: result.nextCursor == null,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _searchRequestId || !mounted) return;
      printError(e, null, '[WardrobeItemsController] applySavedView failed');
      state = state.copyWith(
        searchStatus: WardrobeSearchStatus.failure,
        searchError: e,
      );
    } catch (error) {
      if (requestId != _searchRequestId || !mounted) return;
      printError(
        error,
        null,
        '[WardrobeItemsController] applySavedView failed',
      );
      state = state.copyWith(
        searchStatus: WardrobeSearchStatus.failure,
        searchError: error,
      );
    }
  }
}
