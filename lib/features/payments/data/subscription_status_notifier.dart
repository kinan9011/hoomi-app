import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/network/connectivity_service.dart';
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
    state = const AsyncLoading();
    try {
      final status = await _repository.fetchSubscriptionStatus();
      state = AsyncData(status);
    } on NotFoundException {
      // Endpoint absent on self-hosted/dev servers — default to free tier.
      printLog(
        '[SubscriptionStatusNotifier] subscription-status endpoint returned 404 — '
        'defaulting to free tier',
      );
      state = AsyncData(SubscriptionStatus.free());
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[SubscriptionStatusNotifier] load failed');
      state = AsyncError(error, stackTrace);
    }
  }

  Future<void> refresh() => load();

  Future<void> reloadIfFailed() async {
    if (state.hasError) await load();
  }
}
