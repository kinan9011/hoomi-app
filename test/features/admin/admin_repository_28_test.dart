// Contract tests for the admin instance-configuration endpoints, checked
// against the Go backend (Hoomi-Test/hoomi/backend):
// - branding:     app/api/handlers/v1/v1_ctrl_branding.go (+ controller.go BrandingInfo)
// - landing page: v1_ctrl_landing_page.go (PUT replaces the whole document)
// - auth:         v1_ctrl_auth_providers.go + repo/repo_auth_providers.go (slug-keyed)
// - MCP:          v1_ctrl_mcp_config.go (snake_case keys)
// - backups:      v1_ctrl_backups.go + kernel/backup.go (job ids, schedules)
// - modules:      v1_ctrl_modules.go
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

/// Answers by "METHOD /path" and records every request.
class _FakeServer implements HttpClientAdapter {
  _FakeServer(this.routes);

  final Map<String, (int, Object?)> routes;
  final requests = <RequestOptions>[];
  final bodies = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    if (requestStream != null) {
      final bytes = await requestStream.expand((c) => c).toList();
      bodies.add(utf8.decode(bytes, allowMalformed: true));
    } else {
      bodies.add(options.data is String ? options.data as String : '');
    }
    final key = '${options.method} ${options.path}';
    final (status, body) = routes[key] ?? (404, {'error': 'not found'});
    if (body is List<int>) {
      return ResponseBody.fromBytes(
        body,
        status,
        headers: {
          Headers.contentTypeHeader: ['application/octet-stream'],
        },
      );
    }
    return ResponseBody.fromString(
      body == null ? '' : json.encode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

(AdminRepository, _FakeServer) _repo(Map<String, (int, Object?)> routes) {
  final server = _FakeServer(routes);
  final dio = Dio(BaseOptions(baseUrl: 'https://test.local'))
    ..httpClientAdapter = server;
  return (AdminRepository(dio), server);
}

Map<String, dynamic> _json(Object? data) => data is Map<String, dynamic>
    ? data
    : json.decode(data as String) as Map<String, dynamic>;

const _providerOut = {
  'id': '6f1c7c7e-0000-0000-0000-000000000001',
  'slug': 'google',
  'type': 'oauth2',
  'preset': 'google',
  'enabled': true,
  'displayName': 'Google',
  'clientId': 'cid',
  'issuerUrl': null,
  'authUrl': null,
  'tokenUrl': null,
  'userinfoUrl': null,
  'scopes': null,
  'autoRegister': true,
  'autoRedirect': false,
  'allowedDomains': ['example.com'],
  'allowedGroups': null,
  'groupClaim': null,
  'emailClaim': 'email',
  'nameClaim': 'name',
  'buttonText': null,
};

void main() {
  group('branding', () {
    test('parses BrandingInfo and saves only appName', () async {
      final info = {
        'appName': 'Acme',
        'logoUrl': '/api/v1/branding/logo',
        'hasCustomLogo': true,
        'supportLinks': [
          {'label': 'Docs', 'url': 'https://a.example', 'icon': 'star'},
        ],
        'helpLinks': {
          'documentation': 'https://docs.example',
          'reportBug': '',
          'requestFeature': '',
        },
      };
      final (repo, server) = _repo({
        'GET /api/v1/branding': (200, info),
        'PUT /api/v1/branding': (200, {...info, 'appName': 'New'}),
      });

      final settings = await repo.fetchBranding();
      expect(settings.appName, 'Acme');
      expect(settings.hasCustomLogo, isTrue);
      expect(settings.supportLinks.single.icon, 'star');
      expect(settings.helpLinks?.documentation, 'https://docs.example');

      final saved = await repo.saveBranding(
        const BrandingInput(appName: 'New'),
      );
      expect(saved.appName, 'New');
      expect(_json(server.requests.last.data), {'appName': 'New'});
    });

    test('uploads the logo as multipart field "file" with its name', () async {
      final (repo, server) = _repo({
        'POST /api/v1/branding/logo': (
          200,
          {'appName': 'Acme', 'hasCustomLogo': true},
        ),
      });

      final saved = await repo.uploadLogo([1, 2, 3], 'logo.png');

      expect(saved.hasCustomLogo, isTrue);
      final form = server.requests.single.data as FormData;
      expect(form.files.single.key, 'file');
      expect(form.files.single.value.filename, 'logo.png');
    });

    test('fetchLogoBytes returns null when no logo is set', () async {
      final (repo, _) = _repo({});
      expect(await repo.fetchLogoBytes(), isNull);
    });

    test('support and help links are trimmed before sending', () async {
      final (repo, server) = _repo({
        'PUT /api/v1/branding/support-links': (200, {'appName': 'Acme'}),
        'PUT /api/v1/branding/help-links': (200, {'appName': 'Acme'}),
      });

      await repo.updateSupportLinks(const [
        SupportLink(label: ' Docs ', url: ' https://a.example ', icon: 'link'),
        SupportLink(label: '', url: 'https://dropped.example'),
      ]);
      await repo.updateHelpLinks(
        const HelpLinks(documentation: ' https://docs.example '),
      );

      expect(_json(server.requests[0].data), {
        'links': [
          {'label': 'Docs', 'url': 'https://a.example', 'icon': 'link'},
        ],
      });
      expect(
        _json(server.requests[1].data)['documentation'],
        'https://docs.example',
      );
    });
  });

  group('landing page', () {
    test('save keeps the visual-mode blocks the PUT would wipe', () async {
      final stored = {
        'mode': 'visual',
        'customHtml': '',
        'hero': {'title': 'Welcome'},
        'features': {'items': <Object>[]},
      };
      final (repo, server) = _repo({
        'GET /api/v1/admin/landing-page': (200, stored),
        'PUT /api/v1/admin/landing-page': (
          200,
          {...stored, 'mode': 'code', 'customHtml': '<p>x</p>'},
        ),
      });

      final content = await repo.fetchLandingPage();
      final saved = await repo.saveLandingPage(
        content.copyWith(mode: 'code', customHtml: '<p>x</p>'),
      );

      final body = _json(server.requests.last.data);
      expect(body['hero'], {'title': 'Welcome'});
      expect(body['mode'], 'code');
      expect(body['customHtml'], '<p>x</p>');
      expect(saved.mode, 'code');
      expect(saved.source['hero'], {'title': 'Welcome'});
    });
  });

  group('auth providers', () {
    test('parses {items:[AuthProviderOut]}', () async {
      final (repo, _) = _repo({
        'GET /api/v1/admin/auth/providers': (
          200,
          {
            'items': [_providerOut],
          },
        ),
      });

      final providers = await repo.fetchAuthProviders();

      final p = providers.single;
      expect(p.slug, 'google');
      expect(p.displayName, 'Google');
      expect(p.preset, 'google');
      expect(p.scopes, isEmpty); // JSON null
      expect(p.allowedDomains, ['example.com']);
    });

    test('create sends AuthProviderCreate keys and unwraps {item}', () async {
      final (repo, server) = _repo({
        'POST /api/v1/admin/auth/providers': (201, {'item': _providerOut}),
      });

      final created = await repo.createAuthProvider(
        const AuthProviderInput(
          slug: 'google',
          type: 'oauth2',
          preset: 'google',
          displayName: 'Google',
          clientId: 'cid',
          clientSecret: 'shh',
        ),
      );

      expect(created.slug, 'google');
      final body = _json(server.requests.single.data);
      expect(body['slug'], 'google');
      expect(body['type'], 'oauth2');
      expect(body['displayName'], 'Google');
      expect(body['clientSecret'], 'shh');
      expect(body['emailClaim'], 'email');
      expect(body['nameClaim'], 'name');
      expect(body.containsKey('name'), isFalse);
      expect(body.containsKey('callbackUrl'), isFalse);
    });

    test('update and delete address the provider by slug', () async {
      final (repo, server) = _repo({
        'PUT /api/v1/admin/auth/providers/google': (
          200,
          {'item': _providerOut},
        ),
        'DELETE /api/v1/admin/auth/providers/google': (204, null),
      });

      await repo.updateAuthProvider(
        'google',
        const AuthProviderInput(
          slug: 'google',
          displayName: 'Google',
          clientId: 'cid',
        ),
      );
      await repo.deleteAuthProvider('google', force: true);

      expect(_json(server.requests[0].data)['clientSecret'], '');
      expect(server.requests[1].queryParameters, {'force': 'true'});
    });

    test('a 409 on delete surfaces as ConflictException', () async {
      final (repo, _) = _repo({
        'DELETE /api/v1/admin/auth/providers/google': (
          409,
          {'error': 'has linked users'},
        ),
      });

      expect(
        () => repo.deleteAuthProvider('google'),
        throwsA(isA<ConflictException>()),
      );
    });
  });

  group('MCP config', () {
    test('reads and writes snake_case keys', () async {
      final wire = {
        'version': 1,
        'enabled': true,
        'access_level': 'read_write',
        'modules': {
          'inventory': {'enabled': true, 'level': 'read_only'},
        },
        'admin_operations': false,
      };
      final (repo, server) = _repo({
        'GET /api/v1/mcp/config': (200, wire),
        'PUT /api/v1/mcp/config': (200, {...wire, 'access_level': 'full'}),
      });

      final config = await repo.fetchMcpConfig();
      expect(config.accessLevel, 'read_write');
      expect(config.enabled, isTrue);

      final saved = await repo.saveMcpConfig(
        config.copyWith(accessLevel: 'full'),
      );
      expect(saved.accessLevel, 'full');
      final body = _json(server.requests.last.data);
      expect(body['access_level'], 'full');
      expect(body['admin_operations'], isFalse);
      expect(body['modules'], wire['modules']);
      expect(body.containsKey('accessLevel'), isFalse);
    });
  });

  group('backups', () {
    test('files list parses BackupJobOut', () async {
      final (repo, _) = _repo({
        'GET /api/v1/backups/files': (
          200,
          [
            {
              'id': 'job-1',
              'type': 'export',
              'status': 'completed',
              'mode': 'full',
              'modules': null,
              'file_size': 2048,
              'source': 'scheduled',
              'schedule_id': null,
              'destination_keys': null,
              'cleanup_retries': 0,
              'created_at': '2026-03-04T10:00:00Z',
              'updated_at': '2026-03-04T10:01:00Z',
            },
          ],
        ),
      });

      final files = await repo.fetchBackups();

      expect(files.single.size, 2048);
      expect(files.single.isScheduled, isTrue);
      expect(files.single.filename, 'hoomi-backup-2026-03-04.zip');
    });

    test('export sends an empty module list for a full backup', () async {
      final (repo, server) = _repo({
        'POST /api/v1/backups/export': (201, {'job_id': 'job-9'}),
      });

      final jobId = await repo.startExport(const []);

      expect(jobId, 'job-9');
      final body = _json(server.requests.single.data);
      expect(body['modules'], isEmpty);
      expect(body['include_attachments'], isTrue);
    });

    test('import posts file + strategy and returns the job id', () async {
      final (repo, server) = _repo({
        'POST /api/v1/backups/import': (201, {'job_id': 'job-2'}),
      });

      final jobId = await repo.importBackup(
        bytes: [1, 2, 3],
        filename: 'b.zip',
        strategy: 'clean_restore',
      );

      expect(jobId, 'job-2');
      final form = server.requests.single.data as FormData;
      expect({
        for (final f in form.fields) f.key: f.value,
      }, containsPair('strategy', 'clean_restore'));
      expect(form.files.single.value.filename, 'b.zip');
    });

    test('job progress comes from modules_done / modules_total', () async {
      final (repo, _) = _repo({
        'GET /api/v1/backups/jobs/job-1': (
          200,
          {
            'id': 'job-1',
            'type': 'export',
            'status': 'running',
            'progress': {
              'current_module': 'items',
              'modules_done': 1,
              'modules_total': 4,
            },
          },
        ),
      });

      final job = await repo.fetchBackupJob('job-1');

      expect(job.isRunning, isTrue);
      expect(job.fraction, 0.25);
    });

    test('backup modules are a string array', () async {
      final (repo, _) = _repo({
        'GET /api/v1/backups/modules': (200, ['items', 'pantry']),
      });
      expect(await repo.fetchBackupModules(), ['items', 'pantry']);
    });

    test('downloadBackupBytes fetches the archive itself', () async {
      final (repo, server) = _repo({
        'GET /api/v1/backups/files/job-1': (200, [80, 75, 3, 4]),
      });

      final bytes = await repo.downloadBackupBytes('job-1');

      expect(bytes, [80, 75, 3, 4]);
      expect(server.requests.single.responseType, ResponseType.bytes);
    });

    test('schedules use the kernel snake_case shape', () async {
      final scheduleOut = {
        'id': 's1',
        'created_at': '2026-01-01T00:00:00Z',
        'updated_at': '2026-01-01T00:00:00Z',
        'name': 'Nightly',
        'enabled': true,
        'frequency': 'weekly',
        'time_of_day': '03:30',
        'day_of_week': 1,
        'modules': <String>[],
        'include_attachments': true,
        'retention_count': 7,
        'destinations': [
          {
            'type': 's3',
            'label': 'S3',
            'config': {'secret_key': '********'},
          },
        ],
        'last_run_at': '2026-01-05T03:30:00Z',
        'last_run_status': 'completed',
      };
      final (repo, server) = _repo({
        'GET /api/v1/backups/schedules': (200, [scheduleOut]),
        'PUT /api/v1/backups/schedules/s1': (200, scheduleOut),
      });

      final s = (await repo.fetchSchedules()).single;
      expect(s.timeOfDay, '03:30');
      expect(s.dayOfWeek, 1);
      expect(s.retentionCount, 7);
      expect(s.destinations, hasLength(1));

      await repo.updateSchedule(
        's1',
        BackupScheduleInput(
          name: s.name,
          frequency: s.frequency,
          timeOfDay: s.timeOfDay,
          dayOfWeek: s.dayOfWeek,
          retentionCount: s.retentionCount,
          destinations: s.destinations,
        ),
      );
      final body = _json(server.requests.last.data);
      expect(body['time_of_day'], '03:30');
      expect(body['day_of_week'], 1);
      expect(body['retention_count'], 7);
      expect(body['include_attachments'], isTrue);
      expect(body['destinations'], scheduleOut['destinations']);
      expect(body.containsKey('label'), isFalse);
      expect(body.containsKey('cron'), isFalse);
    });
  });

  group('modules', () {
    test('parses moduleStatusItem and PUTs {enabled}', () async {
      final (repo, server) = _repo({
        'GET /api/v1/admin/modules': (
          200,
          {
            'modules': [
              {
                'id': 'items',
                'name': 'Items',
                'description': 'Inventory',
                'icon': 'mdi/box',
                'version': '1.0.0',
                'critical': true,
                'enabled': true,
                'allowed': true,
                'warning': false,
              },
            ],
            'updateAvailable': false,
          },
        ),
        'PUT /api/v1/admin/modules/pantry': (
          200,
          {'id': 'pantry', 'enabled': false},
        ),
      });

      final modules = await repo.fetchModules();
      expect(modules.single.critical, isTrue);

      await repo.toggleModule('pantry', false);
      expect(_json(server.requests.last.data), {'enabled': false});
    });
  });
}
