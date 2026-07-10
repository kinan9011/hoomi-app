import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum PrepaymentListStatus { initial, loading, loaded, empty, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class ContractPrepaymentListState {
  const ContractPrepaymentListState({
    required this.status,
    required this.items,
    this.error,
    this.backgroundError = false,
  });

  const ContractPrepaymentListState.initial()
    : status = PrepaymentListStatus.initial,
      items = const <PrepaymentAdjustmentOut>[],
      error = null,
      backgroundError = false;

  final PrepaymentListStatus status;
  final List<PrepaymentAdjustmentOut> items;
  final Object? error;
  final bool backgroundError;

  ContractPrepaymentListState copyWith({
    PrepaymentListStatus? status,
    List<PrepaymentAdjustmentOut>? items,
    Object? error,
    bool? backgroundError,
    bool clearError = false,
    bool clearBackgroundError = false,
  }) {
    return ContractPrepaymentListState(
      status: status ?? this.status,
      items: items ?? this.items,
      error: clearError ? null : (error ?? this.error),
      backgroundError: clearBackgroundError
          ? false
          : (backgroundError ?? this.backgroundError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final contractPrepaymentListControllerProvider = StateNotifierProvider.autoDispose
    .family<
      ContractPrepaymentListController,
      ContractPrepaymentListState,
      String
    >((ref, contractId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ContractPrepaymentListController(
        repository: ref.read(utilitiesRepositoryProvider),
        contractId: contractId,
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class ContractPrepaymentListController
    extends StateNotifier<ContractPrepaymentListState> {
  ContractPrepaymentListController({
    required UtilitiesRepository repository,
    required String contractId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _contractId = contractId,
       _cancelToken = cancelToken,
       super(const ContractPrepaymentListState.initial());

  final UtilitiesRepository _repository;
  final String _contractId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.items.isEmpty
          ? PrepaymentListStatus.loading
          : state.status,
      clearError: true,
      clearBackgroundError: true,
    );
    try {
      final list = await _repository.fetchPrepayments(
        _contractId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: list.isEmpty
            ? PrepaymentListStatus.empty
            : PrepaymentListStatus.loaded,
        items: list,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPrepaymentListController] load failed',
      );
      if (state.items.isEmpty) {
        state = state.copyWith(
          status: PrepaymentListStatus.failure,
          error: error,
        );
      } else {
        state = state.copyWith(backgroundError: true, error: error);
      }
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPrepaymentListController] load failed',
      );
      if (state.items.isEmpty) {
        state = state.copyWith(
          status: PrepaymentListStatus.failure,
          error: error,
        );
      } else {
        state = state.copyWith(backgroundError: true, error: error);
      }
    }
  }

  Future<void> refresh() async {
    state = state.copyWith(
      status: PrepaymentListStatus.initial,
      items: const [],
      clearError: true,
      clearBackgroundError: true,
    );
    return load();
  }

  Future<void> add(PrepaymentAdjustmentCreate request) async {
    try {
      final item = await _repository.createPrepayment(
        _contractId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: PrepaymentListStatus.loaded,
        items: [item, ...state.items],
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPrepaymentListController] add failed',
      );
      state = state.copyWith(backgroundError: true, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPrepaymentListController] add failed',
      );
      state = state.copyWith(backgroundError: true, error: error);
    }
  }

  Future<void> delete(String id) async {
    final prev = state.items;
    state = state.copyWith(
      items: prev.where((i) => i.id != id).toList(growable: false),
      status: prev.length == 1
          ? PrepaymentListStatus.empty
          : state.status,
    );
    try {
      await _repository.deletePrepayment(id, cancelToken: _cancelToken);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPrepaymentListController] delete failed',
      );
      state = state.copyWith(
        items: prev,
        status: PrepaymentListStatus.loaded,
        backgroundError: true,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPrepaymentListController] delete failed',
      );
      state = state.copyWith(
        items: prev,
        status: PrepaymentListStatus.loaded,
        backgroundError: true,
        error: error,
      );
    }
  }

  Future<void> patch(String id, PrepaymentAdjustmentUpdate request) async {
    try {
      final updated = await _repository.patchPrepayment(
        id,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        items: state.items
            .map((i) => i.id == id ? updated : i)
            .toList(growable: false),
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPrepaymentListController] patch failed',
      );
      state = state.copyWith(backgroundError: true, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPrepaymentListController] patch failed',
      );
      state = state.copyWith(backgroundError: true, error: error);
    }
  }

  void clearBackgroundError() {
    state = state.copyWith(clearBackgroundError: true);
  }
}
