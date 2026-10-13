// Wardrobe trips list controller (Phase 5) — `/wardrobe/trips`.
//
// Manages listing trips, creating trips, deleting trips, and pull-to-refresh.
// Rebuilt on a collection switch (it used to keep showing the previous
// collection's trips). The detail screen pushes its edits back through
// [WardrobeTripsController.upsertTrip] so counters and names stay current.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_trips_repository.dart';
import '../models/wardrobe_secondary_models.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_ws_reload.dart';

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
    this.hasMore = false,
    this.isLoadingMore = false,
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
      deleteError = null,
      hasMore = false,
      isLoadingMore = false;

  final WardrobeTripsListStatus status;
  final List<WardrobeTrip> trips;
  final bool isRefreshing;
  final Object? error;
  final WardrobeMutationStatus createStatus;
  final Object? createError;
  final String? lastCreatedTripId;
  final Set<String> pendingDeleteIds;
  final Object? deleteError;

  /// WR45: the server pages `GET /trips`; true while another page follows.
  final bool hasMore;
  final bool isLoadingMore;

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
    bool? hasMore,
    bool? isLoadingMore,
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
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

final wardrobeTripsControllerProvider =
    StateNotifierProvider<WardrobeTripsController, WardrobeTripsState>((ref) {
      // A collection switch must not keep showing the old collection's trips.
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeTripsController(
        repository: ref.watch(wardrobeTripsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
      wardrobeReloadOnEvents(
        ref,
        (e) => e is WsEventWardrobeTripMutation,
        controller.refresh,
      );
      return controller;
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
        hasMore: response.hasMore,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeTripsController] load failed');
      _fail(e, showLoading: showLoading);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeTripsController] load failed');
      _fail(error, showLoading: showLoading);
    }
  }

  /// Appends the next page (WR45). A failure keeps the loaded rows and is
  /// reported through [WardrobeTripsState.error].
  Future<void> loadMore() async {
    if (!state.hasMore || state.isLoadingMore) return;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    try {
      final response = await _repository.fetchTrips(
        offset: state.trips.length,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      final known = {for (final t in state.trips) t.id};
      state = state.copyWith(
        trips: [
          ...state.trips,
          ...response.trips.where((t) => !known.contains(t.id)),
        ],
        hasMore: response.hasMore,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel || !mounted) return;
      printError(e, null, '[WardrobeTripsController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeTripsController] loadMore failed');
      state = state.copyWith(isLoadingMore: false, error: error);
    }
  }

  /// A failed background refresh keeps the trips already on screen (the
  /// screen reports [WardrobeTripsState.error] in a snackbar) instead of
  /// replacing the whole list with an error page.
  void _fail(Object error, {required bool showLoading}) {
    final keepList = !showLoading && state.trips.isNotEmpty;
    state = state.copyWith(
      status: keepList ? state.status : WardrobeTripsListStatus.failure,
      error: error,
    );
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
      final remaining = state.trips
          .where((t) => t.id != id)
          .toList(growable: false);
      state = state.copyWith(
        trips: remaining,
        status:
            remaining.isEmpty && state.status == WardrobeTripsListStatus.loaded
            ? WardrobeTripsListStatus.empty
            : state.status,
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

  /// Replaces (or adds) [trip] in the loaded list after an edit or a pack
  /// state change on the detail screen, without a loading flash.
  void upsertTrip(WardrobeTrip trip) {
    final exists = state.trips.any((t) => t.id == trip.id);
    final trips = exists
        ? state.trips
              .map((t) => t.id == trip.id ? trip : t)
              .toList(growable: false)
        : [...state.trips, trip];
    state = state.copyWith(
      trips: trips,
      status: trips.isEmpty
          ? WardrobeTripsListStatus.empty
          : (state.status == WardrobeTripsListStatus.empty
                ? WardrobeTripsListStatus.loaded
                : state.status),
    );
  }
}
