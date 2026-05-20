import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/settings_repository.dart';
import '../models/settings_models.dart';

class SharesState {
  const SharesState({
    required this.shares,
    required this.isCreating,
    this.deletingId,
    this.sectionError,
  });

  const SharesState.initial()
    : shares = const AsyncLoading(),
      isCreating = false,
      deletingId = null,
      sectionError = null;

  final AsyncValue<List<GroupShare>> shares;
  final bool isCreating;
  final String? deletingId;
  final String? sectionError;

  SharesState copyWith({
    AsyncValue<List<GroupShare>>? shares,
    bool? isCreating,
    String? deletingId,
    bool clearDeletingId = false,
    String? sectionError,
    bool clearSectionError = false,
  }) {
    return SharesState(
      shares: shares ?? this.shares,
      isCreating: isCreating ?? this.isCreating,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
      sectionError:
          clearSectionError ? null : (sectionError ?? this.sectionError),
    );
  }
}

final sharesControllerProvider =
    StateNotifierProvider<SharesController, SharesState>((ref) {
      return SharesController(
        repository: ref.read(settingsRepositoryProvider),
      )..load();
    });

class SharesController extends StateNotifier<SharesState> {
  SharesController({required SettingsRepository repository})
    : _repository = repository,
      super(const SharesState.initial());

  final SettingsRepository _repository;

  Future<void> load() async {
    state = state.copyWith(shares: const AsyncLoading());
    try {
      final data = await _repository.fetchShares();
      state = state.copyWith(shares: AsyncData(data));
    } catch (error, stack) {
      printError(error, stack, '[SharesController] load failed');
      state = state.copyWith(shares: AsyncError(error, stack));
    }
  }

  Future<void> createShare({DateTime? expiresAt}) async {
    state = state.copyWith(isCreating: true, clearSectionError: true);
    try {
      final newShare = await _repository.createShare(
        CreateShareRequest(expiresAt: expiresAt),
      );
      final current = state.shares.valueOrNull ?? [];
      state = state.copyWith(
        shares: AsyncData([newShare, ...current]),
        isCreating: false,
      );
    } catch (error) {
      printError(error, null, '[SharesController] createShare failed');
      state =
          state.copyWith(isCreating: false, sectionError: error.toString());
    }
  }

  Future<void> revokeShare(String id) async {
    final current = state.shares.valueOrNull ?? [];
    state = state.copyWith(
      shares: AsyncData(current.where((s) => s.id != id).toList()),
      deletingId: id,
    );
    try {
      await _repository.deleteShare(id);
      state = state.copyWith(clearDeletingId: true);
    } catch (error) {
      printError(error, null, '[SharesController] revokeShare failed');
      // Re-add on failure
      state = state.copyWith(
        shares: AsyncData([...current]),
        clearDeletingId: true,
        sectionError: error.toString(),
      );
    }
  }
}
