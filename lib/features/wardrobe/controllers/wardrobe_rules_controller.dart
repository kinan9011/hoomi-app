// Wardrobe outfit-rules controller (Phase 4) — CRUD for the rules that gate
// look saves. Rules are surfaced from the Looks list (a "Rules" entry
// point), not a standalone top-level route — see wardrobe_rules_screen.dart.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_planning_repository.dart';
import '../models/wardrobe_planning_models.dart';
import 'wardrobe_mutation_status.dart';
import 'wardrobe_ws_reload.dart';

enum WardrobeRulesListStatus { initial, loading, loaded, empty, failure }

class WardrobeRulesState {
  const WardrobeRulesState({
    required this.status,
    required this.rules,
    required this.isRefreshing,
    this.error,
    required this.writeStatus,
    this.writeError,
    required this.pendingDeleteIds,
    this.deleteError,
  });

  const WardrobeRulesState.initial()
    : status = WardrobeRulesListStatus.initial,
      rules = const <WardrobeRule>[],
      isRefreshing = false,
      error = null,
      writeStatus = WardrobeMutationStatus.idle,
      writeError = null,
      pendingDeleteIds = const <String>{},
      deleteError = null;

  final WardrobeRulesListStatus status;
  final List<WardrobeRule> rules;
  final bool isRefreshing;
  final Object? error;
  final WardrobeMutationStatus writeStatus;
  final Object? writeError;
  final Set<String> pendingDeleteIds;
  final Object? deleteError;

  WardrobeRulesState copyWith({
    WardrobeRulesListStatus? status,
    List<WardrobeRule>? rules,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    WardrobeMutationStatus? writeStatus,
    Object? writeError,
    bool clearWriteError = false,
    Set<String>? pendingDeleteIds,
    Object? deleteError,
    bool clearDeleteError = false,
  }) {
    return WardrobeRulesState(
      status: status ?? this.status,
      rules: rules ?? this.rules,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      writeStatus: writeStatus ?? this.writeStatus,
      writeError: clearWriteError ? null : (writeError ?? this.writeError),
      pendingDeleteIds: pendingDeleteIds ?? this.pendingDeleteIds,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
    );
  }
}

final wardrobeRulesControllerProvider =
    StateNotifierProvider<WardrobeRulesController, WardrobeRulesState>((ref) {
      // Keep-alive: refetch when the active collection changes.
      ref.watch(activeGroupIdProvider.select((id) => id));
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeRulesController(
        repository: ref.watch(wardrobePlanningRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
      wardrobeReloadOnEvents(
        ref,
        (e) => wardrobeMutationOf(e, const {'rule'}),
        controller.refresh,
      );
      return controller;
    });

class WardrobeRulesController extends StateNotifier<WardrobeRulesState> {
  WardrobeRulesController({
    required WardrobePlanningRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeRulesState.initial());

  final WardrobePlanningRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() => _fetch(showLoading: true);

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _fetch(showLoading: state.rules.isEmpty);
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
        status: WardrobeRulesListStatus.loading,
        clearError: true,
      );
    }
    try {
      final response = await _repository.fetchRules(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(
        status: response.rules.isEmpty
            ? WardrobeRulesListStatus.empty
            : WardrobeRulesListStatus.loaded,
        rules: response.rules,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(e, null, '[WardrobeRulesController] load failed');
      state = state.copyWith(status: WardrobeRulesListStatus.failure, error: e);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[WardrobeRulesController] load failed');
      state = state.copyWith(
        status: WardrobeRulesListStatus.failure,
        error: error,
      );
    }
  }

  Future<bool> createRule(WardrobeRuleWriteRequest request) async {
    state = state.copyWith(
      writeStatus: WardrobeMutationStatus.submitting,
      clearWriteError: true,
    );
    try {
      final created = await _repository.createRule(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        rules: [...state.rules, created],
        status: WardrobeRulesListStatus.loaded,
        writeStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeRulesController] createRule failed');
      state = state.copyWith(
        writeStatus: WardrobeMutationStatus.failure,
        writeError: error,
      );
      return false;
    }
  }

  Future<bool> updateRule(String id, WardrobeRuleWriteRequest request) async {
    state = state.copyWith(
      writeStatus: WardrobeMutationStatus.submitting,
      clearWriteError: true,
    );
    try {
      final updated = await _repository.updateRule(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        rules: [
          for (final rule in state.rules)
            if (rule.id == id) updated else rule,
        ],
        writeStatus: WardrobeMutationStatus.success,
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeRulesController] updateRule failed');
      state = state.copyWith(
        writeStatus: WardrobeMutationStatus.failure,
        writeError: error,
      );
      return false;
    }
  }

  /// Turns a rule on/off. `PUT /rules/{id}` is a full replacement with
  /// every field required, so the whole rule is resent. Optimistic: the
  /// switch flips immediately and rolls back if the request fails.
  Future<bool> setEnabled(WardrobeRule rule, bool enabled) async {
    if (rule.enabled == enabled) return true;
    void apply(bool value) {
      state = state.copyWith(
        rules: [
          for (final r in state.rules)
            if (r.id == rule.id) r.copyWith(enabled: value) else r,
        ],
      );
    }

    apply(enabled);
    try {
      final updated = await _repository.updateRule(
        rule.id,
        WardrobeRuleWriteRequest(
          kind: rule.kind,
          subjectKind: rule.subjectKind,
          subjectValue: rule.subjectValue,
          targetKind: rule.targetKind,
          targetValue: rule.targetValue,
          severity: rule.severity,
          reason: rule.reason,
          enabled: enabled,
        ),
        cancelToken: _cancelToken,
      );
      if (!mounted) return true;
      state = state.copyWith(
        rules: [
          for (final r in state.rules)
            if (r.id == rule.id) updated else r,
        ],
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeRulesController] setEnabled failed');
      apply(rule.enabled);
      return false;
    }
  }

  void clearWriteFeedback() {
    state = state.copyWith(
      writeStatus: WardrobeMutationStatus.idle,
      clearWriteError: true,
    );
  }

  Future<bool> deleteRule(String id) async {
    if (state.pendingDeleteIds.contains(id)) return false;
    state = state.copyWith(
      pendingDeleteIds: {...state.pendingDeleteIds, id},
      clearDeleteError: true,
    );
    try {
      await _repository.deleteRule(id, cancelToken: _cancelToken);
      if (!mounted) return true;
      final remaining = state.rules
          .where((r) => r.id != id)
          .toList(growable: false);
      state = state.copyWith(
        rules: remaining,
        status: remaining.isEmpty
            ? WardrobeRulesListStatus.empty
            : WardrobeRulesListStatus.loaded,
        pendingDeleteIds: {...state.pendingDeleteIds}..remove(id),
      );
      return true;
    } catch (error) {
      if (!mounted) return false;
      printError(error, null, '[WardrobeRulesController] deleteRule failed');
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
