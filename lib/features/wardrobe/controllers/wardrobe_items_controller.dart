// Wardrobe items list controller (Phase 3). `GET /items` returns a bare,
// unpaginated array ordered by name (then id) — there is no server-side
// filter/sort query on that route, so the type filter and the user's sort
// choice ([WardrobeItemsSort]) are applied client-side over the one fetched
// snapshot. Text search is a distinct, race-safe path against `POST /search`
// (keyset cursor paging; the sort choice is sent to the server; card-ready
// hits — never add a per-hit detail fetch here). The type filter applies to
// both paths.
//
// Freshness: the provider rebuilds on a collection switch and reloads quietly
// on `item.mutation` WebSocket events (every wardrobe item, wear, move,
// status, bulk and import write sends one next to `wardrobe.mutation`).

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_items_repository.dart';
import '../models/wardrobe_core_models.dart';
import 'wardrobe_mutation_status.dart';

enum WardrobeItemsStatus { initial, loading, loaded, empty, failure }

enum WardrobeSearchStatus { idle, loading, loaded, empty, failure }

/// Order of the base item list (applied client-side) and of text search
/// results (sent as the `/search` sort). `newest` = most recently added.
enum WardrobeItemsSort { nameAsc, nameDesc, type, newest }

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
    this.sort = WardrobeItemsSort.nameAsc,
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
      appliedSavedViewId = null,
      sort = WardrobeItemsSort.nameAsc;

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
  final WardrobeItemsSort sort;

  bool get isSearching =>
      searchQuery.trim().isNotEmpty || appliedSavedViewId != null;

  bool get hasMoreSearchResults => searchCursor != null;

  /// Deterministic client-side filter + sort over the one fetched snapshot.
  List<WardrobeItem> get visibleItems {
    final filtered = typeFilter == null
        ? [...items]
        : items
              .where((item) => item.attributes.wardrobeType == typeFilter)
              .toList();
    int byName(WardrobeItem a, WardrobeItem b) {
      final result = a.name.toLowerCase().compareTo(b.name.toLowerCase());
      return result != 0 ? result : a.id.compareTo(b.id);
    }

    switch (sort) {
      case WardrobeItemsSort.nameAsc:
        filtered.sort(byName);
      case WardrobeItemsSort.nameDesc:
        filtered.sort((a, b) => byName(b, a));
      case WardrobeItemsSort.type:
        filtered.sort((a, b) {
          final result = a.attributes.wardrobeType.compareTo(
            b.attributes.wardrobeType,
          );
          return result != 0 ? result : byName(a, b);
        });
      case WardrobeItemsSort.newest:
        final epoch = DateTime.fromMillisecondsSinceEpoch(0);
        filtered.sort((a, b) {
          final result = (b.createdAt ?? epoch).compareTo(a.createdAt ?? epoch);
          return result != 0 ? result : byName(a, b);
        });
    }
    return List.unmodifiable(filtered);
  }

  /// Search/saved-view hits narrowed by the type filter. Text search already
  /// sends the filter to the server; an applied saved view runs its own
  /// stored filter spec, so the chip is applied client-side on top.
  List<WardrobeSearchHit> get visibleSearchHits {
    if (typeFilter == null) return searchHits;
    return searchHits
        .where((hit) => hit.wardrobeType == typeFilter)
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
    WardrobeItemsSort? sort,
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
      sort: sort ?? this.sort,
    );
  }
}

final wardrobeItemsControllerProvider =
    StateNotifierProvider<WardrobeItemsController, WardrobeItemsState>((ref) {
      // Collection switch: rebuild so the list belongs to the new group.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeItemsController(
        repository: ref.watch(wardrobeItemsRepositoryProvider),
        cancelToken: cancelToken,
      );
      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            itemCreated: (_) => controller.scheduleQuietReload(),
            itemUpdated: (_) => controller.scheduleQuietReload(),
            itemDeleted: (_) => controller.scheduleQuietReload(),
          );
        });
      });
      // Saved views load with the list (not from a screen's initState) so a
      // provider rebuild — e.g. `ref.invalidate` after an edit elsewhere —
      // does not drop the pinned-view bar.
      controller
        ..load()
        ..loadSavedViews();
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
  Timer? _reloadDebounce;
  CancelToken? _searchCancelToken;
  int _searchRequestId = 0;
  int _listRequestId = 0;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _reloadDebounce?.cancel();
    _searchCancelToken?.cancel();
    super.dispose();
  }

  // ─── Base list ────────────────────────────────────────────────────────────

  Future<void> load() => _loadItems(showLoading: true);

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await Future.wait([
        _loadItems(showLoading: state.items.isEmpty),
        loadSavedViews(),
      ]);
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  /// Background reload (WebSocket echo, return to the screen) — never shows
  /// the full-screen spinner and is coalesced so a burst of events costs one
  /// request.
  void scheduleQuietReload({
    Duration delay = const Duration(milliseconds: 500),
  }) {
    _reloadDebounce?.cancel();
    _reloadDebounce = Timer(delay, () {
      if (mounted) unawaited(_loadItems(showLoading: false));
    });
  }

  void setTypeFilter(String? type) {
    if (type == state.typeFilter) return;
    state = state.copyWith(typeFilter: type, clearTypeFilter: type == null);
    // A text search is filtered server-side, so re-run it with the new type.
    final query = state.searchQuery.trim();
    if (query.isNotEmpty && state.appliedSavedViewId == null) {
      _searchDebounce?.cancel();
      unawaited(_runSearch(query));
    }
  }

  void setSort(WardrobeItemsSort sort) {
    if (sort == state.sort) return;
    state = state.copyWith(sort: sort);
    // A text search is sorted server-side, so re-run it with the new order.
    final query = state.searchQuery.trim();
    if (query.isNotEmpty && state.appliedSavedViewId == null) {
      _searchDebounce?.cancel();
      unawaited(_runSearch(query));
    }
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

    // Show the loading state during the debounce too — otherwise the empty
    // "no matches" state flashes while the user is still typing.
    state = state.copyWith(
      searchStatus: WardrobeSearchStatus.loading,
      clearSearchError: true,
    );
    _searchDebounce = Timer(
      const Duration(milliseconds: Env.searchDebounceMsec),
      () => unawaited(_runSearch(trimmed.trim())),
    );
  }

  Map<String, WardrobeSearchFilterValue>? _typeFilterSpec() {
    final type = state.typeFilter;
    if (type == null) return null;
    return {'item_type': WardrobeSearchFilterValue(op: 'eq', value: type)};
  }

  WardrobeSearchSort _searchSort() => switch (state.sort) {
    WardrobeItemsSort.nameAsc => const WardrobeSearchSort(
      field: 'name',
      direction: 'asc',
    ),
    WardrobeItemsSort.nameDesc => const WardrobeSearchSort(
      field: 'name',
      direction: 'desc',
    ),
    WardrobeItemsSort.type => const WardrobeSearchSort(
      field: 'item_type',
      direction: 'asc',
    ),
    WardrobeItemsSort.newest => const WardrobeSearchSort(
      field: 'created_at',
      direction: 'desc',
    ),
  };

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
        WardrobeSearchRequest(
          query: query,
          filters: _typeFilterSpec(),
          sort: _searchSort(),
          limit: 25,
        ),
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
    state = state.copyWith(isSearchingMore: true, clearSearchError: true);
    try {
      // `/saved-views/{id}/apply` takes no cursor — paging through an
      // applied view means resending its filter spec to `/search` with the
      // cursor attached.
      final appliedId = state.appliedSavedViewId;
      final request = appliedId != null
          ? _searchRequestForAppliedView(appliedId, cursor: cursor)
          : WardrobeSearchRequest(
              query: state.searchQuery.trim(),
              filters: _typeFilterSpec(),
              sort: _searchSort(),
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
    } on ValidationException {
      // 400 on a page request = the cursor is stale (e.g. issued before a
      // server upgrade). Restart from page one; a first page sends no
      // cursor, so this cannot loop.
      if (requestId != _searchRequestId || !mounted) return;
      state = state.copyWith(isSearchingMore: false);
      final appliedId = state.appliedSavedViewId;
      if (appliedId != null) {
        unawaited(applySavedView(appliedId));
      } else {
        unawaited(_runSearch(state.searchQuery.trim()));
      }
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
  // Saved views belong to the user AND the active collection; the provider
  // rebuilds (and reloads them) on a collection switch. Failures keep the
  // mapped [AppException] in `savedViewError`: 409 = pin limit, 404 = view
  // gone, 400 = filter key the server can no longer apply.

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

  /// Pin cap is enforced server-side (max 4) — a 5th pin is a 409
  /// ([ConflictException] in `savedViewError`).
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

    // The view replaces any typed query (its own spec carries the query).
    state = state.copyWith(
      searchQuery: '',
      searchStatus: WardrobeSearchStatus.loading,
      searchHits: const <WardrobeSearchHit>[],
      clearSearchCursor: true,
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
        // 404: the view was deleted elsewhere — drop it from the bar.
        savedViews: error is NotFoundException
            ? state.savedViews.where((v) => v.id != id).toList(growable: false)
            : null,
      );
    }
  }
}
