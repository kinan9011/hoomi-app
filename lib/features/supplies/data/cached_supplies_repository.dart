import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/logging/logs.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../models/supplies_models.dart';
import 'supplies_repository.dart';

/// Cache-aware decorator for [SuppliesRepository].
///
/// Phase 162 / OFFREAD-05: Tier 1 read-only cache for `supplies`. Mutations
/// fall through to the inner repository.
class CachedSuppliesRepository implements SuppliesRepository {
  CachedSuppliesRepository({
    required SuppliesRepository inner,
    required this.db,
    required this.activeGroupId,
    DateTime Function()? clock,
    Duration refreshCooldown = const Duration(seconds: 5),
  })  : _inner = inner,
        _clock = clock ?? DateTime.now,
        _refreshCooldown = refreshCooldown;

  static const _itemsType = 'supplies_items';
  static const _itemType = 'supplies_item';
  static const _batchesType = 'supplies_batches';
  static const _categoriesType = 'supplies_categories';
  static const _statsType = 'supplies_stats';

  final SuppliesRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final DateTime Function() _clock;
  final Duration _refreshCooldown;

  final Set<String> _trackedKeys = <String>{};
  DateTime? _lastRefreshAt;

  int? _gid() => activeGroupId();
  String _hashParams(Map<String, Object?> p) =>
      p.entries.map((e) => '${e.key}=${e.value}').join('&').hashCode.toString();

  Future<Map<String, dynamic>?> _read(int g, String type, String id) async {
    final row = await (db.select(db.cachedEntities)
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

  Future<void> _write(int g, String type, String id, Map<String, dynamic> payload) async {
    await db.into(db.cachedEntities).insertOnConflictUpdate(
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

  Future<void> refreshTrackedKeys() async {
    final now = _clock();
    final last = _lastRefreshAt;
    if (last != null && now.difference(last) < _refreshCooldown) return;
    _lastRefreshAt = now;
    for (final key in _trackedKeys.toList(growable: false)) {
      try {
        final g = _gid();
        if (g == null) continue;
        if (key.startsWith('$_itemType:item:$g:')) {
          final id = key.substring('$_itemType:item:$g:'.length);
          final fresh = await _inner.fetchSupplyItem(id);
          await _write(g, _itemType, id, fresh.toJson());
        }
      } catch (e) {
        printLog('[CachedSuppliesRepository] refresh $key failed: $e');
      }
    }
  }

  Future<void> invalidateAll() async {
    final g = _gid();
    if (g == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where((t) => t.entityType.isIn([
                _itemsType,
                _itemType,
                _batchesType,
                _categoriesType,
                _statsType,
              ])))
        .go();
    _trackedKeys.clear();
  }

  @override
  Future<SupplyItemPaginatedResult> fetchSupplyItems(
    SupplyItemQuery query, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchSupplyItems(query, cancelToken: cancelToken);
    }
    final params = query.toQueryParameters();
    final h = _hashParams({...params, 'cancel': cancelToken?.hashCode});
    final id = 'list:$h';
    _trackedKeys.add('$_itemsType:item:$g:$id');
    final hit = await _read(g, _itemsType, id);
    if (hit != null) {
      return SupplyItemPaginatedResult.fromJson(hit);
    }
    final fresh = await _inner.fetchSupplyItems(query, cancelToken: cancelToken);
    await _write(g, _itemsType, id, fresh.toJson());
    return fresh;
  }

  @override
  Future<SupplyItemOut> fetchSupplyItem(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchSupplyItem(id, cancelToken: cancelToken);
    _trackedKeys.add('$_itemType:item:$g:$id');
    final hit = await _read(g, _itemType, id);
    if (hit != null) {
      final capturedG = g;
      final capturedId = id;
      scheduleMicrotask(() => _maybeRefreshDetail(capturedG, capturedId));
      return SupplyItemOut.fromJson(hit);
    }
    final fresh = await _inner.fetchSupplyItem(id, cancelToken: cancelToken);
    await _write(g, _itemType, id, fresh.toJson());
    return fresh;
  }

  Future<void> _maybeRefreshDetail(int g, String id) async {
    try {
      final fresh = await _inner.fetchSupplyItem(id);
      await _write(g, _itemType, id, fresh.toJson());
    } catch (e) {
      printLog('[CachedSuppliesRepository] refresh detail $id failed: $e');
    }
  }

  @override
  Future<List<SupplyItemBatchOut>> fetchSupplyItemBatches(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchSupplyItemBatches(itemId, cancelToken: cancelToken);
    }
    final id = 'batches:$itemId';
    final hit = await _read(g, _batchesType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(SupplyItemBatchOut.fromJson)
            .toList(growable: false);
      }
      return const <SupplyItemBatchOut>[];
    }
    final fresh =
        await _inner.fetchSupplyItemBatches(itemId, cancelToken: cancelToken);
    await _write(
      g,
      _batchesType,
      id,
      {'items': fresh.map((b) => b.toJson()).toList(growable: false)},
    );
    return fresh;
  }

  @override
  Future<List<SupplyCategoryOut>> fetchCategories({
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchCategories(cancelToken: cancelToken);
    const id = 'all';
    final hit = await _read(g, _categoriesType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(SupplyCategoryOut.fromJson)
            .toList(growable: false);
      }
      return const <SupplyCategoryOut>[];
    }
    final fresh = await _inner.fetchCategories(cancelToken: cancelToken);
    await _write(
      g,
      _categoriesType,
      id,
      {'items': fresh.map((c) => c.toJson()).toList(growable: false)},
    );
    return fresh;
  }

  @override
  Future<SupplyStats> fetchStats({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchStats(cancelToken: cancelToken);
    const id = 'stats';
    final hit = await _read(g, _statsType, id);
    if (hit != null) {
      final capturedG = g;
      scheduleMicrotask(() => _maybeRefreshStats(capturedG));
      return SupplyStats.fromJson(hit);
    }
    final fresh = await _inner.fetchStats(cancelToken: cancelToken);
    await _write(g, _statsType, id, fresh.toJson());
    return fresh;
  }

  Future<void> _maybeRefreshStats(int g) async {
    try {
      final fresh = await _inner.fetchStats();
      await _write(g, _statsType, 'stats', fresh.toJson());
    } catch (e) {
      printLog('[CachedSuppliesRepository] refresh stats failed: $e');
    }
  }

  // Mutations bypass cache; Phase 163 will route them through the outbox.
  @override
  Future<SupplyItemOut> createSupplyItem(
    SupplyItemCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createSupplyItem(request, cancelToken: cancelToken);

  @override
  Future<SupplyItemOut> updateSupplyItem(
    String id,
    SupplyItemUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateSupplyItem(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteSupplyItem(String id, {CancelToken? cancelToken}) =>
      _inner.deleteSupplyItem(id, cancelToken: cancelToken);

  @override
  Future<SupplyItemOut> restockSupplyItem(
    String id,
    SupplyRestockRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.restockSupplyItem(id, request, cancelToken: cancelToken);

  @override
  Future<SupplyItemOut> consumeSupplyItem(
    String id,
    SupplyConsumeRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.consumeSupplyItem(id, request, cancelToken: cancelToken);

  @override
  Future<SupplyItemBatchOut> createSupplyItemBatch(
    String itemId,
    SupplyItemBatchCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createSupplyItemBatch(itemId, request, cancelToken: cancelToken);

  @override
  Future<SupplyItemBatchOut> updateSupplyItemBatch(
    String itemId,
    String batchId,
    SupplyItemBatchUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateSupplyItemBatch(
        itemId,
        batchId,
        request,
        cancelToken: cancelToken,
      );

  @override
  Future<void> deleteSupplyItemBatch(
    String itemId,
    String batchId, {
    CancelToken? cancelToken,
  }) =>
      _inner.deleteSupplyItemBatch(itemId, batchId, cancelToken: cancelToken);

  @override
  Future<SupplyCategoryOut> createCategory(
    SupplyCategoryCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createCategory(request, cancelToken: cancelToken);

  @override
  Future<SupplyCategoryOut> updateCategory(
    String id,
    SupplyCategoryUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateCategory(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) =>
      _inner.deleteCategory(id, cancelToken: cancelToken);
}
