import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../models/location_models.dart';
import 'locations_repository.dart';

enum LocationDetailStatus { initial, loading, loaded, notFound, failure }

class LocationDetailState {
  const LocationDetailState({
    required this.locationId,
    required this.status,
    this.location,
    this.floorPlan,
    this.error,
    this.isRefreshing = false,
    required this.items,
    required this.total,
    required this.page,
    required this.isLoadingMore,
  });

  const LocationDetailState.initial(String locationId)
    : locationId = locationId,
      status = LocationDetailStatus.initial,
      location = null,
      floorPlan = null,
      error = null,
      isRefreshing = false,
      items = const [],
      total = 0,
      page = 1,
      isLoadingMore = false;

  final String locationId;
  final LocationDetailStatus status;
  final LocationSummary? location;
  final FloorPlan? floorPlan;
  final Object? error;
  final bool isRefreshing;
  final List<ItemSummary> items;
  final int total;
  final int page;
  final bool isLoadingMore;

  bool get hasMore => items.length < total;

  LocationDetailState copyWith({
    LocationDetailStatus? status,
    LocationSummary? location,
    FloorPlan? floorPlan,
    Object? error,
    bool? isRefreshing,
    List<ItemSummary>? items,
    int? total,
    int? page,
    bool? isLoadingMore,
    bool clearError = false,
  }) {
    return LocationDetailState(
      locationId: locationId,
      status: status ?? this.status,
      location: location ?? this.location,
      floorPlan: floorPlan ?? this.floorPlan,
      error: clearError ? null : (error ?? this.error),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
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
