// Wardrobe owner-shares controller (Wave 6) — list/create/revoke.
//
// Create is owner-only server-side; list is readable by any member
// (shares.md). The backend has no default-deny on the create policy, so
// [createShare] always sends [WardrobeSharePolicy.strict] except for the
// one user-facing toggle (`redact_exact_timestamps`, "show date added").

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/wardrobe_transfer_repository.dart';
import '../models/wardrobe_transfer_models.dart';

class WardrobeSharesState {
  const WardrobeSharesState({
    required this.loading,
    required this.shares,
    this.error,
    required this.creating,
  });

  const WardrobeSharesState.initial()
    : loading = true,
      shares = const [],
      error = null,
      creating = false;

  final bool loading;
  final List<WardrobeShare> shares;
  final Object? error;
  final bool creating;

  WardrobeSharesState copyWith({
    bool? loading,
    List<WardrobeShare>? shares,
    Object? error,
    bool clearError = false,
    bool? creating,
  }) {
    return WardrobeSharesState(
      loading: loading ?? this.loading,
      shares: shares ?? this.shares,
      error: clearError ? null : (error ?? this.error),
      creating: creating ?? this.creating,
    );
  }
}

final wardrobeSharesControllerProvider =
    StateNotifierProvider.autoDispose<
      WardrobeSharesController,
      WardrobeSharesState
    >((ref) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      return WardrobeSharesController(
        repository: ref.watch(wardrobeTransferRepositoryProvider),
        cancelToken: cancelToken,
      );
    });

class WardrobeSharesController extends StateNotifier<WardrobeSharesState> {
  WardrobeSharesController({
    required WardrobeTransferRepository repository,
    required CancelToken cancelToken,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       super(const WardrobeSharesState.initial());

  final WardrobeTransferRepository _repository;
  final CancelToken _cancelToken;

  Future<void> load() async {
    state = state.copyWith(loading: true, clearError: true);
    try {
      final shares = await _repository.listShares(cancelToken: _cancelToken);
      if (!mounted) return;
      state = state.copyWith(loading: false, shares: shares, clearError: true);
    } on Object catch (error, stackTrace) {
      if (!mounted) return;
      printError(error, stackTrace, '[WardrobeSharesController] load');
      state = state.copyWith(loading: false, error: error);
    }
  }

  /// Returns the created share's token on success, or `null` on failure.
  Future<String?> createShare({
    required List<String> itemIds,
    required String recipientLabel,
    DateTime? expiresAt,
    bool showDateAdded = false,
  }) async {
    state = state.copyWith(creating: true, clearError: true);
    try {
      final share = await _repository.createShare(
        WardrobeShareCreateRequest(
          itemIds: itemIds,
          recipientLabel: recipientLabel,
          policy: WardrobeSharePolicy.strict(
            viewerLabel: recipientLabel,
          ).copyWith(redactExactTimestamps: !showDateAdded),
          expiresAt: expiresAt?.toUtc().toIso8601String(),
        ),
        cancelToken: _cancelToken,
      );
      if (!mounted) return null;
      state = state.copyWith(
        creating: false,
        shares: [share, ...state.shares],
        clearError: true,
      );
      return share.shareToken;
    } on Object catch (error, stackTrace) {
      if (!mounted) return null;
      printError(error, stackTrace, '[WardrobeSharesController] createShare');
      state = state.copyWith(creating: false, error: error);
      return null;
    }
  }

  Future<bool> revokeShare(String id) async {
    try {
      await _repository.revokeShare(id, cancelToken: _cancelToken);
      if (!mounted) return false;
      state = state.copyWith(
        shares: [
          for (final share in state.shares)
            if (share.id == id)
              share.copyWith(
                revokedAt: DateTime.now().toUtc().toIso8601String(),
              )
            else
              share,
        ],
        clearError: true,
      );
      return true;
    } on Object catch (error, stackTrace) {
      if (!mounted) return false;
      printError(error, stackTrace, '[WardrobeSharesController] revokeShare');
      state = state.copyWith(error: error);
      return false;
    }
  }
}
