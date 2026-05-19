import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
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
  });

  const LocationDetailState.initial(String locationId)
    : locationId = locationId,
      status = LocationDetailStatus.initial,
      location = null,
      floorPlan = null,
      error = null,
      isRefreshing = false;

  final String locationId;
  final LocationDetailStatus status;
  final LocationSummary? location;
  final FloorPlan? floorPlan;
  final Object? error;
  final bool isRefreshing;

  LocationDetailState copyWith({
    LocationDetailStatus? status,
    LocationSummary? location,
    FloorPlan? floorPlan,
    Object? error,
    bool? isRefreshing,
  }) {
    return LocationDetailState(
      locationId: locationId,
      status: status ?? this.status,
      location: location ?? this.location,
      floorPlan: floorPlan ?? this.floorPlan,
      error: error ?? this.error,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

final locationDetailControllerProvider = StateNotifierProvider.family<
    LocationDetailController, LocationDetailState, String>((ref, locationId) {
  return LocationDetailController(
    locationId: locationId,
    repository: ref.read(locationsRepositoryProvider),
  )..load();
});

class LocationDetailController extends StateNotifier<LocationDetailState> {
  LocationDetailController({
    required String locationId,
    required LocationsRepository repository,
  })  : _repository = repository,
        super(LocationDetailState.initial(locationId));

  final LocationsRepository _repository;

  Future<void> load() async {
    state = state.copyWith(status: LocationDetailStatus.loading);
    try {
      final location = await _repository.getLocation(state.locationId);
      FloorPlan? floorPlan;
      try {
        floorPlan = await _repository.fetchFloorPlan(state.locationId);
      } catch (_) {
        // fetchFloorPlan already returns null on 404 via its own try/catch,
        // but any other error also results in no floor plan (non-blocking).
        floorPlan = null;
      }
      if (mounted) {
        state = state.copyWith(
          status: LocationDetailStatus.loaded,
          location: location,
          floorPlan: floorPlan,
        );
      }
    } on NotFoundException {
      if (mounted) state = state.copyWith(status: LocationDetailStatus.notFound);
    } catch (error) {
      if (mounted) {
        state = state.copyWith(
          status: LocationDetailStatus.failure,
          error: error,
        );
      }
    }
  }
}
