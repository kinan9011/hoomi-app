// Phase 23 (v2.3) — Merchant clustering controllers.
//
// Three providers cover the cluster review surface:
//   - clustersListControllerProvider        : list pending|accepted|rejected
//   - normalizationRulesControllerProvider  : browse normalization rules
//   - clusterActionControllerProvider       : accept/reject mutations
//
// Each follows the existing StateNotifier pattern from the Expenses module.

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import '../models/expenses_v23_models.dart';
import 'expenses_repository.dart';

// ─── Cluster list ────────────────────────────────────────────────────────────

enum ClustersListStatus { idle, loading, loaded, error }

class ClustersListState {
  const ClustersListState({
    required this.status,
    required this.statusFilter,
    required this.clusters,
    required this.error,
  });

  const ClustersListState.initial()
    : status = ClustersListStatus.idle,
      statusFilter = 'pending',
      clusters = const <MerchantClusterOut>[],
      error = null;

  final ClustersListStatus status;
  final String statusFilter;
  final List<MerchantClusterOut> clusters;
  final Object? error;

  ClustersListState copyWith({
    ClustersListStatus? status,
    String? statusFilter,
    List<MerchantClusterOut>? clusters,
    Object? error,
    bool clearError = false,
  }) {
    return ClustersListState(
      status: status ?? this.status,
      statusFilter: statusFilter ?? this.statusFilter,
      clusters: clusters ?? this.clusters,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class ClustersListController extends StateNotifier<ClustersListState> {
  ClustersListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ClustersListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  void setStatusFilter(String filter) {
    if (filter == state.statusFilter) return;
    state = state.copyWith(statusFilter: filter, clearError: true);
    load();
  }

  int _generation = 0;

  Future<void> load() async {
    final generation = ++_generation;
    final filter = state.statusFilter;
    state = state.copyWith(
      status: ClustersListStatus.loading,
      clearError: true,
    );
    try {
      final clusters = await _repository.fetchClusters(
        status: filter,
        cancelToken: _cancelToken,
      );
      // A newer load (e.g. a quick filter switch) owns the state now.
      if (!mounted || generation != _generation) return;
      state = state.copyWith(
        status: ClustersListStatus.loaded,
        clusters: clusters,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted || generation != _generation) return;
      printError(e, null, '[ClustersListController] load failed');
      state = state.copyWith(status: ClustersListStatus.error, error: e);
    } catch (e, st) {
      if (!mounted || generation != _generation) return;
      printError(e, st, '[ClustersListController] load failed');
      state = state.copyWith(status: ClustersListStatus.error, error: e);
    }
  }
}

final clustersListControllerProvider =
    StateNotifierProvider.autoDispose<
      ClustersListController,
      ClustersListState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = ClustersListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      );
      controller.load();
      return controller;
    });

// ─── Normalization rules ─────────────────────────────────────────────────────

enum NormalizationRulesStatus { idle, loading, loaded, error }

class NormalizationRulesState {
  const NormalizationRulesState({
    required this.status,
    required this.active,
    required this.rules,
    required this.error,
  });

  const NormalizationRulesState.initial()
    : status = NormalizationRulesStatus.idle,
      active = true,
      rules = const <NormalizationRuleOut>[],
      error = null;

  final NormalizationRulesStatus status;
  final bool active;
  final List<NormalizationRuleOut> rules;
  final Object? error;

  NormalizationRulesState copyWith({
    NormalizationRulesStatus? status,
    bool? active,
    List<NormalizationRuleOut>? rules,
    Object? error,
    bool clearError = false,
  }) {
    return NormalizationRulesState(
      status: status ?? this.status,
      active: active ?? this.active,
      rules: rules ?? this.rules,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class NormalizationRulesController
    extends StateNotifier<NormalizationRulesState> {
  NormalizationRulesController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const NormalizationRulesState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  void setActive(bool next) {
    if (next == state.active) return;
    state = state.copyWith(active: next, clearError: true);
    load();
  }

  int _generation = 0;

  Future<void> load() async {
    final generation = ++_generation;
    final active = state.active;
    state = state.copyWith(
      status: NormalizationRulesStatus.loading,
      clearError: true,
    );
    try {
      final rules = await _repository.fetchNormalizationRules(
        active: active,
        cancelToken: _cancelToken,
      );
      if (!mounted || generation != _generation) return;
      state = state.copyWith(
        status: NormalizationRulesStatus.loaded,
        rules: rules,
        clearError: true,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (!mounted || generation != _generation) return;
      printError(e, null, '[NormalizationRulesController] load failed');
      state = state.copyWith(status: NormalizationRulesStatus.error, error: e);
    } catch (e, st) {
      if (!mounted || generation != _generation) return;
      printError(e, st, '[NormalizationRulesController] load failed');
      state = state.copyWith(status: NormalizationRulesStatus.error, error: e);
    }
  }
}

final normalizationRulesControllerProvider =
    StateNotifierProvider.autoDispose<
      NormalizationRulesController,
      NormalizationRulesState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = NormalizationRulesController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      );
      controller.load();
      return controller;
    });

// ─── Category options for the accept dialog ─────────────────────────────────

/// Categories offered when accepting a cluster (the rule can also set the
/// category). Failures degrade to an empty list — the picker then only
/// offers "None".
final clusterCategoryOptionsProvider =
    FutureProvider.autoDispose<List<CategoryOut>>((ref) async {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      try {
        final list = await ref
            .read(expensesRepositoryProvider)
            .fetchCategories(cancelToken: cancelToken);
        return [
          ...list,
        ]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      } catch (e, st) {
        printError(e, st, '[Clusters] category options load failed');
        return const <CategoryOut>[];
      }
    });

// ─── Cluster action (accept / reject) ────────────────────────────────────────

enum ClusterActionType { accept, reject }

class ClusterActionState {
  const ClusterActionState({required this.inFlightId, required this.lastError});

  const ClusterActionState.initial() : inFlightId = null, lastError = null;

  /// id of the cluster currently being accepted / rejected, if any.
  final String? inFlightId;

  /// Last error from an action, surfaced for snackbars.
  final Object? lastError;

  ClusterActionState copyWith({
    String? inFlightId,
    Object? lastError,
    bool clearError = false,
    bool clearInFlight = false,
  }) {
    return ClusterActionState(
      inFlightId: clearInFlight ? null : (inFlightId ?? this.inFlightId),
      lastError: clearError ? null : (lastError ?? this.lastError),
    );
  }
}

class ClusterActionController extends StateNotifier<ClusterActionState> {
  ClusterActionController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ClusterActionState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<MerchantClusterOut?> accept(
    String id, {
    required String canonicalName,
    String? categoryId,
  }) async {
    if (canonicalName.trim().isEmpty) {
      state = state.copyWith(lastError: ArgumentError('canonical_name empty'));
      return null;
    }
    return _run(() async {
      final cluster = await _repository.acceptCluster(
        id,
        ClusterAcceptRequest(
          canonicalName: canonicalName.trim(),
          categoryId: (categoryId == null || categoryId.isEmpty)
              ? null
              : categoryId,
        ),
        cancelToken: _cancelToken,
      );
      return cluster;
    }, id);
  }

  Future<MerchantClusterOut?> reject(String id) {
    return _run(
      () => _repository.rejectCluster(id, cancelToken: _cancelToken),
      id,
    );
  }

  Future<MerchantClusterOut?> _run(
    Future<MerchantClusterOut> Function() action,
    String id,
  ) async {
    // One mutation at a time — a second tap must not double-submit.
    if (state.inFlightId != null) return null;
    state = state.copyWith(inFlightId: id, clearError: true);
    try {
      final cluster = await action();
      if (!mounted) return cluster;
      state = state.copyWith(clearInFlight: true);
      return cluster;
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return null;
      if (!mounted) return null;
      printError(e, null, '[ClusterActionController] action failed');
      state = state.copyWith(lastError: e, clearInFlight: true);
      return null;
    } catch (e, st) {
      if (!mounted) return null;
      printError(e, st, '[ClusterActionController] action failed');
      state = state.copyWith(lastError: e, clearInFlight: true);
      return null;
    }
  }

  void clearError() => state = state.copyWith(clearError: true);
}

final clusterActionControllerProvider =
    StateNotifierProvider.autoDispose<
      ClusterActionController,
      ClusterActionState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ClusterActionController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      );
    });
