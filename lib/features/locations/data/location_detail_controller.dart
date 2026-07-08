import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../items/data/items_controller.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../models/location_models.dart';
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
  }) =>
      BulkProgress(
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
      query.customFieldFilters.isNotEmpty;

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
    final nextQuery = (query ?? this.query).copyWith(
          locationIds: (query ?? this.query).locationIds,
        );
    // locationIds is locked to [locationId]; ignore any incoming change.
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
      bulkProgress:
          clearBulkProgress ? null : (bulkProgress ?? this.bulkProgress),
    );
  }
}

final locationDetailControllerProvider = StateNotifierProvider.autoDispose.family<
    LocationDetailController, LocationDetailState, String>((ref, locationId) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return LocationDetailController(
    locationId: locationId,
    repository: ref.read(locationsRepositoryProvider),
    itemsRepository: ref.read(itemsRepositoryProvider),
    cancelToken: cancelToken,
  )..load();
});

class LocationDetailController extends StateNotifier<LocationDetailState> {
  LocationDetailController({
    required String locationId,
    required LocationsRepository repository,
    required ItemsRepository itemsRepository,
    required CancelToken cancelToken,
  })  : _repository = repository,
        _itemsRepo = itemsRepository,
        _cancelToken = cancelToken,
        super(LocationDetailState.initial(locationId));

  final LocationsRepository _repository;
  final ItemsRepository _itemsRepo;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(status: LocationDetailStatus.loading, clearError: true);
    try {
      final location = await _repository.getLocation(state.locationId, cancelToken: _cancelToken);
      FloorPlan? floorPlan;
      try {
        floorPlan = await _repository.fetchFloorPlan(state.locationId, cancelToken: _cancelToken);
      } on DioException catch (e) {
        if (e.type == DioExceptionType.cancel) return;
        // fetchFloorPlan already returns null on 404 via its own try/catch,
        // but any other error also results in no floor plan (non-blocking).
        printLog('[LocationDetailController] fetchFloorPlan non-blocking error: $e');
        floorPlan = null;
      } catch (e) {
        // fetchFloorPlan already returns null on 404 via its own try/catch,
        // but any other error also results in no floor plan (non-blocking).
        printLog('[LocationDetailController] fetchFloorPlan non-blocking error: $e');
        floorPlan = null;
      }
      final itemsPage = await _itemsRepo.fetchItems(
        ItemsQuery(locationIds: [state.locationId], page: 1, pageSize: 25),
        cancelToken: _cancelToken,
      );
      if (mounted) {
        state = state.copyWith(
          status: LocationDetailStatus.loaded,
          location: location,
          floorPlan: floorPlan,
          items: itemsPage.items,
          total: itemsPage.total,
          page: 1,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[LocationDetailController] load failed');
      if (mounted) {
        state = state.copyWith(
          status: LocationDetailStatus.failure,
          error: e,
        );
      }
    } on NotFoundException {
      if (mounted) state = state.copyWith(status: LocationDetailStatus.notFound);
    } catch (error) {
      printError(error, null, '[LocationDetailController] load failed');
      if (mounted) {
        state = state.copyWith(
          status: LocationDetailStatus.failure,
          error: error,
        );
      }
    }
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    state = state.copyWith(isLoadingMore: true);
    try {
      final nextPage = state.page + 1;
      final itemsPage = await _itemsRepo.fetchItems(
        ItemsQuery(locationIds: [state.locationId], page: nextPage, pageSize: 25),
        cancelToken: _cancelToken,
      );
      if (mounted) {
        state = state.copyWith(
          items: [...state.items, ...itemsPage.items],
          total: itemsPage.total,
          page: nextPage,
          isLoadingMore: false,
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[LocationDetailController] loadMore failed');
      if (mounted) state = state.copyWith(isLoadingMore: false, error: e);
    } catch (error) {
      printError(error, null, '[LocationDetailController] loadMore failed');
      if (mounted) state = state.copyWith(isLoadingMore: false, error: error);
    }
  }

  Future<void> deleteLocation(BuildContext context) async {
    try {
      await _repository.deleteLocation(state.locationId, cancelToken: _cancelToken);
      if (mounted && context.mounted) Navigator.of(context).maybePop();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[LocationDetailController] deleteLocation failed');
      if (mounted) {
        state = state.copyWith(
          status: LocationDetailStatus.failure,
          error: e,
        );
      }
    } catch (error) {
      printError(error, null, '[LocationDetailController] deleteLocation failed');
      if (mounted) {
        state = state.copyWith(
          status: LocationDetailStatus.failure,
          error: error,
        );
      }
    }
  }

  Future<void> reload() async {
    state = LocationDetailState.initial(state.locationId);
    await load();
  }
}
