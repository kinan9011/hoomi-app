import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/dio_provider.dart';
import 'attachment_upload_queue.dart';
import 'attachment_upload_worker.dart';
import 'offline_database_provider.dart';
import 'outbox_controller_provider.dart';

/// Riverpod-facing facade for the durable attachment queue. It owns only
/// attachment state; JSON outbox flushing remains entirely in SyncEngine.
class AttachmentController extends ChangeNotifier {
  AttachmentController({
    required AttachmentUploadQueue queue,
    required AttachmentUploadWorker worker,
    required int? Function() activeGroupId,
    String? Function()? sessionIdProvider,
  }) : _queue = queue,
       _worker = worker,
       _activeGroupId = activeGroupId,
       _sessionIdProvider = sessionIdProvider;

  final AttachmentUploadQueue _queue;
  final AttachmentUploadWorker _worker;
  final int? Function() _activeGroupId;
  final String? Function()? _sessionIdProvider;
  bool _uploading = false;
  bool _disposed = false;

  int pendingAttachmentCount = 0;
  int failedAttachmentCount = 0;
  int completedAttachmentCount = 0;
  int totalAttachmentCount = 0;

  bool get isUploading => _uploading;

  Future<AttachmentUploadRecord> enqueue({
    String? uploadId,
    required String localFilePath,
    required String targetEntityType,
    required String targetEntityId,
    required int byteSize,
  }) async {
    final groupId = _activeGroupId();
    if (groupId == null) {
      throw StateError(
        'AttachmentController.enqueue called without active group',
      );
    }
    final record = await _queue.enqueue(
      uploadId: uploadId,
      groupId: groupId,
      sessionId: _sessionIdProvider?.call(),
      localFilePath: localFilePath,
      targetEntityType: targetEntityType,
      targetEntityId: targetEntityId,
      byteSize: byteSize,
    );
    await refresh();
    return record;
  }

  Future<void> resync() async {
    final groupId = _activeGroupId();
    if (groupId == null) {
      _uploading = false;
      _clearCounts();
      return;
    }
    _uploading = true;
    notifyListeners();
    try {
      await _worker.drain(groupId: groupId, onChanged: refresh);
    } finally {
      _uploading = false;
      await refresh();
    }
  }

  Future<void> retry(String uploadId) async {
    await _queue.retry(uploadId);
    await refresh();
  }

  Future<void> refresh() async {
    final groupId = _activeGroupId();
    if (groupId == null) {
      _clearCounts();
      return;
    }
    final rows = await _queue.listAll(groupId: groupId);
    pendingAttachmentCount = rows
        .where(
          (row) =>
              row.status == AttachmentUploadStatus.pending ||
              row.status == AttachmentUploadStatus.uploading,
        )
        .length;
    failedAttachmentCount = rows
        .where((row) => row.status == AttachmentUploadStatus.failed)
        .length;
    completedAttachmentCount = rows
        .where((row) => row.status == AttachmentUploadStatus.completed)
        .length;
    totalAttachmentCount = rows.length;
    notifyListeners();
  }

  /// [refresh] / [resync] finish asynchronously and may land after the
  /// provider rebuilt and disposed this controller.
  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  void _clearCounts() {
    pendingAttachmentCount = 0;
    failedAttachmentCount = 0;
    completedAttachmentCount = 0;
    totalAttachmentCount = 0;
    notifyListeners();
  }
}

final attachmentUploadTransportProvider = Provider<AttachmentUploadTransport>(
  (ref) => DioAttachmentUploadTransport(ref.watch(dioProvider)),
);

final attachmentControllerProvider =
    ChangeNotifierProvider<AttachmentController>((ref) {
      final queue = AttachmentUploadQueue(db: ref.watch(appDatabaseProvider));
      final worker = AttachmentUploadWorker(
        queue: queue,
        transport: ref.watch(attachmentUploadTransportProvider),
      );
      final controller = AttachmentController(
        queue: queue,
        worker: worker,
        activeGroupId: () => ref.read(outboxActiveGroupIdProvider),
        sessionIdProvider: () => ref.read(outboxSessionIdProvider),
      );
      unawaited(controller.refresh());
      // ChangeNotifierProvider already disposes the notifier; an extra
      // ref.onDispose(controller.dispose) double-disposes and throws in debug.
      return controller;
    });
