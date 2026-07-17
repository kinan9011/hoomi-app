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

  final fakeSubscription = const UserSubscriptionDetail(
    tier: 'free',
    isActive: true,
  );
  final fakeUsage = const UserUsage(
    itemsUsed: 0,
    storageUsedMb: 0,
    membersUsed: 0,
  );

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
    when(
      () => mockRepo.fetchPayments(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => []);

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
    test('SUB-01: loads subscription, usage, and payments on init', () async {
      await container.read(subscriptionControllerProvider.notifier).load();

      final state = container.read(subscriptionControllerProvider);
      expect(state.sectionError, isNull);
      expect(state.subscriptionData, isA<AsyncData<UserSubscriptionDetail>>());
      expect(state.usageData, isA<AsyncData<UserUsage>>());
      expect(state.paymentsData, isA<AsyncData<List<PaymentEntry>>>());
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
