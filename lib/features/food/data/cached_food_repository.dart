import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../../../core/utils/calendar_days.dart';
import '../models/food_models.dart';
import 'food_repository.dart';

/// Cache-aware decorator for [FoodRepository].
///
/// Phase 162 / OFFREAD-05: read cache for `food` so the module can be browsed
/// offline. Reads are **network-first**: a cache-first read made every
/// reload after a write (add batch, consume, create category…) return the
/// previous snapshot, because the fresh response only landed in the cache.
/// The cache is served when the device is known to be offline, or as a
/// fallback when the request fails without a usable response (no
/// connection, timeout, 5xx). Auth/permission/404/validation errors always
/// surface.
///
/// Mutations go to the network (food has no outbox); successful writes are
/// mirrored into the cache so an offline read afterwards is not stale.
class CachedFoodRepository implements FoodRepository {
  CachedFoodRepository({
    required FoodRepository inner,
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

  static const _itemsType = 'food_items';
  static const _itemType = 'food_item';
  static const _batchesType = 'food_batches';
  static const _categoriesType = 'food_categories';
  static const _categoryType = 'food_category';
  static const _statsType = 'food_stats';
  static const _alertsType = 'food_alerts';
  static const _expiryType = 'food_expiry';
  static const _byLocationType = 'food_by_location';

  static const _allTypes = <String>[
    _itemsType,
    _itemType,
    _batchesType,
    _categoriesType,
    _categoryType,
    _statsType,
    _alertsType,
    _expiryType,
    _byLocationType,
  ];

  final FoodRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final bool Function() _isOnline;
  final DateTime Function() _clock;
  final Duration _refreshCooldown;

  final Set<String> _trackedDetailIds = <String>{};
  DateTime? _lastRefreshAt;

  int? _gid() => activeGroupId();

  /// Stable cache key for a list query. The page window is part of the key;
  /// nothing request-scoped (cancel token) is, or every call wrote a new row.
  static String listKey(FoodItemQuery query) {
    final params = query.toQueryParameters();
    final keys = params.keys.toList()..sort();
    return 'list:${keys.map((k) => '$k=${params[k]}').join('&')}';
  }

  // ─── Cache primitives ────────────────────────────────────────────────────────

  Future<Map<String, dynamic>?> _read(int g, String type, String id) async {
    final row =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(g))
              ..where((t) => t.entityType.equals(type))
              ..where((t) => t.entityId.equals(id))
              ..where((t) => t.deleted.equals(0)))
            .getSingleOrNull();
    if (row == null) return null;
    try {
      final v = jsonDecode(row.payloadJson);
      return v is Map<String, dynamic> ? v : null;
    } catch (_) {
      return null;
    }
  }

  Future<void> _write(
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

  Future<void> _remove(int g, String type, String id) async {
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where((t) => t.entityType.equals(type))
          ..where((t) => t.entityId.equals(id)))
        .go();
  }

  /// Writes [payload] only if the active group is still [g] — a collection
  /// switch mid-request must not file one group's data under the other.
  Future<void> _safeWrite(
    int g,
    String type,
    String id,
    Map<String, dynamic> payload,
  ) async {
    if (_gid() != g) return;
    try {
      await _write(g, type, id, payload);
    } catch (e) {
      printLog('[CachedFoodRepository] cache write $type failed: $e');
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
    Future<T?> Function()? offlineFallback,
  }) async {
    if (!_isOnline()) {
      final cached = await _decodeCached(g, type, id, decode);
      if (cached != null) return cached;
      final local = await offlineFallback?.call();
      if (local != null) return local;
    }

    try {
      final fresh = await fetch();
      await _safeWrite(g, type, id, encode(fresh));
      return fresh;
    } catch (error, stackTrace) {
      if (!canServeCache(error)) rethrow;
      final cached =
          await _decodeCached(g, type, id, decode) ??
          await offlineFallback?.call();
      if (cached != null) {
        printLog(
          '[CachedFoodRepository] $type read failed, serving cache: $error',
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
      printLog('[CachedFoodRepository] cached $type unreadable: $e');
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
        final fresh = await _inner.fetchFoodItem(id);
        await _safeWrite(g, _itemType, id, fresh.toJson());
      } catch (e) {
        printLog('[CachedFoodRepository] refresh $id failed: $e');
      }
    }
  }

  Future<void> invalidateAll() async {
    final g = _gid();
    if (g == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where((t) => t.entityType.isIn(_allTypes)))
        .go();
    _trackedDetailIds.clear();
  }

  // ─── Reads ───────────────────────────────────────────────────────────────────

  @override
  Future<FoodItemPaginatedResult> fetchFoodItems(
    FoodItemQuery query, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchFoodItems(query, cancelToken: cancelToken);
    }
    return _networkFirst(
      g: g,
      type: _itemsType,
      id: listKey(query),
      fetch: () => _inner.fetchFoodItems(query, cancelToken: cancelToken),
      encode: (value) => value.toJson(),
      decode: FoodItemPaginatedResult.fromJson,
      offlineFallback: () => _searchFoodItems(g, query),
    );
  }

  @override
  Future<FoodItemOut> fetchFoodItem(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchFoodItem(id, cancelToken: cancelToken);
    _trackedDetailIds.add(id);
    return _networkFirst(
      g: g,
      type: _itemType,
      id: id,
      fetch: () => _inner.fetchFoodItem(id, cancelToken: cancelToken),
      encode: (value) => value.toJson(),
      decode: FoodItemOut.fromJson,
    );
  }

  @override
  Future<List<FoodItemBatchOut>> fetchBatches(
    String itemId, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchBatches(itemId, cancelToken: cancelToken);
    return _networkFirst(
      g: g,
      type: _batchesType,
      id: 'batches:$itemId',
      fetch: () => _inner.fetchBatches(itemId, cancelToken: cancelToken),
      encode: (value) => _wrapList(value, (b) => b.toJson()),
      decode: (json) => _unwrapList(json, FoodItemBatchOut.fromJson),
    );
  }

  @override
  Future<List<FoodCategoryOut>> fetchCategories({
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
      decode: (json) => _unwrapList(json, FoodCategoryOut.fromJson),
    );
  }

  @override
  Future<FoodCategoryOut> fetchCategory(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchCategory(id, cancelToken: cancelToken);
    return _networkFirst(
      g: g,
      type: _categoryType,
      id: id,
      fetch: () => _inner.fetchCategory(id, cancelToken: cancelToken),
      encode: (value) => value.toJson(),
      decode: FoodCategoryOut.fromJson,
    );
  }

  @override
  Future<FoodStats> fetchStats({int? days, CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchStats(days: days, cancelToken: cancelToken);
    }
    return _networkFirst(
      g: g,
      type: _statsType,
      id: days == null ? 'stats' : 'stats:$days',
      fetch: () => _inner.fetchStats(days: days, cancelToken: cancelToken),
      encode: (value) => value.toJson(),
      decode: FoodStats.fromJson,
    );
  }

  @override
  Future<List<FoodWarningOut>> fetchSafetyAlerts({
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.fetchSafetyAlerts(cancelToken: cancelToken);
    return _networkFirst(
      g: g,
      type: _alertsType,
      id: 'alerts',
      fetch: () => _inner.fetchSafetyAlerts(cancelToken: cancelToken),
      encode: (value) => _wrapList(value, (a) => a.toJson()),
      decode: (json) => _unwrapList(json, FoodWarningOut.fromJson),
    );
  }

  @override
  Future<FoodExpiryStats> fetchExpiryStats({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchExpiryStats(cancelToken: cancelToken);
    return _networkFirst(
      g: g,
      type: _expiryType,
      id: 'expiry',
      fetch: () => _inner.fetchExpiryStats(cancelToken: cancelToken),
      encode: (value) => value.toJson(),
      decode: FoodExpiryStats.fromJson,
    );
  }

  @override
  Future<List<LocationCount>> fetchItemsByLocation({
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchItemsByLocation(cancelToken: cancelToken);
    }
    return _networkFirst(
      g: g,
      type: _byLocationType,
      id: 'all',
      fetch: () => _inner.fetchItemsByLocation(cancelToken: cancelToken),
      encode: (value) => _wrapList(value, (c) => c.toJson()),
      decode: (json) => _unwrapList(json, LocationCount.fromJson),
    );
  }

  // ─── Offline list search ─────────────────────────────────────────────────────

  /// Answers [query] from every cached item (list pages + details), mirroring
  /// the server's filter semantics. Null when nothing is cached.
  Future<FoodItemPaginatedResult?> _searchFoodItems(
    int groupId,
    FoodItemQuery query,
  ) async {
    final rows =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.entityType.isIn([_itemsType, _itemType]))
              ..where((t) => t.deleted.equals(0)))
            .get();
    if (rows.isEmpty) return null;

    // Newest row wins for an id that appears in several payloads.
    rows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    final seen = <String>{};
    final byId = <String, ({FoodItemOut item, Map<String, dynamic> raw})>{};
    for (final row in rows) {
      Object? decoded;
      try {
        decoded = jsonDecode(row.payloadJson);
      } catch (_) {
        continue;
      }
      final values = decoded is Map && decoded['items'] is List
          ? decoded['items'] as List
          : decoded is Map && decoded['id'] != null
          ? [decoded]
          : const <Object>[];
      for (final value in values) {
        if (value is! Map) continue;
        final id = value['id']?.toString();
        if (id == null || !seen.add(id)) continue;
        if (_isDeletedPayload(value)) continue;
        final raw = Map<String, dynamic>.from(value);
        try {
          final parsed = FoodItemOut.fromJson(raw);
          byId[parsed.id] = (item: parsed, raw: raw);
        } catch (_) {
          // Skip incomplete rows from older cache payloads.
        }
      }
    }

    final filtered = byId.values
        .where((candidate) => _matchesFoodItem(candidate, query))
        .map((candidate) => candidate.item)
        .toList();
    _sortLikeServer(filtered, query.sort, query.order);
    final offset = (query.offset ?? 0).clamp(0, filtered.length).toInt();
    final requestedLimit = query.limit;
    final end = requestedLimit == null
        ? filtered.length
        : (offset + requestedLimit).clamp(offset, filtered.length).toInt();
    return FoodItemPaginatedResult(
      items: filtered.sublist(offset, end),
      total: filtered.length,
    );
  }

  /// Offline mirror of the server sort (`-` prefix or [order] = desc;
  /// createdAt defaults to newest first). Missing values sort last.
  static void _sortLikeServer(
    List<FoodItemOut> items,
    String? sort,
    String? order,
  ) {
    final key = (sort ?? '').replaceFirst('-', '');
    var desc = sort?.startsWith('-') ?? false;
    if (order == 'asc' || order == 'desc') {
      desc = order == 'desc';
    } else if (key == FoodItemQuery.sortByCreatedAt && sort == key) {
      desc = true;
    }
    Comparable<Object>? valueOf(FoodItemOut item) =>
        switch (key) {
              FoodItemQuery.sortByCreatedAt => item.createdAt,
              FoodItemQuery.sortByExpiryDate => item.expiryDate,
              'quantity' => item.quantity,
              'price' => item.price,
              'category' => item.category?.name.toLowerCase(),
              'location' => item.location?.name.toLowerCase(),
              _ => item.name.toLowerCase(),
            }
            as Comparable<Object>?;
    items.sort((a, b) {
      final x = valueOf(a);
      final y = valueOf(b);
      final cmp = x == null || y == null
          ? (x == null ? 1 : 0) - (y == null ? 1 : 0)
          : (desc ? y.compareTo(x) : x.compareTo(y));
      return cmp != 0 ? cmp : a.id.compareTo(b.id);
    });
  }

  bool _matchesFoodItem(
    ({FoodItemOut item, Map<String, dynamic> raw}) candidate,
    FoodItemQuery query,
  ) {
    final item = candidate.item;
    final raw = candidate.raw;

    final name = query.name?.trim().toLowerCase() ?? '';
    if (name.isNotEmpty && !item.name.toLowerCase().contains(name)) {
      return false;
    }
    // Server `q` covers name, description and notes; offline also matches
    // barcode, category and location so a cached item stays findable.
    final term = query.q?.trim().toLowerCase() ?? '';
    if (term.isNotEmpty) {
      final searchable = <String?>[
        item.name,
        item.description,
        item.notes,
        item.barcode,
        item.category?.name,
        item.location?.name,
      ].map((value) => value?.toLowerCase() ?? '').join(' ');
      if (!searchable.contains(term)) return false;
    }

    if (query.categoryId != null && query.categoryId!.isNotEmpty) {
      final categoryId =
          item.category?.id ??
          (raw['category'] is Map
              ? raw['category']['id']?.toString()
              : raw['categoryId']?.toString());
      if (categoryId != query.categoryId) return false;
    }
    if (query.locationId != null && query.locationId!.isNotEmpty) {
      final locationId =
          item.location?.id ??
          (raw['location'] is Map
              ? raw['location']['id']?.toString()
              : raw['locationId']?.toString());
      if (query.locationId == kFoodNoLocationId
          ? locationId != null && locationId.isNotEmpty
          : locationId != query.locationId) {
        return false;
      }
    }
    // Server: fully consumed items are hidden unless asked for.
    if (query.includeConsumed != true &&
        item.batches.isNotEmpty &&
        item.batches.every((batch) => batch.consumedAt != null)) {
      return false;
    }

    final expiry = _expiryFor(item);
    // Calendar days, so DST and the time of day cannot move an item across
    // the boundary. The expiry day itself counts as expired (server: <= today).
    final days = expiry == null ? null : daysUntilExpiry(expiry, _clock());
    if (query.expired == true && !(days != null && days <= 0)) return false;
    // Server: expires tomorrow or earlier, already-expired included.
    if (query.expiringSoon == true && !(days != null && days <= 1)) {
      return false;
    }
    // Server: (today, today+N] — an item expiring today counts as expired.
    final within = query.expiresWithinDays;
    if (within != null &&
        within >= 0 &&
        !(days != null && days >= 1 && days <= within)) {
      return false;
    }
    if (query.lowStock == true &&
        !(item.lowStockThreshold > 0 &&
            item.quantity <= item.lowStockThreshold)) {
      return false;
    }
    return true;
  }

  DateTime? _expiryFor(FoodItemOut item) {
    final direct = item.expiryDate;
    if (direct != null) return direct;
    final dates = item.batches
        .where((batch) => batch.consumedAt == null && batch.expiryDate != null)
        .map((batch) => batch.expiryDate!)
        .toList(growable: false);
    if (dates.isEmpty) return null;
    dates.sort();
    return dates.first;
  }

  bool _isDeletedPayload(Object value) {
    if (value is! Map) return false;
    final deleted = value['deleted'] ?? value['isDeleted'];
    final deletedAt = value['deletedAt'];
    return deleted == true ||
        deleted == 1 ||
        deleted == '1' ||
        deleted == 'true' ||
        (deletedAt is String ? deletedAt.trim().isNotEmpty : deletedAt != null);
  }

  // ─── Write-through after successful mutations ───────────────────────────────

  Future<void> _cacheItem(int? g, FoodItemOut item) async {
    if (g == null) return;
    await _safeWrite(g, _itemType, item.id, item.toJson());
  }

  /// Drops [id] from every cached list page and its detail/batch rows, so
  /// an offline read after a delete does not resurrect the item.
  Future<void> _purgeItem(int? g, String id) async {
    if (g == null || _gid() != g) return;
    try {
      await _remove(g, _itemType, id);
      await _remove(g, _batchesType, 'batches:$id');
      final rows =
          await (db.select(db.cachedEntities)
                ..where((t) => t.groupId.equals(g))
                ..where((t) => t.entityType.equals(_itemsType)))
              .get();
      for (final row in rows) {
        final decoded = jsonDecode(row.payloadJson);
        if (decoded is! Map<String, dynamic> || decoded['items'] is! List) {
          continue;
        }
        final items = decoded['items'] as List;
        final kept = items
            .where((value) => !(value is Map && value['id'] == id))
            .toList(growable: false);
        if (kept.length == items.length) continue;
        final total = decoded['total'];
        await _write(g, _itemsType, row.entityId, {
          ...decoded,
          'items': kept,
          if (total is int) 'total': total > 0 ? total - 1 : 0,
        });
      }
    } catch (e) {
      printLog('[CachedFoodRepository] purge $id failed: $e');
    }
  }

  // ─── Mutations ───────────────────────────────────────────────────────────────

  @override
  Future<FoodItemOut> createFoodItem(
    FoodItemCreate request, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final created = await _inner.createFoodItem(
      request,
      cancelToken: cancelToken,
    );
    await _cacheItem(g, created);
    return created;
  }

  @override
  Future<FoodItemOut> updateFoodItem(
    String id,
    FoodItemUpdate request, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final updated = await _inner.updateFoodItem(
      id,
      request,
      cancelToken: cancelToken,
    );
    await _cacheItem(g, updated);
    return updated;
  }

  @override
  Future<void> deleteFoodItem(String id, {CancelToken? cancelToken}) async {
    final g = _gid();
    await _inner.deleteFoodItem(id, cancelToken: cancelToken);
    await _purgeItem(g, id);
  }

  @override
  Future<FoodItemOut> consumeFoodItem(
    String id,
    ConsumeRequest request, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final updated = await _inner.consumeFoodItem(
      id,
      request,
      cancelToken: cancelToken,
    );
    await _cacheItem(g, updated);
    return updated;
  }

  @override
  Future<FoodItemOut> markConsumed(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final updated = await _inner.markConsumed(id, cancelToken: cancelToken);
    await _cacheItem(g, updated);
    return updated;
  }

  @override
  Future<FoodItemBatchOut> createBatch(
    String itemId,
    FoodItemBatchCreate request, {
    CancelToken? cancelToken,
  }) => _inner.createBatch(itemId, request, cancelToken: cancelToken);

  @override
  Future<FoodItemBatchOut> updateBatch(
    String itemId,
    String batchId,
    FoodItemBatchUpdate request, {
    CancelToken? cancelToken,
  }) => _inner.updateBatch(itemId, batchId, request, cancelToken: cancelToken);

  @override
  Future<void> deleteBatch(
    String itemId,
    String batchId, {
    CancelToken? cancelToken,
  }) => _inner.deleteBatch(itemId, batchId, cancelToken: cancelToken);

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
  Future<List<FoodWarningOut>> checkWarnings({CancelToken? cancelToken}) =>
      _inner.checkWarnings(cancelToken: cancelToken);

  @override
  Future<FoodAuditLogPaginatedResult> fetchAuditLog(
    FoodAuditLogQuery query, {
    CancelToken? cancelToken,
  }) => _inner.fetchAuditLog(query, cancelToken: cancelToken);

  @override
  Future<List<FoodPriceHistoryOut>> fetchPriceHistory(
    String itemId, {
    CancelToken? cancelToken,
  }) => _inner.fetchPriceHistory(itemId, cancelToken: cancelToken);

  @override
  Future<FoodBarcodeResult> lookupBarcode(
    String barcode, {
    CancelToken? cancelToken,
  }) => _inner.lookupBarcode(barcode, cancelToken: cancelToken);
}
