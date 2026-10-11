// Wardrobe AI inbox controller (Wave 7) — generative suggestions and
// perception proposals. Any member can load (list/get are
// unauthenticated-role, ai.md); accept/reject/undo/create are owner-only
// server-side, gated client-side by `WardrobeCapabilities.canManageAI`.
//
// Nothing here mutates stored data except through an explicit accept — a
// create just requests a suggestion; the backend runner (when available)
// fills it in asynchronously, and the row starts and stays `pending` until
// someone acts on it.

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../data/wardrobe_ai_repository.dart';
import '../models/wardrobe_ai_models.dart';

class WardrobeAiInboxState {
  const WardrobeAiInboxState({
    required this.loading,
    required this.suggestions,
    required this.proposals,
    this.error,
    required this.creating,
    this.createError,
    required this.mutatingIds,
  });

  const WardrobeAiInboxState.initial()
    : loading = true,
      suggestions = const [],
      proposals = const [],
      error = null,
      creating = false,
      createError = null,
      mutatingIds = const {};

  final bool loading;
  final List<WardrobeSuggestion> suggestions;
  final List<WardrobePerceptionProposal> proposals;
  final Object? error;
  final bool creating;
  final Object? createError;
  final Set<String> mutatingIds;

  WardrobeAiInboxState copyWith({
    bool? loading,
    List<WardrobeSuggestion>? suggestions,
    List<WardrobePerceptionProposal>? proposals,
    Object? error,
    bool clearError = false,
    bool? creating,
    Object? createError,
    bool clearCreateError = false,
    Set<String>? mutatingIds,
  }) {
    return WardrobeAiInboxState(
      loading: loading ?? this.loading,
      suggestions: suggestions ?? this.suggestions,
      proposals: proposals ?? this.proposals,
      error: clearError ? null : (error ?? this.error),
      creating: creating ?? this.creating,
      createError: clearCreateError ? null : (createError ?? this.createError),
      mutatingIds: mutatingIds ?? this.mutatingIds,
    );
  }
}

final wardrobeAiInboxControllerProvider =
    StateNotifierProvider.autoDispose<
      WardrobeAiInboxController,
      WardrobeAiInboxState
    >((ref) {
      return WardrobeAiInboxController(ref.watch(wardrobeAiRepositoryProvider));
    });

class WardrobeAiInboxController extends StateNotifier<WardrobeAiInboxState> {
  WardrobeAiInboxController(this._repository)
    : super(const WardrobeAiInboxState.initial()) {
    load();
  }

  final WardrobeAiRepository _repository;

  Future<void> load() async {
    state = state.copyWith(loading: true, clearError: true);
    try {
      final suggestions = await _repository.fetchSuggestions();
      final proposals = await _repository.fetchPerceptionProposals();
      if (!mounted) return;
      state = state.copyWith(
        loading: false,
        suggestions: suggestions,
        proposals: proposals,
      );
    } catch (error, stackTrace) {
      if (!mounted) return;
      printError(error, stackTrace, '[WardrobeAiInboxController] load');
      state = state.copyWith(loading: false, error: error);
    }
  }

  /// Returns `true` on success. On a 409 (`ConflictException`) the
  /// create-side host flag is off; on a 422 the same kind+seed was already
  /// requested — the UI distinguishes these by inspecting [state.createError].
  Future<bool> createSuggestion({required String kind, String? hint}) async {
    state = state.copyWith(creating: true, clearCreateError: true);
    try {
      await _repository.createSuggestion(
        WardrobeSuggestionCreateRequest(kind: kind, hint: hint),
      );
      if (!mounted) return true;
      state = state.copyWith(creating: false);
      await load();
      return true;
    } catch (error, stackTrace) {
      if (!mounted) return false;
      printError(
        error,
        stackTrace,
        '[WardrobeAiInboxController] createSuggestion',
      );
      state = state.copyWith(creating: false, createError: error);
      return false;
    }
  }

  void clearCreateFeedback() {
    state = state.copyWith(creating: false, clearCreateError: true);
  }

  Future<void> acceptSuggestion(String id) =>
      _mutateSuggestion(id, 'accepted', _repository.acceptSuggestion);

  Future<void> rejectSuggestion(String id) =>
      _mutateSuggestion(id, 'rejected', _repository.rejectSuggestion);

  Future<void> _mutateSuggestion(
    String id,
    String newStatus,
    Future<void> Function(String id) call,
  ) async {
    state = state.copyWith(mutatingIds: {...state.mutatingIds, id});
    try {
      await call(id);
      if (!mounted) return;
      state = state.copyWith(
        suggestions: [
          for (final s in state.suggestions)
            if (s.id == id) s.copyWith(status: newStatus) else s,
        ],
        mutatingIds: {...state.mutatingIds}..remove(id),
      );
    } catch (error, stackTrace) {
      if (!mounted) return;
      printError(
        error,
        stackTrace,
        '[WardrobeAiInboxController] mutateSuggestion',
      );
      state = state.copyWith(
        mutatingIds: {...state.mutatingIds}..remove(id),
        error: error,
      );
    }
  }

  Future<void> acceptProposal(String id) =>
      _mutateProposal(id, 'accepted', _repository.acceptPerceptionProposal);

  Future<void> rejectProposal(String id) =>
      _mutateProposal(id, 'rejected', _repository.rejectPerceptionProposal);

  Future<void> undoProposal(String id) => _mutateProposal(
    id,
    'pending',
    _repository.undoPerceptionProposalRejection,
  );

  Future<void> _mutateProposal(
    String id,
    String newStatus,
    Future<void> Function(String id) call,
  ) async {
    state = state.copyWith(mutatingIds: {...state.mutatingIds, id});
    try {
      await call(id);
      if (!mounted) return;
      state = state.copyWith(
        proposals: [
          for (final p in state.proposals)
            if (p.id == id) p.copyWith(status: newStatus) else p,
        ],
        mutatingIds: {...state.mutatingIds}..remove(id),
      );
    } catch (error, stackTrace) {
      if (!mounted) return;
      printError(
        error,
        stackTrace,
        '[WardrobeAiInboxController] mutateProposal',
      );
      state = state.copyWith(
        mutatingIds: {...state.mutatingIds}..remove(id),
        error: error,
      );
    }
  }
}
