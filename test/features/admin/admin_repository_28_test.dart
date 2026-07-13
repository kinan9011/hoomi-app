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

  group('AdminRepository Phase 28', () {
    // REPO28-01: fetchLandingPage()
    test(
      'REPO28-01: fetchLandingPage() returns LandingPageContent with non-null content field',
      () async {
        when(
          () => mockDio.get<Map<String, dynamic>>(
            '/api/v1/admin/landing-page',
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {'content': '<html><body>Hello</body></html>'},
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.fetchLandingPage();
        expect(result, isA<LandingPageContent>());
        expect(result.customHtml, isNotNull);
      },
    );

    // REPO28-02: saveLandingPage()
    test(
      'REPO28-02: saveLandingPage calls PUT /api/v1/admin/landing-page',
      () async {
        when(
          () => mockDio.put<void>(
            '/api/v1/admin/landing-page',
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: null,
            statusCode: 204,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        await repository.saveLandingPage('<html>');
        verify(
          () => mockDio.put<void>(
            '/api/v1/admin/landing-page',
            data: any(named: 'data'),
          ),
        ).called(1);
      },
    );

    // REPO28-03: fetchAuthProviders()
    test(
      'REPO28-03: fetchAuthProviders() returns List<AuthProvider>',
      () async {
        when(
          () => mockDio.get<dynamic>('/api/v1/admin/auth/providers'),
        ).thenAnswer(
          (_) async => Response(
            data: [
              {
                'id': 'p1',
                'name': 'Google',
                'clientId': 'cid',
                'clientSecret': null,
                'callbackUrl': null,
                'enabled': true,
              },
            ],
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.fetchAuthProviders();
        expect(result, isA<List<AuthProvider>>());
      },
    );

    // REPO28-04: createAuthProvider, updateAuthProvider, deleteAuthProvider
    test(
      'REPO28-04a: createAuthProvider(input) calls POST /api/v1/admin/auth/providers',
      () async {
        final input = AuthProviderInput(
          name: 'Google',
          clientId: 'cid',
          clientSecret: 'secret',
          callbackUrl: null,
          enabled: true,
        );
        when(
          () => mockDio.post<Map<String, dynamic>>(
            '/api/v1/admin/auth/providers',
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'id': 'p1',
              'name': 'Google',
              'clientId': 'cid',
              'clientSecret': null,
              'callbackUrl': null,
              'enabled': true,
            },
            statusCode: 201,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.createAuthProvider(input);
        expect(result, isA<AuthProvider>());
        verify(
          () => mockDio.post<Map<String, dynamic>>(
            '/api/v1/admin/auth/providers',
            data: any(named: 'data'),
          ),
        ).called(1);
      },
    );

    test(
      'REPO28-04b: updateAuthProvider(id, input) calls PUT /api/v1/admin/auth/providers/id',
      () async {
        final input = AuthProviderInput(
          name: 'Google',
          clientId: 'cid',
          clientSecret: 'secret',
          callbackUrl: null,
          enabled: true,
        );
        when(
          () => mockDio.put<Map<String, dynamic>>(
            '/api/v1/admin/auth/providers/p1',
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'id': 'p1',
              'name': 'Google',
              'clientId': 'cid',
              'clientSecret': null,
              'callbackUrl': null,
              'enabled': true,
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.updateAuthProvider('p1', input);
        expect(result, isA<AuthProvider>());
        verify(
          () => mockDio.put<Map<String, dynamic>>(
            '/api/v1/admin/auth/providers/p1',
            data: any(named: 'data'),
          ),
        ).called(1);
      },
    );

    test(
      'REPO28-04c: deleteAuthProvider(id) calls DELETE /api/v1/admin/auth/providers/id',
      () async {
        when(
          () => mockDio.delete<void>('/api/v1/admin/auth/providers/p1'),
        ).thenAnswer(
          (_) async => Response(
            data: null,
            statusCode: 204,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        await repository.deleteAuthProvider('p1');
        verify(
          () => mockDio.delete<void>('/api/v1/admin/auth/providers/p1'),
        ).called(1);
      },
    );

    // REPO28-05: backup operations
    test(
      'REPO28-05a: startExport returns BackupJob with non-null id',
      () async {
        when(
          () => mockDio.post<Map<String, dynamic>>(
            BackupsApiPaths.export,
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {'id': 'job1', 'status': 'pending', 'progress': 0.0},
            statusCode: 202,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.startExport(['all']);
        expect(result, isA<BackupJob>());
        expect(result.id, isNotNull);
      },
    );

    test(
      'REPO28-05b: fetchBackupJob(jobId) returns BackupJob',
      () async {
        when(
          () => mockDio.get<Map<String, dynamic>>(
            BackupsApiPaths.job('job1'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {'id': 'job1', 'status': 'complete', 'progress': 1.0},
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.fetchBackupJob('job1');
        expect(result, isA<BackupJob>());
      },
    );

    test(
      'REPO28-05c: importBackup completes',
      () async {
        when(
          () => mockDio.post<void>(
            BackupsApiPaths.import_,
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: null,
            statusCode: 204,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        await expectLater(
          repository.importBackup('/tmp/backup.zip', 'merge'),
          completes,
        );
      },
    );

    test(
      'REPO28-05d: deleteBackup(id) completes',
      () async {
        when(
          () => mockDio.delete<void>(BackupsApiPaths.file('b1')),
        ).thenAnswer(
          (_) async => Response(
            data: null,
            statusCode: 204,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        await expectLater(repository.deleteBackup('b1'), completes);
      },
    );

    // REPO28-06: schedules
    test(
      'REPO28-06a: fetchSchedules() returns List<BackupSchedule>',
      () async {
        when(
          () => mockDio.get<dynamic>(BackupsApiPaths.schedules),
        ).thenAnswer(
          (_) async => Response(
            data: [
              {
                'id': 's1',
                'label': 'Daily',
                'cron': '0 2 * * *',
                'nextRun': null,
              },
            ],
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.fetchSchedules();
        expect(result, isA<List<BackupSchedule>>());
      },
    );

    test(
      'REPO28-06b: createSchedule(input) returns BackupSchedule',
      () async {
        final input = BackupScheduleInput(label: 'Daily', cron: '0 2 * * *');
        when(
          () => mockDio.post<Map<String, dynamic>>(
            BackupsApiPaths.schedules,
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'id': 's1',
              'label': 'Daily',
              'cron': '0 2 * * *',
              'nextRun': null,
            },
            statusCode: 201,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.createSchedule(input);
        expect(result, isA<BackupSchedule>());
      },
    );

    test(
      'REPO28-06c: updateSchedule(id, input) returns BackupSchedule',
      () async {
        final input = BackupScheduleInput(label: 'Weekly', cron: '0 2 * * 0');
        when(
          () => mockDio.put<Map<String, dynamic>>(
            BackupsApiPaths.schedule('s1'),
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: {
              'id': 's1',
              'label': 'Weekly',
              'cron': '0 2 * * 0',
              'nextRun': null,
            },
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.updateSchedule('s1', input);
        expect(result, isA<BackupSchedule>());
      },
    );

    test(
      'REPO28-06d: deleteSchedule(id) completes',
      () async {
        when(
          () => mockDio.delete<void>(BackupsApiPaths.schedule('s1')),
        ).thenAnswer(
          (_) async => Response(
            data: null,
            statusCode: 204,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        await expectLater(repository.deleteSchedule('s1'), completes);
      },
    );

    // REPO28-07: modules
    test(
      'REPO28-07a: fetchModules() returns List<AppModule>',
      () async {
        when(
          () => mockDio.get<dynamic>('/api/v1/admin/modules'),
        ).thenAnswer(
          (_) async => Response(
            data: [
              {
                'id': 'm1',
                'name': 'Maintenance',
                'description': 'Maintenance module',
                'enabled': true,
              },
            ],
            statusCode: 200,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        final result = await repository.fetchModules();
        expect(result, isA<List<AppModule>>());
      },
    );

    test(
      'REPO28-07b: toggleModule(id, true) completes',
      () async {
        when(
          () => mockDio.put<void>(
            '/api/v1/admin/modules/m1',
            data: any(named: 'data'),
          ),
        ).thenAnswer(
          (_) async => Response(
            data: null,
            statusCode: 204,
            requestOptions: RequestOptions(path: ''),
          ),
        );

        await expectLater(repository.toggleModule('m1', true), completes);
      },
    );
  });
}
