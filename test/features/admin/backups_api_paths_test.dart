import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/backups_api_paths.dart';

void main() {
  group('BackupsApiPaths', () {
    test('files path matches backend spec', () {
      expect(BackupsApiPaths.files, equals('/api/v1/backups/files'));
    });

    test('file(id) path matches backend spec', () {
      expect(BackupsApiPaths.file('abc'), equals('/api/v1/backups/files/abc'));
    });

    test('jobs path matches backend spec', () {
      expect(BackupsApiPaths.jobs, equals('/api/v1/backups/jobs'));
    });

    test('job(id) path matches backend spec', () {
      expect(BackupsApiPaths.job('j1'), equals('/api/v1/backups/jobs/j1'));
    });

    test('cancelJob(id) path matches backend spec', () {
      expect(
        BackupsApiPaths.cancelJob('j1'),
        equals('/api/v1/backups/jobs/j1/cancel'),
      );
    });

    test('export path matches backend spec', () {
      expect(BackupsApiPaths.export, equals('/api/v1/backups/export'));
    });

    test('import path matches backend spec', () {
      expect(BackupsApiPaths.import_, equals('/api/v1/backups/import'));
    });

    test('validate path matches backend spec', () {
      expect(BackupsApiPaths.validate, equals('/api/v1/backups/validate'));
    });

    test('modules path matches backend spec', () {
      expect(BackupsApiPaths.modules, equals('/api/v1/backups/modules'));
    });

    test('schedules path matches backend spec', () {
      expect(
        BackupsApiPaths.schedules,
        equals('/api/v1/backups/schedules'),
      );
    });

    test('schedule(id) path matches backend spec', () {
      expect(
        BackupsApiPaths.schedule('s1'),
        equals('/api/v1/backups/schedules/s1'),
      );
    });

    test('scheduleDestinations(id) path matches backend spec', () {
      expect(
        BackupsApiPaths.scheduleDestinations('s1'),
        equals('/api/v1/backups/schedules/s1/test-destinations'),
      );
    });

    test('no legacy admin-prefixed paths', () {
      // Spec exposes /api/v1/backups/*, NOT /api/v1/admin/backups/*.
      expect(
        BackupsApiPaths.files.contains('/api/v1/admin/'),
        isFalse,
        reason: 'backup paths must not be admin-prefixed',
      );
    });
  });
}
