import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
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
          (ref) =>
              ToolsController(repository: mockRepo, cancelToken: cancelToken),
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
        verifyNever(
          () => mockRepo.wipeInventory(
            wipeTags: any(named: 'wipeTags'),
            wipeLocations: any(named: 'wipeLocations'),
            wipeMaintenance: any(named: 'wipeMaintenance'),
            cancelToken: any(named: 'cancelToken'),
          ),
        );

        // Correct confirmation — repo must be called exactly once.
        when(
          () => mockRepo.wipeInventory(
            wipeTags: any(named: 'wipeTags'),
            wipeLocations: any(named: 'wipeLocations'),
            wipeMaintenance: any(named: 'wipeMaintenance'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => 4);
        final count = await notifier.wipeInventory(
          'DELETE',
          wipeLocations: true,
        );
        expect(count, 4);
        verify(
          () => mockRepo.wipeInventory(
            wipeTags: false,
            wipeLocations: true,
            wipeMaintenance: false,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        expect(container.read(toolsControllerProvider).running, isNull);
      },
    );

    test(
      'TLS-03: run() tracks the running action and returns the count',
      () async {
        final gate = Completer<int>();
        when(
          () => mockRepo.runSetPrimaryPhotos(
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) => gate.future);
        final notifier = container.read(toolsControllerProvider.notifier);

        final pending = notifier.run(ToolsAction.setPrimaryPhotos);
        expect(
          container.read(toolsControllerProvider).running,
          ToolsAction.setPrimaryPhotos,
        );
        // A second action while one runs is ignored.
        expect(await notifier.run(ToolsAction.ensureAssetIds), isNull);

        gate.complete(2);
        expect(await pending, 2);
        expect(container.read(toolsControllerProvider).isSubmitting, isFalse);
      },
    );

    test('TLS-04: a failed action keeps the error and returns null', () async {
      when(
        () =>
            mockRepo.runEnsureAssetIds(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(const ForbiddenException(message: 'nope'));
      final notifier = container.read(toolsControllerProvider.notifier);
      expect(await notifier.run(ToolsAction.ensureAssetIds), isNull);
      final state = container.read(toolsControllerProvider);
      expect(state.sectionError, isA<ForbiddenException>());
      expect(state.running, isNull);
    });
  });
}
