import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../items/data/items_controller.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../models/location_models.dart';
import 'items_sort.dart';
import 'locations_repository.dart';
import 'taxonomy_controller.dart';

enum LocationDetailStatus { initial, loading, loaded, notFound, failure }

enum BulkProgressStatus { running, cancelling, done }

class BulkProgress {
  const BulkProgress({
    required this.done,
    required this.total,
    required this.currentLabel,
    required this.status,
  });

  final int done;
  final int total;
  final String currentLabel;
  final BulkProgressStatus status;

  BulkProgress copyWith({
    int? done,
    int? total,
    String? currentLabel,
    BulkProgressStatus? status,
  }) => BulkProgress(
    done: done ?? this.done,
    total: total ?? this.total,
    currentLabel: currentLabel ?? this.currentLabel,
    status: status ?? this.status,
  );
}

class LocationDetailState {
  const LocationDetailState({
    required this.locationId,
    required this.status,
    required this.query,
    required this.viewMode,
    required this.selectedItemIds,
    required this.items,
    required this.total,
    required this.page,
    required this.isLoadingMore,
    this.location,
    this.floorPlan,
    this.error,
    this.isRefreshing = false,
    this.bulkProgress,
  });

  factory LocationDetailState.initial(String locationId) => LocationDetailState(
    locationId: locationId,
    status: LocationDetailStatus.initial,
    query: ItemsQuery(locationIds: [locationId]),
    viewMode: ItemsViewMode.grid,
    selectedItemIds: const <String>{},
    items: const <ItemSummary>[],
    total: 0,
    page: 1,
    isLoadingMore: false,
  );

  final String locationId;
  final LocationDetailStatus status;
  final ItemsQuery query;
  final ItemsViewMode viewMode;
  final Set<String> selectedItemIds;
  final List<ItemSummary> items;
  final int total;
  final int page;
  final bool isLoadingMore;
  final LocationSummary? location;
  final FloorPlan? floorPlan;
  final Object? error;
  final bool isRefreshing;
  final BulkProgress? bulkProgress;

  bool get isSelectionMode => selectedItemIds.isNotEmpty;
  bool get hasMore => items.length < total;
  bool get hasActiveQuery =>
      query.search.trim().isNotEmpty ||
      query.tagIds.isNotEmpty ||
      query.includeArchived ||
      query.photoFilter != PhotoFilter.any ||
      query.sort != ItemsSort.newest ||
      query.pageSize != 25 ||
      query.negateTags ||
      query.customFieldFilters.isNotEmpty ||
      query.itemTypes.isNotEmpty ||
      query.assignedModules.isNotEmpty;

  LocationDetailState copyWith({
    LocationDetailStatus? status,
    ItemsQuery? query,
    ItemsViewMode? viewMode,
    Set<String>? selectedItemIds,
    List<ItemSummary>? items,
    int? total,
    int? page,
    bool? isLoadingMore,
    LocationSummary? location,
    FloorPlan? floorPlan,
    Object? error,
    bool clearError = false,
    bool? isRefreshing,
    BulkProgress? bulkProgress,
    bool clearBulkProgress = false,
  }) {
    // locationIds is locked to [locationId]; ignore any incoming change.
    final nextQuery = (query ?? this.query).copyWith(
      locationIds: this.query.locationIds,
    );
    return LocationDetailState(
      locationId: locationId,
      status: status ?? this.status,
      query: nextQuery,
      viewMode: viewMode ?? this.viewMode,
      selectedItemIds: selectedItemIds ?? this.selectedItemIds,
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      location: location ?? this.location,
      floorPlan: floorPlan ?? this.floorPlan,
      error: clearError ? null : (error ?? this.error),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      bulkProgress: clearBulkProgress
          ? null
          : (bulkProgress ?? this.bulkProgress),
    );
  }
}

/// Result of a bulk action: how many selected items it succeeded / failed
/// for, and whether the user cancelled before every item was attempted.
class BulkOutcome {
  const BulkOutcome({
    required this.succeeded,
    required this.failed,
    this.cancelled = false,
  });

  final int succeeded;
  final int failed;
  final bool cancelled;

  int get attempted => succeeded + failed;
  bool get hasFailures => failed > 0;
}

final locationDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<LocationDetailController, LocationDetailState, String>((
      ref,
      locationId,
    ) {
      // Rebuild for the new collection after a group switch: the old
      // location (and its items) belong to the previous group.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = LocationDetailController(
        locationId: locationId,
        repository: ref.read(locationsRepositoryProvider),
        itemsRepository: ref.read(itemsRepositoryProvider),
        cancelToken: cancelToken,
        // The location tree lives in the long-lived taxonomy provider; a
        // delete from the detail screen must not leave it stale until the
        // WebSocket echo (if any) arrives.
        onLocationsChanged: () =>
            ref.read(taxonomyControllerProvider.notifier).refresh(),
      ).._loadInitial();
      // Header (name, counts, children) changes when any location changes.
      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(
            locationMutated: (_) => unawaited(controller.refreshLocation()),
          );
        });
      });
      return controller;
    });

class LocationDetailController extends StateNotifier<LocationDetailState> {
  LocationDetailController({
    required String locationId,
    required LocationsRepository repository,
    required ItemsRepository itemsRepository,
    required CancelToken cancelToken,
    Future<void> Function()? onLocationsChanged,
  }) : _repository = repository,
       _itemsRepo = itemsRepository,
       _cancelToken = cancelToken,
       _onLocationsChanged = onLocationsChanged,
       super(LocationDetailState.initial(locationId));

  final LocationsRepository _repository;
  final ItemsRepository _itemsRepo;
  final CancelToken _cancelToken;
  final Future<void> Function()? _onLocationsChanged;
  SharedPreferencesAsync? _prefsInst;
  SharedPreferencesAsync get _prefs => _prefsInst ??= SharedPreferencesAsync();
  Timer? _searchDebounce;
  int _requestId = 0;

  /// Most recent bulk result, for screens that fire a bulk action without
  /// awaiting it (sheet callbacks). Cleared by [clearBulkOutcome].
  BulkOutcome? get lastBulkOutcome => _lastBulkOutcome;
  BulkOutcome? _lastBulkOutcome;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  /// Like `state =` but a no-op once the provider is disposed (the screen
  /// was popped or the group switched while a request was in flight).
  void _emit(LocationDetailState next) {
    if (mounted) state = next;
  }

  /// Like [_emit] but reads `state` only while mounted (the getter throws
  /// after dispose).
  void _update(LocationDetailState Function(LocationDetailState) change) {
    if (mounted) state = change(state);
  }

  bool get _locationMissing =>
      state.status == LocationDetailStatus.notFound ||
      (state.status == LocationDetailStatus.failure && state.location == null);

  Future<void> _loadInitial() async {
    await _loadPrefsViewMode();
    _update((s) => s.copyWith(status: LocationDetailStatus.loading));
    await _loadLocation();
    if (!mounted || _locationMissing) return;
    await _loadPage(state.query, showLoading: true);
  }

  /// Public retry hook — alias for [reload]. Kept so the screen's
  /// `onRetry: controller.load` (existing pre-Task-4 call site) keeps working.
  Future<void> load() => reload();

  Future<void> _loadPrefsViewMode() async {
    try {
      final stored = await _prefs.getString(Env.keyItemsViewMode);
      if (stored == ItemsViewMode.table.name) {
        _update((s) => s.copyWith(viewMode: ItemsViewMode.table));
      }
    } catch (_) {
      // keep default grid
    }
  }

  Future<void> _loadLocation() async {
    try {
      final loc = await _repository.getLocation(
        state.locationId,
        cancelToken: _cancelToken,
      );
      FloorPlan? fp;
      try {
        fp = await _repository.fetchFloorPlan(
          state.locationId,
          cancelToken: _cancelToken,
        );
      } catch (e) {
        printLog('[LocationDetailController] fetchFloorPlan: $e');
      }
      if (!mounted) return;
      // copyWith cannot clear floorPlan, so rebuild it explicitly: a plan
      // deleted elsewhere must disappear on refresh.
      _emit(
        LocationDetailState(
          locationId: state.locationId,
          status: state.status == LocationDetailStatus.notFound
              ? LocationDetailStatus.loading
              : state.status,
          query: state.query,
          viewMode: state.viewMode,
          selectedItemIds: state.selectedItemIds,
          items: state.items,
          total: state.total,
          page: state.page,
          isLoadingMore: state.isLoadingMore,
          location: loc,
          floorPlan: fp,
          error: state.error,
          isRefreshing: state.isRefreshing,
          bulkProgress: state.bulkProgress,
        ),
      );
    } on NotFoundException {
      _update((s) => s.copyWith(status: LocationDetailStatus.notFound));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      _update(
        (s) => s.copyWith(status: LocationDetailStatus.failure, error: e),
      );
    } catch (e) {
      _update(
        (s) => s.copyWith(status: LocationDetailStatus.failure, error: e),
      );
    }
  }

  Future<void> _loadPage(ItemsQuery query, {required bool showLoading}) async {
    final requestId = ++_requestId;
    _update(
      (s) => s.copyWith(
        query: query,
        status: showLoading && state.items.isEmpty
            ? LocationDetailStatus.loading
            : null,
        clearError: true,
      ),
    );
    try {
      final page = await _itemsRepo.fetchItems(
        query,
        cancelToken: _cancelToken,
      );
      if (requestId != _requestId || !mounted) return;
      _update(
        (s) => s.copyWith(
          query: query,
          items: sortItemsClient(page.items, query.sort),
          total: page.total,
          page: query.page,
          status: LocationDetailStatus.loaded,
        ),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      _onPageError(requestId, e);
    } catch (e) {
      _onPageError(requestId, e);
    }
  }

  void _onPageError(int requestId, Object error) {
    if (requestId != _requestId || !mounted) return;
    printLog('[LocationDetailController] fetchItems: $error');
    _update(
      (s) => s.copyWith(
        // Keep showing what we have; only an empty list becomes a failure.
        status: state.items.isEmpty
            ? LocationDetailStatus.failure
            : LocationDetailStatus.loaded,
        error: error,
      ),
    );
  }

  void updateSearch(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: Env.searchDebounceMsec),
      () {
        if (!mounted) return;
        _loadPage(
          state.query.copyWith(search: value.trim(), page: 1),
          showLoading: false,
        );
      },
    );
  }

  Future<void> applyFilters({
    List<String>? tagIds,
    bool? includeArchived,
    PhotoFilter? photoFilter,
    int? pageSize,
    bool? negateTags,
    List<String>? customFieldFilters,
    List<String>? itemTypes,
    List<String>? assignedModules,
  }) async {
    await _loadPage(
      state.query.copyWith(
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
      showLoading: false,
    );
  }

  Future<void> applySort(ItemsSort sort) async {
    await _loadPage(
      state.query.copyWith(sort: sort, page: 1),
      showLoading: false,
    );
  }

  Future<void> clearFilters() async {
    _searchDebounce?.cancel();
    await _loadPage(
      state.query.copyWith(
        search: '',
        tagIds: const <String>[],
        includeArchived: false,
        photoFilter: PhotoFilter.any,
        sort: ItemsSort.newest,
        pageSize: 25,
        negateTags: false,
        customFieldFilters: const <String>[],
        itemTypes: const <String>[],
        assignedModules: const <String>[],
        page: 1,
      ),
      showLoading: false,
    );
  }

  Future<void> setViewMode(ItemsViewMode mode) async {
    _update((s) => s.copyWith(viewMode: mode));
    try {
      await _prefs.setString(Env.keyItemsViewMode, mode.name);
    } catch (_) {
      // Preference persistence is best-effort.
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    // A search/filter/sort change while this page is in flight bumps
    // _requestId; the stale page must not be appended to the new results.
    final requestId = _requestId;
    _update((s) => s.copyWith(isLoadingMore: true, clearError: true));
    final nextQuery = state.query.copyWith(page: state.page + 1);
    try {
      final page = await _itemsRepo.fetchItems(
        nextQuery,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      if (requestId != _requestId) {
        _update((s) => s.copyWith(isLoadingMore: false));
        return;
      }
      // Items can shift between pages (moves/deletes elsewhere); keep the
      // first occurrence so the grid never shows a duplicate tile.
      final seen = state.items.map((i) => i.id).toSet();
      final combined = sortItemsClient([
        ...state.items,
        ...page.items.where((i) => seen.add(i.id)),
      ], nextQuery.sort);
      _update(
        (s) => s.copyWith(
          query: nextQuery,
          items: combined,
          total: page.total,
          page: nextQuery.page,
          isLoadingMore: false,
        ),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      _update((s) => s.copyWith(isLoadingMore: false, error: e));
    } catch (e) {
      _update((s) => s.copyWith(isLoadingMore: false, error: e));
    }
  }

  void enterSelection(String id) {
    state = state.copyWith(selectedItemIds: {id});
  }

  void toggleSelection(String id) {
    final next = {...state.selectedItemIds};
    if (!next.add(id)) next.remove(id);
    state = state.copyWith(selectedItemIds: next);
  }

  /// Selects every item loaded so far.
  void selectAll() {
    state = state.copyWith(
      selectedItemIds: state.items.map((i) => i.id).toSet(),
    );
  }

  void clearSelection() {
    state = state.copyWith(selectedItemIds: const <String>{});
  }

  /// Re-fetches the location header and the first page of items for the
  /// current search/filters/sort, keeping what is on screen meanwhile
  /// (pull-to-refresh, retry, after edits and bulk actions).
  Future<void> reload() async {
    if (!mounted) return;
    _searchDebounce?.cancel();
    _requestId++;
    final locationWasMissing = _locationMissing;
    _update(
      (s) => s.copyWith(
        isRefreshing: true,
        clearError: true,
        status:
            locationWasMissing || state.status == LocationDetailStatus.initial
            ? LocationDetailStatus.loading
            : null,
      ),
    );
    await _loadLocation();
    if (!mounted) return;
    if (!_locationMissing) {
      await _loadPage(state.query.copyWith(page: 1), showLoading: true);
    }
    _update((s) => s.copyWith(isRefreshing: false));
  }

  /// Re-fetches only the location header (name, parent, children, floor
  /// plan) — e.g. after editing the location.
  Future<void> refreshLocation() => _loadLocation();

  /// Deletes this location. Returns true on success; on failure the error
  /// is stored in `state.error` and false is returned so the screen can
  /// tell the user. Navigation is the screen's job.
  ///
  /// [items] says where the location's items go (409 `location_has_items`
  /// otherwise); child locations become top-level ones.
  Future<bool> deleteLocation({
    LocationItemsOnDelete items = LocationItemsOnDelete.none,
  }) async {
    try {
      await _repository.deleteLocation(
        state.locationId,
        items: items,
        cancelToken: _cancelToken,
      );
    } on DioException catch (e) {
      if (e.type != DioExceptionType.cancel) {
        _update((s) => s.copyWith(error: e));
      }
      return false;
    } catch (e) {
      _update((s) => s.copyWith(error: e));
      return false;
    }
    final refresh = _onLocationsChanged;
    if (refresh != null && mounted) {
      unawaited(refresh().catchError((Object _) {}));
    }
    return true;
  }

  Future<BulkOutcome> bulkDelete() => _runBulk(
    action: (id) => _itemsRepo.deleteItem(id, cancelToken: _cancelToken),
  );

  Future<BulkOutcome> bulkDuplicate({String? copyPrefix}) => _runBulk(
    action: (id) => _itemsRepo.duplicateItem(
      id,
      ItemDuplicateRequest(copyPrefix: copyPrefix),
      cancelToken: _cancelToken,
    ),
  );

  Future<BulkOutcome> bulkCreateMaintenance(MaintenanceEntryCreate body) =>
      _runBulk(
        action: (id) => _itemsRepo.createMaintenanceEntry(
          id,
          body,
          cancelToken: _cancelToken,
        ),
      );

  Future<BulkOutcome> bulkSetLocation(String locationId) =>
      _bulkEdit(BulkEditAction.setLocation, locationId);

  Future<BulkOutcome> bulkAddTags(List<String> tagIds) => tagIds.isEmpty
      ? Future.value(const BulkOutcome(succeeded: 0, failed: 0))
      : _bulkEdit(BulkEditAction.addTags, tagIds.join(','));

  Future<BulkOutcome> bulkRemoveTags(List<String> tagIds) => tagIds.isEmpty
      ? Future.value(const BulkOutcome(succeeded: 0, failed: 0))
      : _bulkEdit(BulkEditAction.removeTags, tagIds.join(','));

  Future<BulkOutcome> bulkSetField(String quantityValue) =>
      _bulkEdit(BulkEditAction.setField, 'quantity:$quantityValue');

  /// One `POST /items/bulk-edit` call. The endpoint answers 200 even when
  /// it fails, reporting problems in `errors`, so both paths count.
  Future<BulkOutcome> _bulkEdit(BulkEditAction action, String value) async {
    final ids = state.selectedItemIds.toList(growable: false);
    if (ids.isEmpty) return const BulkOutcome(succeeded: 0, failed: 0);
    BulkOutcome outcome;
    try {
      final result = await _itemsRepo.bulkEdit(
        BulkEditRequest(itemIds: ids, action: action, value: value),
        cancelToken: _cancelToken,
      );
      final succeeded = result.errors.isEmpty
          ? ids.length
          : result.updated.clamp(0, ids.length);
      outcome = BulkOutcome(
        succeeded: succeeded,
        failed: ids.length - succeeded,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        return const BulkOutcome(succeeded: 0, failed: 0, cancelled: true);
      }
      printLog('[LocationDetailController] bulkEdit failed: $e');
      outcome = BulkOutcome(succeeded: 0, failed: ids.length);
    } catch (e) {
      printLog('[LocationDetailController] bulkEdit failed: $e');
      outcome = BulkOutcome(succeeded: 0, failed: ids.length);
    }
    return _finishBulk(outcome);
  }

  Future<BulkOutcome> _runBulk({
    required Future<void> Function(String) action,
  }) async {
    final ids = state.selectedItemIds.toList(growable: false);
    if (ids.isEmpty) return const BulkOutcome(succeeded: 0, failed: 0);
    var succeeded = 0;
    var failed = 0;
    var cancelled = false;
    for (var i = 0; i < ids.length; i++) {
      if (!mounted) break;
      if (state.bulkProgress?.status == BulkProgressStatus.cancelling) {
        cancelled = true;
        break;
      }
      final id = ids[i];
      state = state.copyWith(
        bulkProgress: BulkProgress(
          done: i,
          total: ids.length,
          currentLabel: _labelForId(id),
          status: BulkProgressStatus.running,
        ),
      );
      try {
        await action(id);
        succeeded++;
      } on DioException catch (e) {
        if (e.type == DioExceptionType.cancel) {
          cancelled = true;
          break;
        }
        failed++;
        printLog('[LocationDetailController] bulk op failed for $id: $e');
      } catch (e) {
        failed++;
        printLog('[LocationDetailController] bulk op failed for $id: $e');
      }
    }
    if (mounted && state.bulkProgress != null) {
      state = state.copyWith(
        bulkProgress: state.bulkProgress!.copyWith(
          done: succeeded + failed,
          status: BulkProgressStatus.done,
        ),
      );
    }
    _update((s) => s.copyWith(clearBulkProgress: true));
    return _finishBulk(
      BulkOutcome(succeeded: succeeded, failed: failed, cancelled: cancelled),
    );
  }

  Future<BulkOutcome> _finishBulk(BulkOutcome outcome) async {
    _lastBulkOutcome = outcome;
    if (!mounted) return outcome;
    state = state.copyWith(selectedItemIds: const <String>{});
    if (outcome.attempted > 0) await reload();
    return outcome;
  }

  void clearBulkOutcome() => _lastBulkOutcome = null;

  void cancelBulkProgress() {
    final p = state.bulkProgress;
    if (p == null) return;
    state = state.copyWith(
      bulkProgress: p.copyWith(status: BulkProgressStatus.cancelling),
    );
  }

  String _labelForId(String id) {
    for (final item in state.items) {
      if (item.id == id) return item.name;
    }
    return '';
  }

  @visibleForTesting
  void setItemsForTest(List<ItemSummary> items) {
    state = state.copyWith(
      items: items,
      total: items.length,
      status: LocationDetailStatus.loaded,
    );
  }

  @visibleForTesting
  void setTotalForTest(int total) {
    state = state.copyWith(total: total);
  }

  @visibleForTesting
  void setItemsViewModeForTest(ItemsViewMode mode) {
    state = state.copyWith(viewMode: mode);
  }

  @visibleForTesting
  void setBulkProgressForTest(BulkProgress? progress) {
    state = state.copyWith(
      bulkProgress: progress,
      clearBulkProgress: progress == null,
    );
  }
}
