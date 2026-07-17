import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/subscription_tiers_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository mockRepo;
  late ProviderContainer container;

  final tTier = SubscriptionTier(
    id: 't1',
    name: 'Pro',
    limits: {'itemLimit': 100},
    price: 9.99,
    stripeLink: null,
  );

  final tInput = SubscriptionTierInput(
    name: 'Pro',
    limits: {'itemLimit': 100},
    price: 9.99,
    stripeLink: null,
  );

  setUp(() {
    mockRepo = MockAdminRepository();
    container = ProviderContainer(
      overrides: [
        subscriptionTiersControllerProvider.overrideWith(
          (ref) => SubscriptionTiersController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('SubscriptionTiersController', () {
    test(
      'STR-01: load() sets state.tiers to AsyncData<List<SubscriptionTier>> when repo returns data',
      () async {
        when(
          () => mockRepo.fetchTiers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [tTier]);

        final notifier = container.read(
          subscriptionTiersControllerProvider.notifier,
        );
        await notifier.load();

        final state = container.read(subscriptionTiersControllerProvider);
        expect(state.tiers, isA<AsyncData<List<SubscriptionTier>>>());
        expect(
          (state.tiers as AsyncData<List<SubscriptionTier>>).value.length,
          1,
        );
      },
    );

    test(
      'STR-02: load() sets state.tiers to AsyncError when repo throws',
      () async {
        when(
          () => mockRepo.fetchTiers(cancelToken: any(named: 'cancelToken')),
        ).thenThrow(Exception('network'));

        final notifier = container.read(
          subscriptionTiersControllerProvider.notifier,
        );
        await notifier.load();

        final state = container.read(subscriptionTiersControllerProvider);
        expect(state.tiers, isA<AsyncError>());
      },
    );

    test(
      'STR-03: createTier(input) calls repo.createTier then load()',
      () async {
        when(
          () => mockRepo.createTier(
            tInput,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tTier);
        when(
          () => mockRepo.fetchTiers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [tTier]);

        final notifier = container.read(
          subscriptionTiersControllerProvider.notifier,
        );
        await notifier.createTier(tInput);

        verify(
          () => mockRepo.createTier(
            tInput,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'STR-04: updateTier(id, input) calls repo.updateTier then load()',
      () async {
        when(
          () => mockRepo.updateTier(
            't1',
            tInput,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tTier);
        when(
          () => mockRepo.fetchTiers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [tTier]);

        final notifier = container.read(
          subscriptionTiersControllerProvider.notifier,
        );
        await notifier.updateTier('t1', tInput);

        verify(
          () => mockRepo.updateTier(
            't1',
            tInput,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test('STR-05: deleteTier(id) calls repo.deleteTier then load()', () async {
      when(
        () => mockRepo.deleteTier('t1', cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async {});
      when(
        () => mockRepo.fetchTiers(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [tTier]);

      final notifier = container.read(
        subscriptionTiersControllerProvider.notifier,
      );
      await notifier.deleteTier('t1');

      verify(
        () => mockRepo.deleteTier('t1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });
  });
}
