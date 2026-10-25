import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/group_id_hash.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../models/location_models.dart';
import 'locations_repository.dart';

/// Cache-aware decorator for [LocationsRepository].
///
/// - Reads are network-first: a successful fetch is returned and written
///   through to the per-group cache. The cached copy is served only when the
///   device is known to be offline or the request got no usable response
///   (no connection / 5xx). Serving the cache first left the tree and lists
///   frozen at their first fetch (nothing ever refreshed them), so a created,
///   renamed or deleted location never showed up.
/// - The tree is always fetched and cached unfiltered (the backend ignores
///   the catalog filter on `/locations/tree` anyway) and filtered locally.
/// - Mutations go to the network and update or drop the affected rows.
class CachedLocationsRepository implements LocationsRepository {
  CachedLocationsRepository({
    required LocationsRepository inner,
    required this.db,
    required this.activeGroupId,
    DateTime Function()? clock,
    bool Function()? isOnline,
    Duration refreshCooldown = const Duration(seconds: 5),
    OutboxController? outbox,
    Future<Directory?> Function()? floorPlanDir,
  }) : _inner = inner,
       _outbox = outbox,
       _floorPlanDir = floorPlanDir,
       _clock = clock ?? DateTime.now,
       _isOnline = isOnline ?? _alwaysOnline,
       _refreshCooldown = refreshCooldown;

  static bool _alwaysOnline() => true;

  static const _treeType = 'location_tree';
  static const _detailType = 'location_detail';
  static const _listType = 'location_list';
  static const _catalogType = 'location_catalog';
  static const _floorPlanType = 'location_floor_plan';
  static const _treeId = 'tree';
  static const _catalogId = 'catalog';

  /// Outbox entity type for a queued floor plan marker list (SyncEngine).
  static const floorMarkersEntityType = 'location_floor_markers';

  /// Outbox entity type for a queued floor plan image upload (create) or
  /// plan delete (SyncEngine).
  static const floorPlanFileEntityType = 'location_floor_plan_file';

  /// Plan id of an image that is still waiting in the outbox. The image
  /// provider reads its on-disk copy (`<locationId>_pending`) while offline.
  static const pendingFloorPlanId = 'pending';

  final LocationsRepository _inner;
  final OutboxController? _outbox;

  /// Where plan images are kept on disk (null on web: uploads stay online).
  final Future<Directory?> Function()? _floorPlanDir;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final DateTime Function() _clock;
  final bool Function() _isOnline;
  final Duration _refreshCooldown;

  final Set<String> _trackedKeys = <String>{};
  DateTime? _lastRefreshAt;

  /// True when [error] means "no usable response from the server", so the
  /// cached copy is the best available answer. 4xx answers are real answers
  /// (deleted, forbidden, invalid) and are rethrown.
  static bool canServeCache(Object error) {
    if (error is NetworkException || error is ServerException) return true;
    if (error is DioException) {
      if (error.type == DioExceptionType.cancel) return false;
      final status = error.response?.statusCode;
      return status == null || status >= 500;
    }
    return false;
  }

  int? _gid() => activeGroupId();
  String _key(String type, int g, String id) => '$type:item:$g:$id';

  // FNV-1a, not String.hashCode: the key is persisted, so it must be the same
  // in the next app run for offline reads to find the row.
  String _hashParams(Map<String, Object?> p) => groupIdHash(
    p.entries.map((e) => '${e.key}=${e.value}').join('&'),
  ).toString();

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
      // A cache write failure must never fail the read that produced it.
      printLog('[CachedLocationsRepository] cache write $type:$id failed: $e');
    }
  }

  Future<void> _drop(int g, String type, String id) async {
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where((t) => t.entityType.equals(type))
          ..where((t) => t.entityId.equals(id)))
        .go();
  }

  /// Network-first read with cache fallback. [decode] returns null for an
  /// unusable payload; a non-null record (even holding a null value, e.g.
  /// "no floor plan") is a hit.
  Future<T> _networkFirst<T>({
    required int g,
    required String type,
    required String id,
    required Future<T> Function() fetch,
    required Map<String, dynamic> Function(T value) encode,
    required ({T value})? Function(Map<String, dynamic> payload) decode,
    Future<({T value})?> Function()? offlineFallback,
  }) async {
    _trackedKeys.add(_key(type, g, id));

    Future<({T value})?> cached() async {
      final hit = await _read(g, type, id);
      ({T value})? decoded;
      if (hit != null) {
        try {
          decoded = decode(hit);
        } catch (_) {
          decoded = null;
        }
      }
      return decoded ?? await offlineFallback?.call();
    }

    if (!_isOnline()) {
      final local = await cached();
      if (local != null) return local.value;
    }

    try {
      final fresh = await fetch();
      // A group switch while the request was in flight must not file the
      // old group's payload under the new one.
      if (_gid() == g) await _write(g, type, id, encode(fresh));
      return fresh;
    } catch (error, stackTrace) {
      if (!canServeCache(error)) rethrow;
      final local = await cached();
      if (local != null) {
        printLog(
          '[CachedLocationsRepository] $type:$id read failed, serving cache: '
          '$error',
        );
        return local.value;
      }
      Error.throwWithStackTrace(error, stackTrace);
    }
  }

  Future<void> refreshTrackedKeys() async {
    final now = _clock();
    final last = _lastRefreshAt;
    if (last != null && now.difference(last) < _refreshCooldown) return;
    _lastRefreshAt = now;

    // A plan with queued writes keeps its optimistic cache row until the
    // outbox has sent them (a refresh now would show the old plan again).
    final queuedFloors = <String>{
      for (final r in await _outbox?.pendingForActiveGroup() ?? const [])
        if (r.entityType == floorMarkersEntityType ||
            r.entityType == floorPlanFileEntityType)
          r.entityId,
    };

    for (final key in _trackedKeys.toList(growable: false)) {
      final g = _gid();
      if (g == null) return;
      try {
        if (key.startsWith('$_detailType:item:$g:')) {
          final id = key.substring('$_detailType:item:$g:'.length);
          final loc = await _inner.getLocation(id);
          if (_gid() == g) await _write(g, _detailType, id, loc.toJson());
        } else if (key == _key(_treeType, g, _treeId)) {
          final tree = await _inner.fetchLocationTree();
          if (_gid() == g) {
            await _write(g, _treeType, _treeId, _encodeTree(tree));
          }
        } else if (key == _key(_catalogType, g, _catalogId)) {
          final catalog = await _inner.fetchCatalog();
          if (_gid() == g) {
            await _write(g, _catalogType, _catalogId, catalog.toJson());
          }
        } else if (key.startsWith('$_floorPlanType:item:$g:floor:')) {
          final id = key.substring('$_floorPlanType:item:$g:floor:'.length);
          if (queuedFloors.contains(id)) continue;
          final plan = await _inner.fetchFloorPlan(id);
          if (_gid() == g) {
            await _write(g, _floorPlanType, 'floor:$id', _encodeFloor(plan));
          }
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

  Map<String, dynamic> _encodeTree(List<LocationTreeNode> nodes) => {
    'nodes': nodes.map((n) => n.toJson()).toList(growable: false),
  };

  Map<String, dynamic> _encodeFloor(FloorPlan? plan) =>
      plan == null ? {'present': false} : plan.toJson();

  List<LocationTreeNode> _decodeTreeNodes(Object? rawNodes) {
    if (rawNodes is! List) return const <LocationTreeNode>[];
    final nodes = <LocationTreeNode>[];
    for (final value in rawNodes) {
      if (value is! Map || _isDeletedPayload(value)) continue;
      try {
        nodes.add(LocationTreeNode.fromJson(_cleanTreeMap(value)));
      } catch (_) {
        // Skip malformed nodes while retaining usable cached siblings.
      }
    }
    return nodes;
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
    if (itemTypes.isNotEmpty || assignedModules.isNotEmpty) {
      // The server filters; only the unfiltered tree is cached, so a failed
      // or offline read filters that copy instead.
      Object? failure;
      StackTrace? failureStack;
      if (_isOnline()) {
        try {
          return await _inner.fetchLocationTree(
            cancelToken: cancelToken,
            itemTypes: itemTypes,
            assignedModules: assignedModules,
          );
        } catch (error, stackTrace) {
          if (!canServeCache(error)) rethrow;
          failure = error;
          failureStack = stackTrace;
        }
      }
      final nodes = (await _read(g, _treeType, _treeId))?['nodes'];
      if (nodes is List) {
        return filterLocationTree(
          _decodeTreeNodes(nodes),
          itemTypes: itemTypes,
          assignedModules: assignedModules,
        );
      }
      if (failure != null) Error.throwWithStackTrace(failure, failureStack!);
      return _inner.fetchLocationTree(
        cancelToken: cancelToken,
        itemTypes: itemTypes,
        assignedModules: assignedModules,
      );
    }
    return _networkFirst<List<LocationTreeNode>>(
      g: g,
      type: _treeType,
      id: _treeId,
      fetch: () => _inner.fetchLocationTree(cancelToken: cancelToken),
      encode: _encodeTree,
      decode: (payload) => payload['nodes'] is List
          ? (value: _decodeTreeNodes(payload['nodes']))
          : null,
    );
  }

  @override
  Future<LocationSummary> getLocation(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    if (g == null) return _inner.getLocation(id, cancelToken: cancelToken);
    return _networkFirst<LocationSummary>(
      g: g,
      type: _detailType,
      id: id,
      fetch: () => _inner.getLocation(id, cancelToken: cancelToken),
      encode: (loc) => loc.toJson(),
      decode: (payload) => (value: LocationSummary.fromJson(payload)),
    );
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
    return _networkFirst<List<LocationSummary>>(
      g: g,
      type: _listType,
      id: 'list:$h',
      fetch: () => _inner.fetchLocations(
        filterChildren: filterChildren,
        cancelToken: cancelToken,
        itemTypes: itemTypes,
        assignedModules: assignedModules,
      ),
      encode: (result) => {
        'items': result.map((l) => l.toJson()).toList(growable: false),
      },
      decode: (payload) {
        final items = payload['items'];
        if (items is! List) return null;
        return (
          value: items
              .whereType<Map<String, dynamic>>()
              .map(LocationSummary.fromJson)
              .toList(growable: false),
        );
      },
      offlineFallback: () async {
        final local = await _searchLocations(
          g,
          filterChildren: filterChildren,
          itemTypes: itemTypes,
          assignedModules: assignedModules,
        );
        return local == null ? null : (value: local);
      },
    );
  }

  /// Offline answer for a list query no cached row matches exactly: merge
  /// every cached list/detail row of the group and filter locally.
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

    // `filterChildren` means "top-level only" on the server
    // (`location_children IS NULL`). List rows carry no parent, so use the
    // cached tree to learn which ids are nested.
    final nestedIds = filterChildren
        ? await _nestedLocationIds(groupId)
        : const <String>{};

    return byId.values
        .where((location) {
          if (filterChildren &&
              (location.parent != null || nestedIds.contains(location.id))) {
            return false;
          }
          if (!_matchesCatalog(location.itemTypes, itemTypes)) {
            return false;
          }
          return _matchesCatalog(location.assignedModules, assignedModules);
        })
        .toList(growable: false);
  }

  Future<Set<String>> _nestedLocationIds(int groupId) async {
    final hit = await _read(groupId, _treeType, _treeId);
    final ids = <String>{};
    void visit(LocationTreeNode node) {
      for (final child in node.children) {
        ids.add(child.id);
        visit(child);
      }
    }

    for (final root in _decodeTreeNodes(hit?['nodes'])) {
      visit(root);
    }
    return ids;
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
    return _networkFirst<LocationCatalog>(
      g: g,
      type: _catalogType,
      id: _catalogId,
      fetch: () => _inner.fetchCatalog(cancelToken: cancelToken),
      encode: (catalog) => catalog.toJson(),
      decode: (payload) => (value: LocationCatalog.fromJson(payload)),
    );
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
    return _networkFirst<FloorPlan?>(
      g: g,
      type: _floorPlanType,
      id: 'floor:$locationId',
      fetch: () => _inner.fetchFloorPlan(locationId, cancelToken: cancelToken),
      encode: _encodeFloor,
      decode: (payload) => payload['present'] == false
          ? (value: null)
          : (value: FloorPlan.fromJson(payload)),
    );
  }

  @override
  Future<LocationSummary> createLocation(
    LocationCreateInput input, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final created = await _inner.createLocation(
      input,
      cancelToken: cancelToken,
    );
    if (g != null && _gid() == g) {
      await _write(g, _detailType, created.id, created.toJson());
    }
    return created;
  }

  @override
  Future<LocationSummary> updateLocation(
    String id,
    LocationUpdateInput input, {
    CancelToken? cancelToken,
  }) async {
    final updated = await _inner.updateLocation(
      id,
      input,
      cancelToken: cancelToken,
    );
    // The PUT response has no totalPrice; drop the row so the next read
    // fetches the full detail instead of serving a half-filled copy.
    await invalidateLocation(id);
    return updated;
  }

  @override
  Future<void> deleteLocation(
    String id, {
    LocationItemsOnDelete items = LocationItemsOnDelete.none,
    CancelToken? cancelToken,
  }) async {
    await _inner.deleteLocation(id, items: items, cancelToken: cancelToken);
    final g = _gid();
    if (g == null) return;
    await _drop(g, _detailType, id);
    await _drop(g, _floorPlanType, 'floor:$id');
  }

  @override
  Future<FloorPlan> uploadFloorPlan(
    String locationId,
    String filePath, {
    String? filename,
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final id = 'floor:$locationId';
    Future<FloorPlan> direct() async {
      final plan = await _inner.uploadFloorPlan(
        locationId,
        filePath,
        filename: filename,
        cancelToken: cancelToken,
      );
      if (g != null && _gid() == g) {
        await _write(g, _floorPlanType, id, plan.toJson());
      }
      return plan;
    }

    final outbox = _outbox;
    final dir = g == null || outbox == null
        ? null
        : await _floorPlanDir?.call();
    if (g == null || outbox == null || dir == null) return direct();

    // The picked file may live in a temp dir: keep a durable copy for the
    // replay, and the display copy the image provider falls back to.
    final name = filename ?? filePath.split(RegExp(r'[/\\]')).last;
    final queued = await Directory(
      '${dir.path}/queued',
    ).create(recursive: true);
    final durable =
        '${queued.path}/${locationId}_${_clock().microsecondsSinceEpoch}';
    await File(filePath).copy(durable);
    await File(durable).copy('${dir.path}/${locationId}_$pendingFloorPlanId');

    final cached = await _read(g, _floorPlanType, id);
    final base = cached == null || cached['present'] == false
        ? FloorPlan(locationId: locationId)
        : FloorPlan.fromJson(cached);
    // No version: the server bumps it on replace, so a marker edit queued
    // behind this upload must not carry the old one as If-Match.
    await _write(
      g,
      _floorPlanType,
      id,
      base
          .copyWith(
            id: pendingFloorPlanId,
            locationId: locationId,
            version: null,
          )
          .toJson(),
    );
    final record = await outbox.enqueue(
      entityType: floorPlanFileEntityType,
      entityId: locationId,
      operation: OutboxOperation.create,
      payload: {
        'locationId': locationId,
        'filePath': durable,
        'filename': name,
      },
    );
    try {
      final saved = await outbox.dispatch(
        record,
        () => _inner.uploadFloorPlan(
          locationId,
          durable,
          filename: name,
          cancelToken: cancelToken,
        ),
      );
      if (_gid() == g) await _write(g, _floorPlanType, id, saved.toJson());
      await _deleteQuietly(durable);
      return saved;
    } on QueuedOfflineException {
      rethrow;
    } catch (_) {
      // Rejected: put the cached plan back and drop the copies.
      if (_gid() == g) {
        if (cached == null) {
          await _drop(g, _floorPlanType, id);
        } else {
          await _write(g, _floorPlanType, id, cached);
        }
      }
      await _deleteQuietly(durable);
      await _deleteQuietly('${dir.path}/${locationId}_$pendingFloorPlanId');
      rethrow;
    }
  }

  static Future<void> _deleteQuietly(String path) async {
    try {
      final file = File(path);
      if (file.existsSync()) await file.delete();
    } catch (e) {
      printLog('[CachedLocationsRepository] could not delete $path: $e');
    }
  }

  @override
  Future<FloorPlan?> updateFloorPlanMarkers(
    String locationId,
    List<FloorPlanMarker> markers, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final id = 'floor:$locationId';
    final cached = g == null ? null : await _read(g, _floorPlanType, id);
    final cachedVersion = cached?['version'];
    Future<void> writeMarkers(
      List<FloorPlanMarker> list, [
      FloorPlan? saved,
    ]) async {
      if (g == null || _gid() != g) return;
      if (saved != null) {
        await _write(g, _floorPlanType, id, saved.toJson());
        return;
      }
      if (cached == null || cached['present'] == false) return;
      try {
        final plan = FloorPlan.fromJson(
          cached,
        ).copyWith(markers: list, markersVersion: floorPlanMarkersFractions);
        await _write(g, _floorPlanType, id, plan.toJson());
      } catch (_) {
        await _drop(g, _floorPlanType, id);
      }
    }

    final outbox = _outbox;
    if (outbox == null) {
      final saved = await _inner.updateFloorPlanMarkers(
        locationId,
        markers,
        cancelToken: cancelToken,
      );
      await writeMarkers(markers, saved);
      return saved;
    }
    // Offline: the PUT replaces the whole list, so each queued row carries
    // the full list and replays in order (last one wins).
    await writeMarkers(markers);
    final record = await outbox.enqueue(
      entityType: floorMarkersEntityType,
      entityId: locationId,
      operation: OutboxOperation.update,
      payload: {
        'locationId': locationId,
        'markers': [for (final m in markers) m.toJson()],
      },
      baselineVersion: cachedVersion is num ? cachedVersion.toInt() : null,
    );
    try {
      final saved = await outbox.dispatch(
        record,
        () => _inner.updateFloorPlanMarkers(
          locationId,
          markers,
          cancelToken: cancelToken,
        ),
      );
      if (saved != null) await writeMarkers(markers, saved);
      return saved;
    } on QueuedOfflineException {
      rethrow;
    } catch (_) {
      // Rejected: put the cached list back the way it was.
      if (cached != null && g != null && _gid() == g) {
        await _write(g, _floorPlanType, id, cached);
      }
      rethrow;
    }
  }

  @override
  Future<void> deleteFloorPlan(
    String locationId, {
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final id = 'floor:$locationId';
    final outbox = _outbox;
    if (g == null || outbox == null) {
      await _inner.deleteFloorPlan(locationId, cancelToken: cancelToken);
      if (g != null && _gid() == g) {
        await _write(g, _floorPlanType, id, {'present': false});
      }
      return;
    }
    final cached = await _read(g, _floorPlanType, id);
    await _write(g, _floorPlanType, id, {'present': false});
    // Writes queued for the plan being deleted would only fail on replay.
    await outbox.discardPendingForEntity(floorMarkersEntityType, locationId);
    await outbox.discardPendingForEntity(floorPlanFileEntityType, locationId);
    final record = await outbox.enqueue(
      entityType: floorPlanFileEntityType,
      entityId: locationId,
      operation: OutboxOperation.delete,
      payload: {'locationId': locationId},
    );
    try {
      await outbox.dispatch(
        record,
        () => _inner.deleteFloorPlan(locationId, cancelToken: cancelToken),
      );
    } on QueuedOfflineException {
      rethrow;
    } catch (_) {
      if (cached != null && _gid() == g) {
        await _write(g, _floorPlanType, id, cached);
      }
      rethrow;
    }
  }
}
