// Wardrobe owner-shares controller (Wave 6) — list/create/revoke.
//
// List, create and revoke are owner-only (the list 403s for members,
// WR52). [createShare] sends [WardrobeSharePolicy.strict] except for the
// two user-facing toggles: `redact_exact_timestamps` ("show date added")
// and `redact_internal_notes` ("show description", WR54).

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_transfer_repository.dart';
import '../models/wardrobe_transfer_models.dart';
import 'wardrobe_ws_reload.dart';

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
      // Shares are per group — never show another collection's links.
      ref.watch(activeGroupIdProvider);
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = WardrobeSharesController(
        repository: ref.watch(wardrobeTransferRepositoryProvider),
        cancelToken: cancelToken,
      );
      wardrobeReloadOnEvents(
        ref,
        (e) => wardrobeMutationOf(e, const {'share'}),
        controller.load,
      );
      return controller;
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
  /// [expiresAt] is a local time; it is sent as UTC RFC 3339.
  Future<String?> createShare({
    required List<String> itemIds,
    required String recipientLabel,
    DateTime? expiresAt,
    bool showDateAdded = false,
    bool showDescription = false,
  }) async {
    state = state.copyWith(creating: true, clearError: true);
    try {
      final share = await _repository.createShare(
        WardrobeShareCreateRequest(
          itemIds: itemIds,
          recipientLabel: recipientLabel,
          policy: WardrobeSharePolicy.strict(viewerLabel: recipientLabel)
              .copyWith(
                redactExactTimestamps: !showDateAdded,
                redactInternalNotes: !showDescription,
              ),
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
      // The sheet reports the failure; the list itself is still valid.
      state = state.copyWith(creating: false);
      return null;
    }
  }

  /// Returns `true` on success. A failure never replaces the loaded list
  /// with an error state — the caller shows a snackbar instead. A 404 means
  /// the share is already gone (another device), so the list is reloaded.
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
      );
      return true;
    } on Object catch (error, stackTrace) {
      if (!mounted) return false;
      printError(error, stackTrace, '[WardrobeSharesController] revokeShare');
      if (error is NotFoundException) await load();
      return false;
    }
  }
}
