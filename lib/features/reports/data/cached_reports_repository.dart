import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/offline/hoomi_offline_database.dart';
import 'reports_repository.dart';

/// Thrown by [CachedReportsRepository] when the network request failed but a
/// previously generated copy of the same report is stored on the device.
///
/// Callers can still share [bytes], but must tell the user the file is the
/// copy saved at [savedAt] rather than a fresh report.
class CachedReportFallback implements Exception {
  const CachedReportFallback({required this.bytes, required this.savedAt});

  final Uint8List bytes;
  final DateTime savedAt;

  @override
  String toString() => 'CachedReportFallback(savedAt: $savedAt)';
}

/// Cache-aware decorator for [ReportsRepository].
///
/// Phase 162 / OFFREAD-06 + ROLLOUT-04. Reports are always generated from the
/// network so the user never silently shares stale values. The last result
/// per report (and per filter set) is stored; when the network fails it is
/// surfaced as a [CachedReportFallback] so the UI can offer it explicitly.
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

  /// Stable cache key: the filter values themselves, order-independent.
  static String insuranceCacheId({
    required List<String> locationIds,
    required List<String> tagIds,
    required bool insuredOnly,
    String? lang,
  }) {
    final locations = [...locationIds]..sort();
    final tags = [...tagIds]..sort();
    final base =
        'pdf:l=${locations.join(',')};t=${tags.join(',')};i=$insuredOnly';
    return lang == null || lang.isEmpty ? base : '$base;lang=$lang';
  }

  Future<CachedReportFallback?> _readFallback(
    int g,
    String type,
    String id,
  ) async {
    final row =
        await (db.select(db.cachedEntities)
              ..where((t) => t.groupId.equals(g))
              ..where((t) => t.entityType.equals(type))
              ..where((t) => t.entityId.equals(id)))
            .getSingleOrNull();
    if (row == null) return null;
    try {
      return CachedReportFallback(
        bytes: base64Decode(row.payloadJson),
        savedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
      );
    } on FormatException {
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
  }

  Future<Uint8List> _networkFirst(
    String type,
    String id,
    Future<Uint8List> Function() fetch,
  ) async {
    final g = activeGroupId();
    try {
      final fresh = await fetch();
      if (g != null) await _writeBytes(g, type, id, fresh);
      return fresh;
    } on NetworkException {
      final cached = g == null ? null : await _readFallback(g, type, id);
      if (cached == null) rethrow;
      throw cached;
    }
  }

  Future<void> invalidateAll() async {
    final g = activeGroupId();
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
    String? lang,
    CancelToken? cancelToken,
  }) {
    return _networkFirst(
      _insuranceType,
      insuranceCacheId(
        locationIds: locationIds,
        tagIds: tagIds,
        insuredOnly: insuredOnly,
        lang: lang,
      ),
      () => _inner.getInsurancePdf(
        locationIds: locationIds,
        tagIds: tagIds,
        insuredOnly: insuredOnly,
        lang: lang,
        cancelToken: cancelToken,
      ),
    );
  }

  @override
  Future<Uint8List> getBomCsv({CancelToken? cancelToken}) {
    return _networkFirst(
      _bomType,
      'csv',
      () => _inner.getBomCsv(cancelToken: cancelToken),
    );
  }
}
