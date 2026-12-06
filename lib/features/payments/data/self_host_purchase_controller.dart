import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_purchase/in_app_purchase.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/api/server_url.dart';
import '../../../core/logging/logs.dart';
import 'payment_repository.dart';

/// Error codes the screen maps to localized copy (plus the server's
/// `store_*` verification codes).
abstract final class SelfHostWizardError {
  static const purchase = 'purchase';
  static const unreachable = 'unreachable';
}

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

  /// Step 0 → 1. On the store, waits for the store's verdict: a cancelled or
  /// failed purchase stays on step 0. Stripe checkout happens in the browser,
  /// so the wizard moves on once the checkout page has opened.
  Future<void> purchase() async {
    if (state.isLoading) return;
    state = state.copyWith(isLoading: true, error: null);
    Future<PurchaseDetails>? outcome;
    try {
      if (usesStorePurchases) {
        // Subscribe before starting so a fast store reply isn't missed.
        outcome = _repo.purchaseUpdates.firstWhere(
          (p) => p.productID == kSelfHostProductId,
        );
        await _repo.startPurchase(
          productId: kSelfHostProductId,
          checkoutTier: 'selfhost',
        );
        final result = await outcome;
        if (!mounted) return;
        switch (result.status) {
          case PurchaseStatus.purchased:
          case PurchaseStatus.restored:
            break;
          case PurchaseStatus.canceled:
            state = state.copyWith(isLoading: false);
            return;
          case PurchaseStatus.pending:
          case PurchaseStatus.error:
            // A server verification refusal keeps its code for the screen.
            final serverError = result.error?.source == kStoreReceiptErrorSource
                ? result.error!.code
                : null;
            state = state.copyWith(
              isLoading: false,
              error: serverError ?? SelfHostWizardError.purchase,
            );
            return;
        }
      } else {
        await _repo.startPurchase(
          productId: kSelfHostProductId,
          checkoutTier: 'selfhost',
        );
      }
      if (!mounted) return;
      state = state.copyWith(
        step: 1,
        isLoading: false,
        error: null,
        healthCheckPassed: null,
      );
    } catch (e) {
      outcome?.ignore();
      printLog('[SelfHostPurchaseController] purchase failed: $e');
      if (!mounted) return;
      state = state.copyWith(
        isLoading: false,
        error: SelfHostWizardError.purchase,
      );
    }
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
    final normalized = normalizeServerUrl(url);
    state = state.copyWith(
      step: 2,
      isLoading: true,
      error: null,
      serverUrl: normalized,
      healthCheckPassed: null,
    );

    final ok = await _repo.checkServerHealth(
      normalized,
      cancelToken: _cancelToken,
    );
    if (!mounted) return;
    state = state.copyWith(
      isLoading: false,
      error: ok ? null : SelfHostWizardError.unreachable,
      healthCheckPassed: ok,
    );
  }

  /// Saves the verified URL through [config] so the app switches servers
  /// right away (writing the preference alone only took effect on restart).
  Future<void> finishAndSave(ServerConfigController config) async {
    final serverUrl = state.serverUrl;
    if (serverUrl == null || serverUrl.isEmpty) {
      return;
    }

    await config.saveServerUrl(serverUrl);
  }
}
