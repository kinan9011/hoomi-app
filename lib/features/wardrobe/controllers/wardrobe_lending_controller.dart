// Wardrobe lending/borrowing screen controller (Phase 4) — the group-wide
// active lend-out and active-borrowing lists behind `/wardrobe/lending`,
// with explicit return actions. Lending-out itself is item-scoped (started
// from the item detail screen's lending section, see
// wardrobe_lifecycle_controller.dart); this controller only lists what is
// already out and lets the owner mark it returned, plus lets the owner
// record a brand-new borrowing (which has no item link at all, see
// lending.md).

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_lifecycle_repository.dart';
import '../models/wardrobe_lifecycle_models.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_ws_reload.dart';

enum WardrobeLendingListStatus { initial, loading, loaded, failure }

/// A return that the server rejects because the lending/borrowing is
/// already closed (409) or gone (404) has the outcome the user wanted, so
/// callers treat it as done and drop the row.
bool wardrobeReturnAlreadyDone(Object error) =>
    error is ConflictException || error is NotFoundException;

class WardrobeLendingState {
  const WardrobeLendingState({
    required this.status,
    required this.lendings,
    required this.borrowed,
    required this.isRefreshing,
    this.error,
    required this.pendingReturnLendingIds,
    required this.pendingReturnBorrowingIds,
    required this.returnStatus,
    this.returnError,
    required this.createBorrowStatus,
    this.createBorrowError,
  });

  const WardrobeLendingState.initial()
    : status = WardrobeLendingListStatus.initial,
      lendings = const <WardrobeLendingDetail>[],
      borrowed = const <WardrobeBorrowingRecord>[],
      isRefreshing = false,
      error = null,
      pendingReturnLendingIds = const <String>{},
      pendingReturnBorrowingIds = const <String>{},
      returnStatus = WardrobeMutationStatus.idle,
      returnError = null,
      createBorrowStatus = WardrobeMutationStatus.idle,
      createBorrowError = null;

  final WardrobeLendingListStatus status;
  final List<WardrobeLendingDetail> lendings;
  final List<WardrobeBorrowingRecord> borrowed;
  final bool isRefreshing;
  final Object? error;
  final Set<String> pendingReturnLendingIds;
  final Set<String> pendingReturnBorrowingIds;
  final WardrobeMutationStatus returnStatus;
  final Object? returnError;
  final WardrobeMutationStatus createBorrowStatus;
  final Object? createBorrowError;

  WardrobeLendingState copyWith({
    WardrobeLendingListStatus? status,
    List<WardrobeLendingDetail>? lendings,
    List<WardrobeBorrowingRecord>? borrowed,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    Set<String>? pendingReturnLendingIds,
    Set<String>? pendingReturnBorrowingIds,
    WardrobeMutationStatus? returnStatus,
    Object? returnError,
    bool clearReturnError = false,
    WardrobeMutationStatus? createBorrowStatus,
    Object? createBorrowError,
    bool clearCreateBorrowError = false,
  }) {
    return WardrobeLendingState(
      status: status ?? this.status,
      lendings: lendings ?? this.lendings,
      borrowed: borrowed ?? this.borrowed,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      pendingReturnLendingIds:
          pendingReturnLendingIds ?? this.pendingReturnLendingIds,
      pendingReturnBorrowingIds:
          pendingReturnBorrowingIds ?? this.pendingReturnBorrowingIds,
      returnStatus: returnStatus ?? this.returnStatus,
      returnError: clearReturnError ? null : (returnError ?? this.returnError),
      createBorrowStatus: createBorrowStatus ?? this.createBorrowStatus,
      createBorrowError: clearCreateBorrowError
          ? null
          : (createBorrowError ?? this.createBorrowError),
    );
  }
}

final wardrobeLendingControllerProvider =
    StateNotifierProvider<WardrobeLendingController, WardrobeLendingState>((
      ref,
    ) {
      // Keep-alive: refetch when the active collection changes.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeLendingController(
        repository: ref.watch(wardrobeLifecycleRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
      wardrobeReloadOnEvents(
        ref,
        (e) => wardrobeMutationOf(e, const {'lending', 'borrowing'}),
        controller.refresh,
      );
      return controller;
    });

class WardrobeLendingController extends StateNotifier<WardrobeLendingState> {
  WardrobeLendingController({
    required WardrobeLifecycleRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeLendingState.initial());

  final WardrobeLifecycleRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() => _fetch(showLoading: true);

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _fetch(
        showLoading: state.status != WardrobeLendingListStatus.loaded,
      );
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
        status: WardrobeLendingListStatus.loading,
        clearError: true,
      );
    }
    try {
      final lendings = await _repository.fetchActiveLendings(
        cancelToken: _cancelToken,
      );
      final borrowed = await _repository.fetchActiveBorrowing(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: WardrobeLendingListStatus.loaded,
        lendings: lendings.lendings,
        borrowed: borrowed.borrowed,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeLendingController] load failed');
      state = state.copyWith(
        status: WardrobeLendingListStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeLendingController] load failed');
      state = state.copyWith(
        status: WardrobeLendingListStatus.failure,
        error: error,
      );
    }
  }

  // ─── Return a lent-out item ───────────────────────────────────────────────
  //
  // `hostRecordId` must come from the lending row itself — it is an opaque,
  // server-issued round-trip token (a hardcoded stub server-side at this
  // snapshot, see lending.md), never derived client-side.

  Future<bool> returnLending(
    WardrobeLendingDetail lending, {
    String? conditionAfter,
    String? notes,
  }) async {
    state = state.copyWith(
      pendingReturnLendingIds: {...state.pendingReturnLendingIds, lending.id},
      clearReturnError: true,
    );
    try {
      try {
        await _repository.returnLent(
          lending.itemId,
          WardrobeLendReturnRequest(
            lendingDetailId: lending.id,
            hostRecordId: lending.hostLendingRecordId,
            conditionAfter: conditionAfter,
            notes: notes,
          ),
          cancelToken: _cancelToken,
        );
      } catch (error) {
        if (!wardrobeReturnAlreadyDone(error)) rethrow;
      }
      if (!mounted) return true;
      state = state.copyWith(
        lendings: state.lendings
            .where((l) => l.id != lending.id)
            .toList(growable: false),
        pendingReturnLendingIds: {...state.pendingReturnLendingIds}
          ..remove(lending.id),
        returnStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeLendingController] returnLending failed',
      );
      state = state.copyWith(
        pendingReturnLendingIds: {...state.pendingReturnLendingIds}
          ..remove(lending.id),
        returnStatus: WardrobeMutationStatus.failure,
        returnError: error,
      );
      return false;
    }
  }

  // ─── Return a borrowed item ───────────────────────────────────────────────

  Future<bool> returnBorrowing(String id) async {
    state = state.copyWith(
      pendingReturnBorrowingIds: {...state.pendingReturnBorrowingIds, id},
      clearReturnError: true,
    );
    try {
      try {
        await _repository.returnBorrowing(
          id,
          const WardrobeBorrowReturnRequest(),
          cancelToken: _cancelToken,
        );
      } catch (error) {
        if (!wardrobeReturnAlreadyDone(error)) rethrow;
      }
      if (!mounted) return true;
      state = state.copyWith(
        borrowed: state.borrowed
            .where((b) => b.id != id)
            .toList(growable: false),
        pendingReturnBorrowingIds: {...state.pendingReturnBorrowingIds}
          ..remove(id),
        returnStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeLendingController] returnBorrowing failed',
      );
      state = state.copyWith(
        pendingReturnBorrowingIds: {...state.pendingReturnBorrowingIds}
          ..remove(id),
        returnStatus: WardrobeMutationStatus.failure,
        returnError: error,
      );
      return false;
    }
  }

  void clearReturnFeedback() {
    state = state.copyWith(
      returnStatus: WardrobeMutationStatus.idle,
      clearReturnError: true,
    );
  }

  // ─── Record a new borrowing (no owned-item link, see lending.md) ─────────

  Future<bool> createBorrowing(WardrobeBorrowRequest request) async {
    state = state.copyWith(
      createBorrowStatus: WardrobeMutationStatus.submitting,
      clearCreateBorrowError: true,
    );
    try {
      final created = await _repository.createBorrowing(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      // Same order as `GET /borrowing/active`: soonest due first.
      final borrowed = [...state.borrowed, created]
        ..sort((a, b) => a.dueBackAt.compareTo(b.dueBackAt));
      state = state.copyWith(
        status: WardrobeLendingListStatus.loaded,
        borrowed: borrowed,
        createBorrowStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeLendingController] createBorrowing failed',
      );
      state = state.copyWith(
        createBorrowStatus: WardrobeMutationStatus.failure,
        createBorrowError: error,
      );
      return false;
    }
  }

  void clearCreateBorrowFeedback() {
    state = state.copyWith(
      createBorrowStatus: WardrobeMutationStatus.idle,
      clearCreateBorrowError: true,
    );
  }
}
