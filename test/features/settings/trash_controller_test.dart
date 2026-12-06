import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/settings/controllers/trash_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository mockRepo;
  late CancelToken cancelToken;
  late ProviderContainer container;

  final itemA = TrashItem(
    id: 'a',
    name: 'Old Lamp',
    type: 'item',
    deletedAt: DateTime.parse('2026-01-01T00:00:00Z'),
  );
  final itemB = TrashItem(
    id: 'b',
    name: 'Old Chair',
    type: 'item',
    deletedAt: DateTime.parse('2026-01-02T00:00:00Z'),
  );

  setUp(() {
    cancelToken = CancelToken();
    mockRepo = MockSettingsRepository();
    when(
      () => mockRepo.fetchTrash(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [itemA, itemB]);

    container = ProviderContainer(
      overrides: [
        trashControllerProvider.overrideWith(
          (ref) =>
              TrashController(repository: mockRepo, cancelToken: cancelToken)
                ..load(),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('TrashController', () {
    test('TRS-01: loads trash items on init', () async {
      await container.read(trashControllerProvider.notifier).load();

      final state = container.read(trashControllerProvider);
      expect(state.sectionError, isNull);
      expect(state.data, isA<AsyncData<List<TrashItem>>>());
      expect((state.data as AsyncData<List<TrashItem>>).value.length, 2);
    });

    test('TRS-02: restoreItem removes the item from state list', () async {
      await container.read(trashControllerProvider.notifier).load();

      when(
        () => mockRepo.restoreTrashItem(
          'a',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});
      await container.read(trashControllerProvider.notifier).restoreItem('a');

      final state = container.read(trashControllerProvider);
      final list = (state.data as AsyncData<List<TrashItem>>).value;
      expect(list.length, 1);
      expect(list.first.id, 'b');
    });
  });
}
