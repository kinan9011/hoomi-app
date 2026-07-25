import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/background/background_tasks.dart';
import 'package:hoomi_app/core/network/force_offline_provider.dart';
import 'package:hoomi_app/core/offline/attachment_upload_queue.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockDio extends Mock implements Dio {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    registerFallbackValue(RequestOptions(path: '/api/v1/items/x/attachments'));
    registerFallbackValue(
      AttachmentUploadProgress(uploadedOffset: 0),
    );
  });

  group('runAttachmentResume', () {
    late AppDatabase db;

    setUp(() {
      db = AppDatabase.forTesting(NativeDatabase.memory());
    });

    tearDown(() async {
      await db.close();
    });

    Future<void> enqueueAttachment(
      String uploadId, {
      String? path,
      int groupId = 1,
    }) async {
      final resolvedPath = path ??
          '${Directory.systemTemp.path}/$uploadId.bin';
      // ponytail: real file existence matters for the missing-file
      // diagnostics path; tests below explicitly create or skip files.
      if (path != null) {
        final file = File(path);
        if (!await file.exists()) {
          await file.writeAsBytes(List<int>.filled(10, 1));
          addTearDown(() async {
            if (await file.exists()) await file.delete();
          });
        }
      } else {
        final file = File(resolvedPath);
        await file.writeAsBytes(List<int>.filled(10, 1));
        addTearDown(() async {
          if (await file.exists()) await file.delete();
        });
      }
      await db.into(db.attachmentUploadEntries).insert(
            AttachmentUploadEntriesCompanion.insert(
              uploadId: uploadId,
              groupId: groupId,
              sessionId: const Value(null),
              localFilePath: resolvedPath,
              targetEntityType: 'item',
              targetEntityId: 'item-$uploadId',
              byteSize: 10,
              createdAt: DateTime.utc(2026, 7, 25, 12).millisecondsSinceEpoch,
              updatedAt: DateTime.utc(2026, 7, 25, 12).millisecondsSinceEpoch,
            ),
          );
    }

    test('force-offline override makes the resume bail out cleanly', () async {
      SharedPreferences.setMockInitialValues({
        kForceOfflinePrefKey: true,
        // Auth token is irrelevant when force-offline wins — the override is
        // checked first.
        'auth_token': 'token-irrelevant',
      });
      final dio = _MockDio();

      final result = await runAttachmentResume(
        dio: dio,
        db: db,
        groupId: 1,
      );

      expect(result, isTrue);
      verifyNever(() => dio.post(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ));
      expect(await db.select(db.attachmentUploadEntries).get(), isEmpty);
    });

    test('missing auth token makes the resume bail out cleanly', () async {
      SharedPreferences.setMockInitialValues({});
      FlutterSecureStorage.setMockInitialValues(<String, String>{});
      final dio = _MockDio();

      final result = await runAttachmentResume(
        dio: dio,
        db: db,
        groupId: 1,
      );

      expect(result, isTrue);
      verifyNever(() => dio.post(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ));
    });

    test('no active group (groupId <= 0) makes the resume bail out cleanly',
        () async {
      SharedPreferences.setMockInitialValues({});
      FlutterSecureStorage.setMockInitialValues({'auth_token': 'token'});
      final dio = _MockDio();

      final result = await runAttachmentResume(
        dio: dio,
        db: db,
        groupId: 0,
      );

      expect(result, isTrue);
      verifyNever(() => dio.post(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ));
    });

    test(
      'normal path drains pending attachments through the queue/worker pair '
      'after the sync-pull cache refresh',
      () async {
        SharedPreferences.setMockInitialValues({});
        FlutterSecureStorage.setMockInitialValues({'auth_token': 'token'});
        await enqueueAttachment('upload-1');
        await enqueueAttachment('upload-2');

        // ponytail: swap Dio's post() with a permissive stub so the
        // production Dio transport exercises the same code path without
        // needing a real multipart transport. The transport uses
        // `<void>` as the response type, so the mock must match.
        final dio = _MockDio();
        when(
          () => dio.post<void>(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer(
          (_) async => Response<void>(
            requestOptions: RequestOptions(path: '/api/v1/items/x/attachments'),
            statusCode: 200,
          ),
        );

        final result = await runAttachmentResume(
          dio: dio,
          db: db,
          groupId: 1,
        );

        expect(result, isTrue);
        final rows = await db.select(db.attachmentUploadEntries).get();
        expect(rows, hasLength(2));
        for (final row in rows) {
          expect(row.status, 'completed',
              reason: 'lastError=${row.lastError}');
          expect(row.uploadedOffset, 10);
          expect(row.lastError, isNull);
          expect(row.updatedAt, greaterThan(0));
        }
        verify(
          () => dio.post<void>(
            any(),
            data: any(named: 'data'),
            options: any(named: 'options'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(2);
      },
    );

    test('returns true even when the worker throws (best-effort contract)',
        () async {
      SharedPreferences.setMockInitialValues({});
      FlutterSecureStorage.setMockInitialValues({'auth_token': 'token'});
      // Enqueue an attachment whose target entity type is unsupported —
      // DioAttachmentUploadTransport throws StateError on non-item targets,
      // simulating a transient failure that must not break the contract.
      final file = File('${Directory.systemTemp.path}/unsupported');
      await file.writeAsBytes(List<int>.filled(10, 1));
      addTearDown(() async {
        if (await file.exists()) await file.delete();
      });
      await db.into(db.attachmentUploadEntries).insert(
            AttachmentUploadEntriesCompanion.insert(
              uploadId: 'unsupported-1',
              groupId: 1,
              sessionId: const Value(null),
              localFilePath: file.path,
              // 'meter' is unsupported by the current transport; the worker
              // marks the row failed with a persisted error/timestamp.
              targetEntityType: 'meter',
              targetEntityId: 'meter-1',
              byteSize: 10,
              createdAt: DateTime.utc(2026, 7, 25, 12).millisecondsSinceEpoch,
              updatedAt: DateTime.utc(2026, 7, 25, 12).millisecondsSinceEpoch,
            ),
          );

      final dio = _MockDio();
      final result = await runAttachmentResume(
        dio: dio,
        db: db,
        groupId: 1,
      );

      expect(result, isTrue);
      final failedRow = await (db.select(db.attachmentUploadEntries)
            ..where((t) => t.uploadId.equals('unsupported-1')))
          .getSingle();
      expect(failedRow.status, 'failed');
      expect(failedRow.lastError, isNotNull);
      expect(failedRow.lastError, contains('meter'));
    });

    test(
      'persists updatedAt and lastError so the foreground UI diagnostics '
      'reflect the background attempt',
      () async {
        SharedPreferences.setMockInitialValues({});
        FlutterSecureStorage.setMockInitialValues({'auth_token': 'token'});
        final missingPath = '${Directory.systemTemp.path}/never-uploaded.bin';
        // Intentionally NOT creating the file so the worker marks it failed
        // with a permanent 'Local file is missing' diagnostic.
        await db.into(db.attachmentUploadEntries).insert(
              AttachmentUploadEntriesCompanion.insert(
                uploadId: 'missing-1',
                groupId: 1,
                sessionId: const Value(null),
                localFilePath: missingPath,
                targetEntityType: 'item',
                targetEntityId: 'item-missing',
                byteSize: 10,
                createdAt: DateTime.utc(2026, 6, 1).millisecondsSinceEpoch,
                updatedAt: DateTime.utc(2026, 6, 1).millisecondsSinceEpoch,
              ),
            );

        final dio = _MockDio();
        final result = await runAttachmentResume(
          dio: dio,
          db: db,
          groupId: 1,
        );

        expect(result, isTrue);
        final row = await (db.select(db.attachmentUploadEntries)
              ..where((t) => t.uploadId.equals('missing-1')))
            .getSingle();
        expect(row.status, 'failed');
        expect(row.lastError, contains('Local file is missing'));
        // Foreground diagnostics rely on updatedAt > 0; ensure the
        // background attempt actually wrote a fresh timestamp.
        expect(row.updatedAt, greaterThan(DateTime.utc(2026, 6, 1)
            .millisecondsSinceEpoch));
      },
    );
  });
}
