// Wardrobe trip detail controller (Phase 5) — `/wardrobe/trips/:id`.
//
// Manages single trip packing list, pack states, advisory warnings, and
// item seeding from Looks.
//
// Packing findings: `GET /trips/{id}` returns the whole ledger plus
// `current_findings` (the latest run, clean runs included, minus dismissed
// findings; WR36). Only the current findings are kept and shown.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../data/wardrobe_trips_repository.dart';
import '../models/wardrobe_secondary_models.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_trips_controller.dart';
import 'wardrobe_ws_reload.dart';

enum WardrobeTripDetailStatus { initial, loading, loaded, notFound, failure }

/// Pack-state counters derived from the rows, the same numbers the backend
/// keeps in `packed_count`/`missing_count`/`returned_count`.
WardrobeTrip tripWithCounters(
  WardrobeTrip trip,
  List<WardrobePackListItem> items,
) {
  var packed = 0;
  var missing = 0;
  var returned = 0;
  for (final item in items) {
    switch (item.state) {
      case WardrobePackState.packed:
        packed++;
      case WardrobePackState.missing:
        missing++;
      case WardrobePackState.returned:
        returned++;
    }
  }
  return trip.copyWith(
    packedCount: packed,
    missingCount: missing,
    returnedCount: returned,
  );
}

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
    required this.pendingDismissFindingIds,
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
      pendingDismissFindingIds = const <String>{},
      updateTripStatus = WardrobeMutationStatus.idle,
      updateTripError = null,
      addFromLookStatus = WardrobeMutationStatus.idle,
      addFromLookError = null;

  final WardrobeTripDetailStatus status;
  final WardrobeTrip? trip;
  final List<WardrobePackListItem> items;

  /// The trip's current findings (`current_findings`), minus findings
  /// dismissed since the last load.
  final List<WardrobePackingFinding> findings;
  final bool isRefreshing;
  final Object? error;
  final WardrobeMutationStatus addItemStatus;
  final Object? addItemError;
  final Set<String> pendingItemStateIds;
  final Set<String> pendingRemoveItemIds;
  final WardrobeMutationStatus evaluateWarningsStatus;
  final Object? evaluateWarningsError;
  final Set<String> pendingDismissFindingIds;
  final WardrobeMutationStatus updateTripStatus;
  final Object? updateTripError;
  final WardrobeMutationStatus addFromLookStatus;
  final Object? addFromLookError;

  /// Findings to show: the latest run, minus dismissed ones.
  List<WardrobePackingFinding> get activeFindings => findings;

  /// Items packed, missing or returned (everything but `planned`).
  int get packedOrDoneCount => items
      .where(
        (i) =>
            i.state == WardrobePackState.packed ||
            i.state == WardrobePackState.returned,
      )
      .length;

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
    Set<String>? pendingDismissFindingIds,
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
      pendingDismissFindingIds:
          pendingDismissFindingIds ?? this.pendingDismissFindingIds,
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
      final controller = WardrobeTripDetailController(
        tripId: tripId,
        repository: ref.watch(wardrobeTripsRepositoryProvider),
        cancelToken: cancelToken,
        onTripChanged: (trip) {
          // Keep the trips list (counters, destination, dates) in step
          // without refetching it; only when it is already alive.
          if (ref.exists(wardrobeTripsControllerProvider)) {
            ref.read(wardrobeTripsControllerProvider.notifier).upsertTrip(trip);
          }
        },
      )..load();
      wardrobeReloadOnEvents(
        ref,
        (e) =>
            e is WsEventWardrobeTripMutation &&
            wardrobeEventIsFor(e.id, tripId),
        controller.refresh,
      );
      return controller;
    });

class WardrobeTripDetailController
    extends StateNotifier<WardrobeTripDetailState> {
  WardrobeTripDetailController({
    required this.tripId,
    required WardrobeTripsRepository repository,
    required CancelToken cancelToken,
    void Function(WardrobeTrip trip)? onTripChanged,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onTripChanged = onTripChanged,
       super(const WardrobeTripDetailState.initial());

  final String tripId;
  final WardrobeTripsRepository _repository;
  final CancelToken _cancelToken;
  final void Function(WardrobeTrip trip)? _onTripChanged;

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
        items: _sorted(response.items),
        findings: response.currentFindings,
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
      _failLoad(e, showLoading: showLoading);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeTripDetailController] load failed');
      _failLoad(error, showLoading: showLoading);
    }
  }

  /// A failed pull-to-refresh keeps the loaded trip on screen.
  void _failLoad(Object error, {required bool showLoading}) {
    final keep = !showLoading && state.trip != null;
    state = state.copyWith(
      status: keep ? state.status : WardrobeTripDetailStatus.failure,
      error: error,
    );
  }

  static List<WardrobePackListItem> _sorted(List<WardrobePackListItem> items) {
    final indexed = items.indexed.toList()
      ..sort((a, b) {
        final byPosition = a.$2.position.compareTo(b.$2.position);
        return byPosition != 0 ? byPosition : a.$1.compareTo(b.$1);
      });
    return [for (final entry in indexed) entry.$2];
  }

  /// Applies new pack rows, refreshes the trip counters from them and tells
  /// the trips list.
  void _setItems(List<WardrobePackListItem> items) {
    final trip = state.trip;
    final updatedTrip = trip == null ? null : tripWithCounters(trip, items);
    state = state.copyWith(items: items, trip: updatedTrip);
    if (updatedTrip != null) _onTripChanged?.call(updatedTrip);
  }

  int get _nextPosition => state.items.isEmpty
      ? 0
      : state.items.map((i) => i.position).reduce((a, b) => a > b ? a : b) + 1;

  Future<bool> addPackItem(WardrobeAddPackItemRequest request) async {
    final added = await addPackItems([request.itemId].whereType<String>());
    return added > 0;
  }

  /// Adds every item in [itemIds] to the pack list (in order, at the end).
  /// Returns how many were added; stops at the first failure and keeps the
  /// rows that were already added.
  Future<int> addPackItems(Iterable<String> itemIds) async {
    final ids = itemIds.toList(growable: false);
    if (ids.isEmpty) return 0;
    state = state.copyWith(
      addItemStatus: WardrobeMutationStatus.submitting,
      clearAddItemError: true,
    );
    var added = 0;
    try {
      for (final itemId in ids) {
        final item = await _repository.addPackItem(
          tripId,
          WardrobeAddPackItemRequest(itemId: itemId, position: _nextPosition),
          cancelToken: _cancelToken,
        );
        if (!mounted) return added + 1;
        added++;
        _setItems([...state.items, item]);
      }
      state = state.copyWith(addItemStatus: WardrobeMutationStatus.success);
      return added;
    } catch (error) {
      if (!mounted) return added;
      printError(
        error,
        null,
        '[WardrobeTripDetailController] addPackItem failed',
      );
      state = state.copyWith(
        addItemStatus: WardrobeMutationStatus.failure,
        addItemError: error,
      );
      return added;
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
        pendingItemStateIds: {...state.pendingItemStateIds}..remove(packItemId),
      );
      _setItems(
        state.items
            .map((item) => item.id == packItemId ? updated : item)
            .toList(growable: false),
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
        pendingRemoveItemIds: {...state.pendingRemoveItemIds}
          ..remove(packItemId),
      );
      _setItems(
        state.items
            .where((item) => item.id != packItemId)
            .toList(growable: false),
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

  /// Seeds the pack list from a Look. Returns the number of rows added, or
  /// null on failure.
  Future<int?> addItemsFromLook(String lookId) async {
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
      if (!mounted) return newItems.length;
      state = state.copyWith(addFromLookStatus: WardrobeMutationStatus.success);
      _setItems([...state.items, ...newItems]);
      return newItems.length;
    } catch (error) {
      if (!mounted) return null;
      printError(
        error,
        null,
        '[WardrobeTripDetailController] addItemsFromLook failed',
      );
      state = state.copyWith(
        addFromLookStatus: WardrobeMutationStatus.failure,
        addFromLookError: error,
      );
      return null;
    }
  }

  /// Runs "Check packing". Returns the number of findings the run reported,
  /// or null on failure.
  Future<int?> evaluateWarnings() async {
    if (state.evaluateWarningsStatus == WardrobeMutationStatus.submitting) {
      return null;
    }
    state = state.copyWith(
      evaluateWarningsStatus: WardrobeMutationStatus.submitting,
      clearEvaluateWarningsError: true,
    );
    try {
      final result = await _repository.evaluateWarnings(
        tripId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return result.findings.length;
      state = state.copyWith(
        evaluateWarningsStatus: WardrobeMutationStatus.success,
      );
      await _fetch(showLoading: false);
      return result.findings.length;
    } catch (error) {
      if (!mounted) return null;
      printError(
        error,
        null,
        '[WardrobeTripDetailController] evaluateWarnings failed',
      );
      state = state.copyWith(
        evaluateWarningsStatus: WardrobeMutationStatus.failure,
        evaluateWarningsError: error,
      );
      return null;
    }
  }

  Future<bool> dismissFinding(String findingId) async {
    if (state.pendingDismissFindingIds.contains(findingId)) return false;
    state = state.copyWith(
      pendingDismissFindingIds: {...state.pendingDismissFindingIds, findingId},
    );
    try {
      await _repository.dismissFinding(
        tripId,
        WardrobeDismissFindingRequest(findingId: findingId),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        pendingDismissFindingIds: {...state.pendingDismissFindingIds}
          ..remove(findingId),
        findings: state.findings
            .where((f) => f.id != findingId)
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
        pendingDismissFindingIds: {...state.pendingDismissFindingIds}
          ..remove(findingId),
      );
      return false;
    }
  }

  /// Saves the trip. `PUT /trips/{id}` replaces every field (empty strings
  /// clear them), so the whole trip is always sent.
  Future<bool> updateTrip(WardrobeTripWriteRequest request) async {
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
      final withCounters = tripWithCounters(updated, state.items);
      state = state.copyWith(
        updateTripStatus: WardrobeMutationStatus.success,
        trip: withCounters,
      );
      _onTripChanged?.call(withCounters);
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
