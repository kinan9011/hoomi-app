// ignore_for_file: prefer_initializing_formals

import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';

import '../../../core/events/local_mutation_event.dart';
import '../../../core/logging/logs.dart';
import '../../../core/offline/client_id_generator.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../../../core/offline/pending_sync_registry.dart';
import '../../items/models/item_models.dart';
import 'templates_repository.dart';

/// Cache-aware decorator that wraps [TemplatesRepository].
///
/// Phase 163 replicates the items pilot pattern for the four Tier 2
/// modules. Templates are read-mostly but the create/update/delete surface
/// is the same path: optimistic local update + outbox enqueue + sync
/// engine drain.
class CachedTemplatesRepository implements TemplatesRepository {
  CachedTemplatesRepository({
    required TemplatesRepository inner,
    required this.db,
    required this.activeGroupId,
    OutboxController? outbox,
    LocalMutationEvent? localMutationBus,
    PendingSyncRegistry? pendingSyncRegistry,
    DateTime Function()? clock,
    Duration refreshCooldown = const Duration(seconds: 5),
  }) : _inner = inner,
       _outbox = outbox,
       _localMutationBus = localMutationBus,
       _pendingSyncRegistry = pendingSyncRegistry,
       _clock = clock ?? DateTime.now,
       _refreshCooldown = refreshCooldown;

  static const _entityType = 'template';
  static const _listEntityType = 'template_list';

  final TemplatesRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final OutboxController? _outbox;
  final LocalMutationEvent? _localMutationBus;
  final PendingSyncRegistry? _pendingSyncRegistry;
  final DateTime Function() _clock;
  final Duration _refreshCooldown;

  int? _groupId() => activeGroupId();

  Future<List<ItemTemplateSummary>?> _readList(int groupId) async {
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(_listEntityType));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    try {
      final decoded = jsonDecode(row.payloadJson);
      if (decoded is! List) return null;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(ItemTemplateSummary.fromJson)
          .toList(growable: false);
    } catch (_) {
      return null;
    }
  }

  Future<ItemTemplateOut?> _readEntry(int groupId, String id) async {
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(groupId))
      ..where((t) => t.entityType.equals(_entityType))
      ..where((t) => t.entityId.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    try {
      final decoded = jsonDecode(row.payloadJson);
      if (decoded is! Map<String, dynamic>) return null;
      return ItemTemplateOut.fromJson(decoded);
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeList(int groupId, List<ItemTemplateSummary> items) async {
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$groupId:$_listEntityType:all',
            groupId: groupId,
            entityType: _listEntityType,
            entityId: 'all',
            payloadJson: jsonEncode(items.map((e) => e.toJson()).toList()),
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> _writeEntry(int groupId, ItemTemplateOut entry) async {
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$groupId:$_entityType:${entry.id}',
            groupId: groupId,
            entityType: _entityType,
            entityId: entry.id,
            payloadJson: jsonEncode(entry.toJson()),
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
  }

  Future<void> _deleteEntry(int groupId, String id) async {
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(_entityType))
          ..where((t) => t.entityId.equals(id)))
        .go();
  }

  void _fireLocalMutation(int? groupId, OutboxOperation op, String entityId) {
    final bus = _localMutationBus;
    if (bus == null || groupId == null) return;
    bus.groupId = groupId;
    bus.entityType = _entityType;
    bus.operation = op.value;
    bus.entityId = entityId;
    bus.emit();
  }

  Future<void> refreshTrackedKeys() async {
    final groupId = _groupId();
    if (groupId == null) return;
    final result = await _inner.fetchTemplates();
    await _writeList(groupId, result.items);
  }

  Future<void> invalidateTemplate(String id) async {
    final groupId = _groupId();
    if (groupId == null) return;
    await _deleteEntry(groupId, id);
  }

  Future<void> invalidateAllTemplates() async {
    final groupId = _groupId();
    if (groupId == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(_entityType)))
        .go();
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(groupId))
          ..where((t) => t.entityType.equals(_listEntityType)))
        .go();
  }

  // ─── Read methods ────────────────────────────────────────────────────

  @override
  Future<TemplatesPage> fetchTemplates({
    int page = 1,
    int pageSize = 25,
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchTemplates(
        page: page,
        pageSize: pageSize,
        cancelToken: cancelToken,
      );
    }
    final hit = await _readList(groupId);
    if (hit != null) {
      return TemplatesPage(
        items: hit,
        total: hit.length,
        page: 1,
        pageSize: hit.length,
      );
    }
    final result = await _inner.fetchTemplates(
      page: page,
      pageSize: pageSize,
      cancelToken: cancelToken,
    );
    await _writeList(groupId, result.items);
    return result;
  }

  @override
  Future<ItemTemplateOut> fetchTemplate(
    String id, {
    CancelToken? cancelToken,
  }) async {
    final groupId = _groupId();
    if (groupId == null) {
      return _inner.fetchTemplate(id, cancelToken: cancelToken);
    }
    final hit = await _readEntry(groupId, id);
    if (hit != null) {
      unawaited(_refreshDetail(groupId, id));
      return hit;
    }
    final result = await _inner.fetchTemplate(id, cancelToken: cancelToken);
    await _writeEntry(groupId, result);
    return result;
  }

  Future<void> _refreshDetail(int groupId, String id) async {
    try {
      final fresh = await _inner.fetchTemplate(id);
      await _writeEntry(groupId, fresh);
    } catch (e) {
      printLog('[CachedTemplatesRepository] refresh $id failed: $e');
    }
  }

  // ─── Write methods ───────────────────────────────────────────────────

  @override
  Future<ItemTemplateOut> createTemplate(
    TemplateCreateBody request, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    final groupId = _groupId();
    final clientId = ClientIdGenerator.generate();

    if (outbox == null) {
      return _inner.createTemplate(request, cancelToken: cancelToken);
    }

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: clientId,
      operation: OutboxOperation.create,
      payload: {'id': clientId, 'request': request.toJson()},
    );
    _pendingSyncRegistry?.markPending(clientId);
    _fireLocalMutation(groupId, OutboxOperation.create, clientId);

    final result = await _inner.createTemplate(
      request,
      cancelToken: cancelToken,
    );
    if (groupId != null) {
      await _writeEntry(groupId, result);
    }
    await outbox.markSynced(record.id);
    return result;
  }

  @override
  Future<ItemTemplateOut> updateTemplate(
    String id,
    TemplateUpdateBody request, {
    CancelToken? cancelToken,
  }) async {
    final outbox = _outbox;
    final groupId = _groupId();

    if (outbox == null) {
      return _inner.updateTemplate(id, request, cancelToken: cancelToken);
    }

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: id,
      operation: OutboxOperation.update,
      payload: {'id': id, 'request': request.toJson()},
    );
    _pendingSyncRegistry?.markPending(id);
    _fireLocalMutation(groupId, OutboxOperation.update, id);

    final result = await _inner.updateTemplate(
      id,
      request,
      cancelToken: cancelToken,
    );
    if (groupId != null) {
      await _writeEntry(groupId, result);
    }
    await outbox.markSynced(record.id);
    return result;
  }

  @override
  Future<void> deleteTemplate(String id, {CancelToken? cancelToken}) async {
    final outbox = _outbox;
    final groupId = _groupId();

    if (outbox == null) {
      await _inner.deleteTemplate(id, cancelToken: cancelToken);
      return;
    }

    final record = await outbox.enqueue(
      entityType: _entityType,
      entityId: id,
      operation: OutboxOperation.delete,
      payload: {'id': id},
    );

    if (groupId != null) {
      await _deleteEntry(groupId, id);
    }
    _pendingSyncRegistry?.clear(id);
    _fireLocalMutation(groupId, OutboxOperation.delete, id);

    await _inner.deleteTemplate(id, cancelToken: cancelToken);
    await outbox.markSynced(record.id);
  }

  // ─── Sub-resource methods (pass through) ────────────────────────────

  @override
  Future<void> duplicateTemplate(String id, {CancelToken? cancelToken}) =>
      _inner.duplicateTemplate(id, cancelToken: cancelToken);

  @override
  Future<ItemSummary> createItemFromTemplate(
    String id, {
    String? locationId,
    CancelToken? cancelToken,
  }) => _inner.createItemFromTemplate(
    id,
    locationId: locationId,
    cancelToken: cancelToken,
  );
}
