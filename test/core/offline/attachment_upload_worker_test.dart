import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/attachment_upload_queue.dart';
import 'package:hoomi_app/core/offline/attachment_upload_worker.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';

class _FakeTransport implements AttachmentUploadTransport {
  _FakeTransport({this.delay = Duration.zero, this.failure});

  final Duration delay;
  final Object? failure;
  final List<int> startingOffsets = [];
  int active = 0;
  int maxActive = 0;

  @override
  Future<void> upload(
    AttachmentUploadRecord record, {
    required AttachmentUploadProgress progress,
    required FutureOr<void> Function(AttachmentUploadProgress progress)
    onProgress,
  }) async {
    startingOffsets.add(progress.uploadedOffset);
    active++;
    maxActive = active > maxActive ? active : maxActive;
    try {
      if (failure != null) throw failure!;
      if (delay > Duration.zero) await Future<void>.delayed(delay);
      await onProgress(
        AttachmentUploadProgress(
          uploadedOffset: record.byteSize,
          completedChunks: {0},
        ),
      );
    } finally {
      active--;
    }
  }
}

void main() {
  late AppDatabase db;
  late AttachmentUploadQueue queue;

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    queue = AttachmentUploadQueue(
      db: db,
      clock: () => DateTime.utc(2026, 7, 25, 12),
    );
  });

  tearDown(() => db.close());

  Future<void> enqueue(String id, {String? path}) {
    return queue
        .enqueue(
          uploadId: id,
          groupId: 1,
          sessionId: 'session',
          localFilePath: path ?? File('${Directory.systemTemp.path}/$id').path,
          targetEntityType: 'item',
          targetEntityId: id,
          byteSize: 10,
        )
        .then((_) {});
  }

  test('drains pending uploads with bounded concurrency', () async {
    for (var i = 0; i < 5; i++) {
      final file = File('${Directory.systemTemp.path}/attachment-$i');
      await file.writeAsBytes(List<int>.filled(10, i));
      addTearDown(() async {
        if (await file.exists()) await file.delete();
      });
      await enqueue('upload-$i', path: file.path);
    }
    final transport = _FakeTransport(delay: const Duration(milliseconds: 1));
    final worker = AttachmentUploadWorker(
      queue: queue,
      transport: transport,
      maxConcurrency: 2,
      clock: () => DateTime.utc(2026, 7, 25, 12),
    );

    await worker.drain(groupId: 1);

    expect(transport.maxActive, lessThanOrEqualTo(2));
    expect(await queue.listPending(groupId: 1), isEmpty);
    expect(
      (await queue.listAll(
        groupId: 1,
      )).every((row) => row.status == AttachmentUploadStatus.completed),
      isTrue,
    );
  });

  test('passes persisted progress to a fresh worker after restart', () async {
    final file = File('${Directory.systemTemp.path}/resume-1');
    await file.writeAsBytes(List<int>.filled(10, 1));
    addTearDown(() async {
      if (await file.exists()) await file.delete();
    });
    await enqueue('resume-1', path: file.path);
    await queue.markProgress('resume-1', uploadedOffset: 4);

    final transport = _FakeTransport();
    final worker = AttachmentUploadWorker(
      queue: AttachmentUploadQueue(db: db),
      transport: transport,
      clock: () => DateTime.utc(2026, 7, 25, 12),
    );

    await worker.drain(groupId: 1);

    expect(transport.startingOffsets, [4]);
    expect(
      (await queue.listAll(groupId: 1)).single.status,
      AttachmentUploadStatus.completed,
    );
  });

  test(
    'marks missing files as permanent failures without calling transport',
    () async {
      await enqueue('missing-1', path: '/definitely/missing/file');
      final transport = _FakeTransport();
      final worker = AttachmentUploadWorker(
        queue: queue,
        transport: transport,
        clock: () => DateTime.utc(2026, 7, 25, 12),
      );

      await worker.drain(groupId: 1);

      expect(transport.startingOffsets, isEmpty);
      final failed = await queue.listFailed(groupId: 1);
      expect(failed.single.lastError, contains('Local file is missing'));
    },
  );

  test(
    'persists transient failure backoff and leaves JSON outbox untouched',
    () async {
      final file = File('${Directory.systemTemp.path}/retry-1');
      await file.writeAsBytes(List<int>.filled(10, 1));
      addTearDown(() async {
        if (await file.exists()) await file.delete();
      });
      await enqueue('retry-1', path: file.path);
      final worker = AttachmentUploadWorker(
        queue: queue,
        transport: _FakeTransport(failure: TimeoutException('offline')),
        clock: () => DateTime.utc(2026, 7, 25, 12),
      );

      await worker.drain(groupId: 1);

      final rows = await queue.listAll(groupId: 1);
      expect(rows.single.status, AttachmentUploadStatus.pending);
      expect(rows.single.retryCount, 1);
      expect(rows.single.nextAttemptAt, isNotNull);
      expect(await db.select(db.outboxEntries).get(), isEmpty);
    },
  );
}
