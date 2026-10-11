import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';

import '../../../core/logging/logs.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import 'reports_repository.dart';

/// Cache-aware decorator for [ReportsRepository].
///
/// Phase 162 / OFFREAD-06 + ROLLOUT-04: report PDFs/CSVs are cached so the
/// last result can be re-shared offline. New reports are NOT generated while
/// offline — that's enforced at the UI layer via [OfflineGuard] wrapping the
/// reports screen, plus the inner repository's network call will fail when
/// offline anyway.
class CachedReportsRepository implements ReportsRepository {
  CachedReportsRepository({
    required ReportsRepository inner,
    required this.db,
    required this.activeGroupId,
    DateTime Function()? clock,
  }) : _inner = inner,
       _clock = clock ?? DateTime.now;

  static const _insuranceType = 'report_insurance';
  static const _bomType = 'report_bom';

  final ReportsRepository _inner;
  final AppDatabase db;
  final int? Function() activeGroupId;
  final DateTime Function() _clock;

  int? _gid() => activeGroupId();
  String _hashParams(Map<String, Object?> p) =>
      p.entries.map((e) => '${e.key}=${e.value}').join('&').hashCode.toString();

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

  Future<void> _writeBytes(
    int g,
    String type,
    String id,
    Uint8List bytes,
  ) async {
    await db
        .into(db.cachedEntities)
        .insertOnConflictUpdate(
          CachedEntitiesCompanion.insert(
            id: '$g:$type:$id',
            groupId: g,
            entityType: type,
            entityId: id,
            payloadJson: base64Encode(bytes),
            updatedAt: _clock().millisecondsSinceEpoch,
          ),
        );
    return;
  }

  /// Returns the timestamp of the most recently cached report for the given
  /// type, used by the staleness pill on the reports screen.
  Future<DateTime?> lastFetchedAtFor(String type) async {
    final g = _gid();
    if (g == null) return null;
    final query = db.select(db.cachedEntities)
      ..where((t) => t.groupId.equals(g))
      ..where((t) => t.entityType.equals(type))
      ..orderBy([(t) => OrderingTerm.desc(t.updatedAt)]);
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(row.updatedAt, isUtc: true);
  }

  Future<void> invalidateAll() async {
    final g = _gid();
    if (g == null) return;
    await (db.delete(db.cachedEntities)
          ..where((t) => t.groupId.equals(g))
          ..where((t) => t.entityType.isIn([_insuranceType, _bomType])))
        .go();
  }

  @override
  Future<Uint8List> getInsurancePdf({
    List<String> locationIds = const [],
    List<String> tagIds = const [],
    bool insuredOnly = false,
    CancelToken? cancelToken,
  }) async {
    final g = _gid();
    final h = _hashParams({
      'locations': locationIds.join(','),
      'tags': tagIds.join(','),
      'insured': insuredOnly,
    });
    final id = 'pdf:$h';

    if (g != null) {
      final hit = await _read(g, _insuranceType, id);
      if (hit != null) {
        final capturedG = g;
        scheduleMicrotask(
          () => _maybeRefreshInsurance(
            capturedG,
            id,
            locationIds: locationIds,
            tagIds: tagIds,
            insuredOnly: insuredOnly,
          ),
        );
        final payload = hit['payload'];
        if (payload is String) {
          return Uint8List.fromList(base64Decode(payload));
        }
      }
    }

    final fresh = await _inner.getInsurancePdf(
      locationIds: locationIds,
      tagIds: tagIds,
      insuredOnly: insuredOnly,
      cancelToken: cancelToken,
    );
    if (g != null) {
      await _writeBytes(g, _insuranceType, id, fresh);
    }
    return fresh;
  }

  Future<void> _maybeRefreshInsurance(
    int g,
    String id, {
    required List<String> locationIds,
    required List<String> tagIds,
    required bool insuredOnly,
  }) async {
    try {
      final fresh = await _inner.getInsurancePdf(
        locationIds: locationIds,
        tagIds: tagIds,
        insuredOnly: insuredOnly,
      );
      await _writeBytes(g, _insuranceType, id, fresh);
    } catch (e) {
      printLog('[CachedReportsRepository] refresh insurance failed: $e');
    }
  }

  @override
  Future<Uint8List> getBomCsv({CancelToken? cancelToken}) async {
    final g = _gid();
    const id = 'csv';

    if (g != null) {
      final hit = await _read(g, _bomType, id);
      if (hit != null) {
        final capturedG = g;
        scheduleMicrotask(() => _maybeRefreshBom(capturedG));
        final payload = hit['payload'];
        if (payload is String) {
          return Uint8List.fromList(base64Decode(payload));
        }
      }
    }

    final fresh = await _inner.getBomCsv(cancelToken: cancelToken);
    if (g != null) {
      await _writeBytes(g, _bomType, id, fresh);
    }
    return fresh;
  }

  Future<void> _maybeRefreshBom(int g) async {
    try {
      final fresh = await _inner.getBomCsv();
      await _writeBytes(g, _bomType, 'csv', fresh);
    } catch (e) {
      printLog('[CachedReportsRepository] refresh bom failed: $e');
    }
  }
}
