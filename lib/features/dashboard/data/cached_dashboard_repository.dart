import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../models/dashboard_models.dart';
import 'dashboard_repository.dart';

/// Cache-aware decorator for [DashboardRepository].
///
/// Phase 162 / OFFREAD-06: dashboard reads are cached so the user can
/// browse the last-cached result offline. Each cached row carries an
/// `updated_at` timestamp; the dashboard screen renders a
/// `CachedStalenessPill` based on it.
///
/// Reads are **network-first**: the dashboard is a live summary, and a
/// cache-first read made every refresh (pull-to-refresh, the post-save
/// refresh, WebSocket-driven reloads) show the previous snapshot while the
/// fresh one only landed in the cache. The cache is served when the device
/// is known to be offline, or as a fallback when the request fails.
class CachedDashboardRepository implements DashboardRepository {
  CachedDashboardRepository({
    required DashboardRepository inner,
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

  static const statsType = 'dashboard_stats';
  static const recentType = 'dashboard_recent';
  static const alertsType = 'dashboard_alerts';

  static const _statsId = 'stats';
  static const _recentId = 'recent';
  static const _alertsId = 'alerts';

  final DashboardRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final bool Function() _isOnline;
  final DateTime Function() _clock;
  final Duration _refreshCooldown;

  final Set<String> _trackedKeys = <String>{};
  DateTime? _lastRefreshAt;

  int? _gid() => activeGroupId();

  Future<Map<String, dynamic>?> _read(int g, String type, String id) async {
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

  /// Network-first read shared by every cached method.
  ///
  /// - Offline with a cache row → the cached value, no request.
  /// - Otherwise → the network; on success the payload is cached for the
  ///   group captured **before** the request (a group switch mid-flight
  ///   must not file one group's data under the other).
  /// - Network / 5xx failure with a cache row → the cached value; any other
  ///   error (cancellation, 401/403/404) propagates.
  Future<T> _networkFirst<T>({
    required int g,
    required String type,
    required String id,
    required Future<T> Function() fetch,
    required Map<String, dynamic> Function(T value) encode,
    required T? Function(Map<String, dynamic> json) decode,
  }) async {
    _trackedKeys.add('$type:item:$g:$id');

    if (!_isOnline()) {
      final cached = await _decodeCached(g, type, id, decode);
      if (cached != null) return cached;
    }

    try {
      final fresh = await fetch();
      if (_gid() == g) {
        try {
          await _write(g, type, id, encode(fresh));
        } catch (e) {
          printLog('[CachedDashboardRepository] cache write $type failed: $e');
        }
      }
      return fresh;
    } catch (error, stackTrace) {
      // Only transport/server failures fall back: an auth or permission
      // error must surface rather than show data the user may no longer
      // be allowed to see. Cancellation is never a failure.
      if (error is! NetworkException && error is! ServerException) rethrow;
      final cached = await _decodeCached(g, type, id, decode);
      if (cached != null) {
        printLog(
          '[CachedDashboardRepository] $type network read failed, '
          'serving cache: $error',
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
      printLog('[CachedDashboardRepository] cached $type unreadable: $e');
      return null;
    }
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
        if (key.startsWith('$statsType:item:$g:')) {
          final fresh = await _inner.fetchStatistics();
          if (_gid() != g) continue;
          await _write(g, statsType, _statsId, fresh.toJson());
        } else if (key.startsWith('$recentType:item:$g:')) {
          final fresh = await _inner.fetchRecentItems();
          if (_gid() != g) continue;
          await _write(g, recentType, _recentId, fresh.toJson());
        } else if (key.startsWith('$alertsType:item:$g:')) {
          final fresh = await _inner.fetchMaintenanceAlerts(
            limit: DashboardRepository.maxMaintenanceAlerts,
          );
          if (_gid() != g) continue;
          await _write(g, alertsType, _alertsId, _encodeAlerts(fresh));
        }
      } catch (e) {
        printLog('[CachedDashboardRepository] refresh $key failed: $e');
      }
    }
  }

  Future<DateTime?> lastFetchedAtFor(String type, String entityId) async {
    final g = _gid();
    if (g == null) return null;
    final row =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(g))
              ..where((t) => t.entityType.equals(type))
              ..where((t) => t.entityId.equals(entityId)))
            .getSingleOrNull();
    if (row == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(row.updatedAt, isUtc: true);
  }

  Future<void> invalidateAll() async {
    final g = _gid();
    if (g == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where(
            (t) => t.entityType.isIn([statsType, recentType, alertsType]),
          ))
        .go();
    _trackedKeys.clear();
  }

  @override
  Future<GroupStatistics> fetchStatistics({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchStatistics(cancelToken: cancelToken);
    return _networkFirst<GroupStatistics>(
      g: g,
      type: statsType,
      id: _statsId,
      fetch: () => _inner.fetchStatistics(cancelToken: cancelToken),
      encode: (v) => v.toJson(),
      decode: GroupStatistics.fromJson,
    );
  }

  @override
  Future<RecentItemsPage> fetchRecentItems({
    int pageSize = 10,
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchRecentItems(
        pageSize: pageSize,
        cancelToken: cancelToken,
      );
    }
    final page = await _networkFirst<RecentItemsPage>(
      g: g,
      type: recentType,
      id: _recentId,
      fetch: () =>
          _inner.fetchRecentItems(pageSize: pageSize, cancelToken: cancelToken),
      encode: (v) => v.toJson(),
      decode: RecentItemsPage.fromJson,
    );
    // The cache row may hold a page fetched with a larger page size.
    if (page.items.length <= pageSize) return page;
    return page.copyWith(items: page.items.take(pageSize).toList());
  }

  /// Caches the **full** open-maintenance list and applies [limit] on the
  /// way out, so the dashboard preview (10) and the Upcoming strip (all)
  /// can share one cache row without one truncating the other.
  @override
  Future<List<MaintenanceAlert>> fetchMaintenanceAlerts({
    int limit = 10,
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchMaintenanceAlerts(
        limit: limit,
        cancelToken: cancelToken,
      );
    }
    final all = await _networkFirst<List<MaintenanceAlert>>(
      g: g,
      type: alertsType,
      id: _alertsId,
      fetch: () => _inner.fetchMaintenanceAlerts(
        limit: DashboardRepository.maxMaintenanceAlerts,
        cancelToken: cancelToken,
      ),
      encode: _encodeAlerts,
      decode: (json) {
        final items = json['items'];
        if (items is! List) return null;
        return items
            .whereType<Map<String, dynamic>>()
            .map(MaintenanceAlert.fromJson)
            .toList(growable: false);
      },
    );
    return all.take(limit < 0 ? 0 : limit).toList(growable: false);
  }

  static Map<String, dynamic> _encodeAlerts(List<MaintenanceAlert> alerts) => {
    'items': alerts.map((a) => a.toJson()).toList(growable: false),
  };
}
