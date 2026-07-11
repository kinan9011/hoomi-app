import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/expenses_models.dart';
import 'expenses_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum ExplorersListStatus { initial, loading, loaded, error }

// ─── State ────────────────────────────────────────────────────────────────────

class ExplorersListState {
  const ExplorersListState({
    required this.status,
    required this.explorers,
    this.error,
  });

  const ExplorersListState.initial()
    : status = ExplorersListStatus.initial,
      explorers = const <ExplorerOut>[],
      error = null;

  final ExplorersListStatus status;
  final List<ExplorerOut> explorers;
  final Object? error;

  ExplorersListState copyWith({
    ExplorersListStatus? status,
    List<ExplorerOut>? explorers,
    Object? error,
    bool clearError = false,
  }) {
    return ExplorersListState(
      status: status ?? this.status,
      explorers: explorers ?? this.explorers,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final explorersListControllerProvider =
    StateNotifierProvider<ExplorersListController, ExplorersListState>((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ExplorersListController(
        repository: ref.read(expensesRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class ExplorersListController extends StateNotifier<ExplorersListState> {
  ExplorersListController({
    required ExpensesRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const ExplorersListState.initial());

  final ExpensesRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: ExplorersListStatus.loading,
      clearError: true,
    );
    try {
      final list = await _repository.fetchExplorers(
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: ExplorersListStatus.loaded,
        explorers: list,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[ExplorersListController] load failed');
      state = state.copyWith(
        status: ExplorersListStatus.error,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ExplorersListController] load failed');
      state = state.copyWith(
        status: ExplorersListStatus.error,
        error: error,
      );
    }
  }

  Future<ExplorerOut> create(ExplorerCreate request) async {
    try {
      final created = await _repository.createExplorer(
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return created;
      state = state.copyWith(
        explorers: [...state.explorers, created],
      );
      return created;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[ExplorersListController] create failed');
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[ExplorersListController] create failed');
      state = state.copyWith(error: error);
      rethrow;
    }
  }

  Future<ExplorerOut> update(String id, ExplorerUpdate request) async {
    try {
      final updated = await _repository.updateExplorer(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return updated;
      final next = state.explorers
          .map((e) => e.id == id ? updated : e)
          .toList(growable: false);
      state = state.copyWith(explorers: next);
      return updated;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[ExplorersListController] update failed');
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[ExplorersListController] update failed');
      state = state.copyWith(error: error);
      rethrow;
    }
  }

  Future<void> delete(String id) async {
    final removed = state.explorers.where((e) => e.id == id).toList();
    final updated = state.explorers
        .where((e) => e.id != id)
        .toList(growable: false);
    state = state.copyWith(explorers: updated);
    try {
      await _repository.deleteExplorer(id, cancelToken: _cancelToken);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[ExplorersListController] delete failed');
      if (removed.isNotEmpty) {
        state = state.copyWith(explorers: [...state.explorers, ...removed]);
      }
      state = state.copyWith(error: error);
      rethrow;
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ExplorersListController] delete failed');
      if (removed.isNotEmpty) {
        state = state.copyWith(explorers: [...state.explorers, ...removed]);
      }
      state = state.copyWith(error: error);
      rethrow;
    }
  }
}