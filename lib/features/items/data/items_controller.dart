import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/env.dart';
import '../../../core/events/local_mutation_event_bus_provider.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../models/item_models.dart';
import 'items_repository.dart';
import '../../settings/controllers/active_group_notifier.dart';

enum ItemsStatus { initial, loading, loaded, empty, failure }

enum BulkEditStatus { idle, submitting, success, partialSuccess, failure }

enum ItemsViewMode { grid, table }

class ItemsState {
  const ItemsState({
    required this.query,
    required this.items,
    required this.total,
    required this.status,
    required this.isRefreshing,
    required this.isLoadingMore,
    this.error,
    this.appendError,
    required this.selectedItemIds,
    required this.bulkEditStatus,
    this.lastBulkEditResult,
    this.bulkEditError,
    required this.viewMode,
  });

  const ItemsState.initial()
    : query = const ItemsQuery(),
      items = const <ItemSummary>[],
      total = 0,
      status = ItemsStatus.initial,
      isRefreshing = false,
      isLoadingMore = false,
      error = null,
      appendError = null,
      selectedItemIds = const <String>{},
      bulkEditStatus = BulkEditStatus.idle,
      lastBulkEditResult = null,
      bulkEditError = null,
      viewMode = ItemsViewMode.grid;

  final ItemsQuery query;
  final List<ItemSummary> items;
  final int total;
  final ItemsStatus status;
  final bool isRefreshing;
  final bool isLoadingMore;
  final Object? error;
  final Object? appendError;
  final Set<String> selectedItemIds;
  final BulkEditStatus bulkEditStatus;
  final BulkEditResult? lastBulkEditResult;
  final Object? bulkEditError;
  final ItemsViewMode viewMode;

  bool get hasActiveQuery =>
      query.search.trim().isNotEmpty ||
      query.locationIds.isNotEmpty ||
      query.tagIds.isNotEmpty ||
      query.includeArchived ||
      query.photoFilter != PhotoFilter.any ||
      query.sort != ItemsSort.newest ||
      query.pageSize != 25 ||
      query.negateTags ||
      query.customFieldFilters.isNotEmpty ||
      query.itemTypes.isNotEmpty ||
      query.assignedModules.isNotEmpty;

  bool get hasMore => items.length < total;
  bool get isSelectionMode => selectedItemIds.isNotEmpty;
  int get shownCount => items.length;

  ItemsState copyWith({
    ItemsQuery? query,
    List<ItemSummary>? items,
    int? total,
    ItemsStatus? status,
    bool? isRefreshing,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
    Object? appendError,
    bool clearAppendError = false,
    Set<String>? selectedItemIds,
    BulkEditStatus? bulkEditStatus,
    BulkEditResult? lastBulkEditResult,
    bool clearLastBulkEditResult = false,
    Object? bulkEditError,
    bool clearBulkEditError = false,
    ItemsViewMode? viewMode,
  }) {
    return ItemsState(
      query: query ?? this.query,
      items: items ?? this.items,
      total: total ?? this.total,
      status: status ?? this.status,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
      appendError: clearAppendError ? null : (appendError ?? this.appendError),
      selectedItemIds: selectedItemIds ?? this.selectedItemIds,
      bulkEditStatus: bulkEditStatus ?? this.bulkEditStatus,
      lastBulkEditResult: clearLastBulkEditResult
          ? null
          : (lastBulkEditResult ?? this.lastBulkEditResult),
      bulkEditError: clearBulkEditError
          ? null
          : (bulkEditError ?? this.bulkEditError),
      viewMode: viewMode ?? this.viewMode,
    );
  }
}

final itemsControllerProvider =
    StateNotifierProvider<ItemsController, ItemsState>((ref) {
      // Rebuild for the new collection after a switch (shell keeps this
      // alive); `select` compares by value so startup re-sets are no-ops.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller =
          ItemsController(
              repository: ref.read(itemsRepositoryProvider),
              cancelToken: cancelToken,
            )
            ..load()
            .._loadViewMode();

      // Remote/local item mutations refresh in place. `invalidateSelf` used
      // to rebuild the controller, wiping search, filters, sort, selection
      // and loaded pages on every WS echo (including the user's own edits).
      // Bursts (bulk edits fan out one event per item) coalesce into one
      // refetch.
      Timer? mutationDebounce;
      void scheduleRefresh() {
        mutationDebounce?.cancel();
        mutationDebounce = Timer(
          const Duration(milliseconds: 400),
          () => unawaited(controller.refreshAfterItemMutation()),
        );
      }

      ref.onDispose(() => mutationDebounce?.cancel());

      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            itemCreated: (_) => scheduleRefresh(),
            itemUpdated: (_) => scheduleRefresh(),
            itemDeleted: (_) => scheduleRefresh(),
            // Cards show tag names/colors; a rename or delete changes them.
            tagMutated: (_) => scheduleRefresh(),
          );
        });
      });

      // Offline-queued edits/deletes from the detail/form screens never echo
      // over WS until they sync; the local bus covers them.
      final localSub = ref
          .read(localMutationEventBusProvider)
          .events
          .where((e) => e.entityType == 'item')
          .listen((_) => scheduleRefresh());
      ref.onDispose(localSub.cancel);

      return controller;
    });

class ItemsController extends StateNotifier<ItemsState> {
  ItemsController({
    required ItemsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ItemsState.initial());

  final ItemsRepository _repository;
  final CancelToken _cancelToken;
  SharedPreferencesAsync? _prefsInst;
  SharedPreferencesAsync get _prefs => _prefsInst ??= SharedPreferencesAsync();

  Timer? _searchDebounce;
  int _requestId = 0;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  Future<void> load() async {
    await _loadPage(
      query: state.query.copyWith(page: 1),
      showLoadingState: true,
      refreshing: false,
    );
  }

  Future<void> refresh() async {
    state = state.copyWith(
      isRefreshing: true,
      clearError: true,
      clearAppendError: true,
    );

    try {
      await _loadPage(
        query: state.query.copyWith(page: 1),
        showLoadingState: state.items.isEmpty,
        refreshing: true,
      );
    } finally {
      state = state.copyWith(isRefreshing: false);
    }
  }

  Future<void> retry() => load();

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) {
      return;
    }

    final requestId = _requestId;
    state = state.copyWith(isLoadingMore: true, clearAppendError: true);
    try {
      final nextQuery = state.query.copyWith(page: state.query.page + 1);
      final page = await _repository.fetchItems(
        nextQuery,
        cancelToken: _cancelToken,
      );
      // A search/filter/refresh started meanwhile: this page belongs to the
      // old query and must not be appended to the new results.
      if (requestId != _requestId) return;
      // Offset paging shifts when items are created/deleted between pages;
      // drop rows already shown instead of rendering duplicates.
      final seen = {for (final item in state.items) item.id};
      final combined = [
        ...state.items,
        ...page.items.where((item) => seen.add(item.id)),
      ];
      state = state.copyWith(
        query: nextQuery,
        items: combined,
        total: page.total,
        status: combined.isEmpty ? ItemsStatus.empty : ItemsStatus.loaded,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;
      printError(e, null, '[ItemsController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, appendError: e);
    } catch (error) {
      if (requestId != _requestId) return;
      printError(error, null, '[ItemsController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, appendError: error);
    }
  }

  Future<void> retryLoadMore() => loadMore();

  void updateSearch(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: Env.searchDebounceMsec),
      () {
        unawaited(
          _applyQuery(state.query.copyWith(search: value.trim(), page: 1)),
        );
      },
    );
  }

  Future<void> applyFilters({
    List<String>? locationIds,
    List<String>? tagIds,
    bool? includeArchived,
    PhotoFilter? photoFilter,
    int? pageSize,
    bool? negateTags,
    List<String>? customFieldFilters,
    List<String>? itemTypes,
    List<String>? assignedModules,
  }) {
    return _applyQuery(
      state.query.copyWith(
        locationIds: locationIds ?? state.query.locationIds,
        tagIds: tagIds ?? state.query.tagIds,
        includeArchived: includeArchived ?? state.query.includeArchived,
        photoFilter: photoFilter ?? state.query.photoFilter,
        pageSize: pageSize ?? state.query.pageSize,
        negateTags: negateTags ?? state.query.negateTags,
        customFieldFilters:
            customFieldFilters ?? state.query.customFieldFilters,
        itemTypes: itemTypes ?? state.query.itemTypes,
        assignedModules: assignedModules ?? state.query.assignedModules,
        page: 1,
      ),
    );
  }

  Future<void> applySort(ItemsSort sort) {
    return _applyQuery(state.query.copyWith(sort: sort, page: 1));
  }

  Future<void> clearFilters() {
    return _applyQuery(
      state.query.copyWith(
        search: '',
        locationIds: const <String>[],
        tagIds: const <String>[],
        includeArchived: false,
        photoFilter: PhotoFilter.any,
        sort: ItemsSort.newest,
        page: 1,
        pageSize: 25,
        negateTags: false,
        customFieldFilters: const <String>[],
        itemTypes: const <String>[],
        assignedModules: const <String>[],
      ),
    );
  }

  void enterSelection(String itemId) {
    state = state.copyWith(selectedItemIds: {itemId});
  }

  void toggleSelection(String itemId) {
    final next = {...state.selectedItemIds};
    if (!next.add(itemId)) {
      next.remove(itemId);
    }
    state = state.copyWith(selectedItemIds: next);
  }

  void clearSelection() {
    state = state.copyWith(selectedItemIds: const <String>{});
  }

  /// Selects every loaded row (the backend has no "select all matching").
  void selectAll() {
    state = state.copyWith(
      selectedItemIds: {for (final item in state.items) item.id},
    );
  }

  /// Moves the selected items to the trash in one bulk `delete` request.
  /// Items that are still listed afterwards stay selected (the refresh drops
  /// the deleted ones) so the user can retry them.
  Future<({int deleted, int failed})> deleteSelected() async {
    final ids = state.selectedItemIds.toList(growable: false);
    if (ids.isEmpty) return (deleted: 0, failed: 0);

    state = state.copyWith(
      bulkEditStatus: BulkEditStatus.submitting,
      clearBulkEditError: true,
      clearLastBulkEditResult: true,
    );
    var deleted = 0;
    try {
      final result = await _repository.bulkEdit(
        BulkEditRequest(itemIds: ids, action: BulkEditAction.delete, value: ''),
        cancelToken: _cancelToken,
      );
      deleted = result.updated.clamp(0, ids.length);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return (deleted: 0, failed: 0);
      printError(e, null, '[ItemsController] deleteSelected failed');
    } catch (error) {
      printError(error, null, '[ItemsController] deleteSelected failed');
    }
    final failed = ids.length - deleted;
    if (!mounted) return (deleted: deleted, failed: failed);

    state = state.copyWith(bulkEditStatus: BulkEditStatus.idle);
    await refreshAfterItemMutation();
    return (deleted: deleted, failed: failed);
  }

  /// Re-fetches every page loaded so far in one request (page 1 with
  /// `pageSize * pages`) so a WS echo or a save elsewhere does not collapse a
  /// deep-scrolled list back to page 1. `query.page` keeps pointing at the
  /// last loaded page, so the next [loadMore] offset stays correct.
  Future<void> refreshAfterItemMutation() async {
    if (!mounted) return;
    final requestId = ++_requestId;
    final loadedPages = state.query.page < 1 ? 1 : state.query.page;
    final query = state.query.copyWith(page: loadedPages);
    final fetchQuery = state.query.copyWith(
      page: 1,
      pageSize: state.query.pageSize * loadedPages,
    );
    final previousItems = state.items;

    state = state.copyWith(
      query: query,
      isRefreshing: true,
      isLoadingMore: false,
      clearError: true,
      clearAppendError: true,
    );

    try {
      final page = await _repository.fetchItems(
        fetchQuery,
        cancelToken: _cancelToken,
      );
      if (requestId != _requestId) {
        return;
      }

      final items = page.items;
      final visibleIds = items.map((item) => item.id).toSet();
      final selectedItemIds = state.selectedItemIds
          .where(visibleIds.contains)
          .toSet();

      state = state.copyWith(
        query: query,
        items: items,
        total: page.total,
        status: items.isEmpty ? ItemsStatus.empty : ItemsStatus.loaded,
        isRefreshing: false,
        selectedItemIds: selectedItemIds,
        clearError: true,
        clearAppendError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;
      printError(e, null, '[ItemsController] refreshAfterItemMutation failed');
      state = state.copyWith(
        query: query,
        status: state.items.isEmpty ? ItemsStatus.failure : state.status,
        error: e,
        isRefreshing: false,
      );
    } catch (error) {
      if (requestId != _requestId) {
        return;
      }

      printError(
        error,
        null,
        '[ItemsController] refreshAfterItemMutation failed',
      );
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? ItemsStatus.failure : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }

  Future<void> applyBulkEdit(BulkEditAction action, String value) async {
    final selectedIds = state.selectedItemIds.toList(growable: false);
    if (selectedIds.isEmpty) {
      return;
    }

    final normalizedValue = value.trim();
    if (action == BulkEditAction.setField &&
        !_isSupportedSetFieldValue(normalizedValue)) {
      state = state.copyWith(
        bulkEditStatus: BulkEditStatus.failure,
        bulkEditError: const FormatException('Unsupported custom field value.'),
        clearLastBulkEditResult: true,
      );
      return;
    }

    state = state.copyWith(
      bulkEditStatus: BulkEditStatus.submitting,
      clearBulkEditError: true,
      clearLastBulkEditResult: true,
    );

    try {
      final result = await _repository.bulkEdit(
        BulkEditRequest(
          itemIds: selectedIds,
          action: action,
          value: normalizedValue,
        ),
        cancelToken: _cancelToken,
      );

      final bulkStatus = result.errors.isEmpty
          ? BulkEditStatus.success
          : BulkEditStatus.partialSuccess;

      state = state.copyWith(
        bulkEditStatus: bulkStatus,
        lastBulkEditResult: result,
        selectedItemIds: const <String>{},
      );

      await _loadPage(
        query: state.query.copyWith(page: 1),
        showLoadingState: false,
        refreshing: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[ItemsController] applyBulkEdit failed');
      state = state.copyWith(
        bulkEditStatus: BulkEditStatus.failure,
        bulkEditError: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ItemsController] applyBulkEdit failed');
      state = state.copyWith(
        bulkEditStatus: BulkEditStatus.failure,
        bulkEditError: error,
      );
    }
  }

  void clearBulkEditFeedback() {
    state = state.copyWith(
      bulkEditStatus: BulkEditStatus.idle,
      clearLastBulkEditResult: true,
      clearBulkEditError: true,
    );
  }

  // Phase 15: View mode persistence

  Future<void> _loadViewMode() async {
    try {
      final stored = await _prefs.getString(Env.keyItemsViewMode);
      if (stored == 'table') {
        state = state.copyWith(viewMode: ItemsViewMode.table);
      }
    } catch (e) {
      printLog('[ItemsController] _loadViewMode: $e');
      // Keep default ItemsViewMode.grid on error.
    }
  }

  Future<void> setViewMode(ItemsViewMode mode) async {
    state = state.copyWith(viewMode: mode);
    try {
      await _prefs.setString(Env.keyItemsViewMode, mode.name);
    } catch (e) {
      printLog('[ItemsController] setViewMode: $e');
    }
  }

  // Phase 15: Import / Export / Asset-ID lookup

  Future<int> importItems(File csvFile) =>
      _repository.importItems(csvFile, cancelToken: _cancelToken);

  Future<Uint8List> exportItems() =>
      _repository.exportItems(cancelToken: _cancelToken);

  Future<Uint8List> exportSelected() {
    final ids = state.selectedItemIds.toList(growable: false);
    return _repository.exportItems(itemIds: ids, cancelToken: _cancelToken);
  }

  Future<bool> saveAsTemplate(String itemId) async {
    try {
      await _repository.saveAsTemplate(itemId, cancelToken: _cancelToken);
      return true;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return false;
      printLog('[ItemsController] saveAsTemplate: $e');
      return false;
    } catch (e) {
      printLog('[ItemsController] saveAsTemplate: $e');
      return false;
    }
  }

  Future<ItemSummary?> lookupByAssetId(String assetId) =>
      _repository.getItemByAssetId(assetId, cancelToken: _cancelToken);

  Future<void> _applyQuery(ItemsQuery query) async {
    _searchDebounce?.cancel();
    await _loadPage(query: query, showLoadingState: true, refreshing: false);
  }

  Future<void> _loadPage({
    required ItemsQuery query,
    required bool showLoadingState,
    required bool refreshing,
  }) async {
    final requestId = ++_requestId;
    final previousItems = state.items;

    // isLoadingMore is reset because an in-flight loadMore for the previous
    // query bails out on the requestId check without touching state.
    if (showLoadingState) {
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? ItemsStatus.loading : state.status,
        // With results on screen there is no full-page spinner; flag a
        // refresh so the list shows its progress bar while the new
        // search/filter/sort loads.
        isRefreshing: previousItems.isNotEmpty ? true : state.isRefreshing,
        isLoadingMore: false,
        clearError: true,
        clearAppendError: true,
      );
    } else {
      state = state.copyWith(
        query: query,
        isLoadingMore: false,
        clearError: true,
        clearAppendError: true,
      );
    }

    try {
      final page = await _repository.fetchItems(
        query,
        cancelToken: _cancelToken,
      );
      if (requestId != _requestId) {
        return;
      }

      final items = page.items;
      state = state.copyWith(
        query: query,
        items: items,
        total: page.total,
        status: items.isEmpty ? ItemsStatus.empty : ItemsStatus.loaded,
        isRefreshing: false,
        clearError: true,
        clearAppendError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;
      printError(e, null, '[ItemsController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: state.items.isEmpty ? ItemsStatus.failure : state.status,
        error: e,
        isRefreshing: false,
      );
    } catch (error) {
      if (requestId != _requestId) {
        return;
      }

      printError(error, null, '[ItemsController] _loadPage failed');
      state = state.copyWith(
        query: query,
        status: previousItems.isEmpty ? ItemsStatus.failure : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }

  bool _isSupportedSetFieldValue(String value) {
    final parts = value.split(':');
    if (parts.length != 2 || parts.first != 'quantity') {
      return false;
    }

    // Backend parses with Sscanf("%d"): "2.5" silently becomes 2 and "-1"
    // is stored as-is, so only whole non-negative numbers are accepted.
    final quantity = int.tryParse(parts.last);
    return quantity != null && quantity >= 0;
  }
}
