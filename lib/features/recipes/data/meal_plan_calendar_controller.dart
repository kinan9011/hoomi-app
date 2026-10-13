import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../models/recipe_models.dart';
import 'meal_plan_repository.dart';
import 'recipes_changed_provider.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum MealPlanCalendarStatus { initial, loading, loaded, empty, failure }

enum MealPlanMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class MealPlanCalendarState {
  const MealPlanCalendarState({
    required this.query,
    required this.entries,
    required this.byDate,
    required this.status,
    required this.isRefreshing,
    this.error,
    required this.mutationStatus,
    this.mutationError,
  });

  MealPlanCalendarState.initial()
    : query = MealPlanQuery(from: '', to: ''),
      entries = const [],
      byDate = const {},
      status = MealPlanCalendarStatus.initial,
      isRefreshing = false,
      error = null,
      mutationStatus = MealPlanMutationStatus.idle,
      mutationError = null;

  final MealPlanQuery query;
  final List<MealPlanOut> entries;
  final Map<String, List<MealPlanOut>> byDate;
  final MealPlanCalendarStatus status;
  final bool isRefreshing;
  final Object? error;
  final MealPlanMutationStatus mutationStatus;
  final Object? mutationError;

  MealPlanCalendarState copyWith({
    MealPlanQuery? query,
    List<MealPlanOut>? entries,
    Map<String, List<MealPlanOut>>? byDate,
    MealPlanCalendarStatus? status,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    MealPlanMutationStatus? mutationStatus,
    Object? mutationError,
    bool clearMutationError = false,
  }) {
    return MealPlanCalendarState(
      query: query ?? this.query,
      entries: entries ?? this.entries,
      byDate: byDate ?? this.byDate,
      status: status ?? this.status,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      mutationStatus: mutationStatus ?? this.mutationStatus,
      mutationError: clearMutationError
          ? null
          : (mutationError ?? this.mutationError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final mealPlanCalendarControllerProvider = StateNotifierProvider.autoDispose
    .family<MealPlanCalendarController, MealPlanCalendarState, String>((
      ref,
      rangeKey,
    ) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final parts = rangeKey.split(',');
      final query = MealPlanQuery(
        from: parts.isNotEmpty ? parts[0] : '',
        to: parts.length > 1 ? parts[1] : '',
      );
      final controller = MealPlanCalendarController(
        query: query,
        repository: ref.read(mealPlanRepositoryProvider),
        cancelToken: cancelToken,
      )..load();

      // Live refresh of the visible range: `recipe.mutation` and local
      // recipe edits change entry names/covers, or delete entries with
      // their recipe. Refresh in place so the range and state are kept.
      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(recipeMutated: (_) => controller.refresh());
        });
      });
      ref.listen<int>(recipesChangedProvider, (_, _) => controller.refresh());

      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class MealPlanCalendarController extends StateNotifier<MealPlanCalendarState> {
  MealPlanCalendarController({
    required MealPlanQuery query,
    required MealPlanRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(MealPlanCalendarState.initial().copyWith(query: query));

  final MealPlanRepository _repository;
  final CancelToken _cancelToken;

  /// Incremented per fetch; only the latest response is applied, so a slow
  /// refresh can not overwrite a newer post-mutation reload.
  int _fetchSeq = 0;

  // ─── Load / Refresh / Retry ──────────────────────────────────────────────────

  Future<void> load() async {
    final seq = ++_fetchSeq;
    state = state.copyWith(
      status: MealPlanCalendarStatus.loading,
      clearError: true,
    );
    try {
      final results = await _repository.fetchMealPlans(
        state.query,
        cancelToken: _cancelToken,
      );
      if (!mounted || seq != _fetchSeq) return;
      state = state.copyWith(
        entries: results,
        byDate: _groupByDate(results),
        status: results.isEmpty
            ? MealPlanCalendarStatus.empty
            : MealPlanCalendarStatus.loaded,
        isRefreshing: false,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted || seq != _fetchSeq) return;
      printError(error, null, '[MealPlanCalendarController] load failed');
      state = state.copyWith(
        status: MealPlanCalendarStatus.failure,
        error: error,
        isRefreshing: false,
      );
    } catch (error) {
      if (!mounted || seq != _fetchSeq) return;
      printError(error, null, '[MealPlanCalendarController] load failed');
      state = state.copyWith(
        status: MealPlanCalendarStatus.failure,
        error: error,
        isRefreshing: false,
      );
    }
  }

  Future<void> refresh() async {
    if (!mounted) return;
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _reload();
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  // ─── Mutations ────────────────────────────────────────────────────────────────

  Future<void> createEntry(MealPlanCreate request) => _mutate(
    'createEntry',
    () => _repository.createMealPlan(request, cancelToken: _cancelToken),
  );

  /// Edits or moves an entry in place (`PUT`, the id stays the same).
  Future<void> updateEntry(String id, MealPlanUpdate request) => _mutate(
    'updateEntry',
    () => _repository.updateMealPlan(id, request, cancelToken: _cancelToken),
  );

  Future<void> _mutate(String name, Future<Object?> Function() call) async {
    state = state.copyWith(
      mutationStatus: MealPlanMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await call();
      await _reload();
      if (!mounted) return;
      state = state.copyWith(mutationStatus: MealPlanMutationStatus.success);
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return;
      }
      if (!mounted) return;
      printError(error, null, '[MealPlanCalendarController] $name failed');
      state = state.copyWith(
        mutationStatus: MealPlanMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  /// Removes the entry optimistically; on failure the previous entries are
  /// restored (unless a newer fetch already replaced them).
  Future<void> deleteEntry(String id) async {
    final previous = state.entries;
    final remaining = previous
        .where((e) => e.id != id)
        .toList(growable: false);
    _fetchSeq++;
    state = state.copyWith(
      mutationStatus: MealPlanMutationStatus.submitting,
      clearMutationError: true,
      entries: remaining,
      byDate: _groupByDate(remaining),
      status: remaining.isEmpty && previous.isNotEmpty
          ? MealPlanCalendarStatus.empty
          : state.status,
    );
    final seqAfterRemove = _fetchSeq;
    void rollback() {
      if (_fetchSeq != seqAfterRemove) return;
      state = state.copyWith(
        entries: previous,
        byDate: _groupByDate(previous),
        status: previous.isEmpty
            ? state.status
            : MealPlanCalendarStatus.loaded,
      );
    }

    try {
      await _repository.deleteMealPlan(id, cancelToken: _cancelToken);
      await _reload();
      if (!mounted) return;
      state = state.copyWith(mutationStatus: MealPlanMutationStatus.success);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[MealPlanCalendarController] deleteEntry failed',
      );
      rollback();
      state = state.copyWith(
        mutationStatus: MealPlanMutationStatus.failure,
        mutationError: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[MealPlanCalendarController] deleteEntry failed',
      );
      rollback();
      state = state.copyWith(
        mutationStatus: MealPlanMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: MealPlanMutationStatus.idle,
      clearMutationError: true,
    );
  }

  // ─── Private Helpers ─────────────────────────────────────────────────────────

  Future<void> _reload() async {
    final seq = ++_fetchSeq;
    try {
      final results = await _repository.fetchMealPlans(
        state.query,
        cancelToken: _cancelToken,
      );
      if (!mounted || seq != _fetchSeq) return;
      state = state.copyWith(
        entries: results,
        byDate: _groupByDate(results),
        status: results.isEmpty
            ? MealPlanCalendarStatus.empty
            : MealPlanCalendarStatus.loaded,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[MealPlanCalendarController] _reload failed');
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[MealPlanCalendarController] _reload failed');
    }
  }

  Map<String, List<MealPlanOut>> _groupByDate(List<MealPlanOut> entries) {
    final map = <String, List<MealPlanOut>>{};
    for (final e in entries) {
      map.putIfAbsent(e.plannedDate, () => []).add(e);
    }
    return map;
  }
}
