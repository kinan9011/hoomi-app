// ignore_for_file: unused_import

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class SubscriptionTiersState {
  const SubscriptionTiersState({
    required this.tiers,
    this.sectionError,
    this.isSubmitting = false,
    this.deletingId,
  });

  const SubscriptionTiersState.initial()
    : tiers = const AsyncLoading(),
      sectionError = null,
      isSubmitting = false,
      deletingId = null;

  final AsyncValue<List<SubscriptionTier>> tiers;
  final String? sectionError;
  final bool isSubmitting;
  final String? deletingId;

  SubscriptionTiersState copyWith({
    AsyncValue<List<SubscriptionTier>>? tiers,
    String? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
    String? deletingId,
    bool clearDeletingId = false,
  }) {
    return SubscriptionTiersState(
      tiers: tiers ?? this.tiers,
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
    );
  }
}

final subscriptionTiersControllerProvider =
    StateNotifierProvider<SubscriptionTiersController, SubscriptionTiersState>((
      ref,
    ) {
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

  Future<void> load() async {
    state = state.copyWith(tiers: const AsyncLoading());
    try {
      final data = await _repository.fetchTiers(cancelToken: _cancelToken);
      state = state.copyWith(tiers: AsyncData(data));
    } on DioException catch (e, stack) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, stack, '[SubscriptionTiersController] load failed');
      state = state.copyWith(tiers: AsyncError(e, stack));
    } catch (error, stack) {
      printError(error, stack, '[SubscriptionTiersController] load failed');
      state = state.copyWith(tiers: AsyncError(error, stack));
    }
  }

  Future<void> createTier(SubscriptionTierInput input) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.createTier(input, cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[SubscriptionTiersController] createTier failed');
      state = state.copyWith(isSubmitting: false, sectionError: e.toString());
      return;
    } catch (error) {
      printError(
        error,
        null,
        '[SubscriptionTiersController] createTier failed',
      );
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }

  Future<void> updateTier(String id, SubscriptionTierInput input) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.updateTier(id, input, cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[SubscriptionTiersController] updateTier failed');
      state = state.copyWith(isSubmitting: false, sectionError: e.toString());
      return;
    } catch (error) {
      printError(
        error,
        null,
        '[SubscriptionTiersController] updateTier failed',
      );
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }

  Future<void> deleteTier(String id) async {
    if (state.deletingId == id) return;
    state = state.copyWith(deletingId: id, clearSectionError: true);
    try {
      await _repository.deleteTier(id, cancelToken: _cancelToken);
      await load();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[SubscriptionTiersController] deleteTier failed');
      state = state.copyWith(clearDeletingId: true, sectionError: e.toString());
      return;
    } catch (error) {
      printError(
        error,
        null,
        '[SubscriptionTiersController] deleteTier failed',
      );
      state = state.copyWith(
        clearDeletingId: true,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(clearDeletingId: true);
  }
}
