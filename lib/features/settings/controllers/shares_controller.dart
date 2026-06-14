import 'package:dio/dio.dart';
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
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return SharesController(
        repository: ref.read(settingsRepositoryProvider),
        cancelToken: cancelToken,
      )..load();
    });

class SharesController extends StateNotifier<SharesState> {
  SharesController({
    required SettingsRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const SharesState.initial());

  final SettingsRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(shares: const AsyncLoading());
    try {
      final data = await _repository.fetchShares(cancelToken: _cancelToken);
      state = state.copyWith(shares: AsyncData(data));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[SharesController] load failed');
      state = state.copyWith(shares: AsyncError(e, StackTrace.current));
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
        cancelToken: _cancelToken,
      );
      final current = state.shares.valueOrNull ?? [];
      state = state.copyWith(
        shares: AsyncData([newShare, ...current]),
        isCreating: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[SharesController] createShare failed');
      state = state.copyWith(isCreating: false, sectionError: e.toString());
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
      await _repository.deleteShare(id, cancelToken: _cancelToken);
      state = state.copyWith(clearDeletingId: true);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      printError(e, null, '[SharesController] revokeShare failed');
      // Re-add on failure
      state = state.copyWith(
        shares: AsyncData([...current]),
        clearDeletingId: true,
        sectionError: e.toString(),
      );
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
