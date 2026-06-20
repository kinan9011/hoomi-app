import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum ContractListStatus { initial, loading, loaded, empty, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class ContractListState {
  const ContractListState({
    required this.status,
    required this.contracts,
    this.error,
    this.backgroundError = false,
  });

  const ContractListState.initial()
    : status = ContractListStatus.initial,
      contracts = const <MeterContractOut>[],
      error = null,
      backgroundError = false;

  final ContractListStatus status;
  final List<MeterContractOut> contracts;
  final Object? error;
  final bool backgroundError;

  ContractListState copyWith({
    ContractListStatus? status,
    List<MeterContractOut>? contracts,
    Object? error,
    bool? backgroundError,
    bool clearError = false,
    bool clearBackgroundError = false,
  }) {
    return ContractListState(
      status: status ?? this.status,
      contracts: contracts ?? this.contracts,
      error: clearError ? null : (error ?? this.error),
      backgroundError: clearBackgroundError
          ? false
          : (backgroundError ?? this.backgroundError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final contractListControllerProvider = StateNotifierProvider.autoDispose
    .family<ContractListController, ContractListState, String>((ref, meterId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ContractListController(
        repository: ref.read(utilitiesRepositoryProvider),
        meterId: meterId,
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class ContractListController extends StateNotifier<ContractListState> {
  ContractListController({
    required UtilitiesRepository repository,
    required String meterId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _meterId = meterId,
       _cancelToken = cancelToken,
       super(const ContractListState.initial());

  final UtilitiesRepository _repository;
  final String _meterId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.contracts.isEmpty
          ? ContractListStatus.loading
          : state.status,
      clearError: true,
      clearBackgroundError: true,
    );

    try {
      final contracts = await _repository.fetchContracts(
        _meterId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: contracts.isEmpty
            ? ContractListStatus.empty
            : ContractListStatus.loaded,
        contracts: contracts,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[ContractListController] load failed');
      if (state.contracts.isEmpty) {
        state = state.copyWith(
          status: ContractListStatus.failure,
          error: error,
        );
      } else {
        state = state.copyWith(backgroundError: true, error: error);
      }
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ContractListController] load failed');
      if (state.contracts.isEmpty) {
        state = state.copyWith(
          status: ContractListStatus.failure,
          error: error,
        );
      } else {
        state = state.copyWith(backgroundError: true, error: error);
      }
    }
  }

  Future<void> refresh() async {
    state = state.copyWith(clearBackgroundError: true);
    return load();
  }

  Future<void> add(MeterContractCreate request) async {
    try {
      final contract = await _repository.createContract(
        _meterId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: ContractListStatus.loaded,
        contracts: [contract, ...state.contracts],
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[ContractListController] add failed');
      state = state.copyWith(backgroundError: true, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ContractListController] add failed');
      state = state.copyWith(backgroundError: true, error: error);
    }
  }

  Future<void> delete(String contractId) async {
    final prev = state.contracts;
    state = state.copyWith(
      contracts: prev.where((c) => c.id != contractId).toList(),
      status: state.contracts.length == 1
          ? ContractListStatus.empty
          : state.status,
    );

    try {
      await _repository.deleteContract(
        _meterId,
        contractId,
        cancelToken: _cancelToken,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[ContractListController] delete failed');
      state = state.copyWith(
        contracts: prev,
        status: ContractListStatus.loaded,
        backgroundError: true,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ContractListController] delete failed');
      state = state.copyWith(
        contracts: prev,
        status: ContractListStatus.loaded,
        backgroundError: true,
        error: error,
      );
    }
  }

  void clearBackgroundError() {
    state = state.copyWith(clearBackgroundError: true);
  }
}
