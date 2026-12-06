import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/settings/controllers/notifiers_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository mockRepo;
  late CancelToken cancelToken;
  late ProviderContainer container;

  final notifier1 = GroupNotifier(
    id: 'n1',
    userId: 'u1',
    groupId: 'g1',
    createdAt: DateTime(2025, 1, 1),
    updatedAt: DateTime(2025, 1, 2),
    name: 'Slack',
    isActive: true,
    url: 'slack://token',
  );
  final notifier2 = GroupNotifier(
    id: 'n2',
    userId: 'u1',
    groupId: 'g1',
    createdAt: DateTime(2025, 2, 1),
    updatedAt: DateTime(2025, 2, 2),
    name: 'ntfy',
    isActive: false,
    url: 'ntfy://topic',
  );

  setUp(() {
    cancelToken = CancelToken();
    mockRepo = MockSettingsRepository();
    container = ProviderContainer(
      overrides: [
        notifiersControllerProvider.overrideWith(
          (ref) => NotifiersController(
            repository: mockRepo,
            cancelToken: cancelToken,
          ),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('NotifiersController', () {
    test(
      'NOT-01: load() populates notifiers with AsyncData<List<GroupNotifier>>',
      () async {
        when(
          () => mockRepo.fetchNotifiers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [notifier1, notifier2]);

        await container.read(notifiersControllerProvider.notifier).load();

        final state = container.read(notifiersControllerProvider);
        expect(state.notifiers, isA<AsyncData<List<GroupNotifier>>>());
        expect(
          (state.notifiers as AsyncData<List<GroupNotifier>>).value.length,
          2,
        );
      },
    );

    test(
      'NOT-02: createNotifier() prepends new notifier to front of list',
      () async {
        when(
          () => mockRepo.fetchNotifiers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [notifier1]);
        when(
          () => mockRepo.createNotifier(
            any(),
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => notifier2);

        final notifier = container.read(notifiersControllerProvider.notifier);
        await notifier.load();
        await notifier.createNotifier(
          notifier2.name,
          notifier2.url,
          notifier2.isActive,
        );

        final state = container.read(notifiersControllerProvider);
        final list = (state.notifiers as AsyncData<List<GroupNotifier>>).value;
        expect(list.first.id, notifier2.id);
        expect(list.length, 2);
      },
    );
  });
}
