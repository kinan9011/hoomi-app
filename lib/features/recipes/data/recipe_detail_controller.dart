import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../models/recipe_models.dart';
import 'recipes_changed_provider.dart';
import 'recipes_repository.dart';

// ─── Enums ────────────────────────────────────────────────────────────────────

enum RecipeDetailStatus { initial, loading, loaded, notFound, failure }

enum RecipeMutationStatus { idle, submitting, success, failure }

// ─── State ────────────────────────────────────────────────────────────────────

class RecipeDetailState {
  const RecipeDetailState({
    required this.recipeId,
    required this.status,
    this.detail,
    required this.isRefreshing,
    this.error,
    required this.deleteStatus,
    this.deleteError,
    required this.ingredientStatus,
    this.ingredientError,
    required this.stepStatus,
    this.stepError,
    required this.photoStatus,
    this.photoError,
    required this.tagStatus,
    this.tagError,
    required this.favoriteStatus,
    this.favoriteError,
    required this.relatedStatus,
    this.relatedError,
    required this.addToListStatus,
    this.addToListError,
    this.addToListResult,
  });

  const RecipeDetailState.initial(this.recipeId)
    : status = RecipeDetailStatus.initial,
      detail = null,
      isRefreshing = false,
      error = null,
      deleteStatus = RecipeMutationStatus.idle,
      deleteError = null,
      ingredientStatus = RecipeMutationStatus.idle,
      ingredientError = null,
      stepStatus = RecipeMutationStatus.idle,
      stepError = null,
      photoStatus = RecipeMutationStatus.idle,
      photoError = null,
      tagStatus = RecipeMutationStatus.idle,
      tagError = null,
      favoriteStatus = RecipeMutationStatus.idle,
      favoriteError = null,
      relatedStatus = RecipeMutationStatus.idle,
      relatedError = null,
      addToListStatus = RecipeMutationStatus.idle,
      addToListError = null,
      addToListResult = null;

  final String recipeId;
  final RecipeDetailStatus status;
  final RecipeOut? detail;
  final bool isRefreshing;
  final Object? error;

  final RecipeMutationStatus deleteStatus;
  final Object? deleteError;

  final RecipeMutationStatus ingredientStatus;
  final Object? ingredientError;

  final RecipeMutationStatus stepStatus;
  final Object? stepError;

  final RecipeMutationStatus photoStatus;
  final Object? photoError;

  final RecipeMutationStatus tagStatus;
  final Object? tagError;

  final RecipeMutationStatus favoriteStatus;
  final Object? favoriteError;

  final RecipeMutationStatus relatedStatus;
  final Object? relatedError;

  final RecipeMutationStatus addToListStatus;
  final Object? addToListError;
  final AddToListResponse? addToListResult;

  bool get hasLoadedDetail => detail != null;

  RecipeDetailState copyWith({
    RecipeDetailStatus? status,
    RecipeOut? detail,
    bool clearDetail = false,
    bool? isRefreshing,
    Object? error,
    bool clearError = false,
    RecipeMutationStatus? deleteStatus,
    Object? deleteError,
    bool clearDeleteError = false,
    RecipeMutationStatus? ingredientStatus,
    Object? ingredientError,
    bool clearIngredientError = false,
    RecipeMutationStatus? stepStatus,
    Object? stepError,
    bool clearStepError = false,
    RecipeMutationStatus? photoStatus,
    Object? photoError,
    bool clearPhotoError = false,
    RecipeMutationStatus? tagStatus,
    Object? tagError,
    bool clearTagError = false,
    RecipeMutationStatus? favoriteStatus,
    Object? favoriteError,
    bool clearFavoriteError = false,
    RecipeMutationStatus? relatedStatus,
    Object? relatedError,
    bool clearRelatedError = false,
    RecipeMutationStatus? addToListStatus,
    Object? addToListError,
    bool clearAddToListError = false,
    AddToListResponse? addToListResult,
    bool clearAddToListResult = false,
  }) {
    return RecipeDetailState(
      recipeId: recipeId,
      status: status ?? this.status,
      detail: clearDetail ? null : (detail ?? this.detail),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      error: clearError ? null : (error ?? this.error),
      deleteStatus: deleteStatus ?? this.deleteStatus,
      deleteError: clearDeleteError ? null : (deleteError ?? this.deleteError),
      ingredientStatus: ingredientStatus ?? this.ingredientStatus,
      ingredientError: clearIngredientError
          ? null
          : (ingredientError ?? this.ingredientError),
      stepStatus: stepStatus ?? this.stepStatus,
      stepError: clearStepError ? null : (stepError ?? this.stepError),
      photoStatus: photoStatus ?? this.photoStatus,
      photoError: clearPhotoError ? null : (photoError ?? this.photoError),
      tagStatus: tagStatus ?? this.tagStatus,
      tagError: clearTagError ? null : (tagError ?? this.tagError),
      favoriteStatus: favoriteStatus ?? this.favoriteStatus,
      favoriteError: clearFavoriteError
          ? null
          : (favoriteError ?? this.favoriteError),
      relatedStatus: relatedStatus ?? this.relatedStatus,
      relatedError: clearRelatedError
          ? null
          : (relatedError ?? this.relatedError),
      addToListStatus: addToListStatus ?? this.addToListStatus,
      addToListError: clearAddToListError
          ? null
          : (addToListError ?? this.addToListError),
      addToListResult: clearAddToListResult
          ? null
          : (addToListResult ?? this.addToListResult),
    );
  }
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final recipeDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<RecipeDetailController, RecipeDetailState, String>((ref, recipeId) {
      final cancelToken = CancelToken();
      ref.onDispose(cancelToken.cancel);
      final controller = RecipeDetailController(
        recipeId: recipeId,
        repository: ref.read(recipesRepositoryProvider),
        cancelToken: cancelToken,
        onRecipesChanged: () => notifyRecipesChanged(ref),
      )..load();
      // Edits by other members (the event carries no recipe id).
      ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
        next.whenData((event) {
          event.mapOrNull(recipeMutated: (_) => controller.refresh());
        });
      });
      return controller;
    });

// ─── Controller ───────────────────────────────────────────────────────────────

class RecipeDetailController extends StateNotifier<RecipeDetailState> {
  RecipeDetailController({
    required String recipeId,
    required RecipesRepository repository,
    required CancelToken cancelToken,
    void Function()? onRecipesChanged,
  }) : _repository = repository,
       _cancelToken = cancelToken,
       _onRecipesChanged = onRecipesChanged,
       super(RecipeDetailState.initial(recipeId));

  final RecipesRepository _repository;
  final CancelToken _cancelToken;

  /// Called after every successful mutation so the shared recipe list
  /// refreshes at once (the `recipe.mutation` echo arrives later).
  final void Function()? _onRecipesChanged;

  /// Incremented per detail fetch. A response is applied only if it is the
  /// latest one, so a slow refresh can not overwrite the result of a later
  /// post-mutation reload (or vice versa).
  int _loadSeq = 0;

  void _notifyChanged() {
    if (mounted) _onRecipesChanged?.call();
  }

  // ─── Load / Refresh / Retry ──────────────────────────────────────────────────

  Future<void> load() async {
    state = state.copyWith(
      status: state.detail == null ? RecipeDetailStatus.loading : state.status,
      clearError: true,
    );
    await _loadDetail(refreshing: false);
  }

  Future<void> refresh() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      await _loadDetail(refreshing: true);
    } finally {
      if (mounted) {
        state = state.copyWith(isRefreshing: false);
      }
    }
  }

  Future<void> retry() => load();

  // ─── Delete Recipe ────────────────────────────────────────────────────────────

  /// Copies this recipe with its photos; returns the copy's id, or `null`
  /// when the request failed.
  Future<String?> duplicateRecipe({String? name}) async {
    try {
      final copy = await _repository.duplicateRecipe(
        state.recipeId,
        name: name,
        cancelToken: _cancelToken,
      );
      _notifyChanged();
      return copy.id;
    } catch (error) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        return null;
      }
      printError(error, null, '[RecipeDetailController] duplicate failed');
      return null;
    }
  }

  Future<void> deleteRecipe() async {
    state = state.copyWith(
      deleteStatus: RecipeMutationStatus.submitting,
      clearDeleteError: true,
    );
    try {
      await _repository.deleteRecipe(state.recipeId, cancelToken: _cancelToken);
      if (!mounted) return;
      // Invalidate any in-flight detail fetch so it can not resurrect the
      // deleted recipe.
      _loadSeq++;
      state = state.copyWith(
        deleteStatus: RecipeMutationStatus.success,
        clearDetail: true,
      );
      _notifyChanged();
    } on QueuedOfflineException catch (e) {
      // Queued in the offline outbox (already removed from the local cache):
      // treat as success, keeping the exception so the UI can say so.
      if (!mounted) return;
      _loadSeq++;
      state = state.copyWith(
        deleteStatus: RecipeMutationStatus.success,
        deleteError: e,
        clearDetail: true,
      );
      _notifyChanged();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[RecipeDetailController] deleteRecipe failed');
      state = state.copyWith(
        deleteStatus: RecipeMutationStatus.failure,
        deleteError: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecipeDetailController] deleteRecipe failed');
      state = state.copyWith(
        deleteStatus: RecipeMutationStatus.failure,
        deleteError: error,
      );
    }
  }

  void clearDeleteFeedback() {
    state = state.copyWith(
      deleteStatus: RecipeMutationStatus.idle,
      clearDeleteError: true,
    );
  }

  // ─── Ingredient Mutations ─────────────────────────────────────────────────────

  Future<void> addIngredient(RecipeIngredientCreate request) =>
      _runIngredientMutation(
        () => _repository.addIngredient(
          state.recipeId,
          request,
          cancelToken: _cancelToken,
        ),
      );

  Future<void> updateIngredient(String id, RecipeIngredientUpdate request) =>
      _runIngredientMutation(
        () => _repository.updateIngredient(
          id,
          request,
          cancelToken: _cancelToken,
        ),
      );

  Future<void> deleteIngredient(String id) => _runIngredientMutation(
    () => _repository.deleteIngredient(id, cancelToken: _cancelToken),
  );

  Future<void> reorderIngredients(List<String> ingredientIds) =>
      _runIngredientMutation(
        () => _repository.reorderIngredients(
          state.recipeId,
          ingredientIds,
          cancelToken: _cancelToken,
        ),
      );

  void clearIngredientFeedback() {
    state = state.copyWith(
      ingredientStatus: RecipeMutationStatus.idle,
      clearIngredientError: true,
    );
  }

  // ─── Step Mutations ───────────────────────────────────────────────────────────

  Future<void> createStep(RecipeStepCreate request) => _runStepMutation(
    () => _repository.createStep(
      state.recipeId,
      request,
      cancelToken: _cancelToken,
    ),
  );

  Future<void> updateStep(String stepId, RecipeStepUpdate request) =>
      _runStepMutation(
        () =>
            _repository.updateStep(stepId, request, cancelToken: _cancelToken),
      );

  Future<void> deleteStep(String stepId) => _runStepMutation(
    () => _repository.deleteStep(stepId, cancelToken: _cancelToken),
  );

  Future<void> reorderSteps(List<String> stepIds) => _runStepMutation(
    () => _repository.reorderSteps(
      state.recipeId,
      stepIds,
      cancelToken: _cancelToken,
    ),
  );

  Future<void> uploadStepPhoto(String stepId, FormData formData) =>
      _runStepMutation(
        () => _repository.uploadStepPhoto(
          stepId,
          formData,
          cancelToken: _cancelToken,
        ),
      );

  /// Replace a step photo (server treats POST .../step/{sid}/photo as
  /// upsert). Returns `true` on success — caller uses the bool to decide
  /// whether to apply or revert the locally cropped bytes.
  Future<bool> replaceStepPhoto(
    String stepId, {
    required List<int> bytes,
    required String filename,
    String mimeType = 'image/jpeg',
  }) async {
    final formData = FormData.fromMap({
      'file': MultipartFile.fromBytes(
        bytes,
        filename: filename,
        contentType: DioMediaType.parse(mimeType),
      ),
    });
    await uploadStepPhoto(stepId, formData);
    return state.stepStatus == RecipeMutationStatus.success;
  }

  void clearStepFeedback() {
    state = state.copyWith(
      stepStatus: RecipeMutationStatus.idle,
      clearStepError: true,
    );
  }

  // ─── Photo Mutations ──────────────────────────────────────────────────────────

  Future<void> uploadPhoto(FormData formData) => _runPhotoMutation(
    () => _repository.uploadPhoto(
      state.recipeId,
      formData,
      cancelToken: _cancelToken,
    ),
  );

  Future<void> updatePhoto(String photoId, RecipePhotoUpdate request) =>
      _runPhotoMutation(
        () => _repository.updatePhoto(
          photoId,
          request,
          cancelToken: _cancelToken,
        ),
      );

  /// Replace a recipe photo's bytes. `PUT /recipes/photos/{id}` only accepts
  /// a caption, so the bytes are replaced by uploading a new photo and
  /// deleting the old one. The new photo takes over the old one's cover flag
  /// and gallery position (the backend appends uploads at the end and, when
  /// the cover is deleted, promotes the first remaining photo instead of the
  /// new one). Returns `true`
  /// only when the upload and the delete both succeed — callers use the bool
  /// to decide whether to apply or revert the locally cropped bytes. On a
  /// failed delete the new photo is kept so no data is lost.
  Future<bool> replacePhotoBytes(
    String photoId, {
    String? caption,
    required List<int> bytes,
    required String filename,
  }) async {
    final formData = FormData.fromMap({
      'file': MultipartFile.fromBytes(bytes, filename: filename),
      'caption': ?caption,
    });
    final before = state.detail?.photos ?? const <RecipePhotoOut>[];
    final oldIndex = before.indexWhere((p) => p.id == photoId);
    final wasCover = oldIndex >= 0 && before[oldIndex].isCover;

    var ok = false;
    await _runPhotoMutation(() async {
      final created = await _repository.uploadPhoto(
        state.recipeId,
        formData,
        cancelToken: _cancelToken,
      );
      await _repository.deletePhoto(photoId, cancelToken: _cancelToken);
      ok = true;
      try {
        if (wasCover) {
          await _repository.setPhotoCover(
            created.id,
            cancelToken: _cancelToken,
          );
        }
        if (oldIndex >= 0) {
          final order = [
            for (final p in before)
              if (p.id != photoId) p.id,
          ]..insert(oldIndex.clamp(0, before.length - 1), created.id);
          await _repository.reorderPhotos(
            state.recipeId,
            order,
            cancelToken: _cancelToken,
          );
        }
      } on DioException catch (e) {
        if (e.type == DioExceptionType.cancel) rethrow;
        printError(e, null, '[RecipeDetailController] photo restore failed');
      } on AppException catch (e) {
        // The bytes were replaced; only the cover/order restore failed.
        printError(e, null, '[RecipeDetailController] photo restore failed');
      }
    });
    return ok && state.photoStatus == RecipeMutationStatus.success;
  }

  /// Deletes a gallery photo. When it was the cover, the backend promotes
  /// the lowest-position remaining photo and renumbers positions.
  Future<void> deletePhoto(String photoId) => _runPhotoMutation(
    () => _repository.deletePhoto(photoId, cancelToken: _cancelToken),
  );

  Future<void> setPhotoCover(String photoId) => _runPhotoMutation(
    () => _repository.setPhotoCover(photoId, cancelToken: _cancelToken),
  );

  Future<void> reorderPhotos(List<String> photoIds) => _runPhotoMutation(
    () => _repository.reorderPhotos(
      state.recipeId,
      photoIds,
      cancelToken: _cancelToken,
    ),
  );

  Future<void> updatePhotoCaption(String photoId, String? caption) =>
      _runPhotoMutation(
        () => _repository.updatePhoto(
          photoId,
          RecipePhotoUpdate(caption: caption),
          cancelToken: _cancelToken,
        ),
      );

  // ─── Related Recipe Links ─────────────────────────────────────────────────────

  Future<void> linkRelated(String targetId) => _runRelatedMutation(
    () => _repository.linkRelated(
      state.recipeId,
      targetId,
      cancelToken: _cancelToken,
    ),
  );

  Future<void> unlinkRelated(String targetId) => _runRelatedMutation(
    () => _repository.unlinkRelated(
      state.recipeId,
      targetId,
      cancelToken: _cancelToken,
    ),
  );

  void clearRelatedFeedback() {
    state = state.copyWith(
      relatedStatus: RecipeMutationStatus.idle,
      clearRelatedError: true,
    );
  }

  void clearPhotoFeedback() {
    state = state.copyWith(
      photoStatus: RecipeMutationStatus.idle,
      clearPhotoError: true,
    );
  }

  // ─── Tag Mutations ────────────────────────────────────────────────────────────

  Future<void> attachTag(String tagId) => _runTagMutation(
    () =>
        _repository.attachTag(state.recipeId, tagId, cancelToken: _cancelToken),
  );

  Future<void> detachTag(String tagId) => _runTagMutation(
    () =>
        _repository.detachTag(state.recipeId, tagId, cancelToken: _cancelToken),
  );

  void clearTagFeedback() {
    state = state.copyWith(
      tagStatus: RecipeMutationStatus.idle,
      clearTagError: true,
    );
  }

  // ─── Update Recipe (notes, basic fields) ──────────────────────────────────────

  /// Saves [request] (a full replacement — see
  /// [RecipesRepository.updateRecipe]) and shows the server's result.
  ///
  /// Throws on failure so the caller can report it: [QueuedOfflineException]
  /// when the edit was queued offline, the mapped [AppException] otherwise.
  /// A cancelled request (the screen was closed) completes silently.
  Future<void> updateRecipe(RecipeUpdate request) async {
    try {
      final updated = await _repository.updateRecipe(
        state.recipeId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      _loadSeq++;
      state = state.copyWith(
        status: RecipeDetailStatus.loaded,
        detail: updated,
        clearError: true,
      );
      _notifyChanged();
    } on QueuedOfflineException {
      // Saved to the offline outbox; let the caller report it as such.
      rethrow;
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      printError(error, null, '[RecipeDetailController] updateRecipe failed');
      rethrow;
    } catch (error) {
      printError(error, null, '[RecipeDetailController] updateRecipe failed');
      rethrow;
    }
  }

  // ─── Favorite ─────────────────────────────────────────────────────────────────

  /// Flips the favorite flag optimistically and rolls back on failure.
  ///
  /// `PATCH /recipes/{id}/favorite` is a *toggle* (no target value), so a
  /// second tap while the first is in flight is ignored — two requests
  /// would cancel each other out server-side.
  Future<void> toggleFavorite() async {
    if (state.favoriteStatus == RecipeMutationStatus.submitting) return;
    final previous = state.detail;
    _loadSeq++;
    state = state.copyWith(
      favoriteStatus: RecipeMutationStatus.submitting,
      clearFavoriteError: true,
      detail: previous?.copyWith(isFavorite: !previous.isFavorite),
    );
    try {
      final updated = await _repository.toggleFavorite(
        state.recipeId,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      _loadSeq++;
      state = state.copyWith(
        status: RecipeDetailStatus.loaded,
        detail: updated,
        favoriteStatus: RecipeMutationStatus.success,
      );
      _notifyChanged();
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[RecipeDetailController] toggleFavorite failed');
      _rollbackFavorite(previous, error);
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecipeDetailController] toggleFavorite failed');
      _rollbackFavorite(previous, error);
    }
  }

  void _rollbackFavorite(RecipeOut? previous, Object error) {
    final current = state.detail;
    state = state.copyWith(
      favoriteStatus: RecipeMutationStatus.failure,
      favoriteError: error,
      detail: previous == null || current == null
          ? null
          : current.copyWith(isFavorite: previous.isFavorite),
    );
  }

  void clearFavoriteFeedback() {
    state = state.copyWith(
      favoriteStatus: RecipeMutationStatus.idle,
      clearFavoriteError: true,
    );
  }

  // ─── Add to Shopping List ─────────────────────────────────────────────────────

  Future<void> addToShoppingList(AddToListRequest request) async {
    state = state.copyWith(
      addToListStatus: RecipeMutationStatus.submitting,
      clearAddToListError: true,
      clearAddToListResult: true,
    );
    try {
      final result = await _repository.addToShoppingList(
        state.recipeId,
        request,
        cancelToken: _cancelToken,
      );
      if (!mounted) return;
      state = state.copyWith(
        addToListStatus: RecipeMutationStatus.success,
        addToListResult: result,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[RecipeDetailController] addToShoppingList failed',
      );
      state = state.copyWith(
        addToListStatus: RecipeMutationStatus.failure,
        addToListError: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[RecipeDetailController] addToShoppingList failed',
      );
      state = state.copyWith(
        addToListStatus: RecipeMutationStatus.failure,
        addToListError: error,
      );
    }
  }

  void clearAddToListFeedback() {
    state = state.copyWith(
      addToListStatus: RecipeMutationStatus.idle,
      clearAddToListError: true,
      clearAddToListResult: true,
    );
  }

  // ─── Private Helpers ─────────────────────────────────────────────────────────

  Future<void> _loadDetail({required bool refreshing}) async {
    final seq = ++_loadSeq;
    try {
      final detail = await _repository.fetchRecipe(
        state.recipeId,
        cancelToken: _cancelToken,
      );
      if (!mounted || seq != _loadSeq) return;
      state = state.copyWith(
        status: RecipeDetailStatus.loaded,
        detail: detail,
        isRefreshing: false,
        clearError: true,
      );
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted || seq != _loadSeq) return;
      printError(error, null, '[RecipeDetailController] _loadDetail failed');
      state = state.copyWith(
        status: state.detail == null
            ? RecipeDetailStatus.failure
            : state.status,
        error: error,
        isRefreshing: false,
      );
    } catch (error) {
      if (!mounted || seq != _loadSeq) return;
      printError(error, null, '[RecipeDetailController] _loadDetail failed');
      if (error is NotFoundException) {
        state = state.copyWith(
          status: RecipeDetailStatus.notFound,
          isRefreshing: false,
          error: error,
        );
        return;
      }
      state = state.copyWith(
        status: state.detail == null
            ? RecipeDetailStatus.failure
            : state.status,
        error: error,
        isRefreshing: false,
      );
    }
  }

  Future<void> _runIngredientMutation(Future<void> Function() action) async {
    state = state.copyWith(
      ingredientStatus: RecipeMutationStatus.submitting,
      clearIngredientError: true,
    );
    try {
      await action();
      _notifyChanged();
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != RecipeDetailStatus.failure) {
        state = state.copyWith(ingredientStatus: RecipeMutationStatus.success);
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[RecipeDetailController] ingredient mutation failed',
      );
      state = state.copyWith(
        ingredientStatus: RecipeMutationStatus.failure,
        ingredientError: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[RecipeDetailController] ingredient mutation failed',
      );
      state = state.copyWith(
        ingredientStatus: RecipeMutationStatus.failure,
        ingredientError: error,
      );
    }
  }

  Future<void> _runStepMutation(Future<void> Function() action) async {
    state = state.copyWith(
      stepStatus: RecipeMutationStatus.submitting,
      clearStepError: true,
    );
    try {
      await action();
      _notifyChanged();
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != RecipeDetailStatus.failure) {
        state = state.copyWith(stepStatus: RecipeMutationStatus.success);
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[RecipeDetailController] step mutation failed');
      state = state.copyWith(
        stepStatus: RecipeMutationStatus.failure,
        stepError: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecipeDetailController] step mutation failed');
      state = state.copyWith(
        stepStatus: RecipeMutationStatus.failure,
        stepError: error,
      );
    }
  }

  Future<void> _runPhotoMutation(Future<void> Function() action) async {
    state = state.copyWith(
      photoStatus: RecipeMutationStatus.submitting,
      clearPhotoError: true,
    );
    try {
      await action();
      _notifyChanged();
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != RecipeDetailStatus.failure) {
        state = state.copyWith(photoStatus: RecipeMutationStatus.success);
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[RecipeDetailController] photo mutation failed');
      state = state.copyWith(
        photoStatus: RecipeMutationStatus.failure,
        photoError: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecipeDetailController] photo mutation failed');
      state = state.copyWith(
        photoStatus: RecipeMutationStatus.failure,
        photoError: error,
      );
    }
  }

  Future<void> _runTagMutation(Future<void> Function() action) async {
    state = state.copyWith(
      tagStatus: RecipeMutationStatus.submitting,
      clearTagError: true,
    );
    try {
      await action();
      _notifyChanged();
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != RecipeDetailStatus.failure) {
        state = state.copyWith(tagStatus: RecipeMutationStatus.success);
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(error, null, '[RecipeDetailController] tag mutation failed');
      state = state.copyWith(
        tagStatus: RecipeMutationStatus.failure,
        tagError: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[RecipeDetailController] tag mutation failed');
      state = state.copyWith(
        tagStatus: RecipeMutationStatus.failure,
        tagError: error,
      );
    }
  }

  Future<void> _runRelatedMutation(Future<void> Function() action) async {
    state = state.copyWith(
      relatedStatus: RecipeMutationStatus.submitting,
      clearRelatedError: true,
    );
    try {
      await action();
      _notifyChanged();
      await _loadDetail(refreshing: true);
      if (!mounted) return;
      if (state.status != RecipeDetailStatus.failure) {
        state = state.copyWith(relatedStatus: RecipeMutationStatus.success);
      }
    } on DioException catch (error) {
      if (error.type == DioExceptionType.cancel) return;
      if (!mounted) return;
      printError(
        error,
        null,
        '[RecipeDetailController] related mutation failed',
      );
      state = state.copyWith(
        relatedStatus: RecipeMutationStatus.failure,
        relatedError: error,
      );
    } catch (error) {
      if (!mounted) return;
      printError(
        error,
        null,
        '[RecipeDetailController] related mutation failed',
      );
      state = state.copyWith(
        relatedStatus: RecipeMutationStatus.failure,
        relatedError: error,
      );
    }
  }
}
