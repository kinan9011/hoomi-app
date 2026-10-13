import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/app_exception.dart';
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
          permissions: any(named: 'permissions'),
          expiresAt: any(named: 'expiresAt'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => key2);

      final result = await container
          .read(apiKeysControllerProvider.notifier)
          .createKey('Other Key', permissions: {'inventory': 'read_only'});

      expect(result?.value, isNotNull);
      // The list copy never keeps the one-time secret.
      final listed = container.read(apiKeysControllerProvider).apiKeys.value!;
      expect(listed.single.value, isNull);
      verify(
        () => mockRepo.createApiKey(
          'Other Key',
          permissions: {'inventory': 'read_only'},
          expiresAt: null,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('KEY-02b: createKey() refuses an empty permission set', () async {
      final result = await container
          .read(apiKeysControllerProvider.notifier)
          .createKey('Other Key', permissions: const {});
      expect(result, isNull);
      verifyNever(
        () => mockRepo.createApiKey(
          any(),
          permissions: any(named: 'permissions'),
          expiresAt: any(named: 'expiresAt'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test(
      'KEY-04: deleteKey() failure keeps the key and does not throw',
      () async {
        when(
          () => mockRepo.fetchApiKeys(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [key1]);
        when(
          () => mockRepo.deleteApiKey(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenThrow(const ServerException(message: 'boom'));

        final notifier = container.read(apiKeysControllerProvider.notifier);
        await notifier.load();
        expect(await notifier.deleteKey(key1.id), isFalse);

        final state = container.read(apiKeysControllerProvider);
        expect(state.apiKeys.value!.single.id, key1.id);
        expect(state.deletingId, isNull);
        expect(state.sectionError, isA<ServerException>());
      },
    );

    test('ApiKey parses the snake_case wire shape and raw_key', () {
      final key = ApiKey.fromJson({
        'id': 'k1',
        'name': 'CI',
        'created_at': '2026-01-02T03:04:05Z',
        'last_used_at': null,
        'expires_at': '2020-01-01T00:00:00Z',
        'key_prefix': 'hk_ab12',
        'raw_key': 'hk_ab12secret',
        'permissions': {
          'inventory': {'access': 'read_only'},
        },
      });
      expect(key.createdAt, DateTime.utc(2026, 1, 2, 3, 4, 5));
      expect(key.keyPrefix, 'hk_ab12');
      expect(key.value, 'hk_ab12secret');
      expect(key.isExpired, isTrue);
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
