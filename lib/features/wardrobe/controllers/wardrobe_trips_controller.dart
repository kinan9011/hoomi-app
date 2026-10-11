// Wardrobe trips list controller (Phase 5) — `/wardrobe/trips`.
//
// Manages listing trips, creating trips, deleting trips, and pull-to-refresh.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/wardrobe_trips_repository.dart';
import '../models/wardrobe_secondary_models.dart';
import 'wardrobe_mutation_status.dart';

enum WardrobeTripsListStatus { initial, loading, loaded, empty, failure }

class WardrobeTripsState {
  const WardrobeTripsState({
    required this.status,
    required this.trips,
    required this.isRefreshing,
    this.error,
    required this.createStatus,
    this.createError,
    this.lastCreatedTripId,
    required this.pendingDeleteIds,
    this.deleteError,
  });

  const WardrobeTripsState.initial()
    : status = WardrobeTripsListStatus.initial,
      trips = const <WardrobeTrip>[],
      isRefreshing = false,
      error = null,
      createStatus = WardrobeMutationStatus.idle,
      createError = null,
      lastCreatedTripId = null,
      pendingDeleteIds = const <String>{},
      deleteError = null;

  final WardrobeTripsListStatus status;
  final List<WardrobeTrip> trips;
  final bool isRefreshing;
  final Object? error;
  final WardrobeMutationStatus createStatus;
  final Object? createError;
  final String? lastCreatedTripId;
  final Set<String> pendingDeleteIds;
  final Object? deleteError;

  WardrobeTripsState copyWith({
    WardrobeTripsListStatus? status,
    List<WardrobeTrip>? trips,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    WardrobeMutationStatus? createStatus,
    Object? createError,
    bool clearCreateError = false,
    String? lastCreatedTripId,
    bool clearLastCreatedTripId = false,
    Set<String>? pendingDeleteIds,
    Object? deleteError,
    bool clearDeleteError = false,
  }) {
    return WardrobeTripsState(
      status: status ?? this.status,
      trips: trips ?? this.trips,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      createStatus: createStatus ?? this.createStatus,
      createError: clearCreateError ? null : (createError ?? this.createError),
      lastCreatedTripId: clearLastCreatedTripId
          ? null
          : (lastCreatedTripId ?? this.lastCreatedTripId),
      pendingDeleteIds: pendingDeleteIds ?? this.pendingDeleteIds,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
    );
  }
}

final wardrobeTripsControllerProvider =
    StateNotifierProvider<WardrobeTripsController, WardrobeTripsState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return WardrobeTripsController(
        repository: ref.watch(wardrobeTripsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class WardrobeTripsController extends StateNotifier<WardrobeTripsState> {
  WardrobeTripsController({
    required WardrobeTripsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeTripsState.initial());

  final WardrobeTripsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() => _fetch(showLoading: true);

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _fetch(showLoading: state.trips.isEmpty);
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
        status: WardrobeTripsListStatus.loading,
        clearError: true,
      );
    }
    try {
      final response = await _repository.fetchTrips(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        status: response.trips.isEmpty
            ? WardrobeTripsListStatus.empty
            : WardrobeTripsListStatus.loaded,
        trips: response.trips,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeTripsController] load failed');
      state = state.copyWith(status: WardrobeTripsListStatus.failure, error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeTripsController] load failed');
      state = state.copyWith(
        status: WardrobeTripsListStatus.failure,
        error: error,
      );
    }
  }

  Future<String?> createTrip(WardrobeTripWriteRequest request) async {
    state = state.copyWith(
      createStatus: WardrobeMutationStatus.submitting,
      clearCreateError: true,
      clearLastCreatedTripId: true,
    );
    try {
      final result = await _repository.createTrip(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return result.id;
      state = state.copyWith(
        createStatus: WardrobeMutationStatus.success,
        lastCreatedTripId: result.id,
      );
      await _fetch(showLoading: false);
      return result.id;
    } catch (error) {
      if (!mounted) return null;
      printError(error, null, '[WardrobeTripsController] createTrip failed');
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
      clearLastCreatedTripId: true,
    );
  }

  Future<bool> deleteTrip(String id) async {
    if (state.pendingDeleteIds.contains(id)) return false;
    state = state.copyWith(
      pendingDeleteIds: {...state.pendingDeleteIds, id},
      clearDeleteError: true,
    );
    try {
      await _repository.deleteTrip(id, cancelToken: _cancelToken);
      if (!mounted) return true;
      state = state.copyWith(
        trips: state.trips.where((t) => t.id != id).toList(growable: false),
        pendingDeleteIds: {...state.pendingDeleteIds}..remove(id),
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeTripsController] deleteTrip failed');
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
}
