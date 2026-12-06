import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/settings/controllers/collection_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository mockRepo;
  late CancelToken cancelToken;
  late ProviderContainer container;

  const testGroup = GroupInfo(
    id: 'g1',
    name: 'Test Group',
    currency: 'USD',
    warrantyAlertDays: 30,
  );

  setUp(() {
    cancelToken = CancelToken();
    mockRepo = MockSettingsRepository();
    container = ProviderContainer(
      overrides: [
        collectionControllerProvider.overrideWith(
          (ref) => CollectionController(
            repository: mockRepo,
            cancelToken: cancelToken,
          ),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('CollectionController', () {
    test(
      'COL-01: load() populates groupInfo with AsyncData<GroupInfo>',
      () async {
        when(
          () => mockRepo.fetchGroup(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => testGroup);

        await container.read(collectionControllerProvider.notifier).load();

        final state = container.read(collectionControllerProvider);
        expect(state.groupInfo, isA<AsyncData<GroupInfo>>());
        expect(
          (state.groupInfo as AsyncData<GroupInfo>).value.name,
          'Test Group',
        );
      },
    );

    test(
      'COL-02: save() calls updateGroup once and clears sectionError',
      () async {
        when(
          () => mockRepo.fetchGroup(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => testGroup);
        when(
          () => mockRepo.updateGroup(
            name: any(named: 'name'),
            currency: any(named: 'currency'),
            warrantyAlertDays: any(named: 'warrantyAlertDays'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});

        final notifier = container.read(collectionControllerProvider.notifier);
        await notifier.load();
        await notifier.save(
          name: 'Test Group',
          currency: 'USD',
          warrantyAlertDays: 30,
        );

        verify(
          () => mockRepo.updateGroup(
            name: any(named: 'name'),
            currency: any(named: 'currency'),
            warrantyAlertDays: any(named: 'warrantyAlertDays'),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
        expect(
          container.read(collectionControllerProvider).sectionError,
          isNull,
        );
      },
    );
  });
}
