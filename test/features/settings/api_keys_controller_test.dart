import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/settings/controllers/api_keys_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository mockRepo;
  late CancelToken cancelToken;
  late ProviderContainer container;

  final key1 = ApiKey(
    id: 'key-1',
    name: 'My Key',
    createdAt: DateTime(2025, 1, 1),
  );
  final key2 = ApiKey(
    id: 'key-2',
    name: 'Other Key',
    createdAt: DateTime(2025, 1, 2),
    value: 'secret-value',
  );

  setUp(() {
    cancelToken = CancelToken();
    mockRepo = MockSettingsRepository();
    container = ProviderContainer(
      overrides: [
        apiKeysControllerProvider.overrideWith(
          (ref) =>
              ApiKeysController(repository: mockRepo, cancelToken: cancelToken),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('ApiKeysController', () {
    test('KEY-01: load() populates apiKeys list', () async {
      when(
        () => mockRepo.fetchApiKeys(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [key1]);

      await container.read(apiKeysControllerProvider.notifier).load();

      final state = container.read(apiKeysControllerProvider);
      expect(state.apiKeys, isA<AsyncData<List<ApiKey>>>());
    });

    test('KEY-02: createKey() returns ApiKey with value field', () async {
      when(
        () => mockRepo.createApiKey(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => key2);

      final result = await container
          .read(apiKeysControllerProvider.notifier)
          .createKey('Other Key');

      expect(result?.value, isNotNull);
    });

    test('KEY-03: deleteKey() removes key from list', () async {
      when(
        () => mockRepo.fetchApiKeys(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [key1]);
      when(
        () => mockRepo.deleteApiKey(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      final notifier = container.read(apiKeysControllerProvider.notifier);
      await notifier.load();
      await notifier.deleteKey(key1.id);

      final state = container.read(apiKeysControllerProvider);
      final keys = (state.apiKeys as AsyncData<List<ApiKey>>).value;
      expect(keys.any((k) => k.id == key1.id), isFalse);
    });
  });
}
