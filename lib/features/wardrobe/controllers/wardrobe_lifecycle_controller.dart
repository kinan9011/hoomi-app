// Wardrobe item-lifecycle controller (Phase 4) — care, wash events, damage
// notes, this item's own active lending (out), and the rules that mention
// it. Family + autoDispose, mirroring WardrobeItemDetailController; wired
// into the item detail screen as additional sections alongside
// attributes/purchase/location/photos/timeline/wear.
//
// Backend blockers this controller is deliberately built around (see
// docs/wardrobe/CONTRACT.md and care.md/lending.md):
//  - GET /items/{id}/care 404s when no care row exists yet — that is
//    surfaced as `careStatus == notFound`, never a hard failure; the UI
//    should offer a "set up care instructions" affordance, not an error.
//  - Wash events and damage notes are append-only — this controller only
//    ever prepends newly logged entries, it never edits/removes existing
//    rows locally.
//  - There is no per-item "am I currently lent out" endpoint; the only
//    signal is the group-wide `GET /lending/active` list, so this
//    controller fetches that (same pattern as the item detail controller's
//    cost-per-wear dashboard lookup) and filters by itemId.
//  - `GET /items/{id}/rules` visibility is read-only here; editing rules
//    happens on the dedicated Rules screen, not from item detail.

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../data/wardrobe_lifecycle_repository.dart';
import '../data/wardrobe_planning_repository.dart';
import '../models/wardrobe_lifecycle_models.dart';
import '../models/wardrobe_planning_models.dart';
import 'wardrobe_lending_controller.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_ws_reload.dart';

enum WardrobeCareLoadStatus { initial, loading, loaded, notFound, failure }

class WardrobeLifecycleState {
  const WardrobeLifecycleState({
    required this.itemId,
    required this.careStatus,
    this.care,
    this.careError,
    required this.careWriteStatus,
    this.careWriteError,
    required this.washEvents,
    required this.washLoadFailed,
    required this.washLogStatus,
    this.washLogError,
    required this.damageNotes,
    required this.damageLoadFailed,
    required this.damageLogStatus,
    this.damageLogError,
    this.activeLending,
    required this.lendingLoadFailed,
    required this.lendStatus,
    this.lendError,
    required this.returnStatus,
    this.returnError,
    required this.rulesForItem,
    required this.isLoading,
  });

  WardrobeLifecycleState.initial(this.itemId)
    : careStatus = WardrobeCareLoadStatus.initial,
      care = null,
      careError = null,
      careWriteStatus = WardrobeMutationStatus.idle,
      careWriteError = null,
      washEvents = const <WardrobeWashEvent>[],
      washLoadFailed = false,
      washLogStatus = WardrobeMutationStatus.idle,
      washLogError = null,
      damageNotes = const <WardrobeDamageNote>[],
      damageLoadFailed = false,
      damageLogStatus = WardrobeMutationStatus.idle,
      damageLogError = null,
      activeLending = null,
      lendingLoadFailed = false,
      lendStatus = WardrobeMutationStatus.idle,
      lendError = null,
      returnStatus = WardrobeMutationStatus.idle,
      returnError = null,
      rulesForItem = const <WardrobeRule>[],
      isLoading = true;

  final String itemId;

  final WardrobeCareLoadStatus careStatus;
  final WardrobeCare? care;
  final Object? careError;
  final WardrobeMutationStatus careWriteStatus;
  final Object? careWriteError;

  final List<WardrobeWashEvent> washEvents;
  final bool washLoadFailed;
  final WardrobeMutationStatus washLogStatus;
  final Object? washLogError;

  final List<WardrobeDamageNote> damageNotes;
  final bool damageLoadFailed;
  final WardrobeMutationStatus damageLogStatus;
  final Object? damageLogError;

  /// This item's own open lending record, derived by filtering the
  /// group-wide active-lendings list — null means "not currently lent out".
  final WardrobeLendingDetail? activeLending;
  final bool lendingLoadFailed;
  final WardrobeMutationStatus lendStatus;
  final Object? lendError;
  final WardrobeMutationStatus returnStatus;
  final Object? returnError;

  final List<WardrobeRule> rulesForItem;

  final bool isLoading;

  bool get hasCareRow => care != null;
  bool get isLentOut => activeLending != null;

  WardrobeLifecycleState copyWith({
    WardrobeCareLoadStatus? careStatus,
    WardrobeCare? care,
    bool clearCare = false,
    Object? careError,
    bool clearCareError = false,
    WardrobeMutationStatus? careWriteStatus,
    Object? careWriteError,
    bool clearCareWriteError = false,
    List<WardrobeWashEvent>? washEvents,
    bool? washLoadFailed,
    WardrobeMutationStatus? washLogStatus,
    Object? washLogError,
    bool clearWashLogError = false,
    List<WardrobeDamageNote>? damageNotes,
    bool? damageLoadFailed,
    WardrobeMutationStatus? damageLogStatus,
    Object? damageLogError,
    bool clearDamageLogError = false,
    WardrobeLendingDetail? activeLending,
    bool clearActiveLending = false,
    bool? lendingLoadFailed,
    WardrobeMutationStatus? lendStatus,
    Object? lendError,
    bool clearLendError = false,
    WardrobeMutationStatus? returnStatus,
    Object? returnError,
    bool clearReturnError = false,
    List<WardrobeRule>? rulesForItem,
    bool? isLoading,
  }) {
    return WardrobeLifecycleState(
      itemId: itemId,
      careStatus: careStatus ?? this.careStatus,
      care: clearCare ? null : (care ?? this.care),
      careError: clearCareError ? null : (careError ?? this.careError),
      careWriteStatus: careWriteStatus ?? this.careWriteStatus,
      careWriteError: clearCareWriteError
          ? null
          : (careWriteError ?? this.careWriteError),
      washEvents: washEvents ?? this.washEvents,
      washLoadFailed: washLoadFailed ?? this.washLoadFailed,
      washLogStatus: washLogStatus ?? this.washLogStatus,
      washLogError: clearWashLogError
          ? null
          : (washLogError ?? this.washLogError),
      damageNotes: damageNotes ?? this.damageNotes,
      damageLoadFailed: damageLoadFailed ?? this.damageLoadFailed,
      damageLogStatus: damageLogStatus ?? this.damageLogStatus,
      damageLogError: clearDamageLogError
          ? null
          : (damageLogError ?? this.damageLogError),
      activeLending: clearActiveLending
          ? null
          : (activeLending ?? this.activeLending),
      lendingLoadFailed: lendingLoadFailed ?? this.lendingLoadFailed,
      lendStatus: lendStatus ?? this.lendStatus,
      lendError: clearLendError ? null : (lendError ?? this.lendError),
      returnStatus: returnStatus ?? this.returnStatus,
      returnError: clearReturnError ? null : (returnError ?? this.returnError),
      rulesForItem: rulesForItem ?? this.rulesForItem,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

final wardrobeLifecycleControllerProvider = StateNotifierProvider.autoDispose
    .family<WardrobeLifecycleController, WardrobeLifecycleState, String>((
      ref,
      itemId,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeLifecycleController(
        itemId: itemId,
        lifecycleRepository: ref.watch(wardrobeLifecycleRepositoryProvider),
        planningRepository: ref.watch(wardrobePlanningRepositoryProvider),
        cancelToken: cancelToken,
        // Lend/return change the group-wide `/wardrobe/lending` list too.
        onLendingChanged: () =>
            ref.invalidate(wardrobeLendingControllerProvider),
      )..load();
      // Care/wash/damage/lending events carry the item id; rule events carry
      // the rule id, and any rule may mention this item.
      wardrobeReloadOnEvents(
        ref,
        (e) =>
            wardrobeMutationOf(e, const {
              'care',
              'wash',
              'damage_note',
              'lending',
            }, id: itemId) ||
            wardrobeMutationOf(e, const {'rule'}),
        controller.refresh,
      );
      return controller;
    });

class WardrobeLifecycleController
    extends StateNotifier<WardrobeLifecycleState> {
  WardrobeLifecycleController({
    required String itemId,
    required WardrobeLifecycleRepository lifecycleRepository,
    required WardrobePlanningRepository planningRepository,
    required CancelToken cancelToken,
    void Function()? onLendingChanged,
  }) : _lifecycleRepository = lifecycleRepository,
       _planningRepository = planningRepository,
       _cancelToken = cancelToken,
       _onLendingChanged = onLendingChanged,
       super(WardrobeLifecycleState.initial(itemId));

  final WardrobeLifecycleRepository _lifecycleRepository;
  final WardrobePlanningRepository _planningRepository;
  final CancelToken _cancelToken;
  final void Function()? _onLendingChanged;

  // ─── Load ────────────────────────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(isLoading: true);
    await Future.wait([
      _loadCare(),
      _loadWashEvents(),
      _loadDamageNotes(),
      _loadActiveLending(),
      _loadRulesForItem(),
    ]);
    if (mounted) {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> refresh() => load();

  Future<void> _loadCare() async {
    state = state.copyWith(
      careStatus: WardrobeCareLoadStatus.loading,
      clearCareError: true,
    );
    try {
      final care = await _lifecycleRepository.fetchCare(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        careStatus: WardrobeCareLoadStatus.loaded,
        care: care,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      _handleCareError(e);
    } catch (error) {
      if (!mounted) return;
      _handleCareError(error);
    }
  }

  void _handleCareError(Object error) {
    printError(error, null, '[WardrobeLifecycleController] load care failed');
    if (error is NotFoundException) {
      state = state.copyWith(
        careStatus: WardrobeCareLoadStatus.notFound,
        clearCare: true,
      );
    } else {
      state = state.copyWith(
        careStatus: WardrobeCareLoadStatus.failure,
        careError: error,
      );
    }
  }

  Future<void> _loadWashEvents() async {
    try {
      final response = await _lifecycleRepository.fetchWashEvents(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        washEvents: response.events,
        washLoadFailed: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeLifecycleController] load wash failed');
      state = state.copyWith(washLoadFailed: true);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeLifecycleController] load wash failed');
      state = state.copyWith(washLoadFailed: true);
    }
  }

  Future<void> _loadDamageNotes() async {
    try {
      final response = await _lifecycleRepository.fetchDamageNotes(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        damageNotes: response.notes,
        damageLoadFailed: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeLifecycleController] load damage failed');
      state = state.copyWith(damageLoadFailed: true);
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[WardrobeLifecycleController] load damage failed',
      );
      state = state.copyWith(damageLoadFailed: true);
    }
  }

  /// No per-item "am I lent out" endpoint exists — mirrors the item detail
  /// controller's cost-per-wear dashboard lookup: fetch the group-wide
  /// active-lendings list and filter by itemId.
  Future<void> _loadActiveLending() async {
    try {
      final response = await _lifecycleRepository.fetchActiveLendings(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      WardrobeLendingDetail? mine;
      for (final lending in response.lendings) {
        if (lending.itemId == state.itemId) {
          mine = lending;
          break;
        }
      }
      state = state.copyWith(
        activeLending: mine,
        clearActiveLending: mine == null,
        lendingLoadFailed: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        e,
        null,
        '[WardrobeLifecycleController] load active lending failed',
      );
      state = state.copyWith(lendingLoadFailed: true);
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[WardrobeLifecycleController] load active lending failed',
      );
      state = state.copyWith(lendingLoadFailed: true);
    }
  }

  Future<void> _loadRulesForItem() async {
    try {
      final response = await _planningRepository.fetchRulesForItem(
        state.itemId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(rulesForItem: response.rules);
    } catch (_) {
      // Tolerant — rule visibility is a secondary, best-effort section.
    }
  }

  // ─── Care ────────────────────────────────────────────────────────────────

  Future<bool> putCare(WardrobeCareUpdateRequest request) async {
    state = state.copyWith(
      careWriteStatus: WardrobeMutationStatus.submitting,
      clearCareWriteError: true,
    );
    try {
      final care = await _lifecycleRepository.putCare(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        care: care,
        careStatus: WardrobeCareLoadStatus.loaded,
        careWriteStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeLifecycleController] putCare failed');
      state = state.copyWith(
        careWriteStatus: WardrobeMutationStatus.failure,
        careWriteError: error,
      );
      return false;
    }
  }

  void clearCareWriteFeedback() {
    state = state.copyWith(
      careWriteStatus: WardrobeMutationStatus.idle,
      clearCareWriteError: true,
    );
  }

  // ─── Wash (append-only — this only ever adds a new row) ──────────────────

  Future<bool> logWash(WardrobeWashEventCreateRequest request) async {
    state = state.copyWith(
      washLogStatus: WardrobeMutationStatus.submitting,
      clearWashLogError: true,
    );
    try {
      final event = await _lifecycleRepository.logWash(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        washEvents: [event, ...state.washEvents],
        washLogStatus: WardrobeMutationStatus.success,
      );
      // The same transaction updates the parent care row's counters
      // (times_washed/last_washed_at) — refresh it silently, fire-and-forget.
      unawaited(_loadCare());
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeLifecycleController] logWash failed');
      state = state.copyWith(
        washLogStatus: WardrobeMutationStatus.failure,
        washLogError: error,
      );
      return false;
    }
  }

  void clearWashLogFeedback() {
    state = state.copyWith(
      washLogStatus: WardrobeMutationStatus.idle,
      clearWashLogError: true,
    );
  }

  // ─── Damage notes (append-only — no edit/delete route exists at all) ─────

  Future<bool> logDamageNote(WardrobeDamageNoteCreateRequest request) async {
    state = state.copyWith(
      damageLogStatus: WardrobeMutationStatus.submitting,
      clearDamageLogError: true,
    );
    try {
      final note = await _lifecycleRepository.logDamageNote(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        damageNotes: [note, ...state.damageNotes],
        damageLogStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeLifecycleController] logDamageNote failed',
      );
      state = state.copyWith(
        damageLogStatus: WardrobeMutationStatus.failure,
        damageLogError: error,
      );
      return false;
    }
  }

  void clearDamageLogFeedback() {
    state = state.copyWith(
      damageLogStatus: WardrobeMutationStatus.idle,
      clearDamageLogError: true,
    );
  }

  // ─── Lending (out) ────────────────────────────────────────────────────────
  //
  // A successful lend/return also flips the item's lifecycle status
  // server-side — callers (the item detail screen) must separately
  // invalidate/refresh the item detail controller's timeline/status after
  // these succeed.

  Future<bool> lendOut(WardrobeLendOutRequest request) async {
    state = state.copyWith(
      lendStatus: WardrobeMutationStatus.submitting,
      clearLendError: true,
    );
    try {
      final response = await _lifecycleRepository.lendOut(
        state.itemId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      _onLendingChanged?.call();
      state = state.copyWith(
        activeLending: response.detail,
        lendStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeLifecycleController] lendOut failed');
      state = state.copyWith(
        lendStatus: WardrobeMutationStatus.failure,
        lendError: error,
      );
      return false;
    }
  }

  void clearLendFeedback() {
    state = state.copyWith(
      lendStatus: WardrobeMutationStatus.idle,
      clearLendError: true,
    );
  }

  /// `hostRecordId` is an opaque, server-issued round-trip token (a
  /// hardcoded stub server-side at this snapshot, see lending.md) — never
  /// derived client-side; it must come from the active [activeLending].
  Future<bool> returnLent({String? conditionAfter, String? notes}) async {
    final current = state.activeLending;
    if (current == null) return false;
    state = state.copyWith(
      returnStatus: WardrobeMutationStatus.submitting,
      clearReturnError: true,
    );
    try {
      try {
        await _lifecycleRepository.returnLent(
          state.itemId,
          WardrobeLendReturnRequest(
            lendingDetailId: current.id,
            hostRecordId: current.hostLendingRecordId,
            conditionAfter: conditionAfter,
            notes: notes,
          ),
          cancelToken: _cancelToken,
        );
      } catch (error) {
        if (!wardrobeReturnAlreadyDone(error)) rethrow;
      }
      if (!mounted) return true;
      _onLendingChanged?.call();
      state = state.copyWith(
        clearActiveLending: true,
        returnStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(
        error,
        null,
        '[WardrobeLifecycleController] returnLent failed',
      );
      state = state.copyWith(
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
}
