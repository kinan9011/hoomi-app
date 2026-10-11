import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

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
class CachedDashboardRepository implements DashboardRepository {
  CachedDashboardRepository({
    required DashboardRepository inner,
    required this.db,
    required this.activeGroupId,
    DateTime Function()? clock,
    Duration refreshCooldown = const Duration(seconds: 5),
  }) : _inner = inner,
       _clock = clock ?? DateTime.now,
       _refreshCooldown = refreshCooldown;

  static const _statsType = 'dashboard_stats';
  static const _recentType = 'dashboard_recent';
  static const _alertsType = 'dashboard_alerts';

  final DashboardRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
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

  Future<void> refreshTrackedKeys() async {
    final now = _clock();
    final last = _lastRefreshAt;
    if (last != null && now.difference(last) < _refreshCooldown) return;
    _lastRefreshAt = now;

    for (final key in _trackedKeys.toList(growable: false)) {
      try {
        final g = _gid();
        if (g == null) continue;
        if (key.startsWith('$_statsType:item:$g:')) {
          final fresh = await _inner.fetchStatistics();
          await _write(g, _statsType, 'stats', fresh.toJson());
        } else if (key.startsWith('$_recentType:item:$g:')) {
          final fresh = await _inner.fetchRecentItems();
          await _write(g, _recentType, 'recent', fresh.toJson());
        } else if (key.startsWith('$_alertsType:item:$g:')) {
          final fresh = await _inner.fetchMaintenanceAlerts();
          await _write(g, _alertsType, 'alerts', {
            'items': fresh.map((a) => a.toJson()).toList(growable: false),
          });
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
            (t) => t.entityType.isIn([_statsType, _recentType, _alertsType]),
          ))
        .go();
    _trackedKeys.clear();
  }

  @override
  Future<GroupStatistics> fetchStatistics({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchStatistics(cancelToken: cancelToken);
    const id = 'stats';
    _trackedKeys.add('$_statsType:item:$g:$id');

    final hit = await _read(g, _statsType, id);
    if (hit != null) {
      final capturedG = g;
      scheduleMicrotask(() => _maybeRefreshStats(capturedG));
      return GroupStatistics.fromJson(hit);
    }

    final fresh = await _inner.fetchStatistics(cancelToken: cancelToken);
    await _write(g, _statsType, id, fresh.toJson());
    return fresh;
  }

  Future<void> _maybeRefreshStats(int g) async {
    try {
      final fresh = await _inner.fetchStatistics();
      await _write(g, _statsType, 'stats', fresh.toJson());
    } catch (e) {
      printLog('[CachedDashboardRepository] refresh stats failed: $e');
    }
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
    const id = 'recent';
    _trackedKeys.add('$_recentType:item:$g:$id');

    final hit = await _read(g, _recentType, id);
    if (hit != null) {
      final capturedG = g;
      scheduleMicrotask(() => _maybeRefreshRecent(capturedG));
      return RecentItemsPage.fromJson(hit);
    }

    final fresh = await _inner.fetchRecentItems(
      pageSize: pageSize,
      cancelToken: cancelToken,
    );
    await _write(g, _recentType, id, fresh.toJson());
    return fresh;
  }

  Future<void> _maybeRefreshRecent(int g) async {
    try {
      final fresh = await _inner.fetchRecentItems();
      await _write(g, _recentType, 'recent', fresh.toJson());
    } catch (e) {
      printLog('[CachedDashboardRepository] refresh recent failed: $e');
    }
  }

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
    const id = 'alerts';
    _trackedKeys.add('$_alertsType:item:$g:$id');

    final hit = await _read(g, _alertsType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        final capturedG = g;
        scheduleMicrotask(() => _maybeRefreshAlerts(capturedG));
        return items
            .whereType<Map<String, dynamic>>()
            .map(MaintenanceAlert.fromJson)
            .toList(growable: false);
      }
      return const <MaintenanceAlert>[];
    }

    final fresh = await _inner.fetchMaintenanceAlerts(
      limit: limit,
      cancelToken: cancelToken,
    );
    await _write(g, _alertsType, id, {
      'items': fresh.map((a) => a.toJson()).toList(growable: false),
    });
    return fresh;
  }

  Future<void> _maybeRefreshAlerts(int g) async {
    try {
      final fresh = await _inner.fetchMaintenanceAlerts();
      await _write(g, _alertsType, 'alerts', {
        'items': fresh.map((a) => a.toJson()).toList(growable: false),
      });
    } catch (e) {
      printLog('[CachedDashboardRepository] refresh alerts failed: $e');
    }
  }
}
