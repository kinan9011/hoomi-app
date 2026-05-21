import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/recipe_models.dart';
import 'recipes_repository.dart';

// ─── Status Enums ─────────────────────────────────────────────────────────────

enum RecipeTagsStatus { initial, loading, loaded, empty, failure }

enum RecipeTagMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class RecipeTagsState {
  const RecipeTagsState({
    required this.tags,
    required this.status,
    this.error,
    required this.mutationStatus,
    this.mutationError,
  });

  const RecipeTagsState.initial()
      : tags = const [],
        status = RecipeTagsStatus.initial,
        error = null,
        mutationStatus = RecipeTagMutationStatus.idle,
        mutationError = null;

  final List<TagOut> tags;
  final RecipeTagsStatus status;
  final Object? error;
  final RecipeTagMutationStatus mutationStatus;
  final Object? mutationError;

  RecipeTagsState copyWith({
    List<TagOut>? tags,
    RecipeTagsStatus? status,
    Object? error,
    bool clearError = false,
    RecipeTagMutationStatus? mutationStatus,
    Object? mutationError,
    bool clearMutationError = false,
  }) {
    return RecipeTagsState(
      tags: tags ?? this.tags,
      status: status ?? this.status,
      error: clearError ? null : (error ?? this.error),
      mutationStatus: mutationStatus ?? this.mutationStatus,
      mutationError:
          clearMutationError ? null : (mutationError ?? this.mutationError),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final recipeTagsControllerProvider =
    StateNotifierProvider<RecipeTagsController, RecipeTagsState>((ref) {
  return RecipeTagsController(
    repository: ref.read(recipesRepositoryProvider),
  )..load();
});

// ─── Controller ───────────────────────────────────────────────────────────────

class RecipeTagsController extends StateNotifier<RecipeTagsState> {
  RecipeTagsController({required RecipesRepository repository})
      : _repository = repository,
        super(const RecipeTagsState.initial());

  final RecipesRepository _repository;

  Future<void> load() async {
    state = state.copyWith(
      status: RecipeTagsStatus.loading,
      clearError: true,
    );
    try {
      final result = await _repository.fetchTags();
      if (!mounted) return;
      state = state.copyWith(
        tags: result,
        status: result.isEmpty
            ? RecipeTagsStatus.empty
            : RecipeTagsStatus.loaded,
        clearError: true,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecipeTagsController] load failed');
      state = state.copyWith(
        status: RecipeTagsStatus.failure,
        error: error,
      );
    }
  }

  Future<void> retry() => load();

  Future<void> createTag(TagCreate request) async {
    state = state.copyWith(
      mutationStatus: RecipeTagMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.createTag(request);
      await _reload();
      if (!mounted) return;
      state = state.copyWith(mutationStatus: RecipeTagMutationStatus.success);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecipeTagsController] createTag failed');
      state = state.copyWith(
        mutationStatus: RecipeTagMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> updateTag(String id, TagUpdate request) async {
    state = state.copyWith(
      mutationStatus: RecipeTagMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.updateTag(id, request);
      await _reload();
      if (!mounted) return;
      state = state.copyWith(mutationStatus: RecipeTagMutationStatus.success);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecipeTagsController] updateTag failed');
      state = state.copyWith(
        mutationStatus: RecipeTagMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  Future<void> deleteTag(String id) async {
    state = state.copyWith(
      mutationStatus: RecipeTagMutationStatus.submitting,
      clearMutationError: true,
    );
    try {
      await _repository.deleteTag(id);
      await _reload();
      if (!mounted) return;
      state = state.copyWith(mutationStatus: RecipeTagMutationStatus.success);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecipeTagsController] deleteTag failed');
      state = state.copyWith(
        mutationStatus: RecipeTagMutationStatus.failure,
        mutationError: error,
      );
    }
  }

  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: RecipeTagMutationStatus.idle,
      clearMutationError: true,
    );
  }

  Future<void> _reload() async {
    try {
      final result = await _repository.fetchTags();
      if (!mounted) return;
      state = state.copyWith(
        tags: result,
        status: result.isEmpty
            ? RecipeTagsStatus.empty
            : RecipeTagsStatus.loaded,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecipeTagsController] _reload failed');
      // Keep current status — only update the list if successful
    }
  }
}
