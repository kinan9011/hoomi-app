import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/logging/logs.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../models/tag_models.dart';
import 'tags_repository.dart';

/// Cache-aware decorator that wraps [TagsRepository] with a Drift-backed
/// per-group read cache.
///
/// Phase 162 / OFFREAD-05: Tier 1 read-only cache for `tags`. Mutations
/// (create / update / delete) fall through to the inner repository and
/// bypass the cache. Offline writes are Phase 163.
class CachedTagsRepository implements TagsRepository {
  CachedTagsRepository({
    required TagsRepository inner,
    required this.db,
    required this.activeGroupId,
    DateTime Function()? clock,
    Duration refreshCooldown = const Duration(seconds: 5),
  }) : _inner = inner,
       _clock = clock ?? DateTime.now,
       _refreshCooldown = refreshCooldown;

  static const _listType = 'tag_list';
  static const _detailType = 'tag_detail';

  final TagsRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final DateTime Function() _clock;
  final Duration _refreshCooldown;

  final Set<String> _trackedKeys = <String>{};
  DateTime? _lastRefreshAt;

  int? _gid() => activeGroupId();

  String _listKey(int g, String h) => '$_listType:list:$g:$h';
  String _detailKey(int g, String id) => '$_detailType:detail:$g:$id';
  String _paramsHash({CancelToken? c}) => (c?.hashCode ?? 0).toString();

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
  }

  Future<void> _deleteCached(int g, String type, String id) async {
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where((t) => t.entityType.equals(type))
          ..where((t) => t.entityId.equals(id)))
        .go();
  }

  Future<void> refreshTrackedKeys() async {
    final now = _clock();
    final last = _lastRefreshAt;
    if (last != null && now.difference(last) < _refreshCooldown) return;
    _lastRefreshAt = now;

    for (final key in _trackedKeys.toList(growable: false)) {
      try {
        final g = _gid();
        if (g == null) continue;
        if (key.startsWith('$_detailType:detail:$g:')) {
          final id = key.substring('$_detailType:detail:$g:'.length);
          final tag = await _inner.getTag(id);
          await _writeJson(g, _detailType, id, tag.toJson());
        }
        // List keys aren't refreshed — params hash isn't reversible.
      } catch (e) {
        printLog('[CachedTagsRepository] refresh $key failed: $e');
      }
    }
  }

  Future<void> invalidateTag(String id) async {
    final g = _gid();
    if (g == null) return;
    await _deleteCached(g, _detailType, id);
  }

  Future<void> invalidateAllTags() async {
    final g = _gid();
    if (g == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where((t) => t.entityType.isIn([_listType, _detailType])))
        .go();
    _trackedKeys.clear();
  }

  @override
  Future<List<InventoryTag>> fetchTags({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchTags(cancelToken: cancelToken);
    final h = _paramsHash(c: cancelToken);
    final id = 'list:$h';
    _trackedKeys.add(_listKey(g, h));

    final hit = await _readJson(g, _listType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(InventoryTag.fromJson)
            .toList(growable: false);
      }
      return const <InventoryTag>[];
    }

    final tags = await _inner.fetchTags(cancelToken: cancelToken);
    await _writeJson(g, _listType, 'list:${_paramsHash(c: cancelToken)}', {
      'items': tags.map((t) => t.toJson()).toList(growable: false),
    });
    return tags;
  }

  @override
  Future<InventoryTag> getTag(String id, {CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.getTag(id, cancelToken: cancelToken);
    _trackedKeys.add(_detailKey(g, id));

    final hit = await _readJson(g, _detailType, id);
    if (hit != null) {
      final capturedG = g;
      final capturedId = id;
      scheduleMicrotask(() => _maybeRefreshDetail(capturedG, capturedId));
      return InventoryTag.fromJson(hit);
    }

    final tag = await _inner.getTag(id, cancelToken: cancelToken);
    await _writeJson(g, _detailType, id, tag.toJson());
    return tag;
  }

  Future<void> _maybeRefreshDetail(int g, String id) async {
    try {
      final tag = await _inner.getTag(id);
      await _writeJson(g, _detailType, id, tag.toJson());
    } catch (e) {
      printLog('[CachedTagsRepository] refresh detail $id failed: $e');
    }
  }

  // Mutations bypass cache; Phase 163 will route them through the outbox.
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
  Future<void> deleteTag(String id, {CancelToken? cancelToken}) =>
      _inner.deleteTag(id, cancelToken: cancelToken);
}
