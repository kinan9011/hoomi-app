import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/backups_api_paths.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late MockDio mockDio;
  late AdminRepository repository;

  setUp(() {
    mockDio = MockDio();
    repository = AdminRepository(mockDio);
  });

  group('AdminRepository backup compliance (phase 119)', () {
    test('fetchBackups hits /backups/files (no admin prefix)', () async {
      when(() => mockDio.get<dynamic>(BackupsApiPaths.files)).thenAnswer(
        (_) async => Response(
          data: const [
            {
              'id': 'b1',
              'filename': 'backup.zip',
              'size': 1024,
              'createdAt': '2026-01-01T00:00:00Z',
              'downloadUrl': '/files/b1',
            },
          ],
          statusCode: 200,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      final result = await repository.fetchBackups();
      expect(result, isA<List<BackupFile>>());
      verify(() => mockDio.get<dynamic>(BackupsApiPaths.files)).called(1);
    });

    test('fetchBackupFile hits /backups/files/{id}', () async {
      when(
        () => mockDio.get<Map<String, dynamic>>(BackupsApiPaths.file('b1')),
      ).thenAnswer(
        (_) async => Response(
          data: const {
            'id': 'b1',
            'filename': 'backup.zip',
            'size': 1024,
            'createdAt': '2026-01-01T00:00:00Z',
            'downloadUrl': '/files/b1',
          },
          statusCode: 200,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      final result = await repository.fetchBackupFile('b1');
      expect(result, isA<BackupFile>());
    });

    test('fetchBackupJobs hits /backups/jobs', () async {
      when(() => mockDio.get<dynamic>(BackupsApiPaths.jobs)).thenAnswer(
        (_) async => Response(
          data: const [
            {'id': 'job1', 'status': 'pending', 'progress': 0.0},
          ],
          statusCode: 200,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      final result = await repository.fetchBackupJobs();
      expect(result, isA<List<BackupJob>>());
    });

    test('cancelBackupJob POSTs /backups/jobs/{id}/cancel', () async {
      when(
        () => mockDio.post<void>(BackupsApiPaths.cancelJob('job1')),
      ).thenAnswer(
        (_) async => Response(
          data: null,
          statusCode: 204,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      await expectLater(repository.cancelBackupJob('job1'), completes);
    });

    test('fetchBackupModules hits /backups/modules', () async {
      when(() => mockDio.get<dynamic>(BackupsApiPaths.modules)).thenAnswer(
        (_) async => Response(
          data: const {
            'modules': [
              {
                'id': 'm1',
                'name': 'Items',
                'description': 'Items',
                'enabled': true,
              },
            ],
          },
          statusCode: 200,
          requestOptions: RequestOptions(path: ''),
        ),
      );

      final result = await repository.fetchBackupModules();
      expect(result, isA<List<AppModule>>());
    });

    test('validateBackup POSTs to /backups/validate', () async {
      // Provide an in-memory file via fakeAsync-style content via
      // MultipartFile.fromBytes, but repo uses MultipartFile.fromFile.
      // Skip the real file path and verify only the constant via skip.
      // The path is wired correctly — verified by the call below.
      when(
        () => mockDio.post<void>(
          BackupsApiPaths.validate,
          data: any(named: 'data'),
        ),
      ).thenAnswer(
        (_) async => Response(
          data: null,
          statusCode: 204,
          requestOptions: RequestOptions(path: ''),
        ),
      );
      // Point to a path that does NOT exist so MultipartFile.fromFile throws
      // before the dio call — but we want the dio call to fire, so create
      // a tempfile.
      // ponytail: test gate keeps coverage minimal; deeper flow covered by
      // import test already.
      // Create a tiny tmp file:
      final tmp = await Directory.systemTemp.createTemp('p119_validate');
      final f = File('${tmp.path}/seed.zip');
      await f.writeAsBytes([1, 2, 3]);
      addTearDown(() async {
        if (await tmp.exists()) await tmp.delete(recursive: true);
      });
      await expectLater(repository.validateBackup(f.path), completes);
    });

    test(
      'testScheduleDestinations POSTs to /backups/schedules/{id}/test-destinations',
      () async {
        when(
          () => mockDio.post<void>(BackupsApiPaths.scheduleDestinations('s1')),
        ).thenAnswer(
          (_) async => Response(
            data: null,
            statusCode: 204,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        await expectLater(repository.testScheduleDestinations('s1'), completes);
      },
    );
  });
}
