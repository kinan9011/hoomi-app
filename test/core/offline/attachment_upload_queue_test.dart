import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/attachment_upload_queue.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';

void main() {
  late AppDatabase db;
  late AttachmentUploadQueue queue;
  final clock = DateTime.utc(2026, 7, 25, 12);

  setUp(() {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    queue = AttachmentUploadQueue(db: db, clock: () => clock);
  });

  tearDown(() => db.close());

  test('persists upload identity, scope, target, and progress', () async {
    final record = await queue.enqueue(
      uploadId: 'upload-1',
      groupId: 7,
      sessionId: 'session-1',
      localFilePath: '/tmp/photo.jpg',
      targetEntityType: 'item',
      targetEntityId: 'item-1',
      byteSize: 100,
    );

    await queue.markProgress(
      'upload-1',
      uploadedOffset: 40,
      completedChunks: {0, 1},
    );

    final relaunchedQueue = AttachmentUploadQueue(db: db, clock: () => clock);
    final pending = await relaunchedQueue.listPending(groupId: 7);

    expect(record.uploadId, 'upload-1');
    expect(pending.single.groupId, 7);
    expect(pending.single.sessionId, 'session-1');
    expect(pending.single.localFilePath, '/tmp/photo.jpg');
    expect(pending.single.targetEntityType, 'item');
    expect(pending.single.targetEntityId, 'item-1');
    expect(pending.single.byteSize, 100);
    expect(pending.single.uploadedOffset, 40);
    expect(pending.single.completedChunks, {0, 1});
    expect(pending.single.status, AttachmentUploadStatus.uploading);
  });

  test(
    'keeps queue reads isolated by group and separates failed rows',
    () async {
      await queue.enqueue(
        uploadId: 'group-1',
        groupId: 1,
        sessionId: null,
        localFilePath: '/tmp/one',
        targetEntityType: 'item',
        targetEntityId: 'item-1',
        byteSize: 1,
      );
      await queue.enqueue(
        uploadId: 'group-2',
        groupId: 2,
        sessionId: null,
        localFilePath: '/tmp/two',
        targetEntityType: 'item',
        targetEntityId: 'item-2',
        byteSize: 1,
      );

      await queue.markFailed('group-1', error: 'permanent');

      expect((await queue.listPending(groupId: 1)), isEmpty);
      expect((await queue.listPending(groupId: 2)).single.uploadId, 'group-2');
      expect(
        (await queue.listFailed(groupId: 1)).single.lastError,
        'permanent',
      );
      expect(await queue.listFailed(groupId: 2), isEmpty);
    },
  );

  test(
    'retryable failures remain pending with persisted retry metadata',
    () async {
      await queue.enqueue(
        uploadId: 'retry-1',
        groupId: 1,
        sessionId: 'session',
        localFilePath: '/tmp/retry',
        targetEntityType: 'item',
        targetEntityId: 'item-1',
        byteSize: 10,
      );

      await queue.markFailed(
        'retry-1',
        error: TimeoutException('network'),
        retryable: true,
        retryAfter: const Duration(seconds: 5),
      );

      final pending = await queue.listPending(
        groupId: 1,
        now: clock.add(const Duration(seconds: 6)),
      );
      expect(pending, hasLength(1));
      expect(pending.single.retryCount, 1);
      expect(
        pending.single.nextAttemptAt,
        clock.add(const Duration(seconds: 5)).toLocal(),
      );
      expect((await queue.listFailed(groupId: 1)), isEmpty);
    },
  );

  test('completed uploads leave pending and failed lists', () async {
    await queue.enqueue(
      uploadId: 'complete-1',
      groupId: 1,
      sessionId: null,
      localFilePath: '/tmp/complete',
      targetEntityType: 'item',
      targetEntityId: 'item-1',
      byteSize: 10,
    );

    await queue.markComplete('complete-1');

    expect(await queue.listPending(groupId: 1), isEmpty);
    expect(await queue.listFailed(groupId: 1), isEmpty);
    expect(
      (await queue.listAll(groupId: 1)).single.status,
      AttachmentUploadStatus.completed,
    );
  });
}
