// ignore_for_file: prefer_initializing_formals

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../../../core/events/local_mutation_event.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/client_id_generator.dart';
import '../../../core/offline/entity_versions.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../../../core/offline/pending_sync_registry.dart';
import '../models/recipe_models.dart';
import '../../food/models/food_models.dart';
import 'recipes_repository.dart';

/// Cache-aware decorator that wraps [RecipesRepository].
///
/// Reads are **network-first**: recipes are shared by the household and are
/// edited from several screens, so every load, pull-to-refresh and
/// post-mutation reload must show the server's current state. The cached copy
/// is served only when the server is unreachable (no response, or a 5xx).
/// List results are cached per query, so a search or filter never returns
/// another query's rows.
///
/// Recipe create/update/delete go through the offline outbox. Sub-resources
/// (ingredients, steps, photos, tags, favorite, links) pass straight through;
/// the next network-first read refreshes the cached detail.
/// `recipe_add_to_list` is intentionally NOT queued (it is a shopping-list
/// mutation).
class CachedRecipesRepository implements RecipesRepository {
  CachedRecipesRepository({
    required RecipesRepository inner,
    required this.db,
    required this.activeGroupId,
    OutboxController? outbox,
    LocalMutationEvent? localMutationBus,
    PendingSyncRegistry? pendingSyncRegistry,
    DateTime Function()? clock,
  }) : _inner = inner,
       _outbox = outbox,
       _localMutationBus = localMutationBus,
       _pendingSyncRegistry = pendingSyncRegistry,
       _clock = clock ?? DateTime.now;

  static const _entityType = 'recipe';
  static const _listEntityType = 'recipe_list';

  final RecipesRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final OutboxController? _outbox;
  final LocalMutationEvent? _localMutationBus;
  final PendingSyncRegistry? _pendingSyncRegistry;
  final DateTime Function() _clock;

  int? _groupId() => activeGroupId();

  static String _listKey(RecipeQuery query) => 'list:${query.cacheKey}';

  /// Only an unreachable server (or a 5xx) falls back to the cache. A cancel,
  /// 404 or validation error is a real answer and must reach the caller.
  static bool _canServeCached(Object error) {
    if (error is DioException && error.type == DioExceptionType.cancel) {
      return false;
    }
    if (error is! DioException && error is! AppException) return false;
    final mapped = ApiErrorMapper.map(error);
    return mapped is NetworkException || mapped is ServerException;
  }

  Future<List<RecipeOutSummary>?> _readList(int groupId, String key) async {
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(_listEntityType))
      ..where((t) => t.entityId.equals(key));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _decodeList(row.payloadJson);
  }

  static List<RecipeOutSummary>? _decodeList(String payloadJson) {
    try {
      final decoded = jsonDecode(payloadJson);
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

  /// Writes under [groupId], the group captured before the network call.
  /// Skipped when the user switched group meanwhile, so one group's payload
  /// is never filed under another.
  Future<void> _writeList(
    int groupId,
    String key,
    List<RecipeOutSummary> items,
  ) async {
    if (_groupId() != groupId) return;
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$groupId:$_listEntityType:$key',
            groupId: groupId,
            entityType: _listEntityType,
            entityId: key,
            payloadJson: jsonEncode(items.map((e) => e.toJson()).toList()),
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> _writeEntry(int groupId, RecipeOut entry) async {
    if (_groupId() != groupId) return;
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

  /// Drops [id] from every cached list so an offline list never shows a
  /// recipe that was deleted.
  Future<void> _pruneFromLists(int groupId, String id) async {
    final rows =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.entityType.equals(_listEntityType)))
            .get();
    for (final row in rows) {
      final items = _decodeList(row.payloadJson);
      if (items == null || !items.any((r) => r.id == id)) continue;
      await db
          .into(db.cachedEntities)
          .insertOnConflictUpdate(
            row
                .toCompanion(false)
                .copyWith(
                  payloadJson: Value(
                    jsonEncode(
                      items
                          .where((r) => r.id != id)
                          .map((r) => r.toJson())
                          .toList(),
                    ),
                  ),
                ),
          );
    }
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

  /// The main list's first unfiltered page, the offline search base.
  static const _unfilteredFirstPage = RecipeQuery(
    page: 1,
    pageSize: RecipeQuery.defaultPageSize,
  );

  /// Re-fetches the unfiltered first page when it is cached (so the offline
  /// copy stays current). Network failures are swallowed.
  Future<void> refreshTrackedKeys() async {
    final groupId = _groupId();
    if (groupId == null) return;
    const query = _unfilteredFirstPage;
    final key = _listKey(query);
    if (await _readList(groupId, key) == null) return;
    try {
      final refreshed = await _inner.fetchRecipes(query);
      await _writeList(groupId, key, refreshed);
    } catch (e) {
      printLog('[CachedRecipesRepository] list refresh failed: $e');
    }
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
    final key = _listKey(query);
    try {
      final fresh = await _inner.fetchRecipes(query, cancelToken: cancelToken);
      await _writeList(groupId, key, fresh);
      return fresh;
    } catch (error, stackTrace) {
      if (!_canServeCached(error)) rethrow;
      final cached =
          await _readList(groupId, key) ??
          await _searchUnfilteredList(groupId, query);
      if (cached != null) return cached;
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  /// Offline fallback for a first-page text search that was never run
  /// online: filters the cached unfiltered list (same sort and page size) by
  /// name. Other filters (favorites, tags, category) can not be evaluated on
  /// summaries, so they return `null`.
  Future<List<RecipeOutSummary>?> _searchUnfilteredList(
    int groupId,
    RecipeQuery query,
  ) async {
    final params = query.toQueryParameters();
    const paging = {'q', 'sort', 'page', 'pageSize'};
    if (params.keys.any((k) => !paging.contains(k))) return null;
    if ((query.page ?? 1) > 1) return null;
    final base = RecipeQuery(
      sort: query.sort,
    ).withPage(query.page, query.pageSize);
    final all = await _readList(groupId, _listKey(base));
    if (all == null) return null;
    final needle = (params['q'] as String?)?.toLowerCase();
    if (needle == null) return all;
    return all
        .where((r) => r.name.toLowerCase().contains(needle))
        .toList(growable: false);
  }

  @override
  Future<RecipeOut> duplicateRecipe(
    String id, {
    String? name,
    bool photos = true,
    CancelToken? cancelToken,
  }) => _inner.duplicateRecipe(
    id,
    name: name,
    photos: photos,
    cancelToken: cancelToken,
  );

  @override
  Future<RecipeOut> fetchRecipe(String id, {CancelToken? cancelToken}) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchRecipe(id, cancelToken: cancelToken);
    }
    try {
      final fresh = await _inner.fetchRecipe(id, cancelToken: cancelToken);
      await _writeEntry(groupId, fresh);
      return fresh;
    } catch (error, stackTrace) {
      if (error is NotFoundException) {
        // Deleted on the server: drop the stale offline copy too.
        await _deleteEntry(groupId, id);
        await _pruneFromLists(groupId, id);
        rethrow;
      }
      if (!_canServeCached(error)) rethrow;
      final hit = await _readEntry(groupId, id);
      if (hit != null) return hit;
      Error.throwWithStackTrace(error, stackTrace);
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

    final result = await outbox.dispatch(
      record,
      () => _inner.createRecipe(request, cancelToken: cancelToken),
    );
    if (groupId != null) {
      await _writeEntry(groupId, result);
    }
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
      baselineVersion: await readCachedEntityVersion(
        db,
        groupId,
        _entityType,
        id,
      ),
    );
    _pendingSyncRegistry?.markPending(id);
    _fireLocalMutation(groupId, OutboxOperation.update, id);

    final result = await outbox.dispatch(
      record,
      () => _inner.updateRecipe(id, request, cancelToken: cancelToken),
    );
    if (groupId != null) {
      await _writeEntry(groupId, result);
    }
    return result;
  }

  @override
  Future<void> deleteRecipe(String id, {CancelToken? cancelToken}) async {
    final outbox = _outbox;
    final groupId = _groupId();

    if (outbox == null) {
      await _inner.deleteRecipe(id, cancelToken: cancelToken);
      if (groupId != null) {
        await _deleteEntry(groupId, id);
        await _pruneFromLists(groupId, id);
      }
      return;
    }

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: id,
      operation: OutboxOperation.delete,
      payload: {'id': id},
      baselineVersion: await readCachedEntityVersion(
        db,
        groupId,
        _entityType,
        id,
      ),
    );

    if (groupId != null) {
      await _deleteEntry(groupId, id);
      await _pruneFromLists(groupId, id);
    }
    _pendingSyncRegistry?.clear(id);
    _fireLocalMutation(groupId, OutboxOperation.delete, id);

    await outbox.dispatch(
      record,
      () => _inner.deleteRecipe(id, cancelToken: cancelToken),
    );
  }

  // ─── Sub-resource methods (pass through; not in Phase 163 scope) ────

  @override
  Future<RecipeOut> importRecipe(
    RecipeImportRequest request, {
    CancelToken? cancelToken,
  }) => _inner.importRecipe(request, cancelToken: cancelToken);

  @override
  Future<RecipeScrapeResponse> scrapeRecipe(
    String url, {
    CancelToken? cancelToken,
  }) => _inner.scrapeRecipe(url, cancelToken: cancelToken);

  @override
  Future<List<RecipeIngredientOut>> fetchIngredients(
    String recipeId, {
    CancelToken? cancelToken,
  }) => _inner.fetchIngredients(recipeId, cancelToken: cancelToken);

  @override
  Future<RecipeIngredientOut> addIngredient(
    String recipeId,
    RecipeIngredientCreate request, {
    CancelToken? cancelToken,
  }) => _inner.addIngredient(recipeId, request, cancelToken: cancelToken);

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
  }) => _inner.deleteIngredient(ingredientId, cancelToken: cancelToken);

  @override
  Future<List<RecipeStepOut>> fetchSteps(
    String recipeId, {
    CancelToken? cancelToken,
  }) => _inner.fetchSteps(recipeId, cancelToken: cancelToken);

  @override
  Future<RecipeStepOut> createStep(
    String recipeId,
    RecipeStepCreate request, {
    CancelToken? cancelToken,
  }) => _inner.createStep(recipeId, request, cancelToken: cancelToken);

  @override
  Future<RecipeStepOut> updateStep(
    String stepId,
    RecipeStepUpdate request, {
    CancelToken? cancelToken,
  }) => _inner.updateStep(stepId, request, cancelToken: cancelToken);

  @override
  Future<void> deleteStep(String stepId, {CancelToken? cancelToken}) =>
      _inner.deleteStep(stepId, cancelToken: cancelToken);

  @override
  Future<void> reorderIngredients(
    String recipeId,
    List<String> ingredientIds, {
    CancelToken? cancelToken,
  }) => _inner.reorderIngredients(
    recipeId,
    ingredientIds,
    cancelToken: cancelToken,
  );

  @override
  Future<void> reorderSteps(
    String recipeId,
    List<String> stepIds, {
    CancelToken? cancelToken,
  }) => _inner.reorderSteps(recipeId, stepIds, cancelToken: cancelToken);

  @override
  Future<RecipeStepOut> uploadStepPhoto(
    String stepId,
    FormData formData, {
    CancelToken? cancelToken,
  }) => _inner.uploadStepPhoto(stepId, formData, cancelToken: cancelToken);

  @override
  Future<List<RecipePhotoOut>> fetchPhotos(
    String recipeId, {
    CancelToken? cancelToken,
  }) => _inner.fetchPhotos(recipeId, cancelToken: cancelToken);

  @override
  Future<RecipePhotoOut> uploadPhoto(
    String recipeId,
    FormData formData, {
    CancelToken? cancelToken,
  }) => _inner.uploadPhoto(recipeId, formData, cancelToken: cancelToken);

  @override
  Future<RecipePhotoOut> updatePhoto(
    String photoId,
    RecipePhotoUpdate request, {
    CancelToken? cancelToken,
  }) => _inner.updatePhoto(photoId, request, cancelToken: cancelToken);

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
  }) => _inner.reorderPhotos(recipeId, photoIds, cancelToken: cancelToken);

  @override
  Future<List<TagOut>> fetchTags({CancelToken? cancelToken}) =>
      _inner.fetchTags(cancelToken: cancelToken);

  @override
  Future<TagOut> createTag(TagCreate request, {CancelToken? cancelToken}) =>
      _inner.createTag(request, cancelToken: cancelToken);

  @override
  Future<TagOut> updateTag(
    String id,
    TagUpdate request, {
    CancelToken? cancelToken,
  }) => _inner.updateTag(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteTag(String id, {CancelToken? cancelToken}) =>
      _inner.deleteTag(id, cancelToken: cancelToken);

  @override
  Future<void> attachTag(
    String recipeId,
    String tagId, {
    CancelToken? cancelToken,
  }) => _inner.attachTag(recipeId, tagId, cancelToken: cancelToken);

  @override
  Future<void> detachTag(
    String recipeId,
    String tagId, {
    CancelToken? cancelToken,
  }) => _inner.detachTag(recipeId, tagId, cancelToken: cancelToken);

  @override
  Future<List<FoodCategoryOut>> fetchCategories({CancelToken? cancelToken}) =>
      _inner.fetchCategories(cancelToken: cancelToken);

  @override
  Future<FoodCategoryOut> createCategory(
    FoodCategoryCreate request, {
    CancelToken? cancelToken,
  }) => _inner.createCategory(request, cancelToken: cancelToken);

  @override
  Future<FoodCategoryOut> updateCategory(
    String id,
    FoodCategoryUpdate request, {
    CancelToken? cancelToken,
  }) => _inner.updateCategory(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) =>
      _inner.deleteCategory(id, cancelToken: cancelToken);

  @override
  Future<RecipeOut> toggleFavorite(
    String recipeId, {
    CancelToken? cancelToken,
  }) => _inner.toggleFavorite(recipeId, cancelToken: cancelToken);

  @override
  Future<void> linkRelated(
    String recipeId,
    String otherRecipeId, {
    CancelToken? cancelToken,
  }) => _inner.linkRelated(recipeId, otherRecipeId, cancelToken: cancelToken);

  @override
  Future<void> unlinkRelated(
    String recipeId,
    String otherRecipeId, {
    CancelToken? cancelToken,
  }) => _inner.unlinkRelated(recipeId, otherRecipeId, cancelToken: cancelToken);

  @override
  Future<AddToListResponse> addToShoppingList(
    String id,
    AddToListRequest request, {
    CancelToken? cancelToken,
  }) => _inner.addToShoppingList(id, request, cancelToken: cancelToken);

  @override
  String photoFileUrl(String photoId) => _inner.photoFileUrl(photoId);

  @override
  String absoluteMediaUrl(String url) => _inner.absoluteMediaUrl(url);
}
