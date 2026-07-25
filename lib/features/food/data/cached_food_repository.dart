import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/logging/logs.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../models/food_models.dart';
import 'food_repository.dart';

/// Cache-aware decorator for [FoodRepository].
///
/// Phase 162 / OFFREAD-05: Tier 1 read-only cache for `food`. Mutations
/// fall through to the inner repository.
class CachedFoodRepository implements FoodRepository {
  CachedFoodRepository({
    required FoodRepository inner,
    required this.db,
    required this.activeGroupId,
    DateTime Function()? clock,
    Duration refreshCooldown = const Duration(seconds: 5),
  })  : _inner = inner,
        _clock = clock ?? DateTime.now,
        _refreshCooldown = refreshCooldown;

  static const _itemsType = 'food_items';
  static const _itemType = 'food_item';
  static const _batchesType = 'food_batches';
  static const _categoriesType = 'food_categories';
  static const _categoryType = 'food_category';
  static const _statsType = 'food_stats';
  static const _alertsType = 'food_alerts';
  static const _expiryType = 'food_expiry';

  final FoodRepository _inner;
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
          final fresh = await _inner.fetchFoodItem(id);
          await _write(g, _itemType, id, fresh.toJson());
        }
      } catch (e) {
        printLog('[CachedFoodRepository] refresh $key failed: $e');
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
                _categoryType,
                _statsType,
                _alertsType,
                _expiryType,
              ])))
        .go();
    _trackedKeys.clear();
  }

  @override
  Future<FoodItemPaginatedResult> fetchFoodItems(
    FoodItemQuery query, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchFoodItems(query, cancelToken: cancelToken);
    }
    final params = query.toQueryParameters();
    final h = _hashParams({...params, 'cancel': cancelToken?.hashCode});
    final id = 'list:$h';
    _trackedKeys.add('$_itemsType:item:$g:$id');
    final hit = await _read(g, _itemsType, id);
    if (hit != null) return FoodItemPaginatedResult.fromJson(hit);
    final fresh = await _inner.fetchFoodItems(query, cancelToken: cancelToken);
    await _write(g, _itemsType, id, fresh.toJson());
    return fresh;
  }

  @override
  Future<FoodItemOut> fetchFoodItem(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchFoodItem(id, cancelToken: cancelToken);
    _trackedKeys.add('$_itemType:item:$g:$id');
    final hit = await _read(g, _itemType, id);
    if (hit != null) {
      final capturedG = g;
      final capturedId = id;
      scheduleMicrotask(() => _maybeRefreshDetail(capturedG, capturedId));
      return FoodItemOut.fromJson(hit);
    }
    final fresh = await _inner.fetchFoodItem(id, cancelToken: cancelToken);
    await _write(g, _itemType, id, fresh.toJson());
    return fresh;
  }

  Future<void> _maybeRefreshDetail(int g, String id) async {
    try {
      final fresh = await _inner.fetchFoodItem(id);
      await _write(g, _itemType, id, fresh.toJson());
    } catch (e) {
      printLog('[CachedFoodRepository] refresh detail $id failed: $e');
    }
  }

  @override
  Future<List<FoodItemBatchOut>> fetchBatches(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchBatches(itemId, cancelToken: cancelToken);
    final id = 'batches:$itemId';
    final hit = await _read(g, _batchesType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(FoodItemBatchOut.fromJson)
            .toList(growable: false);
      }
      return const <FoodItemBatchOut>[];
    }
    final fresh = await _inner.fetchBatches(itemId, cancelToken: cancelToken);
    await _write(
      g,
      _batchesType,
      id,
      {'items': fresh.map((b) => b.toJson()).toList(growable: false)},
    );
    return fresh;
  }

  @override
  Future<List<FoodCategoryOut>> fetchCategories({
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
            .map(FoodCategoryOut.fromJson)
            .toList(growable: false);
      }
      return const <FoodCategoryOut>[];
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
  Future<FoodCategoryOut> fetchCategory(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchCategory(id, cancelToken: cancelToken);
    _trackedKeys.add('$_categoryType:item:$g:$id');
    final hit = await _read(g, _categoryType, id);
    if (hit != null) {
      return FoodCategoryOut.fromJson(hit);
    }
    final fresh = await _inner.fetchCategory(id, cancelToken: cancelToken);
    await _write(g, _categoryType, id, fresh.toJson());
    return fresh;
  }

  @override
  Future<FoodStats> fetchStats({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchStats(cancelToken: cancelToken);
    const id = 'stats';
    final hit = await _read(g, _statsType, id);
    if (hit != null) {
      final capturedG = g;
      scheduleMicrotask(() => _maybeRefreshStats(capturedG));
      return FoodStats.fromJson(hit);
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
      printLog('[CachedFoodRepository] refresh stats failed: $e');
    }
  }

  @override
  Future<List<FoodWarningOut>> fetchSafetyAlerts({
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchSafetyAlerts(cancelToken: cancelToken);
    const id = 'alerts';
    final hit = await _read(g, _alertsType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(FoodWarningOut.fromJson)
            .toList(growable: false);
      }
      return const <FoodWarningOut>[];
    }
    final fresh = await _inner.fetchSafetyAlerts(cancelToken: cancelToken);
    await _write(
      g,
      _alertsType,
      id,
      {'items': fresh.map((a) => a.toJson()).toList(growable: false)},
    );
    return fresh;
  }

  @override
  Future<FoodExpiryStats> fetchExpiryStats({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchExpiryStats(cancelToken: cancelToken);
    const id = 'expiry';
    final hit = await _read(g, _expiryType, id);
    if (hit != null) {
      final capturedG = g;
      scheduleMicrotask(() => _maybeRefreshExpiry(capturedG));
      return FoodExpiryStats.fromJson(hit);
    }
    final fresh = await _inner.fetchExpiryStats(cancelToken: cancelToken);
    await _write(g, _expiryType, id, fresh.toJson());
    return fresh;
  }

  Future<void> _maybeRefreshExpiry(int g) async {
    try {
      final fresh = await _inner.fetchExpiryStats();
      await _write(g, _expiryType, 'expiry', fresh.toJson());
    } catch (e) {
      printLog('[CachedFoodRepository] refresh expiry failed: $e');
    }
  }

  // Mutations bypass cache; Phase 163 will route them through the outbox.
  @override
  Future<FoodItemOut> createFoodItem(
    FoodItemCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createFoodItem(request, cancelToken: cancelToken);

  @override
  Future<FoodItemOut> updateFoodItem(
    String id,
    FoodItemUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateFoodItem(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteFoodItem(String id, {CancelToken? cancelToken}) =>
      _inner.deleteFoodItem(id, cancelToken: cancelToken);

  @override
  Future<FoodItemOut> consumeFoodItem(
    String id,
    ConsumeRequest request, {
    CancelToken? cancelToken,
  }) =>
      _inner.consumeFoodItem(id, request, cancelToken: cancelToken);

  @override
  Future<FoodItemOut> markConsumed(
    String id, {
    CancelToken? cancelToken,
  }) =>
      _inner.markConsumed(id, cancelToken: cancelToken);

  @override
  Future<FoodItemBatchOut> createBatch(
    String itemId,
    FoodItemBatchCreate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.createBatch(itemId, request, cancelToken: cancelToken);

  @override
  Future<FoodItemBatchOut> updateBatch(
    String itemId,
    String batchId,
    FoodItemBatchUpdate request, {
    CancelToken? cancelToken,
  }) =>
      _inner.updateBatch(itemId, batchId, request, cancelToken: cancelToken);

  @override
  Future<void> deleteBatch(
    String itemId,
    String batchId, {
    CancelToken? cancelToken,
  }) =>
      _inner.deleteBatch(itemId, batchId, cancelToken: cancelToken);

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
  Future<List<FoodWarningOut>> checkWarnings({CancelToken? cancelToken}) =>
      _inner.checkWarnings(cancelToken: cancelToken);

  @override
  Future<List<LocationCount>> fetchItemsByLocation({CancelToken? cancelToken}) =>
      _inner.fetchItemsByLocation(cancelToken: cancelToken);

  @override
  Future<FoodAuditLogPaginatedResult> fetchAuditLog(
    FoodAuditLogQuery query, {
    CancelToken? cancelToken,
  }) =>
      _inner.fetchAuditLog(query, cancelToken: cancelToken);

  @override
  Future<FoodBarcodeResult> lookupBarcode(
    String barcode, {
    CancelToken? cancelToken,
  }) =>
      _inner.lookupBarcode(barcode, cancelToken: cancelToken);
}
