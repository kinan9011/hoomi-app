// ignore_for_file: unused_import

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/admin_repository.dart';
import '../models/admin_models.dart';

class SubscriptionTiersState {
  const SubscriptionTiersState({
    required this.tiers,
    this.sectionError,
    this.isSubmitting = false,
  });

  const SubscriptionTiersState.initial()
    : tiers = const AsyncLoading(),
      sectionError = null,
      isSubmitting = false;

  final AsyncValue<List<SubscriptionTier>> tiers;
  final String? sectionError;
  final bool isSubmitting;

  SubscriptionTiersState copyWith({
    AsyncValue<List<SubscriptionTier>>? tiers,
    String? sectionError,
    bool clearSectionError = false,
    bool? isSubmitting,
  }) {
    return SubscriptionTiersState(
      tiers: tiers ?? this.tiers,
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }
}

final subscriptionTiersControllerProvider =
    StateNotifierProvider<SubscriptionTiersController, SubscriptionTiersState>(
      (ref) => SubscriptionTiersController(
        repository: ref.read(adminRepositoryProvider),
      )..load(),
    );

class SubscriptionTiersController
    extends StateNotifier<SubscriptionTiersState> {
  SubscriptionTiersController({required AdminRepository repository})
    : _repository = repository,
      super(const SubscriptionTiersState.initial());

  final AdminRepository _repository;

  Future<void> load() async {
    state = state.copyWith(tiers: const AsyncLoading());
    try {
      final data = await _repository.fetchTiers();
      state = state.copyWith(tiers: AsyncData(data));
    } catch (error, stack) {
      state = state.copyWith(tiers: AsyncError(error, stack));
    }
  }

  Future<void> createTier(SubscriptionTierInput input) async {
    state = state.copyWith(isSubmitting: true, clearSectionError: true);
    try {
      await _repository.createTier(input);
      await load();
    } catch (error) {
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
      await _repository.updateTier(id, input);
      await load();
    } catch (error) {
      state = state.copyWith(
        isSubmitting: false,
        sectionError: error.toString(),
      );
      return;
    }
    state = state.copyWith(isSubmitting: false);
  }

  Future<void> deleteTier(String id) async {
    state = state.copyWith(clearSectionError: true);
    try {
      await _repository.deleteTier(id);
      await load();
    } catch (error) {
      state = state.copyWith(sectionError: error.toString());
    }
  }
}
