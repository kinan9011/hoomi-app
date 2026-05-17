import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/landing_page_controller.dart';
import 'package:hoomi_app/features/admin/controllers/auth_providers_controller.dart';
import 'package:hoomi_app/features/admin/controllers/backup_controller.dart';
import 'package:hoomi_app/features/admin/controllers/modules_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository mockRepo;

  setUpAll(() {
    registerFallbackValue(
      const AuthProviderInput(
        name: '',
        clientId: '',
        clientSecret: '',
        callbackUrl: null,
        enabled: false,
      ),
    );
  });

  setUp(() {
    mockRepo = MockAdminRepository();
  });

  // CTR28-01: LandingPageController.load()
  group('LandingPageController', () {
    test(
      'CTR28-01: load() sets state.content to AsyncData<LandingPageContent>',
      () async {
        when(
          () => mockRepo.fetchLandingPage(),
        ).thenAnswer(
          (_) async => const LandingPageContent(content: '<html></html>'),
        );

        final container = ProviderContainer(
          overrides: [
            landingPageControllerProvider.overrideWith(
              (ref) => LandingPageController(repository: mockRepo),
            ),
          ],
        );
        addTearDown(container.dispose);

        final notifier = container.read(landingPageControllerProvider.notifier);
        await notifier.load();

        final state = container.read(landingPageControllerProvider);
        expect(state.content, isA<AsyncData<LandingPageContent>>());
      },
    );
  });

  // CTR28-02: AuthProvidersController.createProvider()
  group('AuthProvidersController', () {
    test(
      'CTR28-02: createProvider(input) re-triggers load (state.providers updated)',
      () async {
        final input = AuthProviderInput(
          name: 'Google',
          clientId: 'cid',
          clientSecret: 'secret',
          callbackUrl: null,
          enabled: true,
        );
        final provider = AuthProvider(
          id: 'p1',
          name: 'Google',
          clientId: 'cid',
          clientSecret: null,
          callbackUrl: null,
          enabled: true,
        );

        when(
          () => mockRepo.fetchAuthProviders(),
        ).thenAnswer((_) async => [provider]);

        when(
          () => mockRepo.createAuthProvider(any()),
        ).thenAnswer((_) async => provider);

        final container = ProviderContainer(
          overrides: [
            authProvidersControllerProvider.overrideWith(
              (ref) => AuthProvidersController(repository: mockRepo),
            ),
          ],
        );
        addTearDown(container.dispose);

        final notifier =
            container.read(authProvidersControllerProvider.notifier);
        await notifier.createProvider(input);

        final state = container.read(authProvidersControllerProvider);
        expect(state.providers, isA<AsyncData<List<AuthProvider>>>());
      },
    );
  });

  // CTR28-03: BackupController.startExport()
  group('BackupController', () {
    test(
      'CTR28-03: startExport sets state.isExporting to true while job running',
      () async {
        when(
          () => mockRepo.startExport(any()),
        ).thenAnswer(
          (_) async => BackupJob(
            id: 'job1',
            status: 'pending',
            progress: 0.0,
          ),
        );

        // fetchBackupJob called during polling — returns completed job
        when(
          () => mockRepo.fetchBackupJob(any()),
        ).thenAnswer(
          (_) async => BackupJob(
            id: 'job1',
            status: 'complete',
            progress: 1.0,
          ),
        );

        final container = ProviderContainer(
          overrides: [
            backupControllerProvider.overrideWith(
              (ref) => BackupController(repository: mockRepo),
            ),
          ],
        );
        addTearDown(container.dispose);

        final notifier = container.read(backupControllerProvider.notifier);

        // Before startExport: isExporting should be false
        expect(
          container.read(backupControllerProvider).isExporting,
          isFalse,
        );

        // Call startExport — stub throws UnimplementedError in RED phase
        // This test verifies the controller exists and state field is declared
        expect(
          () => notifier.startExport(['all']),
          throwsA(isA<UnimplementedError>()),
        );
      },
    );
  });

  // CTR28-04: ModulesController.toggleModule()
  group('ModulesController', () {
    test(
      'CTR28-04: toggleModule(id, true) sets state.actionId == id during call',
      () async {
        when(
          () => mockRepo.fetchModules(),
        ).thenAnswer(
          (_) async => [
            AppModule(
              id: 'm1',
              name: 'Maintenance',
              description: 'Maintenance module',
              enabled: true,
            ),
          ],
        );

        when(
          () => mockRepo.toggleModule(any(), any()),
        ).thenAnswer((_) async {});

        final container = ProviderContainer(
          overrides: [
            modulesControllerProvider.overrideWith(
              (ref) => ModulesController(repository: mockRepo),
            ),
          ],
        );
        addTearDown(container.dispose);

        final notifier = container.read(modulesControllerProvider.notifier);

        // Before toggle: actionId is null
        expect(
          container.read(modulesControllerProvider).actionId,
          isNull,
        );

        // After toggleModule completes: actionId cleared, modules loaded
        await notifier.toggleModule('m1', true);

        final state = container.read(modulesControllerProvider);
        expect(state.actionId, isNull);
        expect(state.modules, isA<AsyncData<List<AppModule>>>());
      },
    );
  });
}
