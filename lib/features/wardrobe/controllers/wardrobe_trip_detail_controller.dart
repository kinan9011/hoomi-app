// Wardrobe trip detail controller (Phase 5) — `/wardrobe/trips/:id`.
//
// Manages single trip packing list, pack states, advisory warnings, and
// item seeding from Looks.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../data/wardrobe_trips_repository.dart';
import '../models/wardrobe_secondary_models.dart';
import 'wardrobe_mutation_status.dart';

enum WardrobeTripDetailStatus { initial, loading, loaded, notFound, failure }

class WardrobeTripDetailState {
  const WardrobeTripDetailState({
    required this.status,
    this.trip,
    required this.items,
    required this.findings,
    required this.isRefreshing,
    this.error,
    required this.addItemStatus,
    this.addItemError,
    required this.pendingItemStateIds,
    required this.pendingRemoveItemIds,
    required this.evaluateWarningsStatus,
    this.evaluateWarningsError,
    required this.dismissFindingStatus,
    this.dismissFindingError,
    required this.updateTripStatus,
    this.updateTripError,
    required this.addFromLookStatus,
    this.addFromLookError,
  });

  const WardrobeTripDetailState.initial()
    : status = WardrobeTripDetailStatus.initial,
      trip = null,
      items = const <WardrobePackListItem>[],
      findings = const <WardrobePackingFinding>[],
      isRefreshing = false,
      error = null,
      addItemStatus = WardrobeMutationStatus.idle,
      addItemError = null,
      pendingItemStateIds = const <String>{},
      pendingRemoveItemIds = const <String>{},
      evaluateWarningsStatus = WardrobeMutationStatus.idle,
      evaluateWarningsError = null,
      dismissFindingStatus = WardrobeMutationStatus.idle,
      dismissFindingError = null,
      updateTripStatus = WardrobeMutationStatus.idle,
      updateTripError = null,
      addFromLookStatus = WardrobeMutationStatus.idle,
      addFromLookError = null;

  final WardrobeTripDetailStatus status;
  final WardrobeTrip? trip;
  final List<WardrobePackListItem> items;
  final List<WardrobePackingFinding> findings;
  final bool isRefreshing;
  final Object? error;
  final WardrobeMutationStatus addItemStatus;
  final Object? addItemError;
  final Set<String> pendingItemStateIds;
  final Set<String> pendingRemoveItemIds;
  final WardrobeMutationStatus evaluateWarningsStatus;
  final Object? evaluateWarningsError;
  final WardrobeMutationStatus dismissFindingStatus;
  final Object? dismissFindingError;
  final WardrobeMutationStatus updateTripStatus;
  final Object? updateTripError;
  final WardrobeMutationStatus addFromLookStatus;
  final Object? addFromLookError;

  WardrobeTripDetailState copyWith({
    WardrobeTripDetailStatus? status,
    WardrobeTrip? trip,
    bool clearTrip = false,
    List<WardrobePackListItem>? items,
    List<WardrobePackingFinding>? findings,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    WardrobeMutationStatus? addItemStatus,
    Object? addItemError,
    bool clearAddItemError = false,
    Set<String>? pendingItemStateIds,
    Set<String>? pendingRemoveItemIds,
    WardrobeMutationStatus? evaluateWarningsStatus,
    Object? evaluateWarningsError,
    bool clearEvaluateWarningsError = false,
    WardrobeMutationStatus? dismissFindingStatus,
    Object? dismissFindingError,
    bool clearDismissFindingError = false,
    WardrobeMutationStatus? updateTripStatus,
    Object? updateTripError,
    bool clearUpdateTripError = false,
    WardrobeMutationStatus? addFromLookStatus,
    Object? addFromLookError,
    bool clearAddFromLookError = false,
  }) {
    return WardrobeTripDetailState(
      status: status ?? this.status,
      trip: clearTrip ? null : (trip ?? this.trip),
      items: items ?? this.items,
      findings: findings ?? this.findings,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      addItemStatus: addItemStatus ?? this.addItemStatus,
      addItemError: clearAddItemError
          ? null
          : (addItemError ?? this.addItemError),
      pendingItemStateIds: pendingItemStateIds ?? this.pendingItemStateIds,
      pendingRemoveItemIds: pendingRemoveItemIds ?? this.pendingRemoveItemIds,
      evaluateWarningsStatus:
          evaluateWarningsStatus ?? this.evaluateWarningsStatus,
      evaluateWarningsError: clearEvaluateWarningsError
          ? null
          : (evaluateWarningsError ?? this.evaluateWarningsError),
      dismissFindingStatus: dismissFindingStatus ?? this.dismissFindingStatus,
      dismissFindingError: clearDismissFindingError
          ? null
          : (dismissFindingError ?? this.dismissFindingError),
      updateTripStatus: updateTripStatus ?? this.updateTripStatus,
      updateTripError: clearUpdateTripError
          ? null
          : (updateTripError ?? this.updateTripError),
      addFromLookStatus: addFromLookStatus ?? this.addFromLookStatus,
      addFromLookError: clearAddFromLookError
          ? null
          : (addFromLookError ?? this.addFromLookError),
    );
  }
}

final wardrobeTripDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<WardrobeTripDetailController, WardrobeTripDetailState, String>((
      ref,
      tripId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return WardrobeTripDetailController(
        tripId: tripId,
        repository: ref.watch(wardrobeTripsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class WardrobeTripDetailController
    extends StateNotifier<WardrobeTripDetailState> {
  WardrobeTripDetailController({
    required this.tripId,
    required WardrobeTripsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeTripDetailState.initial());

  final String tripId;
  final WardrobeTripsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() => _fetch(showLoading: true);

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _fetch(showLoading: state.trip == null);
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
        status: WardrobeTripDetailStatus.loading,
        clearError: true,
      );
    }
    try {
      final response = await _repository.fetchTrip(
        tripId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: WardrobeTripDetailStatus.loaded,
        trip: response.trip,
        items: response.items,
        findings: response.findings,
        clearError: true,
      );
    } on NotFoundException catch (e) {
      if (!mounted) return;
      state = state.copyWith(
        status: WardrobeTripDetailStatus.notFound,
        error: e,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeTripDetailController] load failed');
      state = state.copyWith(
        status: WardrobeTripDetailStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeTripDetailController] load failed');
      state = state.copyWith(
        status: WardrobeTripDetailStatus.failure,
        error: error,
      );
    }
  }

  Future<bool> addPackItem(WardrobeAddPackItemRequest request) async {
    state = state.copyWith(
      addItemStatus: WardrobeMutationStatus.submitting,
      clearAddItemError: true,
    );
    try {
      final item = await _repository.addPackItem(
        tripId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        addItemStatus: WardrobeMutationStatus.success,
        items: [...state.items, item],
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeTripDetailController] addPackItem failed',
      );
      state = state.copyWith(
        addItemStatus: WardrobeMutationStatus.failure,
        addItemError: error,
      );
      return false;
    }
  }

  void clearAddItemFeedback() {
    state = state.copyWith(
      addItemStatus: WardrobeMutationStatus.idle,
      clearAddItemError: true,
    );
  }

  Future<bool> updatePackItemState(String packItemId, String nextState) async {
    if (state.pendingItemStateIds.contains(packItemId)) return false;
    state = state.copyWith(
      pendingItemStateIds: {...state.pendingItemStateIds, packItemId},
    );
    try {
      final updated = await _repository.updatePackItemState(
        tripId,
        packItemId,
        WardrobeUpdatePackItemStateRequest(state: nextState),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        items: state.items
            .map((item) => item.id == packItemId ? updated : item)
            .toList(growable: false),
        pendingItemStateIds: {...state.pendingItemStateIds}..remove(packItemId),
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeTripDetailController] updatePackItemState failed',
      );
      state = state.copyWith(
        pendingItemStateIds: {...state.pendingItemStateIds}..remove(packItemId),
      );
      return false;
    }
  }

  Future<bool> removePackItem(String packItemId) async {
    if (state.pendingRemoveItemIds.contains(packItemId)) return false;
    state = state.copyWith(
      pendingRemoveItemIds: {...state.pendingRemoveItemIds, packItemId},
    );
    try {
      await _repository.removePackItem(
        tripId,
        packItemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        items: state.items
            .where((item) => item.id != packItemId)
            .toList(growable: false),
        pendingRemoveItemIds: {...state.pendingRemoveItemIds}
          ..remove(packItemId),
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeTripDetailController] removePackItem failed',
      );
      state = state.copyWith(
        pendingRemoveItemIds: {...state.pendingRemoveItemIds}
          ..remove(packItemId),
      );
      return false;
    }
  }

  Future<bool> addItemsFromLook(String lookId) async {
    state = state.copyWith(
      addFromLookStatus: WardrobeMutationStatus.submitting,
      clearAddFromLookError: true,
    );
    try {
      final newItems = await _repository.addItemsFromLook(
        tripId,
        WardrobeAddFromLookRequest(lookId: lookId),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        addFromLookStatus: WardrobeMutationStatus.success,
        items: [...state.items, ...newItems],
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeTripDetailController] addItemsFromLook failed',
      );
      state = state.copyWith(
        addFromLookStatus: WardrobeMutationStatus.failure,
        addFromLookError: error,
      );
      return false;
    }
  }

  Future<bool> evaluateWarnings() async {
    state = state.copyWith(
      evaluateWarningsStatus: WardrobeMutationStatus.submitting,
      clearEvaluateWarningsError: true,
    );
    try {
      await _repository.evaluateWarnings(tripId, cancelToken: _cancelToken);
      if (!mounted) return true;
      state = state.copyWith(
        evaluateWarningsStatus: WardrobeMutationStatus.success,
      );
      await _fetch(showLoading: false);
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeTripDetailController] evaluateWarnings failed',
      );
      state = state.copyWith(
        evaluateWarningsStatus: WardrobeMutationStatus.failure,
        evaluateWarningsError: error,
      );
      return false;
    }
  }

  Future<bool> dismissFinding(String findingId) async {
    state = state.copyWith(
      dismissFindingStatus: WardrobeMutationStatus.submitting,
      clearDismissFindingError: true,
    );
    try {
      await _repository.dismissFinding(
        tripId,
        WardrobeDismissFindingRequest(findingId: findingId),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        dismissFindingStatus: WardrobeMutationStatus.success,
        findings: state.findings
            .map((f) => f.id == findingId ? f.copyWith(dismissed: true) : f)
            .toList(growable: false),
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeTripDetailController] dismissFinding failed',
      );
      state = state.copyWith(
        dismissFindingStatus: WardrobeMutationStatus.failure,
        dismissFindingError: error,
      );
      return false;
    }
  }

  Future<bool> updateTrip(WardrobeTripUpdateRequest request) async {
    state = state.copyWith(
      updateTripStatus: WardrobeMutationStatus.submitting,
      clearUpdateTripError: true,
    );
    try {
      final updated = await _repository.updateTrip(
        tripId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        updateTripStatus: WardrobeMutationStatus.success,
        trip: updated,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeTripDetailController] updateTrip failed',
      );
      state = state.copyWith(
        updateTripStatus: WardrobeMutationStatus.failure,
        updateTripError: error,
      );
      return false;
    }
  }
}
