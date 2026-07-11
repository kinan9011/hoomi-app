import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_contract_list_controller.dart';
import 'utilities_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum ContractFormStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class ContractFormState {
  const ContractFormState({required this.status, this.error});

  const ContractFormState.initial()
    : status = ContractFormStatus.idle,
      error = null;

  final ContractFormStatus status;
  final Object? error;

  ContractFormState copyWith({
    ContractFormStatus? status,
    Object? error,
    bool clearError = false,
  }) {
    return ContractFormState(
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final contractFormControllerProvider =
    StateNotifierProvider.autoDispose<
      ContractFormController,
      ContractFormState
    >(
      (ref) => ContractFormController(
        ref: ref,
        repository: ref.read(utilitiesRepositoryProvider),
      ),
    );

// ─── Controller ───────────────────────────────────────────────────────────────

class ContractFormController extends StateNotifier<ContractFormState> {
  ContractFormController({
    required Ref ref,
    required UtilitiesRepository repository,
  }) : _ref = ref,
       _repository = repository,
       super(const ContractFormState.initial());

  final Ref _ref;
  final UtilitiesRepository _repository;

  Future<MeterContractOut> submit(
    String meterId,
    MeterContractCreate request,
  ) async {
    state = state.copyWith(
      status: ContractFormStatus.submitting,
      clearError: true,
    );
    try {
      final contract = await _repository.createContract(meterId, request);
      if (mounted) {
        state = state.copyWith(status: ContractFormStatus.success);
        _ref
            .read(contractListControllerProvider(meterId).notifier)
            .refresh();
      }
      return contract;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[ContractFormController] submit failed');
      state = state.copyWith(status: ContractFormStatus.failure, error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[ContractFormController] submit failed');
      state = state.copyWith(status: ContractFormStatus.failure, error: error);
      rethrow;
    }
  }

  Future<MeterContractOut> submitUpdate(
    String meterId,
    String contractId,
    MeterContractUpdate request,
  ) async {
    state = state.copyWith(
      status: ContractFormStatus.submitting,
      clearError: true,
    );
    try {
      final contract = await _repository.updateContract(contractId, request);
      if (mounted) {
        state = state.copyWith(status: ContractFormStatus.success);
        _ref
            .read(contractListControllerProvider(meterId).notifier)
            .refresh();
      }
      return contract;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) rethrow;
      if (!mounted) rethrow;
      printError(error, null, '[ContractFormController] submitUpdate failed');
      state = state.copyWith(status: ContractFormStatus.failure, error: error);
      rethrow;
    } catch (error) {
      if (!mounted) rethrow;
      printError(error, null, '[ContractFormController] submitUpdate failed');
      state = state.copyWith(status: ContractFormStatus.failure, error: error);
      rethrow;
    }
  }

  void clearFeedback() {
    state = state.copyWith(status: ContractFormStatus.idle, clearError: true);
  }
}
