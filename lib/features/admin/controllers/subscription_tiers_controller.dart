import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class SubscriptionTiersState {
  const SubscriptionTiersState({
    required this.tiers,
    this.isSubmitting = false,
    this.deletingId,
  });

  const SubscriptionTiersState.initial()
    : tiers = const AsyncLoading(),
      isSubmitting = false,
      deletingId = null;

  final AsyncValue<List<SubscriptionTier>> tiers;
  final bool isSubmitting;
  final String? deletingId;

  /// Tiers a user can be given. The backend answers 422 for inactive
  /// (soft-deleted) tiers.
  List<SubscriptionTier> get assignableTiers => [
    for (final tier in tiers.valueOrNull ?? const <SubscriptionTier>[])
      if (tier.isActive) tier,
  ];

  SubscriptionTiersState copyWith({
    AsyncValue<List<SubscriptionTier>>? tiers,
    bool? isSubmitting,
    String? deletingId,
    bool clearDeletingId = false,
  }) {
    return SubscriptionTiersState(
      tiers: tiers ?? this.tiers,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
    );
  }
}

final subscriptionTiersControllerProvider =
    StateNotifierProvider.autoDispose<
      SubscriptionTiersController,
      SubscriptionTiersState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return SubscriptionTiersController(
        repository: ref.read(adminRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class SubscriptionTiersController
    extends StateNotifier<SubscriptionTiersState> {
  SubscriptionTiersController({
    required AdminRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const SubscriptionTiersState.initial());

  final AdminRepository _repository;
  final CancelToken _cancelToken;

  /// Loads every tier, inactive ones included. A refresh keeps the current
  /// list on screen.
  Future<void> load() async {
    if (!state.tiers.hasValue) {
      state = state.copyWith(tiers: const AsyncLoading());
    }
    try {
      final data = await _repository.fetchTiers(cancelToken: _cancelToken);
      if (mounted) state = state.copyWith(tiers: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, stack, '[SubscriptionTiersController] load failed');
      if (mounted) state = state.copyWith(tiers: AsyncError(e, stack));
    } catch (error, stack) {
      printError(error, stack, '[SubscriptionTiersController] load failed');
      if (mounted) state = state.copyWith(tiers: AsyncError(error, stack));
    }
  }

  /// Returns true when the tier was created.
  Future<bool> createTier(SubscriptionTierInput input) => _submit(
    'createTier',
    () => _repository.createTier(input, cancelToken: _cancelToken),
  );

  /// Returns true when the tier was saved.
  Future<bool> updateTier(String id, SubscriptionTierInput input) => _submit(
    'updateTier',
    () => _repository.updateTier(id, input, cancelToken: _cancelToken),
  );

  Future<bool> _submit(String name, Future<void> Function() request) async {
    if (state.isSubmitting) return false;
    state = state.copyWith(isSubmitting: true);
    final ok = await _run(name, request);
    if (!mounted) return ok;
    state = state.copyWith(isSubmitting: false);
    if (ok) await load();
    return ok;
  }

  /// Soft-deletes a tier: the backend marks it inactive, existing
  /// subscribers keep it. Returns true on success.
  Future<bool> deleteTier(String id) async {
    if (state.deletingId != null) return false;
    state = state.copyWith(deletingId: id);
    final ok = await _run(
      'deleteTier',
      () => _repository.deleteTier(id, cancelToken: _cancelToken),
    );
    if (!mounted) return ok;
    state = state.copyWith(clearDeletingId: true);
    if (ok) await load();
    return ok;
  }

  Future<bool> _run(String name, Future<void> Function() request) async {
    try {
      await request();
      return true;
    } on DioException catch (e, st) {
      if (e.type != DioExceptionType.cancel) {
        printError(e, st, '[SubscriptionTiersController] $name failed');
      }
      return false;
    } catch (e, st) {
      printError(e, st, '[SubscriptionTiersController] $name failed');
      return false;
    }
  }
}
