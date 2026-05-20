import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class SubscriptionState {
  const SubscriptionState({
    required this.subscriptionData,
    required this.usageData,
    required this.paymentsData,
    this.isSubmitting = false,
    this.sectionError,
  });

  const SubscriptionState.initial()
    : subscriptionData = const AsyncLoading(),
      usageData = const AsyncLoading(),
      paymentsData = const AsyncLoading(),
      isSubmitting = false,
      sectionError = null;

  final AsyncValue<UserSubscriptionDetail> subscriptionData;
  final AsyncValue<UserUsage> usageData;
  final AsyncValue<List<PaymentEntry>> paymentsData;
  final bool isSubmitting;
  final String? sectionError;

  SubscriptionState copyWith({
    AsyncValue<UserSubscriptionDetail>? subscriptionData,
    AsyncValue<UserUsage>? usageData,
    AsyncValue<List<PaymentEntry>>? paymentsData,
    bool? isSubmitting,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return SubscriptionState(
      subscriptionData: subscriptionData ?? this.subscriptionData,
      usageData: usageData ?? this.usageData,
      paymentsData: paymentsData ?? this.paymentsData,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final subscriptionControllerProvider =
    StateNotifierProvider<SubscriptionController, SubscriptionState>((ref) {
      return SubscriptionController(
        repository: ref.read(settingsRepositoryProvider),
      )..load();
    });

class SubscriptionController extends StateNotifier<SubscriptionState> {
  SubscriptionController({required SettingsRepository repository})
    : _repository = repository,
      super(const SubscriptionState.initial());

  final SettingsRepository _repository;

  Future<void> load() async {
    state = state.copyWith(
      subscriptionData: const AsyncLoading(),
      usageData: const AsyncLoading(),
      paymentsData: const AsyncLoading(),
      clearSectionError: true,
    );
    try {
      final results = await Future.wait([
        _repository.fetchSubscriptionDetail(),
        _repository.fetchUsage(),
        _repository.fetchPayments(),
      ]);
      state = state.copyWith(
        subscriptionData:
            AsyncData(results[0] as UserSubscriptionDetail),
        usageData: AsyncData(results[1] as UserUsage),
        paymentsData: AsyncData(results[2] as List<PaymentEntry>),
      );
    } catch (error, stack) {
      printError(error, stack, '[SubscriptionController] load failed');
      state = state.copyWith(
        subscriptionData: AsyncError(error, stack),
        usageData: AsyncError(error, stack),
        paymentsData: AsyncError(error, stack),
        sectionError: error.toString(),
      );
    }
  }

  Future<void> cancelSubscription() async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.cancelSubscription();
      state = state.copyWith(isSubmitting: false);
      await load();
    } catch (error) {
      printError(error, null, '[SubscriptionController] cancelSubscription failed');
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
    }
  }
}
