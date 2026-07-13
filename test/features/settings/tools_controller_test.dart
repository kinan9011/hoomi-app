import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/settings/controllers/tools_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository mockRepo;
  late CancelToken cancelToken;
  late ProviderContainer container;

  setUp(() {
      cancelToken = CancelToken();
    mockRepo = MockSettingsRepository();
    container = ProviderContainer(
      overrides: [
        toolsControllerProvider.overrideWith(
          (ref) => ToolsController(repository: mockRepo, cancelToken: cancelToken),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('ToolsController', () {
    test('TLS-01: initial state has no sectionError and is not loading', () {
      final state = container.read(toolsControllerProvider);
      expect(state.isLoading, false);
      expect(state.sectionError, isNull);
    });

    test(
      'TLS-02: wipeInventory with wrong confirmation does not call repository',
      () async {
        final notifier = container.read(toolsControllerProvider.notifier);

        // Wrong confirmation — repo must NOT be called.
        await notifier.wipeInventory('WRONG');
        verifyNever(() => mockRepo.wipeInventory(
              cancelToken: any(named: 'cancelToken'),
            ));

        // Correct confirmation — repo must be called exactly once.
        when(() => mockRepo.wipeInventory(
              cancelToken: any(named: 'cancelToken'),
            )).thenAnswer((_) async {});
        await notifier.wipeInventory('DELETE');
        verify(() => mockRepo.wipeInventory(
              cancelToken: any(named: 'cancelToken'),
            )).called(1);
      },
    );
  });
}
