import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/admin/controllers/ai_config_controller.dart';
import 'package:hoomi_app/features/admin/controllers/auth_providers_controller.dart';
import 'package:hoomi_app/features/admin/controllers/backup_controller.dart';
import 'package:hoomi_app/features/admin/controllers/landing_page_controller.dart';
import 'package:hoomi_app/features/admin/controllers/modules_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

const _google = AuthProvider(
  slug: 'google',
  type: 'oauth2',
  preset: 'google',
  enabled: true,
  displayName: 'Google',
  clientId: 'cid',
  scopes: ['openid'],
  allowedDomains: ['example.com'],
);

void main() {
  late MockAdminRepository repo;

  setUpAll(() {
    registerFallbackValue(
      const AuthProviderInput(slug: '', displayName: '', clientId: ''),
    );
    registerFallbackValue(const McpConfig());
    registerFallbackValue(const LandingPageContent());
    registerFallbackValue(const BackupScheduleInput(name: ''));
  });

  setUp(() => repo = MockAdminRepository());

  ProviderContainer containerWith(List<Override> overrides) {
    final container = ProviderContainer(overrides: overrides);
    addTearDown(container.dispose);
    return container;
  }

  group('LandingPageController', () {
    test('save merges mode/html into the loaded document', () async {
      const loaded = LandingPageContent(
        mode: 'visual',
        source: {
          'mode': 'visual',
          'hero': {'title': 'Hi'},
        },
      );
      when(
        () => repo.fetchLandingPage(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => loaded);
      when(
        () =>
            repo.saveLandingPage(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (inv) async => inv.positionalArguments.first as LandingPageContent,
      );
      final container = containerWith([
        landingPageControllerProvider.overrideWith(
          (ref) => LandingPageController(
            repository: repo,
            cancelToken: CancelToken(),
          ),
        ),
      ]);
      final notifier = container.read(landingPageControllerProvider.notifier);
      await notifier.load();

      final saved = await notifier.save(mode: 'code', customHtml: '<p>x</p>');

      expect(saved?.mode, 'code');
      final sent =
          verify(
                () => repo.saveLandingPage(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as LandingPageContent;
      expect(sent.source['hero'], {'title': 'Hi'});
      expect(sent.customHtml, '<p>x</p>');
    });
  });

  group('AuthProvidersController', () {
    AuthProvidersController build(ProviderContainer c) =>
        c.read(authProvidersControllerProvider.notifier);

    late ProviderContainer container;

    setUp(() {
      when(
        () => repo.fetchAuthProviders(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [_google]);
      container = containerWith([
        authProvidersControllerProvider.overrideWith(
          (ref) => AuthProvidersController(
            repository: repo,
            cancelToken: CancelToken(),
          ),
        ),
      ]);
    });

    test('setEnabled sends the full provider with an empty secret', () async {
      when(
        () => repo.updateAuthProvider(
          'google',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _google.copyWith(enabled: false));
      await build(container).load();

      expect(await build(container).setEnabled(_google, false), isTrue);

      final input =
          verify(
                () => repo.updateAuthProvider(
                  'google',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as AuthProviderInput;
      expect(input.enabled, isFalse);
      expect(input.clientSecret, isEmpty);
      expect(input.scopes, ['openid']);
      expect(input.allowedDomains, ['example.com']);
      expect(
        container
            .read(authProvidersControllerProvider)
            .providers
            .value!
            .single
            .enabled,
        isFalse,
      );
    });

    test('a 409 delete reports linked users instead of an error', () async {
      when(
        () => repo.deleteAuthProvider(
          'google',
          force: false,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ConflictException(message: 'linked'));
      await build(container).load();

      final result = await build(container).deleteProvider('google');

      expect(result, AuthProviderDeleteResult.hasLinkedUsers);
      final state = container.read(authProvidersControllerProvider);
      expect(state.sectionError, isNull);
      expect(state.deletingSlug, isNull);
    });

    test('create appends the returned provider without reloading', () async {
      const github = AuthProvider(slug: 'github', displayName: 'GitHub');
      when(
        () => repo.createAuthProvider(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => github);
      await build(container).load();

      expect(
        await build(container).createProvider(
          const AuthProviderInput(
            slug: 'github',
            displayName: 'GitHub',
            clientId: 'x',
            clientSecret: 'y',
          ),
        ),
        isTrue,
      );

      expect(
        container
            .read(authProvidersControllerProvider)
            .providers
            .value!
            .map((p) => p.slug),
        ['google', 'github'],
      );
      verify(
        () => repo.fetchAuthProviders(cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });
  });

  group('AiConfigController', () {
    test('only a changed draft is dirty and saved', () async {
      const stored = McpConfig(enabled: true);
      when(
        () => repo.fetchMcpConfig(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => stored);
      when(
        () => repo.saveMcpConfig(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((inv) async => inv.positionalArguments.first as McpConfig);
      final container = containerWith([
        aiConfigControllerProvider.overrideWith(
          (ref) =>
              AiConfigController(repository: repo, cancelToken: CancelToken()),
        ),
      ]);
      final notifier = container.read(aiConfigControllerProvider.notifier);
      await notifier.load();

      notifier.update((c) => c.copyWith(accessLevel: 'full'));
      expect(container.read(aiConfigControllerProvider).isDirty, isTrue);
      notifier.update((c) => c.copyWith(accessLevel: 'read_only'));
      expect(container.read(aiConfigControllerProvider).isDirty, isFalse);

      notifier.update((c) => c.copyWith(adminOperations: true));
      expect(await notifier.save(), isTrue);
      final state = container.read(aiConfigControllerProvider);
      expect(state.isDirty, isFalse);
      expect(state.config.value?.adminOperations, isTrue);
    });
  });

  group('BackupController', () {
    late ProviderContainer container;
    BackupController notifier() =>
        container.read(backupControllerProvider.notifier);

    setUp(() {
      when(
        () => repo.fetchBackups(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => <BackupFile>[]);
      when(
        () => repo.fetchSchedules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => <BackupSchedule>[]);
      when(
        () => repo.fetchBackupJobs(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => <BackupJob>[]);
      container = containerWith([
        backupControllerProvider.overrideWith(
          (ref) => BackupController(
            repository: repo,
            cancelToken: CancelToken(),
            pollInterval: const Duration(milliseconds: 5),
          ),
        ),
      ]);
    });

    test('export polls the job until it completes, then reloads', () async {
      when(
        () => repo.startExport(
          const [],
          includeAttachments: true,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => 'job-1');
      var polls = 0;
      when(
        () => repo.fetchBackupJob(
          'job-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => BackupJob(
          id: 'job-1',
          status: ++polls < 2 ? 'running' : 'completed',
        ),
      );

      expect(await notifier().startExport(), isTrue);
      expect(container.read(backupControllerProvider).isJobRunning, isTrue);
      // A second export while one runs is refused locally.
      expect(await notifier().startExport(), isFalse);

      await Future<void>.delayed(const Duration(milliseconds: 60));

      final state = container.read(backupControllerProvider);
      expect(state.activeJob, isNull);
      expect(state.finishedJob?.status, 'completed');
      verify(
        () => repo.fetchBackups(cancelToken: any(named: 'cancelToken')),
      ).called(greaterThanOrEqualTo(1));
    });

    test('an invalid archive is reported before any import starts', () async {
      when(
        () => repo.validateBackup(
          filePath: any(named: 'filePath'),
          bytes: any(named: 'bytes'),
          filename: 'x.zip',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ValidationException(message: 'invalid ZIP archive'));

      final started = await notifier().importBackup(
        filePath: '/tmp/x.zip',
        filename: 'x.zip',
        strategy: BackupStrategy.cleanRestore,
      );

      expect(started, isFalse);
      expect(
        container.read(backupControllerProvider).sectionError,
        isA<InvalidBackupArchiveException>(),
      );
      verifyNever(
        () => repo.importBackup(
          filePath: any(named: 'filePath'),
          bytes: any(named: 'bytes'),
          filename: any(named: 'filename'),
          strategy: any(named: 'strategy'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('toggling a schedule keeps its other fields', () async {
      const schedule = BackupSchedule(
        id: 's1',
        name: 'Nightly',
        frequency: 'weekly',
        dayOfWeek: 3,
        retentionCount: 9,
        destinations: [
          {'type': 's3', 'label': 'S3'},
        ],
      );
      when(
        () => repo.fetchSchedules(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [schedule]);
      when(
        () => repo.updateSchedule(
          's1',
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => schedule.copyWith(enabled: true));
      await notifier().loadSchedules();

      expect(await notifier().setScheduleEnabled(schedule, true), isTrue);

      final input =
          verify(
                () => repo.updateSchedule(
                  's1',
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as BackupScheduleInput;
      expect(input.enabled, isTrue);
      expect(input.dayOfWeek, 3);
      expect(input.retentionCount, 9);
      expect(input.destinations, schedule.destinations);
    });
  });

  group('ModulesController', () {
    test(
      'toggle patches the list in place and refuses critical modules',
      () async {
        when(
          () => repo.fetchModules(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async => const [
            AppModule(
              id: 'items',
              name: 'Items',
              critical: true,
              enabled: true,
            ),
            AppModule(id: 'pantry', name: 'Pantry'),
          ],
        );
        when(
          () => repo.toggleModule(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        final container = containerWith([
          modulesControllerProvider.overrideWith(
            (ref) =>
                ModulesController(repository: repo, cancelToken: CancelToken()),
          ),
        ]);
        final notifier = container.read(modulesControllerProvider.notifier);
        await notifier.load();

        expect(await notifier.toggleModule('items', false), isFalse);
        expect(await notifier.toggleModule('pantry', true), isTrue);

        final state = container.read(modulesControllerProvider);
        expect(state.actionId, isNull);
        expect(state.modules.value!.last.enabled, isTrue);
        verify(
          () => repo.fetchModules(cancelToken: any(named: 'cancelToken')),
        ).called(1);
        verifyNever(
          () => repo.toggleModule(
            'items',
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        );
      },
    );
  });
}
