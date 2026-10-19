// Wardrobe AI inbox controller (Wave 7) — generative suggestions and
// perception proposals. Owner-only: the suggestion list 403s for members
// (WR52), so the screen never builds this controller without
// `WardrobeCapabilities.canManageAI`.
//
// Nothing here mutates stored data except through an explicit accept — a
// create just requests a suggestion; the backend runner (when available)
// fills it in asynchronously, and the row starts and stays `pending` until
// someone acts on it.
//
// Mutation failures never replace the loaded lists: they are returned to
// the caller as a [WardrobeAiActionResult] so the screen can show a
// snackbar, and a 409 (already decided elsewhere) reloads both lists.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../data/wardrobe_ai_repository.dart';
import '../models/wardrobe_ai_models.dart';
import 'wardrobe_item_detail_controller.dart';
import 'wardrobe_items_controller.dart';
import 'wardrobe_ws_reload.dart';

/// Outcome of an accept/reject/undo, for the screen's feedback snackbar.
enum WardrobeAiActionResult {
  success,

  /// 409 — the row was no longer in the state the action needs (decided on
  /// another device). The lists were reloaded.
  conflict,

  /// 422 on accept — the suggestion's payload no longer applies (e.g. an
  /// item it references was removed). The row stays `pending`.
  cannotApply,
  failed,
}

/// Why a create request failed, for the screen's snackbar.
enum WardrobeAiCreateFailure {
  /// 409 — the collection's suggestions flag is off (AI settings).
  disabledByHost,

  /// 422 — the same kind + seed was already requested.
  alreadyRequested,
  other,
}

class WardrobeAiInboxState {
  const WardrobeAiInboxState({
    required this.loading,
    required this.suggestions,
    required this.proposals,
    this.error,
    required this.creating,
    required this.mutatingIds,
  });

  const WardrobeAiInboxState.initial()
    : loading = true,
      suggestions = const [],
      proposals = const [],
      error = null,
      creating = false,
      mutatingIds = const {};

  final bool loading;
  final List<WardrobeSuggestion> suggestions;
  final List<WardrobePerceptionProposal> proposals;

  /// Load error only — mutation errors are returned, never stored here.
  final Object? error;
  final bool creating;
  final Set<String> mutatingIds;

  WardrobeAiInboxState copyWith({
    bool? loading,
    List<WardrobeSuggestion>? suggestions,
    List<WardrobePerceptionProposal>? proposals,
    Object? error,
    bool clearError = false,
    bool? creating,
    Set<String>? mutatingIds,
  }) {
    return WardrobeAiInboxState(
      loading: loading ?? this.loading,
      suggestions: suggestions ?? this.suggestions,
      proposals: proposals ?? this.proposals,
      error: clearError ? null : (error ?? this.error),
      creating: creating ?? this.creating,
      mutatingIds: mutatingIds ?? this.mutatingIds,
    );
  }
}

final wardrobeAiInboxControllerProvider =
    StateNotifierProvider.autoDispose<
      WardrobeAiInboxController,
      WardrobeAiInboxState
    >((ref) {
      // A collection switch must not keep showing the previous group's inbox.
      ref.watch(activeGroupIdProvider);
      final controller = WardrobeAiInboxController(
        ref.watch(wardrobeAiRepositoryProvider),
        onItemProfileChanged: (itemId) {
          // An accepted proposal writes the value into the item profile.
          ref.invalidate(wardrobeItemDetailControllerProvider(itemId));
          if (ref.exists(wardrobeItemsControllerProvider)) {
            ref.read(wardrobeItemsControllerProvider.notifier).refresh();
          }
        },
      );
      wardrobeReloadOnEvents(
        ref,
        (e) => wardrobeMutationOf(e, const {'perception', 'suggestion'}),
        controller.load,
      );
      return controller;
    });

class WardrobeAiInboxController extends StateNotifier<WardrobeAiInboxState> {
  WardrobeAiInboxController(this._repository, {this.onItemProfileChanged})
    : super(const WardrobeAiInboxState.initial()) {
    load();
  }

  final WardrobeAiRepository _repository;
  final void Function(String itemId)? onItemProfileChanged;

  Future<void> load() async {
    state = state.copyWith(loading: true, clearError: true);
    try {
      final results = await Future.wait([
        _repository.fetchSuggestions(),
        _repository.fetchPerceptionProposals(),
      ]);
      if (!mounted) return;
      state = state.copyWith(
        loading: false,
        suggestions: results[0] as List<WardrobeSuggestion>,
        proposals: results[1] as List<WardrobePerceptionProposal>,
      );
    } catch (error, stackTrace) {
      if (!mounted) return;
      printError(error, stackTrace, '[WardrobeAiInboxController] load');
      state = state.copyWith(loading: false, error: error);
    }
  }

  /// Returns `null` on success, otherwise why it failed.
  Future<WardrobeAiCreateFailure?> createSuggestion({
    required String kind,
    String? hint,
  }) async {
    state = state.copyWith(creating: true);
    try {
      await _repository.createSuggestion(
        WardrobeSuggestionCreateRequest(kind: kind, hint: hint),
      );
      if (!mounted) return null;
      state = state.copyWith(creating: false);
      await load();
      return null;
    } catch (error, stackTrace) {
      printError(
        error,
        stackTrace,
        '[WardrobeAiInboxController] createSuggestion',
      );
      if (mounted) state = state.copyWith(creating: false);
      return switch (error) {
        ConflictException() => WardrobeAiCreateFailure.disabledByHost,
        ValidationException() => WardrobeAiCreateFailure.alreadyRequested,
        _ => WardrobeAiCreateFailure.other,
      };
    }
  }

  Future<WardrobeAiActionResult> acceptSuggestion(String id) =>
      _mutateSuggestion(id, 'accepted', _repository.acceptSuggestion);

  Future<WardrobeAiActionResult> rejectSuggestion(String id) =>
      _mutateSuggestion(id, 'rejected', _repository.rejectSuggestion);

  Future<WardrobeAiActionResult> _mutateSuggestion(
    String id,
    String newStatus,
    Future<void> Function(String id) call,
  ) {
    return _mutate(id, call, () {
      state = state.copyWith(
        suggestions: [
          for (final s in state.suggestions)
            if (s.id == id) s.copyWith(status: newStatus) else s,
        ],
      );
    }, acceptCall: newStatus == 'accepted');
  }

  Future<WardrobeAiActionResult> acceptProposal(String id) =>
      _mutateProposal(id, 'accepted', _repository.acceptPerceptionProposal);

  Future<WardrobeAiActionResult> rejectProposal(String id) =>
      _mutateProposal(id, 'rejected', _repository.rejectPerceptionProposal);

  Future<WardrobeAiActionResult> undoProposal(String id) => _mutateProposal(
    id,
    'pending',
    _repository.undoPerceptionProposalRejection,
  );

  Future<WardrobeAiActionResult> _mutateProposal(
    String id,
    String newStatus,
    Future<void> Function(String id) call,
  ) {
    return _mutate(id, call, () {
      state = state.copyWith(
        proposals: [
          for (final p in state.proposals)
            if (p.id == id) p.copyWith(status: newStatus) else p,
        ],
      );
      if (newStatus != 'accepted') return;
      for (final p in state.proposals) {
        if (p.id == id) onItemProfileChanged?.call(p.itemId);
      }
    });
  }

  Future<WardrobeAiActionResult> _mutate(
    String id,
    Future<void> Function(String id) call,
    void Function() onSuccess, {
    bool acceptCall = false,
  }) async {
    if (state.mutatingIds.contains(id)) return WardrobeAiActionResult.failed;
    state = state.copyWith(mutatingIds: {...state.mutatingIds, id});
    try {
      await call(id);
      if (!mounted) return WardrobeAiActionResult.success;
      onSuccess();
      state = state.copyWith(mutatingIds: {...state.mutatingIds}..remove(id));
      return WardrobeAiActionResult.success;
    } catch (error, stackTrace) {
      printError(error, stackTrace, '[WardrobeAiInboxController] mutate');
      if (!mounted) return WardrobeAiActionResult.failed;
      state = state.copyWith(mutatingIds: {...state.mutatingIds}..remove(id));
      if (error is ConflictException || error is NotFoundException) {
        await load();
        return WardrobeAiActionResult.conflict;
      }
      if (acceptCall && error is ValidationException) {
        return WardrobeAiActionResult.cannotApply;
      }
      return WardrobeAiActionResult.failed;
    }
  }
}
