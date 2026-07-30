import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../items/data/items_controller.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../models/location_models.dart';
import 'items_sort.dart';
import 'locations_repository.dart';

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

final locationDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<LocationDetailController, LocationDetailState, String>((
      ref,
      locationId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return LocationDetailController(
        locationId: locationId,
        repository: ref.read(locationsRepositoryProvider),
        itemsRepository: ref.read(itemsRepositoryProvider),
        cancelToken: cancelToken,
      ).._loadInitial();
    });

class LocationDetailController extends StateNotifier<LocationDetailState> {
  LocationDetailController({
    required String locationId,
    required LocationsRepository repository,
    required ItemsRepository itemsRepository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _itemsRepo = itemsRepository,
       _cancelToken = cancelToken,
       super(LocationDetailState.initial(locationId));

  final LocationsRepository _repository;
  final ItemsRepository _itemsRepo;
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

  Future<void> _loadInitial() async {
    await _loadPrefsViewMode();
    await _loadLocation();
    await _loadPage(state.query, showLoading: true);
  }

  /// Public retry hook — alias for [reload]. Kept so the screen's
  /// `onRetry: controller.load` (existing pre-Task-4 call site) keeps working.
  Future<void> load() => reload();

  Future<void> _loadPrefsViewMode() async {
    try {
      final stored = await _prefs.getString(Env.keyItemsViewMode);
      if (stored == ItemsViewMode.table.name) {
        state = state.copyWith(viewMode: ItemsViewMode.table);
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
      if (mounted) {
        state = state.copyWith(
          status: LocationDetailStatus.loaded,
          location: loc,
          floorPlan: fp,
        );
      }
    } on NotFoundException {
      if (mounted) {
        state = state.copyWith(status: LocationDetailStatus.notFound);
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (mounted) {
        state = state.copyWith(status: LocationDetailStatus.failure, error: e);
      }
    } catch (e) {
      if (mounted) {
        state = state.copyWith(status: LocationDetailStatus.failure, error: e);
      }
    }
  }

  Future<void> _loadPage(ItemsQuery query, {required bool showLoading}) async {
    final requestId = ++_requestId;
    if (showLoading) {
      state = state.copyWith(
        query: query,
        status: state.items.isEmpty
            ? LocationDetailStatus.loading
            : state.status,
        clearError: true,
      );
    } else {
      state = state.copyWith(query: query, clearError: true);
    }
    try {
      final page = await _itemsRepo.fetchItems(
        query,
        cancelToken: _cancelToken,
      );
      if (requestId != _requestId) return;
      final items = sortItemsClient(page.items, query.sort);
      state = state.copyWith(
        query: query,
        items: items,
        total: page.total,
        page: query.page,
        status: items.isEmpty ? LocationDetailStatus.loaded : state.status,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;
      if (mounted) {
        state = state.copyWith(
          status: state.items.isEmpty
              ? LocationDetailStatus.failure
              : state.status,
          error: e,
        );
      }
    } catch (e) {
      if (requestId != _requestId) return;
      if (mounted) {
        state = state.copyWith(
          status: state.items.isEmpty
              ? LocationDetailStatus.failure
              : state.status,
          error: e,
        );
      }
    }
  }

  void updateSearch(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      const Duration(milliseconds: Env.searchDebounceMsec),
      () {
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
    state = state.copyWith(viewMode: mode);
    await _prefs.setString(Env.keyItemsViewMode, mode.name);
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    final nextQuery = state.query.copyWith(page: state.page + 1);
    try {
      final page = await _itemsRepo.fetchItems(
        nextQuery,
        cancelToken: _cancelToken,
      );
      final combined = sortItemsClient([
        ...state.items,
        ...page.items,
      ], nextQuery.sort);
      state = state.copyWith(
        query: nextQuery,
        items: combined,
        total: page.total,
        page: nextQuery.page,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      state = state.copyWith(isLoadingMore: false, error: e);
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e);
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

  void clearSelection() {
    state = state.copyWith(selectedItemIds: const <String>{});
  }

  Future<void> reload() async {
    _searchDebounce?.cancel();
    _requestId++;
    state = LocationDetailState.initial(state.locationId);
    await _loadPrefsViewMode();
    await _loadLocation();
    await _loadPage(state.query, showLoading: true);
  }

  Future<void> deleteLocation(BuildContext context) async {
    try {
      await _repository.deleteLocation(
        state.locationId,
        cancelToken: _cancelToken,
      );
      if (mounted && context.mounted) Navigator.of(context).maybePop();
    } catch (e) {
      state = state.copyWith(error: e);
    }
  }

  Future<void> bulkDelete() async {
    final ids = state.selectedItemIds.toList(growable: false);
    if (ids.isEmpty) return;
    await _runBulk(
      ids: ids,
      labelFor: (id) => _labelForId(id),
      action: (id) => _itemsRepo.deleteItem(id, cancelToken: _cancelToken),
    );
    if (mounted) {
      state = state.copyWith(selectedItemIds: const <String>{});
      await reload();
    }
  }

  Future<void> bulkDuplicate({String? nameSuffix}) async {
    final ids = state.selectedItemIds.toList(growable: false);
    if (ids.isEmpty) return;
    await _runBulk(
      ids: ids,
      labelFor: (id) => _labelForId(id),
      action: (id) => _itemsRepo.duplicateItem(
        id,
        ItemDuplicateRequest(nameSuffix: nameSuffix),
        cancelToken: _cancelToken,
      ),
    );
    if (mounted) {
      state = state.copyWith(selectedItemIds: const <String>{});
      await reload();
    }
  }

  Future<void> bulkCreateMaintenance(MaintenanceEntryCreate body) async {
    final ids = state.selectedItemIds.toList(growable: false);
    if (ids.isEmpty) return;
    await _runBulk(
      ids: ids,
      labelFor: (id) => _labelForId(id),
      action: (id) => _itemsRepo.createMaintenanceEntry(
        id,
        body,
        cancelToken: _cancelToken,
      ),
    );
    if (mounted) {
      state = state.copyWith(selectedItemIds: const <String>{});
      await reload();
    }
  }

  Future<void> bulkSetLocation(String locationId) async {
    final ids = state.selectedItemIds.toList(growable: false);
    if (ids.isEmpty) return;
    await _itemsRepo.bulkEdit(
      BulkEditRequest(
        itemIds: ids,
        action: BulkEditAction.setLocation,
        value: locationId,
      ),
      cancelToken: _cancelToken,
    );
    if (mounted) {
      state = state.copyWith(selectedItemIds: const <String>{});
      await reload();
    }
  }

  Future<void> bulkAddTags(List<String> tagIds) =>
      _bulkTags(BulkEditAction.addTags, tagIds);

  Future<void> bulkRemoveTags(List<String> tagIds) =>
      _bulkTags(BulkEditAction.removeTags, tagIds);

  Future<void> _bulkTags(BulkEditAction action, List<String> tagIds) async {
    final ids = state.selectedItemIds.toList(growable: false);
    if (ids.isEmpty || tagIds.isEmpty) return;
    await _itemsRepo.bulkEdit(
      BulkEditRequest(itemIds: ids, action: action, value: tagIds.join(',')),
      cancelToken: _cancelToken,
    );
    if (mounted) {
      state = state.copyWith(selectedItemIds: const <String>{});
      await reload();
    }
  }

  Future<void> bulkSetField(String quantityValue) async {
    final ids = state.selectedItemIds.toList(growable: false);
    if (ids.isEmpty) return;
    await _itemsRepo.bulkEdit(
      BulkEditRequest(
        itemIds: ids,
        action: BulkEditAction.setField,
        value: 'quantity:$quantityValue',
      ),
      cancelToken: _cancelToken,
    );
    if (mounted) {
      state = state.copyWith(selectedItemIds: const <String>{});
      await reload();
    }
  }

  Future<void> _runBulk({
    required List<String> ids,
    required String Function(String) labelFor,
    required Future<void> Function(String) action,
  }) async {
    for (var i = 0; i < ids.length; i++) {
      if (state.bulkProgress?.status == BulkProgressStatus.cancelling) break;
      final id = ids[i];
      state = state.copyWith(
        bulkProgress: BulkProgress(
          done: i,
          total: ids.length,
          currentLabel: labelFor(id),
          status: BulkProgressStatus.running,
        ),
      );
      try {
        await action(id);
      } catch (e) {
        printLog('[LocationDetailController] bulk op failed for $id: $e');
      }
    }
    state = state.copyWith(clearBulkProgress: true);
  }

  void cancelBulkProgress() {
    final p = state.bulkProgress;
    if (p == null) return;
    state = state.copyWith(
      bulkProgress: p.copyWith(status: BulkProgressStatus.cancelling),
    );
  }

  String _labelForId(String id) {
    if (state.items.isEmpty) return id;
    return state.items
        .firstWhere((i) => i.id == id, orElse: () => state.items.first)
        .name;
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
