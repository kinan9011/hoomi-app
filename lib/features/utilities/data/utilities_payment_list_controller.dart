import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/utilities_models.dart';
import 'utilities_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum PaymentListStatus { initial, loading, loaded, empty, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class ContractPaymentListState {
  const ContractPaymentListState({
    required this.status,
    required this.items,
    this.error,
    this.backgroundError = false,
  });

  const ContractPaymentListState.initial()
    : status = PaymentListStatus.initial,
      items = const <MeterPaymentOut>[],
      error = null,
      backgroundError = false;

  final PaymentListStatus status;
  final List<MeterPaymentOut> items;
  final Object? error;
  final bool backgroundError;

  ContractPaymentListState copyWith({
    PaymentListStatus? status,
    List<MeterPaymentOut>? items,
    Object? error,
    bool? backgroundError,
    bool clearError = false,
    bool clearBackgroundError = false,
  }) {
    return ContractPaymentListState(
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

final contractPaymentListControllerProvider = StateNotifierProvider.autoDispose
    .family<
      ContractPaymentListController,
      ContractPaymentListState,
      String
    >((ref, contractId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return ContractPaymentListController(
        repository: ref.read(utilitiesRepositoryProvider),
        contractId: contractId,
        cancelToken: cancelToken,
      )..load();
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class ContractPaymentListController
    extends StateNotifier<ContractPaymentListState> {
  ContractPaymentListController({
    required UtilitiesRepository repository,
    required String contractId,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _contractId = contractId,
       _cancelToken = cancelToken,
       super(const ContractPaymentListState.initial());

  final UtilitiesRepository _repository;
  final String _contractId;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(
      status: state.items.isEmpty
          ? PaymentListStatus.loading
          : state.status,
      clearError: true,
      clearBackgroundError: true,
    );
    try {
      final list = await _repository.fetchPayments(
        _contractId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: list.isEmpty
            ? PaymentListStatus.empty
            : PaymentListStatus.loaded,
        items: list,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPaymentListController] load failed',
      );
      if (state.items.isEmpty) {
        state = state.copyWith(
          status: PaymentListStatus.failure,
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
        '[ContractPaymentListController] load failed',
      );
      if (state.items.isEmpty) {
        state = state.copyWith(
          status: PaymentListStatus.failure,
          error: error,
        );
      } else {
        state = state.copyWith(backgroundError: true, error: error);
      }
    }
  }

  Future<void> refresh() async {
    state = state.copyWith(
      status: PaymentListStatus.initial,
      items: const [],
      clearError: true,
      clearBackgroundError: true,
    );
    return load();
  }

  Future<void> add(MeterPaymentCreate request) async {
    try {
      final item = await _repository.createPayment(
        _contractId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        status: PaymentListStatus.loaded,
        items: [item, ...state.items],
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPaymentListController] add failed',
      );
      state = state.copyWith(backgroundError: true, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPaymentListController] add failed',
      );
      state = state.copyWith(backgroundError: true, error: error);
    }
  }

  Future<void> delete(String id) async {
    final prev = state.items;
    state = state.copyWith(
      items: prev.where((i) => i.id != id).toList(growable: false),
      status: prev.length == 1 ? PaymentListStatus.empty : state.status,
    );
    try {
      await _repository.deletePayment(id, cancelToken: _cancelToken);
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPaymentListController] delete failed',
      );
      state = state.copyWith(
        items: prev,
        status: PaymentListStatus.loaded,
        backgroundError: true,
        error: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPaymentListController] delete failed',
      );
      state = state.copyWith(
        items: prev,
        status: PaymentListStatus.loaded,
        backgroundError: true,
        error: error,
      );
    }
  }

  Future<void> patch(String id, MeterPaymentUpdate request) async {
    try {
      final updated = await _repository.patchPayment(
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
        '[ContractPaymentListController] patch failed',
      );
      state = state.copyWith(backgroundError: true, error: error);
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[ContractPaymentListController] patch failed',
      );
      state = state.copyWith(backgroundError: true, error: error);
    }
  }

  void clearBackgroundError() {
    state = state.copyWith(clearBackgroundError: true);
  }
}
