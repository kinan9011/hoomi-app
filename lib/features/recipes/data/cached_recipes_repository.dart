// ignore_for_file: prefer_initializing_formals

import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/events/local_mutation_event.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/client_id_generator.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../../../core/offline/pending_sync_registry.dart';
import '../models/recipe_models.dart';
import '../../food/models/food_models.dart';
import 'recipes_repository.dart';

/// Cache-aware decorator that wraps [RecipesRepository].
///
/// Phase 163 (Tier 2 Write+Sync Rollout) replicates the items pilot pattern
/// for the four Tier 2 modules. `recipe_add_to_list` is intentionally NOT
/// wrapped (it is a shopping-list mutation, out of scope for this phase).
class CachedRecipesRepository implements RecipesRepository {
  CachedRecipesRepository({
    required RecipesRepository inner,
    required this.db,
    required this.activeGroupId,
    OutboxController? outbox,
    LocalMutationEvent? localMutationBus,
    PendingSyncRegistry? pendingSyncRegistry,
    DateTime Function()? clock,
    Duration refreshCooldown = const Duration(seconds: 5),
  }) : _inner = inner,
       _outbox = outbox,
       _localMutationBus = localMutationBus,
       _pendingSyncRegistry = pendingSyncRegistry,
       _clock = clock ?? DateTime.now,
       _refreshCooldown = refreshCooldown;

  static const _entityType = 'recipe';
  static const _listEntityType = 'recipe_list';

  final RecipesRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final OutboxController? _outbox;
  final LocalMutationEvent? _localMutationBus;
  final PendingSyncRegistry? _pendingSyncRegistry;
  final DateTime Function() _clock;
  final Duration _refreshCooldown;

  int? _groupId() => activeGroupId();

  Future<List<RecipeOutSummary>?> _readList(int groupId) async {
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(_listEntityType));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    try {
      final decoded = jsonDecode(row.payloadJson);
      if (decoded is! List) return null;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(RecipeOutSummary.fromJson)
          .toList(growable: false);
    } catch (_) {
      return null;
    }
  }

  Future<RecipeOut?> _readEntry(int groupId, String id) async {
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(_entityType))
      ..where((t) => t.entityId.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    try {
      final decoded = jsonDecode(row.payloadJson);
      if (decoded is! Map<String, dynamic>) return null;
      return RecipeOut.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeList(int groupId, List<RecipeOutSummary> items) async {
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$groupId:$_listEntityType:all',
            groupId: groupId,
            entityType: _listEntityType,
            entityId: 'all',
            payloadJson: jsonEncode(items.map((e) => e.toJson()).toList()),
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> _writeEntry(int groupId, RecipeOut entry) async {
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$groupId:$_entityType:${entry.id}',
            groupId: groupId,
            entityType: _entityType,
            entityId: entry.id,
            payloadJson: jsonEncode(entry.toJson()),
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> _deleteEntry(int groupId, String id) async {
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(_entityType))
          ..where((t) => t.entityId.equals(id)))
        .go();
  }

  void _fireLocalMutation(int? groupId, OutboxOperation op, String entityId) {
    final bus = _localMutationBus;
    if (bus == null || groupId == null) return;
    bus.groupId = groupId;
    bus.entityType = _entityType;
    bus.operation = op.value;
    bus.entityId = entityId;
    bus.emit();
  }

  Future<void> invalidateRecipe(String id) async {
    final groupId = _groupId();
    if (groupId == null) return;
    await _deleteEntry(groupId, id);
  }

  Future<void> invalidateAllRecipes() async {
    final groupId = _groupId();
    if (groupId == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(_entityType)))
        .go();
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(_listEntityType)))
        .go();
  }

  Future<void> refreshTrackedKeys() async {
    final groupId = _groupId();
    if (groupId == null) return;
    final hit = await _readList(groupId);
    if (hit == null) return;
    final refreshed = await _inner.fetchRecipes(const RecipeQuery());
    await _writeList(groupId, refreshed);
  }

  // ─── Read methods ────────────────────────────────────────────────────

  @override
  Future<List<RecipeOutSummary>> fetchRecipes(
    RecipeQuery query, {
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchRecipes(query, cancelToken: cancelToken);
    }
    final hit = await _readList(groupId);
    if (hit != null) {
      // Background refresh is intentionally not scheduled for list queries
      // (matches the items pilot pattern); the next user-facing mutation
      // or manual refresh re-fetches.
      return hit;
    }
    final result = await _inner.fetchRecipes(query, cancelToken: cancelToken);
    await _writeList(groupId, result);
    return result;
  }

  @override
  Future<RecipeOut> fetchRecipe(String id, {CancelToken? cancelToken}) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchRecipe(id, cancelToken: cancelToken);
    }
    final hit = await _readEntry(groupId, id);
    if (hit != null) {
      // Schedule a non-blocking background refresh. The scheduleMicrotask
      // captures `this`, so a closed database in the test teardown will
      // surface as a Bad State; production code never closes the DB.
      unawaited(_refreshDetail(groupId, id));
      return hit;
    }
    final result = await _inner.fetchRecipe(id, cancelToken: cancelToken);
    await _writeEntry(groupId, result);
    return result;
  }

  Future<void> _refreshDetail(int groupId, String id) async {
    try {
      final fresh = await _inner.fetchRecipe(id);
      await _writeEntry(groupId, fresh);
    } catch (e) {
      printLog('[CachedRecipesRepository] refresh $id failed: $e');
    }
  }

  // ─── Write methods ───────────────────────────────────────────────────

  @override
  Future<RecipeOut> createRecipe(
    RecipeCreate request, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    final groupId = _groupId();
    final clientId = ClientIdGenerator.generate();

    if (outbox == null) {
      return _inner.createRecipe(request, cancelToken: cancelToken);
    }

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: clientId,
      operation: OutboxOperation.create,
      payload: {'id': clientId, 'request': request.toJson()},
    );
    _pendingSyncRegistry?.markPending(clientId);
    _fireLocalMutation(groupId, OutboxOperation.create, clientId);

    final result = await _inner.createRecipe(request, cancelToken: cancelToken);
    if (groupId != null) {
      await _writeEntry(groupId, result);
    }
    await outbox.markSynced(record.id);
    return result;
  }

  @override
  Future<RecipeOut> updateRecipe(
    String id,
    RecipeUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    final groupId = _groupId();

    if (outbox == null) {
      return _inner.updateRecipe(id, request, cancelToken: cancelToken);
    }

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: id,
      operation: OutboxOperation.update,
      payload: {'id': id, 'request': request.toJson()},
    );
    _pendingSyncRegistry?.markPending(id);
    _fireLocalMutation(groupId, OutboxOperation.update, id);

    final result = await _inner.updateRecipe(id, request, cancelToken: cancelToken);
    if (groupId != null) {
      await _writeEntry(groupId, result);
    }
    await outbox.markSynced(record.id);
    return result;
  }

  @override
  Future<void> deleteRecipe(String id, {CancelToken? cancelToken}) async {
    final outbox = _outbox;
    final groupId = _groupId();

    if (outbox == null) {
      await _inner.deleteRecipe(id, cancelToken: cancelToken);
      return;
    }

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: id,
      operation: OutboxOperation.delete,
      payload: {'id': id},
    );

    if (groupId != null) {
      await _deleteEntry(groupId, id);
    }
    _pendingSyncRegistry?.clear(id);
    _fireLocalMutation(groupId, OutboxOperation.delete, id);

    await _inner.deleteRecipe(id, cancelToken: cancelToken);
    await outbox.markSynced(record.id);
  }

  // ─── Sub-resource methods (pass through; not in Phase 163 scope) ────

  @override
  Future<RecipeOut> importRecipe(
    RecipeImportRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.importRecipe(request, cancelToken: cancelToken);

  @override
  Future<RecipeScrapeResponse> scrapeRecipe(
    String url, {
    CancelToken? cancelToken,
  }) =>
      _inner.scrapeRecipe(url, cancelToken: cancelToken);

  @override
  Future<List<RecipeIngredientOut>> fetchIngredients(
    String recipeId, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchIngredients(recipeId, cancelToken: cancelToken);

  @override
  Future<RecipeIngredientOut> addIngredient(
    String recipeId,
    RecipeIngredientCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.addIngredient(recipeId, request, cancelToken: cancelToken);

  @override
  Future<RecipeIngredientOut> updateIngredient(
    String ingredientId,
    RecipeIngredientUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateIngredient(ingredientId, request, cancelToken: cancelToken);

  @override
  Future<void> deleteIngredient(
    String ingredientId, {
    CancelToken? cancelToken,
  }) =>
      _inner.deleteIngredient(ingredientId, cancelToken: cancelToken);

  @override
  Future<List<RecipeStepOut>> fetchSteps(
    String recipeId, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchSteps(recipeId, cancelToken: cancelToken);

  @override
  Future<RecipeStepOut> createStep(
    String recipeId,
    RecipeStepCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createStep(recipeId, request, cancelToken: cancelToken);

  @override
  Future<RecipeStepOut> updateStep(
    String stepId,
    RecipeStepUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateStep(stepId, request, cancelToken: cancelToken);

  @override
  Future<void> deleteStep(String stepId, {CancelToken? cancelToken}) =>
      _inner.deleteStep(stepId, cancelToken: cancelToken);

  @override
  Future<void> reorderSteps(
    String recipeId,
    List<String> stepIds, {
    CancelToken? cancelToken,
  }) =>
      _inner.reorderSteps(recipeId, stepIds, cancelToken: cancelToken);

  @override
  Future<RecipeStepOut> uploadStepPhoto(
    String stepId,
    FormData formData, {
    CancelToken? cancelToken,
  }) =>
      _inner.uploadStepPhoto(stepId, formData, cancelToken: cancelToken);

  @override
  Future<List<RecipePhotoOut>> fetchPhotos(
    String recipeId, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchPhotos(recipeId, cancelToken: cancelToken);

  @override
  Future<RecipePhotoOut> uploadPhoto(
    String recipeId,
    FormData formData, {
    CancelToken? cancelToken,
  }) =>
      _inner.uploadPhoto(recipeId, formData, cancelToken: cancelToken);

  @override
  Future<RecipePhotoOut> updatePhoto(
    String photoId,
    RecipePhotoUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updatePhoto(photoId, request, cancelToken: cancelToken);

  @override
  Future<void> deletePhoto(String photoId, {CancelToken? cancelToken}) =>
      _inner.deletePhoto(photoId, cancelToken: cancelToken);

  @override
  Future<void> setPhotoCover(String photoId, {CancelToken? cancelToken}) =>
      _inner.setPhotoCover(photoId, cancelToken: cancelToken);

  @override
  Future<void> reorderPhotos(
    String recipeId,
    List<String> photoIds, {
    CancelToken? cancelToken,
  }) =>
      _inner.reorderPhotos(recipeId, photoIds, cancelToken: cancelToken);

  @override
  Future<List<TagOut>> fetchTags({CancelToken? cancelToken}) =>
      _inner.fetchTags(cancelToken: cancelToken);

  @override
  Future<TagOut> createTag(
    TagCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createTag(request, cancelToken: cancelToken);

  @override
  Future<TagOut> updateTag(
    String id,
    TagUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateTag(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteTag(String id, {CancelToken? cancelToken}) =>
      _inner.deleteTag(id, cancelToken: cancelToken);

  @override
  Future<void> attachTag(
    String recipeId,
    String tagId, {
    CancelToken? cancelToken,
  }) =>
      _inner.attachTag(recipeId, tagId, cancelToken: cancelToken);

  @override
  Future<void> detachTag(
    String recipeId,
    String tagId, {
    CancelToken? cancelToken,
  }) =>
      _inner.detachTag(recipeId, tagId, cancelToken: cancelToken);

  @override
  Future<List<FoodCategoryOut>> fetchCategories({CancelToken? cancelToken}) =>
      _inner.fetchCategories(cancelToken: cancelToken);

  @override
  Future<FoodCategoryOut> createCategory(
    FoodCategoryCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createCategory(request, cancelToken: cancelToken);

  @override
  Future<FoodCategoryOut> updateCategory(
    String id,
    FoodCategoryUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateCategory(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) =>
      _inner.deleteCategory(id, cancelToken: cancelToken);

  @override
  Future<RecipeOut> toggleFavorite(
    String recipeId, {
    CancelToken? cancelToken,
  }) =>
      _inner.toggleFavorite(recipeId, cancelToken: cancelToken);

  @override
  Future<void> linkRelated(
    String recipeId,
    String otherRecipeId, {
    CancelToken? cancelToken,
  }) =>
      _inner.linkRelated(recipeId, otherRecipeId, cancelToken: cancelToken);

  @override
  Future<void> unlinkRelated(
    String recipeId,
    String otherRecipeId, {
    CancelToken? cancelToken,
  }) =>
      _inner.unlinkRelated(recipeId, otherRecipeId, cancelToken: cancelToken);

  @override
  Future<AddToListResponse> addToShoppingList(
    String id,
    AddToListRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.addToShoppingList(id, request, cancelToken: cancelToken);

  @override
  String photoFileUrl(String photoId) => _inner.photoFileUrl(photoId);
}
