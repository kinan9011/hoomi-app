import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';

import 'hoomi_offline_database.dart';

enum AttachmentUploadStatus { pending, uploading, failed, completed }

/// Immutable queue view. [uploadedOffset] and [completedChunks] are exposed
/// for a chunk-capable transport; the current backend transport intentionally
/// uses file-level uploads and only advances them after the whole file lands.
class AttachmentUploadRecord {
  const AttachmentUploadRecord({
    required this.uploadId,
    required this.groupId,
    required this.sessionId,
    required this.localFilePath,
    required this.targetEntityType,
    required this.targetEntityId,
    required this.byteSize,
    required this.uploadedOffset,
    required this.completedChunks,
    required this.retryCount,
    required this.status,
    required this.nextAttemptAt,
    required this.lastError,
    required this.createdAt,
    required this.updatedAt,
  });

  final String uploadId;
  final int groupId;
  final String? sessionId;
  final String localFilePath;
  final String targetEntityType;
  final String targetEntityId;
  final int byteSize;
  final int uploadedOffset;
  final Set<int> completedChunks;
  final int retryCount;
  final AttachmentUploadStatus status;
  final DateTime? nextAttemptAt;
  final String? lastError;
  final DateTime createdAt;
  final DateTime updatedAt;

  AttachmentUploadProgress get progress => AttachmentUploadProgress(
    uploadedOffset: uploadedOffset,
    completedChunks: completedChunks,
  );
}

class AttachmentUploadProgress {
  const AttachmentUploadProgress({
    required this.uploadedOffset,
    this.completedChunks = const <int>{},
  });

  final int uploadedOffset;
  final Set<int> completedChunks;
}

/// Drift-backed persistence for attachment uploads. It never reads or writes
/// [AppDatabase.outboxEntries], so attachment retries cannot serialize JSON
/// mutations.
class AttachmentUploadQueue {
  AttachmentUploadQueue({
    required AppDatabase db,
    DateTime Function()? clock,
    Random? random,
  }) : _db = db,
       _clock = clock ?? DateTime.now,
       _random = random ?? Random.secure();

  final AppDatabase _db;
  final DateTime Function() _clock;
  final Random _random;

  Future<AttachmentUploadRecord> enqueue({
    String? uploadId,
    required int groupId,
    required String? sessionId,
    required String localFilePath,
    required String targetEntityType,
    required String targetEntityId,
    required int byteSize,
  }) async {
    if (groupId <= 0) {
      throw ArgumentError.value(groupId, 'groupId');
    }
    if (localFilePath.isEmpty) {
      throw ArgumentError.value(localFilePath, 'localFilePath');
    }
    if (targetEntityType.isEmpty) {
      throw ArgumentError.value(targetEntityType, 'targetEntityType');
    }
    if (targetEntityId.isEmpty) {
      throw ArgumentError.value(targetEntityId, 'targetEntityId');
    }
    if (byteSize < 0) throw ArgumentError.value(byteSize, 'byteSize');

    final now = _clock();
    final id = uploadId ?? _generateUploadId(now);
    await _db
        .into(_db.attachmentUploadEntries)
        .insert(
          AttachmentUploadEntriesCompanion.insert(
            uploadId: id,
            groupId: groupId,
            sessionId: Value(sessionId),
            localFilePath: localFilePath,
            targetEntityType: targetEntityType,
            targetEntityId: targetEntityId,
            byteSize: byteSize,
            createdAt: now.millisecondsSinceEpoch,
            updatedAt: now.millisecondsSinceEpoch,
          ),
        );
    return _recordFromRow(
      (await (_db.select(
        _db.attachmentUploadEntries,
      )..where((t) => t.uploadId.equals(id))).getSingle()),
    );
  }

  Future<List<AttachmentUploadRecord>> listPending({
    required int groupId,
    DateTime? now,
  }) async {
    final rows =
        await (_db.select(_db.attachmentUploadEntries)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.status.isIn(const ['pending', 'uploading']))
              ..orderBy([
                (t) => OrderingTerm.asc(t.createdAt),
                (t) => OrderingTerm.asc(t.uploadId),
              ]))
            .get();
    final nowMs = (now ?? _clock()).millisecondsSinceEpoch;
    return rows
        .where(
          (row) => row.nextAttemptAt == null || row.nextAttemptAt! <= nowMs,
        )
        .map(_recordFromRow)
        .toList(growable: false);
  }

  Future<List<AttachmentUploadRecord>> listFailed({
    required int groupId,
  }) async {
    final rows =
        await (_db.select(_db.attachmentUploadEntries)
              ..where((t) => t.groupId.equals(groupId))
              ..where((t) => t.status.equals('failed'))
              ..orderBy([(t) => OrderingTerm.asc(t.updatedAt)]))
            .get();
    return rows.map(_recordFromRow).toList(growable: false);
  }

  Future<List<AttachmentUploadRecord>> listAll({required int groupId}) async {
    final rows =
        await (_db.select(_db.attachmentUploadEntries)
              ..where((t) => t.groupId.equals(groupId))
              ..orderBy([
                (t) => OrderingTerm.asc(t.createdAt),
                (t) => OrderingTerm.asc(t.uploadId),
              ]))
            .get();
    return rows.map(_recordFromRow).toList(growable: false);
  }

  Future<void> markProgress(
    String uploadId, {
    required int uploadedOffset,
    Set<int> completedChunks = const <int>{},
  }) async {
    final row = await _row(uploadId);
    if (uploadedOffset < 0 || uploadedOffset > row.byteSize) {
      throw ArgumentError.value(uploadedOffset, 'uploadedOffset');
    }
    final now = _clock().millisecondsSinceEpoch;
    await (_db.update(
      _db.attachmentUploadEntries,
    )..where((t) => t.uploadId.equals(uploadId))).write(
      AttachmentUploadEntriesCompanion(
        uploadedOffset: Value(uploadedOffset),
        completedChunksJson: Value(_encodeChunks(completedChunks)),
        status: const Value('uploading'),
        nextAttemptAt: const Value(null),
        lastError: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  Future<void> markComplete(String uploadId) async {
    final row = await _row(uploadId);
    final now = _clock().millisecondsSinceEpoch;
    await (_db.update(
      _db.attachmentUploadEntries,
    )..where((t) => t.uploadId.equals(uploadId))).write(
      AttachmentUploadEntriesCompanion(
        uploadedOffset: Value(row.byteSize),
        status: const Value('completed'),
        nextAttemptAt: const Value(null),
        lastError: const Value(null),
        updatedAt: Value(now),
      ),
    );
  }

  /// Permanent failures become visible in diagnostics. A transient failure
  /// stays pending but receives a persisted next-attempt time, so a process
  /// restart cannot bypass its backoff.
  Future<void> markFailed(
    String uploadId, {
    required Object error,
    bool retryable = false,
    Duration? retryAfter,
  }) async {
    final row = await _row(uploadId);
    if (retryable && retryAfter == null) {
      throw ArgumentError('retryAfter is required for retryable failures');
    }
    final now = _clock();
    await (_db.update(
      _db.attachmentUploadEntries,
    )..where((t) => t.uploadId.equals(uploadId))).write(
      AttachmentUploadEntriesCompanion(
        retryCount: retryable
            ? Value(row.retryCount + 1)
            : const Value.absent(),
        status: Value(retryable ? 'pending' : 'failed'),
        nextAttemptAt: Value(
          retryable ? now.add(retryAfter!).millisecondsSinceEpoch : null,
        ),
        lastError: Value(error.toString()),
        updatedAt: Value(now.millisecondsSinceEpoch),
      ),
    );
  }

  Future<void> retry(String uploadId) async {
    await _row(uploadId);
    await (_db.update(
      _db.attachmentUploadEntries,
    )..where((t) => t.uploadId.equals(uploadId))).write(
      const AttachmentUploadEntriesCompanion(
        status: Value('pending'),
        nextAttemptAt: Value(null),
        lastError: Value(null),
      ),
    );
  }

  Future<AttachmentUploadEntry> _row(String uploadId) {
    return (_db.select(
      _db.attachmentUploadEntries,
    )..where((t) => t.uploadId.equals(uploadId))).getSingle();
  }

  AttachmentUploadRecord _recordFromRow(AttachmentUploadEntry row) {
    final decoded = jsonDecode(row.completedChunksJson);
    final chunks = decoded is List
        ? decoded.whereType<num>().map((value) => value.toInt()).toSet()
        : <int>{};
    return AttachmentUploadRecord(
      uploadId: row.uploadId,
      groupId: row.groupId,
      sessionId: row.sessionId,
      localFilePath: row.localFilePath,
      targetEntityType: row.targetEntityType,
      targetEntityId: row.targetEntityId,
      byteSize: row.byteSize,
      uploadedOffset: row.uploadedOffset,
      completedChunks: chunks,
      retryCount: row.retryCount,
      status: AttachmentUploadStatus.values.firstWhere(
        (status) => status.name == row.status,
        orElse: () => AttachmentUploadStatus.pending,
      ),
      nextAttemptAt: row.nextAttemptAt == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(row.nextAttemptAt!),
      lastError: row.lastError,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
    );
  }

  String _generateUploadId(DateTime now) {
    final suffix = List<int>.generate(
      6,
      (_) => _random.nextInt(256),
    ).map((value) => value.toRadixString(16).padLeft(2, '0')).join();
    return 'attachment-${now.microsecondsSinceEpoch}-$suffix';
  }

  String _encodeChunks(Set<int> chunks) {
    final sorted = chunks.toList()..sort();
    return jsonEncode(sorted);
  }
}
