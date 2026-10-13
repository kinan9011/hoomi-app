import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../models/tag_models.dart';
import 'tags_repository.dart';

/// Cache-aware decorator that wraps [TagsRepository] with a Drift-backed
/// per-group read cache.
///
/// Reads are network-first: the server response is written through, and the
/// cached copy is served only when the request fails with a transport or 5xx
/// error. (The earlier cache-first read never refreshed the list, so a tag
/// created, renamed or deleted after the first visit never showed up.)
/// Mutations go straight to the inner repository; a delete also drops the
/// cached detail row.
class CachedTagsRepository implements TagsRepository {
  CachedTagsRepository({
    required TagsRepository inner,
    required this.db,
    required this.activeGroupId,
    DateTime Function()? clock,
  }) : _inner = inner,
       _clock = clock ?? DateTime.now;

  static const _listType = 'tag_list';
  static const _detailType = 'tag_detail';
  static const _listId = 'all';

  final TagsRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final DateTime Function() _clock;

  static bool _servesCache(Object error) =>
      error is NetworkException || error is ServerException;

  Future<Map<String, dynamic>?> _readJson(int g, String type, String id) async {
    final row =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(g))
              ..where((t) => t.entityType.equals(type))
              ..where((t) => t.entityId.equals(id)))
            .getSingleOrNull();
    if (row == null) return null;
    try {
      final v = jsonDecode(row.payloadJson);
      return v is Map<String, dynamic> ? v : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeJson(
    int g,
    String type,
    String id,
    Map<String, dynamic> payload,
  ) async {
    try {
      await db
          .into(db.cachedEntities)
          .insertOnConflictUpdate(
            CachedEntitiesCompanion.insert(
              id: '$g:$type:$id',
              groupId: g,
              entityType: type,
              entityId: id,
              payloadJson: jsonEncode(payload),
              updatedAt: _clock().millisecondsSinceEpoch,
            ),
          );
    } catch (e) {
      // A cache write must never fail a successful network read.
      printLog('[CachedTagsRepository] cache write $type:$id failed: $e');
    }
  }

  Future<void> _deleteCached(int g, String type, String id) async {
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where((t) => t.entityType.equals(type))
          ..where((t) => t.entityId.equals(id)))
        .go();
  }

  @override
  Future<List<InventoryTag>> fetchTags({CancelToken? cancelToken}) async {
    final g = activeGroupId();
    if (g == null) return _inner.fetchTags(cancelToken: cancelToken);
    try {
      final tags = await _inner.fetchTags(cancelToken: cancelToken);
      await _writeJson(g, _listType, _listId, {
        'items': tags.map((t) => t.toJson()).toList(growable: false),
      });
      return tags;
    } catch (error) {
      if (!_servesCache(error)) rethrow;
      final hit = await _readJson(g, _listType, _listId);
      final items = hit?['items'];
      if (items is! List) rethrow;
      return items
          .whereType<Map<String, dynamic>>()
          .map(InventoryTag.fromJson)
          .toList(growable: false);
    }
  }

  @override
  Future<InventoryTag> getTag(String id, {CancelToken? cancelToken}) async {
    final g = activeGroupId();
    if (g == null) return _inner.getTag(id, cancelToken: cancelToken);
    try {
      final tag = await _inner.getTag(id, cancelToken: cancelToken);
      await _writeJson(g, _detailType, id, tag.toJson());
      return tag;
    } catch (error) {
      if (error is NotFoundException) {
        await _deleteCached(g, _detailType, id);
        rethrow;
      }
      if (!_servesCache(error)) rethrow;
      final hit = await _readJson(g, _detailType, id);
      if (hit == null) rethrow;
      return InventoryTag.fromJson(hit);
    }
  }

  @override
  Future<InventoryTag> createTag(
    TagCreateInput input, {
    CancelToken? cancelToken,
  }) => _inner.createTag(input, cancelToken: cancelToken);

  @override
  Future<InventoryTag> updateTag(
    String id,
    TagUpdateInput input, {
    CancelToken? cancelToken,
  }) => _inner.updateTag(id, input, cancelToken: cancelToken);

  @override
  Future<void> deleteTag(String id, {CancelToken? cancelToken}) async {
    await _inner.deleteTag(id, cancelToken: cancelToken);
    final g = activeGroupId();
    if (g != null) await _deleteCached(g, _detailType, id);
  }
}
