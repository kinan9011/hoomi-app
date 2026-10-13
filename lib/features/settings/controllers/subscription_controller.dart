import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class SubscriptionState {
  const SubscriptionState({
    required this.subscriptionData,
    required this.usageData,
    this.billingData = const AsyncData([]),
    this.isSubmitting = false,
    this.sectionError,
  });

  const SubscriptionState.initial()
    : subscriptionData = const AsyncLoading(),
      usageData = const AsyncLoading(),
      billingData = const AsyncLoading(),
      isSubmitting = false,
      sectionError = null;

  /// Null data = the user has no subscription (free).
  final AsyncValue<UserSubscriptionDetail?> subscriptionData;
  final AsyncValue<UserUsage> usageData;

  /// Billing history, newest first (GET /users/self/payments).
  final AsyncValue<List<BillingEntry>> billingData;
  final bool isSubmitting;
  final Object? sectionError;

  SubscriptionState copyWith({
    AsyncValue<UserSubscriptionDetail?>? subscriptionData,
    AsyncValue<UserUsage>? usageData,
    AsyncValue<List<BillingEntry>>? billingData,
    bool? isSubmitting,
    Object? sectionError,
    bool clearSectionError = false,
  }) {
    return SubscriptionState(
      subscriptionData: subscriptionData ?? this.subscriptionData,
      usageData: usageData ?? this.usageData,
      billingData: billingData ?? this.billingData,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final subscriptionControllerProvider =
    StateNotifierProvider<SubscriptionController, SubscriptionState>((ref) {
      // User-scoped: rebuild on login/logout only.
      ref.watch(activeAuthTokenProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return SubscriptionController(
        repository: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class SubscriptionController extends StateNotifier<SubscriptionState> {
  SubscriptionController({
    required SettingsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const SubscriptionState.initial());

  final SettingsRepository _repository;
  final CancelToken _cancelToken;

  /// Loads the plan, the usage and the billing history independently, so
  /// one failing still shows the others.
  Future<void> load() async {
    state = state.copyWith(
      subscriptionData: const AsyncLoading(),
      usageData: const AsyncLoading(),
      billingData: const AsyncLoading(),
      clearSectionError: true,
    );
    final results = await Future.wait([
      AsyncValue.guard(
        () => _repository.fetchSubscriptionDetail(cancelToken: _cancelToken),
      ),
      AsyncValue.guard(() => _repository.fetchUsage(cancelToken: _cancelToken)),
      AsyncValue.guard(
        () => _repository.fetchBillingHistory(cancelToken: _cancelToken),
      ),
    ]);
    if (!mounted || results.any(_isCancelled)) return;
    for (final r in results.where((r) => r.hasError)) {
      printError(r.error!, r.stackTrace, '[SubscriptionController] load');
    }
    state = state.copyWith(
      subscriptionData: results[0] as AsyncValue<UserSubscriptionDetail?>,
      usageData: results[1] as AsyncValue<UserUsage>,
      billingData: results[2] as AsyncValue<List<BillingEntry>>,
    );
  }

  static bool _isCancelled(AsyncValue<Object?> r) =>
      r.error is DioException &&
      (r.error! as DioException).type == DioExceptionType.cancel;

  /// Cancels the plan. Returns true on success.
  Future<bool> cancelSubscription() async {
    if (state.isSubmitting) return false;
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.cancelSubscription(cancelToken: _cancelToken);
      state = state.copyWith(isSubmitting: false);
      await load();
      return true;
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return false;
      }
      printError(error, null, '[SubscriptionController] cancel failed');
      state = state.copyWith(isSubmitting: false, sectionError: error);
      return false;
    }
  }
}
