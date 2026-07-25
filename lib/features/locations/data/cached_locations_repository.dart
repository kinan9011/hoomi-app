import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/logging/logs.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../models/location_models.dart';
import 'locations_repository.dart';

/// Cache-aware decorator for [LocationsRepository].
///
/// Phase 162 / OFFREAD-05: read-only cache for `locations`. Mutations
/// fall through to the inner repository.
class CachedLocationsRepository implements LocationsRepository {
  CachedLocationsRepository({
    required LocationsRepository inner,
    required this.db,
    required this.activeGroupId,
    DateTime Function()? clock,
    Duration refreshCooldown = const Duration(seconds: 5),
  }) : _inner = inner,
       _clock = clock ?? DateTime.now,
       _refreshCooldown = refreshCooldown;

  static const _treeType = 'location_tree';
  static const _detailType = 'location_detail';
  static const _listType = 'location_list';
  static const _catalogType = 'location_catalog';
  static const _floorPlanType = 'location_floor_plan';

  final LocationsRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final DateTime Function() _clock;
  final Duration _refreshCooldown;

  final Set<String> _trackedKeys = <String>{};
  DateTime? _lastRefreshAt;

  int? _gid() => activeGroupId();
  String _key(String type, int g, String id) => '$type:item:$g:$id';
  String _hashParams(Map<String, Object?> p) =>
      p.entries.map((e) => '${e.key}=${e.value}').join('&').hashCode.toString();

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

  Future<void> _drop(int g, String type, String id) async {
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
        if (key.startsWith('$_detailType:item:$g:')) {
          final id = key.substring('$_detailType:item:$g:'.length);
          final loc = await _inner.getLocation(id);
          await _write(g, _detailType, id, loc.toJson());
        }
      } catch (e) {
        printLog('[CachedLocationsRepository] refresh $key failed: $e');
      }
    }
  }

  Future<void> invalidateLocation(String id) async {
    final g = _gid();
    if (g == null) return;
    await _drop(g, _detailType, id);
  }

  Future<void> invalidateAllLocations() async {
    final g = _gid();
    if (g == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where(
            (t) => t.entityType.isIn([
              _treeType,
              _detailType,
              _listType,
              _catalogType,
              _floorPlanType,
            ]),
          ))
        .go();
    _trackedKeys.clear();
  }

  @override
  Future<List<LocationTreeNode>> fetchLocationTree({
    CancelToken? cancelToken,
    List<String> itemTypes = const <String>[],
    List<String> assignedModules = const <String>[],
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchLocationTree(
        cancelToken: cancelToken,
        itemTypes: itemTypes,
        assignedModules: assignedModules,
      );
    }
    final h = _hashParams({
      'itemTypes': itemTypes.join(','),
      'modules': assignedModules.join(','),
    });
    final id = 'tree:$h';
    _trackedKeys.add(_key(_treeType, g, id));
    final hit = await _read(g, _treeType, id);
    if (hit != null) {
      final nodes = hit['nodes'];
      if (nodes is List) {
        return nodes
            .whereType<Map<String, dynamic>>()
            .map(LocationTreeNode.fromJson)
            .toList(growable: false);
      }
      return const <LocationTreeNode>[];
    }

    try {
      final result = await _inner.fetchLocationTree(
        cancelToken: cancelToken,
        itemTypes: itemTypes,
        assignedModules: assignedModules,
      );
      await _write(g, _treeType, id, {
        'nodes': result.map((n) => n.toJson()).toList(growable: false),
      });
      return result;
    } catch (error, stackTrace) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        rethrow;
      }
      final local = await _searchLocationTree(g, itemTypes, assignedModules);
      if (local != null) return local;
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  @override
  Future<LocationSummary> getLocation(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.getLocation(id, cancelToken: cancelToken);
    _trackedKeys.add(_key(_detailType, g, id));
    final hit = await _read(g, _detailType, id);
    if (hit != null) {
      final capturedG = g;
      final capturedId = id;
      scheduleMicrotask(() => _maybeRefreshDetail(capturedG, capturedId));
      return LocationSummary.fromJson(hit);
    }
    final loc = await _inner.getLocation(id, cancelToken: cancelToken);
    await _write(g, _detailType, id, loc.toJson());
    return loc;
  }

  Future<void> _maybeRefreshDetail(int g, String id) async {
    try {
      final loc = await _inner.getLocation(id);
      await _write(g, _detailType, id, loc.toJson());
    } catch (e) {
      printLog('[CachedLocationsRepository] refresh detail $id failed: $e');
    }
  }

  @override
  Future<List<LocationSummary>> fetchLocations({
    bool filterChildren = false,
    CancelToken? cancelToken,
    List<String> itemTypes = const <String>[],
    List<String> assignedModules = const <String>[],
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchLocations(
        filterChildren: filterChildren,
        cancelToken: cancelToken,
        itemTypes: itemTypes,
        assignedModules: assignedModules,
      );
    }
    final h = _hashParams({
      'children': filterChildren,
      'itemTypes': itemTypes.join(','),
      'modules': assignedModules.join(','),
    });
    final id = 'list:$h';
    _trackedKeys.add(_key(_listType, g, id));
    final hit = await _read(g, _listType, id);
    if (hit != null) {
      final items = hit['items'];
      if (items is List) {
        return items
            .whereType<Map<String, dynamic>>()
            .map(LocationSummary.fromJson)
            .toList(growable: false);
      }
      return const <LocationSummary>[];
    }

    try {
      final result = await _inner.fetchLocations(
        filterChildren: filterChildren,
        cancelToken: cancelToken,
        itemTypes: itemTypes,
        assignedModules: assignedModules,
      );
      await _write(g, _listType, id, {
        'items': result.map((l) => l.toJson()).toList(growable: false),
      });
      return result;
    } catch (error, stackTrace) {
      if (error is DioException && error.type == DioExceptionType.cancel) {
        rethrow;
      }
      final local = await _searchLocations(
        g,
        filterChildren: filterChildren,
        itemTypes: itemTypes,
        assignedModules: assignedModules,
      );
      if (local != null) return local;
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  Future<List<LocationTreeNode>?> _searchLocationTree(
    int groupId,
    List<String> itemTypes,
    List<String> assignedModules,
  ) async {
    final rows =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.entityType.equals(_treeType))
              ..where((t) => t.deleted.equals(0)))
            .get();
    if (rows.isEmpty) return null;

    rows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    for (final row in rows) {
      Object? decoded;
      try {
        decoded = jsonDecode(row.payloadJson);
      } catch (_) {
        continue;
      }
      final rawNodes = decoded is Map ? decoded['nodes'] : null;
      if (rawNodes is! List) continue;
      final nodes = <LocationTreeNode>[];
      for (final value in rawNodes) {
        if (value is! Map || _isDeletedPayload(value)) continue;
        try {
          nodes.add(LocationTreeNode.fromJson(_cleanTreeMap(value)));
        } catch (_) {
          // Skip malformed nodes while retaining usable cached siblings.
        }
      }
      return filterLocationTree(
        nodes,
        itemTypes: itemTypes,
        assignedModules: assignedModules,
      );
    }
    return const <LocationTreeNode>[];
  }

  Future<List<LocationSummary>?> _searchLocations(
    int groupId, {
    required bool filterChildren,
    required List<String> itemTypes,
    required List<String> assignedModules,
  }) async {
    final rows =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.entityType.isIn([_listType, _detailType]))
              ..where((t) => t.deleted.equals(0)))
            .get();
    if (rows.isEmpty) return null;

    rows.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    final byId = <String, LocationSummary>{};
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
        if (value is! Map || _isDeletedPayload(value)) continue;
        try {
          final parsed = LocationSummary.fromJson(
            Map<String, dynamic>.from(value),
          );
          byId.putIfAbsent(parsed.id, () => parsed);
        } catch (_) {
          // Skip incomplete rows from older cache payloads.
        }
      }
    }

    return byId.values
        .where((location) {
          if (filterChildren && location.children.isNotEmpty) return false;
          if (!_matchesCatalog(location.itemTypes, itemTypes)) {
            return false;
          }
          return _matchesCatalog(location.assignedModules, assignedModules);
        })
        .toList(growable: false);
  }

  bool _matchesCatalog(List<String> available, List<String> requested) =>
      requested.isEmpty ||
      available.isEmpty ||
      requested.any(available.contains);

  Map<String, dynamic> _cleanTreeMap(Map value) {
    final cleaned = Map<String, dynamic>.from(value);
    final children = cleaned['children'];
    if (children is List) {
      cleaned['children'] = children
          .whereType<Map>()
          .where((child) => !_isDeletedPayload(child))
          .map(_cleanTreeMap)
          .toList(growable: false);
    }
    return cleaned;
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

  @override
  Future<LocationCatalog> fetchCatalog({CancelToken? cancelToken}) async {
    final g = _gid();
    if (g == null) return _inner.fetchCatalog(cancelToken: cancelToken);
    final id = 'catalog';
    _trackedKeys.add(_key(_catalogType, g, id));
    final hit = await _read(g, _catalogType, id);
    if (hit != null) {
      scheduleMicrotask(() => _maybeRefreshCatalog(g));
      return LocationCatalog.fromJson(hit);
    }
    final result = await _inner.fetchCatalog(cancelToken: cancelToken);
    await _write(g, _catalogType, id, result.toJson());
    return result;
  }

  Future<void> _maybeRefreshCatalog(int g) async {
    try {
      final result = await _inner.fetchCatalog();
      await _write(g, _catalogType, 'catalog', result.toJson());
    } catch (e) {
      printLog('[CachedLocationsRepository] refresh catalog failed: $e');
    }
  }

  @override
  Future<FloorPlan?> fetchFloorPlan(
    String locationId, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) {
      return _inner.fetchFloorPlan(locationId, cancelToken: cancelToken);
    }
    final id = 'floor:$locationId';
    _trackedKeys.add(_key(_floorPlanType, g, id));
    final hit = await _read(g, _floorPlanType, id);
    if (hit != null) {
      final capturedG = g;
      final capturedId = locationId;
      scheduleMicrotask(() => _maybeRefreshFloor(capturedG, capturedId));
      if (hit['present'] == false) return null;
      return FloorPlan.fromJson(hit);
    }
    final result = await _inner.fetchFloorPlan(
      locationId,
      cancelToken: cancelToken,
    );
    await _write(
      g,
      _floorPlanType,
      id,
      result == null ? {'present': false} : result.toJson(),
    );
    return result;
  }

  Future<void> _maybeRefreshFloor(int g, String id) async {
    try {
      final result = await _inner.fetchFloorPlan(id);
      await _write(
        g,
        _floorPlanType,
        'floor:$id',
        result == null ? {'present': false} : result.toJson(),
      );
    } catch (e) {
      printLog('[CachedLocationsRepository] refresh floor $id failed: $e');
    }
  }

  // Mutations bypass cache.
  @override
  Future<LocationSummary> createLocation(
    LocationCreateInput input, {
    CancelToken? cancelToken,
  }) => _inner.createLocation(input, cancelToken: cancelToken);

  @override
  Future<LocationSummary> updateLocation(
    String id,
    LocationUpdateInput input, {
    CancelToken? cancelToken,
  }) => _inner.updateLocation(id, input, cancelToken: cancelToken);

  @override
  Future<void> deleteLocation(String id, {CancelToken? cancelToken}) =>
      _inner.deleteLocation(id, cancelToken: cancelToken);

  @override
  Future<FloorPlan> uploadFloorPlan(
    String locationId,
    String filePath, {
    CancelToken? cancelToken,
  }) => _inner.uploadFloorPlan(locationId, filePath, cancelToken: cancelToken);

  @override
  Future<void> updateFloorPlanMarkers(
    String locationId,
    List<FloorPlanMarker> markers, {
    CancelToken? cancelToken,
  }) => _inner.updateFloorPlanMarkers(
    locationId,
    markers,
    cancelToken: cancelToken,
  );

  @override
  Future<void> deleteFloorPlan(String locationId, {CancelToken? cancelToken}) =>
      _inner.deleteFloorPlan(locationId, cancelToken: cancelToken);
}
