import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../models/supplies_models.dart';
import 'supplies_repository.dart';

/// Cache-aware decorator for [SuppliesRepository].
///
/// Phase 162 / OFFREAD-05: read cache for `supplies` so the module can be
/// browsed offline. Reads are **network-first**: the old cache-first reads
/// returned the previous snapshot after every write (new category, restock,
/// batch edit…) because the fresh response only reached the cache. The cache
/// is served when the device is known to be offline, or as a fallback when
/// the request fails without a usable response (no connection, timeout,
/// 5xx). Auth/permission/404/validation errors always surface.
///
/// Mutations go straight to the network (supplies has no outbox).
class CachedSuppliesRepository implements SuppliesRepository {
  CachedSuppliesRepository({
    required SuppliesRepository inner,
    required this.db,
    required this.activeGroupId,
    bool Function()? isOnline,
    DateTime Function()? clock,
    Duration refreshCooldown = const Duration(seconds: 5),
  }) : _inner = inner,
       _isOnline = isOnline ?? _alwaysOnline,
       _clock = clock ?? DateTime.now,
       _refreshCooldown = refreshCooldown;

  static bool _alwaysOnline() => true;

  static const _itemsType = 'supplies_items';
  static const _itemType = 'supplies_item';
  static const _batchesType = 'supplies_batches';
  static const _categoriesType = 'supplies_categories';
  static const _statsType = 'supplies_stats';

  final SuppliesRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final bool Function() _isOnline;
  final DateTime Function() _clock;
  final Duration _refreshCooldown;

  final Set<String> _trackedDetailIds = <String>{};
  DateTime? _lastRefreshAt;

  int? _gid() => activeGroupId();

  /// Stable cache key for a list query. Nothing request-scoped (the cancel
  /// token used to be part of it) or every call wrote a new, never-read row.
  static String listKey(SupplyItemQuery query) {
    final params = query.toQueryParameters();
    final keys = params.keys.toList()..sort();
    return 'list:${keys.map((k) => '$k=${params[k]}').join('&')}';
  }

  Future<Map<String, dynamic>?> _read(int g, String type, String id) async {
    final row =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(g))
              ..where((t) => t.entityType.equals(type))
              ..where((t) => t.entityId.equals(id)))
            .getSingleOrNull();
    if (row == null) return null;
    final v = jsonDecode(row.payloadJson);
    return v is Map<String, dynamic> ? v : null;
  }

  /// Writes only while [g] is still the active group, so a collection switch
  /// mid-request does not file one group's data under the other. Cache
  /// failures never fail the read.
  Future<void> _write(
    int g,
    String type,
    String id,
    Map<String, dynamic> payload,
  ) async {
    if (_gid() != g) return;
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
      printLog('[CachedSuppliesRepository] cache write $type failed: $e');
    }
  }

  static Map<String, dynamic> _wrapList<T>(
    List<T> values,
    Map<String, dynamic> Function(T) encode,
  ) => {'items': values.map(encode).toList(growable: false)};

  static List<T>? _unwrapList<T>(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) decode,
  ) {
    final items = json['items'];
    if (items is! List) return null;
    return items
        .whereType<Map<String, dynamic>>()
        .map(decode)
        .toList(growable: false);
  }

  /// True when [error] means "no usable response from the server", i.e. the
  /// cached copy is the best available answer.
  static bool canServeCache(Object error) {
    if (error is NetworkException || error is ServerException) return true;
    if (error is DioException) {
      if (error.type == DioExceptionType.cancel) return false;
      final status = error.response?.statusCode;
      return status == null || status >= 500;
    }
    return false;
  }

  Future<T> _networkFirst<T>({
    required int g,
    required String type,
    required String id,
    required Future<T> Function() fetch,
    required Map<String, dynamic> Function(T value) encode,
    required T? Function(Map<String, dynamic> json) decode,
  }) async {
    if (!_isOnline()) {
      final cached = await _decodeCached(g, type, id, decode);
      if (cached != null) return cached;
    }
    try {
      final fresh = await fetch();
      await _write(g, type, id, encode(fresh));
      return fresh;
    } catch (error, stackTrace) {
      if (!canServeCache(error)) rethrow;
      final cached = await _decodeCached(g, type, id, decode);
      if (cached != null) {
        printLog(
          '[CachedSuppliesRepository] $type read failed, serving cache: '
          '$error',
        );
        return cached;
      }
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  Future<T?> _decodeCached<T>(
    int g,
    String type,
    String id,
    T? Function(Map<String, dynamic> json) decode,
  ) async {
    try {
      final hit = await _read(g, type, id);
      return hit == null ? null : decode(hit);
    } catch (e) {
      // A row written by an older app version may no longer decode.
      printLog('[CachedSuppliesRepository] cached $type unreadable: $e');
      return null;
    }
  }

  /// Re-fetches item details read this session (called on reconnect) so a
  /// later offline read shows current data.
  Future<void> refreshTrackedKeys() async {
    final now = _clock();
    final last = _lastRefreshAt;
    if (last != null && now.difference(last) < _refreshCooldown) return;
    _lastRefreshAt = now;
    for (final id in _trackedDetailIds.toList(growable: false)) {
      final g = _gid();
      if (g == null) return;
      try {
        final fresh = await _inner.fetchSupplyItem(id);
        await _write(g, _itemType, id, fresh.toJson());
      } catch (e) {
        printLog('[CachedSuppliesRepository] refresh $id failed: $e');
      }
    }
  }

  Future<void> invalidateAll() async {
    final g = _gid();
    if (g == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where(
            (t) => t.entityType.isIn([
              _itemsType,
              _itemType,
              _batchesType,
              _categoriesType,
              _statsType,
            ]),
          ))
        .go();
    _trackedDetailIds.clear();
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
    return _networkFirst(
      g: g,
      type: _itemsType,
      id: listKey(query),
      fetch: () => _inner.fetchSupplyItems(query, cancelToken: cancelToken),
      encode: (value) => value.toJson(),
      decode: SupplyItemPaginatedResult.fromJson,
    );
  }

  @override
  Future<SupplyItemOut> fetchSupplyItem(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchSupplyItem(id, cancelToken: cancelToken);
    _trackedDetailIds.add(id);
    return _networkFirst(
      g: g,
      type: _itemType,
      id: id,
      fetch: () => _inner.fetchSupplyItem(id, cancelToken: cancelToken),
      encode: (value) => value.toJson(),
      decode: SupplyItemOut.fromJson,
    );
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
    return _networkFirst(
      g: g,
      type: _batchesType,
      id: 'batches:$itemId',
      fetch: () =>
          _inner.fetchSupplyItemBatches(itemId, cancelToken: cancelToken),
      encode: (value) => _wrapList(value, (b) => b.toJson()),
      decode: (json) => _unwrapList(json, SupplyItemBatchOut.fromJson),
    );
  }

  @override
  Future<List<SupplyCategoryOut>> fetchCategories({
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchCategories(cancelToken: cancelToken);
    return _networkFirst(
      g: g,
      type: _categoriesType,
      id: 'all',
      fetch: () => _inner.fetchCategories(cancelToken: cancelToken),
      encode: (value) => _wrapList(value, (c) => c.toJson()),
      decode: (json) => _unwrapList(json, SupplyCategoryOut.fromJson),
    );
  }

  @override
  Future<SupplyStats> fetchStats({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchStats(cancelToken: cancelToken);
    return _networkFirst(
      g: g,
      type: _statsType,
      id: 'stats',
      fetch: () => _inner.fetchStats(cancelToken: cancelToken),
      encode: (value) => value.toJson(),
      decode: SupplyStats.fromJson,
    );
  }

  // Mutations bypass cache; Phase 163 will route them through the outbox.
  @override
  Future<SupplyItemOut> createSupplyItem(
    SupplyItemCreate request, {
    CancelToken? cancelToken,
  }) => _inner.createSupplyItem(request, cancelToken: cancelToken);

  @override
  Future<SupplyItemOut> updateSupplyItem(
    String id,
    SupplyItemUpdate request, {
    CancelToken? cancelToken,
  }) => _inner.updateSupplyItem(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteSupplyItem(String id, {CancelToken? cancelToken}) =>
      _inner.deleteSupplyItem(id, cancelToken: cancelToken);

  @override
  Future<SupplyItemOut> restockSupplyItem(
    String id,
    SupplyRestockRequest request, {
    CancelToken? cancelToken,
  }) => _inner.restockSupplyItem(id, request, cancelToken: cancelToken);

  @override
  Future<SupplyItemOut> consumeSupplyItem(
    String id,
    SupplyConsumeRequest request, {
    CancelToken? cancelToken,
  }) => _inner.consumeSupplyItem(id, request, cancelToken: cancelToken);

  @override
  Future<SupplyItemBatchOut> createSupplyItemBatch(
    String itemId,
    SupplyItemBatchCreate request, {
    CancelToken? cancelToken,
  }) => _inner.createSupplyItemBatch(itemId, request, cancelToken: cancelToken);

  @override
  Future<SupplyItemBatchOut> updateSupplyItemBatch(
    String itemId,
    String batchId,
    SupplyItemBatchUpdate request, {
    CancelToken? cancelToken,
  }) => _inner.updateSupplyItemBatch(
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
  }) => _inner.deleteSupplyItemBatch(itemId, batchId, cancelToken: cancelToken);

  @override
  Future<SupplyCategoryOut> createCategory(
    SupplyCategoryCreate request, {
    CancelToken? cancelToken,
  }) => _inner.createCategory(request, cancelToken: cancelToken);

  @override
  Future<SupplyCategoryOut> updateCategory(
    String id,
    SupplyCategoryUpdate request, {
    CancelToken? cancelToken,
  }) => _inner.updateCategory(id, request, cancelToken: cancelToken);

  @override
  Future<void> deleteCategory(String id, {CancelToken? cancelToken}) =>
      _inner.deleteCategory(id, cancelToken: cancelToken);
}
