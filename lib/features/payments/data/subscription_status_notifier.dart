import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/network/connectivity_service.dart';
import '../../auth/auth_controller.dart';
import '../models/subscription_models.dart';
import 'payment_repository.dart';

final subscriptionStatusNotifierProvider =
    StateNotifierProvider<
      SubscriptionStatusNotifier,
      AsyncValue<SubscriptionStatus>
    >((ref) {
      final notifier = SubscriptionStatusNotifier(
        ref.read(paymentRepositoryProvider),
      )..load();
      // A cold start offline with no cached tier errors out; retry once the
      // connection is back instead of keeping modules locked until restart.
      ref.listen<AsyncValue<bool>>(onlineStatusProvider, (prev, next) {
        if (prev?.valueOrNull == false && next.valueOrNull == true) {
          notifier.reloadIfFailed();
        }
      });
      // The tier belongs to the signed-in user: reload when they change so
      // the next account on a shared device doesn't inherit it. Const-false
      // guard keeps the auth controller out of payment-free builds and tests.
      if (Env.paymentsEnabled) {
        ref.listen<String?>(authControllerProvider.select((s) => s.user?.id), (
          prev,
          next,
        ) {
          if (prev != next) notifier.load();
        });
      }
      return notifier;
    });

class SubscriptionStatusNotifier
    extends StateNotifier<AsyncValue<SubscriptionStatus>> {
  SubscriptionStatusNotifier(this._repository) : super(const AsyncLoading());

  final PaymentRepository _repository;

  Future<void> load() async {
    if (!Env.paymentsEnabled) {
      state = AsyncData(SubscriptionStatus.free());
      return;
    }
    // Keep the last tier while reloading: a refresh (restore, deep link,
    // reconnect) must not flash the paywall to a spinner or briefly lock
    // premium modules for router/drawer gates reading valueOrNull.
    state = const AsyncLoading<SubscriptionStatus>().copyWithPrevious(state);
    try {
      final status = await _repository.fetchSubscriptionStatus();
      state = AsyncData(status);
    } on NotFoundException {
      // Self-hosted servers older than 2026-10-13 lack the endpoint.
      printLog(
        '[SubscriptionStatusNotifier] subscription-status endpoint returned 404 — '
        'defaulting to free tier',
      );
      state = AsyncData(SubscriptionStatus.free());
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[SubscriptionStatusNotifier] load failed');
      state = AsyncError<SubscriptionStatus>(
        error,
        stackTrace,
      ).copyWithPrevious(state);
    }
  }

  Future<void> refresh() => load();

  /// The status a store-receipt submission answered with.
  void setStatus(SubscriptionStatus status) {
    if (mounted) state = AsyncData(status);
  }

  Future<void> reloadIfFailed() async {
    if (state.hasError) await load();
  }
}
