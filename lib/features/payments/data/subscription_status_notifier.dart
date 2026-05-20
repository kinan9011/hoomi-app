import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/subscription_models.dart';
import 'payment_repository.dart';

final subscriptionStatusNotifierProvider =
    StateNotifierProvider<
      SubscriptionStatusNotifier,
      AsyncValue<SubscriptionStatus>
    >((ref) {
      return SubscriptionStatusNotifier(ref.read(paymentRepositoryProvider))
        ..load();
    });

class SubscriptionStatusNotifier
    extends StateNotifier<AsyncValue<SubscriptionStatus>> {
  SubscriptionStatusNotifier(this._repository) : super(const AsyncLoading());

  final PaymentRepository _repository;

  Future<void> load() async {
    state = const AsyncLoading();
    try {
      final status = await _repository.fetchSubscriptionStatus();
      state = AsyncData(status);
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[SubscriptionStatusNotifier] load failed');
      state = AsyncError(error, stackTrace);
    }
  }

  Future<void> refresh() => load();
}
