import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/dio_provider.dart';
import '../../../core/logging/logs.dart';
import 'active_group_notifier.dart';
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
  final Object? sectionError;

  SharesState copyWith({
    AsyncValue<List<GroupShare>>? shares,
    bool? isCreating,
    String? deletingId,
    bool clearDeletingId = false,
    Object? sectionError,
    bool clearSectionError = false,
  }) {
    return SharesState(
      shares: shares ?? this.shares,
      isCreating: isCreating ?? this.isCreating,
      deletingId: clearDeletingId ? null : (deletingId ?? this.deletingId),
      sectionError: clearSectionError
          ? null
          : (sectionError ?? this.sectionError),
    );
  }
}

final sharesControllerProvider =
    StateNotifierProvider<SharesController, SharesState>((ref) {
      // Rebuild (and reload) on login/logout and collection switch, so a
      // switch never shows the previous collection's data.
      ref.watch(activeAuthTokenProvider);
      ref.watch(activeGroupIdProvider);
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
    state = state.copyWith(
      shares: const AsyncLoading(),
      clearSectionError: true,
    );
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

  /// Creates a link to the whole collection. Returns it, or null on error.
  Future<GroupShare?> createShare({DateTime? expiresAt}) async {
    if (state.isCreating) return null;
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
      return newShare;
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return null;
      }
      printError(error, null, '[SharesController] createShare failed');
      state = state.copyWith(isCreating: false, sectionError: error);
      return null;
    }
  }

  Future<void> revokeShare(String id) async {
    final current = state.shares.valueOrNull ?? [];
    state = state.copyWith(
      shares: AsyncData(current.where((s) => s.id != id).toList()),
      deletingId: id,
      clearSectionError: true,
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
        sectionError: e,
      );
    } catch (error) {
      printError(error, null, '[SharesController] revokeShare failed');
      // Re-add on failure
      state = state.copyWith(
        shares: AsyncData([...current]),
        clearDeletingId: true,
        sectionError: error,
      );
    }
  }
}
