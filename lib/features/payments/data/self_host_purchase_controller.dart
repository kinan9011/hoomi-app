import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/env.dart';
import 'payment_repository.dart';

class SelfHostWizardState {
  const SelfHostWizardState({
    this.step = 0,
    this.isLoading = false,
    this.error,
    this.serverUrl,
    this.healthCheckPassed,
  });

  final int step;
  final bool isLoading;
  final String? error;
  final String? serverUrl;
  final bool? healthCheckPassed;

  SelfHostWizardState copyWith({
    int? step,
    bool? isLoading,
    Object? error = _unset,
    Object? serverUrl = _unset,
    Object? healthCheckPassed = _unset,
  }) {
    return SelfHostWizardState(
      step: step ?? this.step,
      isLoading: isLoading ?? this.isLoading,
      error: error == _unset ? this.error : error as String?,
      serverUrl: serverUrl == _unset ? this.serverUrl : serverUrl as String?,
      healthCheckPassed: healthCheckPassed == _unset
          ? this.healthCheckPassed
          : healthCheckPassed as bool?,
    );
  }
}

const _unset = Object();

final selfHostPurchaseControllerProvider =
    StateNotifierProvider.autoDispose<
      SelfHostPurchaseController,
      SelfHostWizardState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return SelfHostPurchaseController(
        ref.read(paymentRepositoryProvider),
        cancelToken: cancelToken,
      );
    });

class SelfHostPurchaseController extends StateNotifier<SelfHostWizardState> {
  SelfHostPurchaseController(this._repo, {required CancelToken cancelToken})
    : _cancelToken = cancelToken,
      super(const SelfHostWizardState());

  final PaymentRepository _repo;
  final CancelToken _cancelToken;

  void setError(String? error) {
    state = state.copyWith(error: error, isLoading: false);
  }

  Future<void> advanceToPurchaseComplete() async {
    state = state.copyWith(
      step: 1,
      isLoading: false,
      error: null,
      healthCheckPassed: null,
    );
  }

  void returnToUrlStep() {
    state = state.copyWith(
      step: 1,
      isLoading: false,
      error: null,
      healthCheckPassed: null,
    );
  }

  Future<void> checkHealth(String url) async {
    state = state.copyWith(
      step: 2,
      isLoading: true,
      error: null,
      serverUrl: url,
      healthCheckPassed: null,
    );

    final ok = await _repo.checkServerHealth(url, cancelToken: _cancelToken);
    if (ok) {
      state = state.copyWith(
        step: 2,
        isLoading: false,
        error: null,
        serverUrl: url,
        healthCheckPassed: true,
      );
      return;
    }

    state = state.copyWith(
      step: 2,
      isLoading: false,
      error: 'unreachable',
      serverUrl: url,
      healthCheckPassed: false,
    );
  }

  Future<void> finishAndSave(ServerPreferencesStore store) async {
    final serverUrl = state.serverUrl;
    if (serverUrl == null || serverUrl.isEmpty) {
      return;
    }

    await store.setString(Env.keyCustomServerUrl, serverUrl);
  }
}
