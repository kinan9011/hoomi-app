// Wardrobe month calendar controller (Phase 4) — `/wardrobe/calendar`:
// month fetch plus plan create/update/delete. Family keyed by `YYYY-MM` so
// switching months is a fresh, cancellable fetch (mirrors the Recipes meal
// plan calendar's per-range family pattern), while calendar/plans use a
// single richer month payload instead of Recipes' flat date-range list —
// composition reference only, not a copy (see the Phase 4 brief).
//
// `PUT /plans/{id}` patches `look_id` and `note` (WR24). The month fetch
// sends the device's local day so past/future plan states flip at local
// midnight (WR32).

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_planning_repository.dart';
import '../models/wardrobe_planning_models.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_ws_reload.dart';

enum WardrobeCalendarLoadStatus { initial, loading, loaded, failure }

class WardrobeCalendarState {
  const WardrobeCalendarState({
    required this.month,
    required this.status,
    this.response,
    this.error,
    required this.isRefreshing,
    required this.planMutationStatus,
    this.planMutationError,
  });

  WardrobeCalendarState.initial(this.month)
    : status = WardrobeCalendarLoadStatus.initial,
      response = null,
      error = null,
      isRefreshing = false,
      planMutationStatus = WardrobeMutationStatus.idle,
      planMutationError = null;

  final String month;
  final WardrobeCalendarLoadStatus status;
  final WardrobeCalendarMonthResponse? response;
  final Object? error;
  final bool isRefreshing;
  final WardrobeMutationStatus planMutationStatus;
  final Object? planMutationError;

  List<WardrobeCalendarDay> get days => response?.days ?? const [];

  WardrobeCalendarState copyWith({
    WardrobeCalendarLoadStatus? status,
    WardrobeCalendarMonthResponse? response,
    Object? error,
    bool clearError = false,
    bool? isRefreshing,
    WardrobeMutationStatus? planMutationStatus,
    Object? planMutationError,
    bool clearPlanMutationError = false,
  }) {
    return WardrobeCalendarState(
      month: month,
      status: status ?? this.status,
      response: response ?? this.response,
      error: clearError ? null : (error ?? this.error),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      planMutationStatus: planMutationStatus ?? this.planMutationStatus,
      planMutationError: clearPlanMutationError
          ? null
          : (planMutationError ?? this.planMutationError),
    );
  }
}

final wardrobeCalendarControllerProvider = StateNotifierProvider.autoDispose
    .family<WardrobeCalendarController, WardrobeCalendarState, String>((
      ref,
      month,
    ) {
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeCalendarController(
        month: month,
        repository: ref.watch(wardrobePlanningRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
      wardrobeReloadOnEvents(
        ref,
        (e) => e is WsEventWardrobePlanMutation,
        controller.refresh,
      );
      return controller;
    });

class WardrobeCalendarController extends StateNotifier<WardrobeCalendarState> {
  WardrobeCalendarController({
    required String month,
    required WardrobePlanningRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(WardrobeCalendarState.initial(month));

  final WardrobePlanningRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.response == null
          ? WardrobeCalendarLoadStatus.loading
          : state.status,
      clearError: true,
    );
    await _fetch();
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _fetch();
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  Future<void> _fetch() async {
    try {
      final response = await _repository.fetchMonth(
        month: state.month,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: WardrobeCalendarLoadStatus.loaded,
        response: response,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeCalendarController] load failed');
      state = state.copyWith(
        status: WardrobeCalendarLoadStatus.failure,
        error: e,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeCalendarController] load failed');
      state = state.copyWith(
        status: WardrobeCalendarLoadStatus.failure,
        error: error,
      );
    }
  }

  Future<bool> createPlan(WardrobePlanCreateRequest request) async {
    state = state.copyWith(
      planMutationStatus: WardrobeMutationStatus.submitting,
      clearPlanMutationError: true,
    );
    try {
      await _repository.createPlan(request, cancelToken: _cancelToken);
      if (!mounted) return true;
      await _fetch();
      if (!mounted) return true;
      state = state.copyWith(
        planMutationStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeCalendarController] createPlan failed');
      state = state.copyWith(
        planMutationStatus: WardrobeMutationStatus.failure,
        planMutationError: error,
      );
      return false;
    }
  }

  /// Saves an edited plan: one `PUT` with only the changed fields. An empty
  /// note is sent as `""`, which clears it.
  Future<bool> editPlan(
    WardrobePlanEntry plan, {
    required String lookId,
    String? note,
  }) async {
    final newNote = note?.trim() ?? '';
    final oldNote = plan.note?.trim() ?? '';
    if (newNote == oldNote && lookId == plan.lookId) return true;
    state = state.copyWith(
      planMutationStatus: WardrobeMutationStatus.submitting,
      clearPlanMutationError: true,
    );
    try {
      await _repository.updatePlan(
        plan.id,
        WardrobePlanUpdateRequest(
          lookId: lookId == plan.lookId ? null : lookId,
          note: newNote == oldNote ? null : newNote,
        ),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      await _fetch();
      if (!mounted) return true;
      state = state.copyWith(
        planMutationStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeCalendarController] editPlan failed');
      state = state.copyWith(
        planMutationStatus: WardrobeMutationStatus.failure,
        planMutationError: error,
      );
      return false;
    }
  }

  Future<bool> deletePlan(String id) async {
    state = state.copyWith(
      planMutationStatus: WardrobeMutationStatus.submitting,
      clearPlanMutationError: true,
    );
    try {
      try {
        await _repository.deletePlan(id, cancelToken: _cancelToken);
      } on NotFoundException {
        // Already deleted elsewhere — same outcome; the refetch drops it.
      }
      if (!mounted) return true;
      await _fetch();
      if (!mounted) return true;
      state = state.copyWith(
        planMutationStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeCalendarController] deletePlan failed');
      state = state.copyWith(
        planMutationStatus: WardrobeMutationStatus.failure,
        planMutationError: error,
      );
      return false;
    }
  }

  void clearPlanMutationFeedback() {
    state = state.copyWith(
      planMutationStatus: WardrobeMutationStatus.idle,
      clearPlanMutationError: true,
    );
  }
}
