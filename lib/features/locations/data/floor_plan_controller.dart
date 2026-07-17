import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/location_models.dart';
import 'locations_repository.dart';

enum FloorPlanLoadStatus { initial, loading, loaded, empty, failure }

enum FloorPlanMutationStatus {
  idle,
  uploading,
  saving,
  deleting,
  success,
  failure,
}

class FloorPlanState {
  const FloorPlanState({
    required this.loadStatus,
    required this.mutationStatus,
    this.floorPlan,
    required this.placementMode,
    this.error,
    this.mutationError,
  });

  const FloorPlanState.initial()
    : loadStatus = FloorPlanLoadStatus.initial,
      mutationStatus = FloorPlanMutationStatus.idle,
      floorPlan = null,
      placementMode = false,
      error = null,
      mutationError = null;

  final FloorPlanLoadStatus loadStatus;
  final FloorPlanMutationStatus mutationStatus;
  final FloorPlan? floorPlan;
  final bool placementMode;
  final Object? error;
  final Object? mutationError;

  FloorPlanState copyWith({
    FloorPlanLoadStatus? loadStatus,
    FloorPlanMutationStatus? mutationStatus,
    FloorPlan? floorPlan,
    bool clearFloorPlan = false,
    bool? placementMode,
    Object? error,
    bool clearError = false,
    Object? mutationError,
    bool clearMutationError = false,
  }) {
    return FloorPlanState(
      loadStatus: loadStatus ?? this.loadStatus,
      mutationStatus: mutationStatus ?? this.mutationStatus,
      floorPlan: clearFloorPlan ? null : (floorPlan ?? this.floorPlan),
      placementMode: placementMode ?? this.placementMode,
      error: clearError ? null : (error ?? this.error),
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
    );
  }
}

class FloorPlanController extends StateNotifier<FloorPlanState> {
  FloorPlanController({
    required LocationsRepository repository,
    required String locationId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _locationId = locationId,
       _cancelToken = cancelToken,
       super(const FloorPlanState.initial());

  final LocationsRepository _repository;
  final String _locationId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(loadStatus: FloorPlanLoadStatus.loading);
    try {
      final plan = await _repository.fetchFloorPlan(
        _locationId,
        cancelToken: _cancelToken,
      );
      if (plan == null) {
        state = state.copyWith(loadStatus: FloorPlanLoadStatus.empty);
      } else {
        state = state.copyWith(
          loadStatus: FloorPlanLoadStatus.loaded,
          floorPlan: plan.copyWith(locationId: _locationId),
        );
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FloorPlanController] load failed');
      state = state.copyWith(loadStatus: FloorPlanLoadStatus.failure, error: e);
    } catch (error) {
      printError(error, null, '[FloorPlanController] load failed');
      state = state.copyWith(
        loadStatus: FloorPlanLoadStatus.failure,
        error: error,
      );
    }
  }

  Future<void> uploadFloorPlan(String filePath) async {
    state = state.copyWith(mutationStatus: FloorPlanMutationStatus.uploading);
    try {
      final result = await _repository.uploadFloorPlan(
        _locationId,
        filePath,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.success,
        floorPlan: result.copyWith(locationId: _locationId),
        loadStatus: FloorPlanLoadStatus.loaded,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FloorPlanController] uploadFloorPlan failed');
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      printError(error, null, '[FloorPlanController] uploadFloorPlan failed');
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> addMarker(
    Offset normalizedPosition,
    String itemId,
    String? itemName,
  ) async {
    final existing = state.floorPlan?.markers ?? const <FloorPlanMarker>[];
    final newMarker = FloorPlanMarker(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      x: normalizedPosition.dx.clamp(0.0, 1.0),
      y: normalizedPosition.dy.clamp(0.0, 1.0),
      itemId: itemId,
      itemName: itemName,
    );
    final updatedMarkers = [...existing, newMarker];
    state = state.copyWith(mutationStatus: FloorPlanMutationStatus.saving);
    try {
      await _repository.updateFloorPlanMarkers(
        _locationId,
        updatedMarkers,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.success,
        floorPlan: state.floorPlan?.copyWith(markers: updatedMarkers),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FloorPlanController] addMarker failed');
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      printError(error, null, '[FloorPlanController] addMarker failed');
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> deleteMarker(String markerId) async {
    final existing = state.floorPlan?.markers ?? const <FloorPlanMarker>[];
    final filteredMarkers = existing
        .where((m) => m.id != markerId)
        .toList(growable: false);
    state = state.copyWith(mutationStatus: FloorPlanMutationStatus.saving);
    try {
      await _repository.updateFloorPlanMarkers(
        _locationId,
        filteredMarkers,
        cancelToken: _cancelToken,
      );
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.success,
        floorPlan: state.floorPlan?.copyWith(markers: filteredMarkers),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FloorPlanController] deleteMarker failed');
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      printError(error, null, '[FloorPlanController] deleteMarker failed');
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> deleteFloorPlan() async {
    state = state.copyWith(mutationStatus: FloorPlanMutationStatus.deleting);
    try {
      await _repository.deleteFloorPlan(_locationId, cancelToken: _cancelToken);
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.success,
        clearFloorPlan: true,
        loadStatus: FloorPlanLoadStatus.empty,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[FloorPlanController] deleteFloorPlan failed');
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.failure,
        mutationError: e,
      );
    } catch (error) {
      printError(error, null, '[FloorPlanController] deleteFloorPlan failed');
      state = state.copyWith(
        mutationStatus: FloorPlanMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  void togglePlacementMode() {
    state = state.copyWith(placementMode: !state.placementMode);
  }

  void resetMutationStatus() {
    state = state.copyWith(
      mutationStatus: FloorPlanMutationStatus.idle,
      clearMutationError: true,
    );
  }
}

final floorPlanControllerProvider = StateNotifierProvider.autoDispose
    .family<FloorPlanController, FloorPlanState, String>((ref, locationId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return FloorPlanController(
        repository: ref.read(locationsRepositoryProvider),
        locationId: locationId,
        cancelToken: cancelToken,
      )..load();
    });
