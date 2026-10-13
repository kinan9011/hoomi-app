import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/settings/controllers/subscription_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository mockRepo;
  late CancelToken cancelToken;
  late ProviderContainer container;

  const fakeSubscription = UserSubscriptionDetail(
    tierSlug: 'premium',
    status: 'active',
  );
  const fakeUsage = UserUsage(collectionCount: 1, storageUsedMb: 12);

  setUp(() {
    cancelToken = CancelToken();
    mockRepo = MockSettingsRepository();
    when(
      () => mockRepo.fetchSubscriptionDetail(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => fakeSubscription);
    when(
      () => mockRepo.fetchUsage(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => fakeUsage);

    container = ProviderContainer(
      overrides: [
        subscriptionControllerProvider.overrideWith(
          (ref) => SubscriptionController(
            repository: mockRepo,
            cancelToken: cancelToken,
          )..load(),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('SubscriptionController', () {
    test('SUB-01: loads subscription and usage on init', () async {
      await container.read(subscriptionControllerProvider.notifier).load();

      final state = container.read(subscriptionControllerProvider);
      expect(state.sectionError, isNull);
      expect(state.subscriptionData.value, fakeSubscription);
      expect(state.usageData.value, fakeUsage);
    });

    test('SUB-03: a usage failure still shows the plan', () async {
      when(
        () => mockRepo.fetchUsage(cancelToken: any(named: 'cancelToken')),
      ).thenThrow(Exception('usage down'));
      await container.read(subscriptionControllerProvider.notifier).load();

      final state = container.read(subscriptionControllerProvider);
      expect(state.subscriptionData.value, fakeSubscription);
      expect(state.usageData.hasError, isTrue);
    });

    test('SUB-04: no subscription (null) loads as data', () async {
      when(
        () => mockRepo.fetchSubscriptionDetail(
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => null);
      await container.read(subscriptionControllerProvider.notifier).load();
      final state = container.read(subscriptionControllerProvider);
      expect(state.subscriptionData.hasValue, isTrue);
      expect(state.subscriptionData.value, isNull);
    });

    test(
      'SUB-02: cancelSubscription finishes with isSubmitting false and no error',
      () async {
        await container.read(subscriptionControllerProvider.notifier).load();

        when(
          () => mockRepo.cancelSubscription(
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        await container
            .read(subscriptionControllerProvider.notifier)
            .cancelSubscription();

        final state = container.read(subscriptionControllerProvider);
        expect(state.isSubmitting, false);
        expect(state.sectionError, isNull);
      },
    );
  });
}
