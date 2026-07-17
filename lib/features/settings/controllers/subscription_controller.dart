import 'package:dio/dio.dart';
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
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final subscriptionControllerProvider =
    StateNotifierProvider<SubscriptionController, SubscriptionState>((ref) {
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

  Future<void> load() async {
    state = state.copyWith(
      subscriptionData: const AsyncLoading(),
      usageData: const AsyncLoading(),
      paymentsData: const AsyncLoading(),
      clearSectionError: true,
    );
    try {
      final results = await Future.wait([
        _repository.fetchSubscriptionDetail(cancelToken: _cancelToken),
        _repository.fetchUsage(cancelToken: _cancelToken),
        _repository.fetchPayments(cancelToken: _cancelToken),
      ]);
      state = state.copyWith(
        subscriptionData: AsyncData(results[0] as UserSubscriptionDetail),
        usageData: AsyncData(results[1] as UserUsage),
        paymentsData: AsyncData(results[2] as List<PaymentEntry>),
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[SubscriptionController] load failed');
      state = state.copyWith(
        subscriptionData: AsyncError(e, StackTrace.current),
        usageData: AsyncError(e, StackTrace.current),
        paymentsData: AsyncError(e, StackTrace.current),
        sectionError: e.toString(),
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
      await _repository.cancelSubscription(cancelToken: _cancelToken);
      state = state.copyWith(isSubmitting: false);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[SubscriptionController] cancelSubscription failed');
      state = state.copyWith(isSubmitting: false, sectionError: e.toString());
    } catch (error) {
      printError(
        error,
        null,
        '[SubscriptionController] cancelSubscription failed',
      );
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
    }
  }
}
