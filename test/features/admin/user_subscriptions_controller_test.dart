import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/user_subscriptions_controller.dart';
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

  final tUserSub = UserSubscription(
    userId: 'u1',
    userEmail: 'a@test.com',
    tierId: 't1',
    tierName: 'Pro',
  );

  final tPage = PaginatedUserSubscriptions(
    items: [tUserSub],
    total: 1,
    page: 1,
    pageSize: 20,
  );

  final tPage2 = PaginatedUserSubscriptions(
    items: [
      UserSubscription(
        userId: 'u2',
        userEmail: 'b@test.com',
        tierId: 't1',
        tierName: 'Pro',
      ),
    ],
    total: 2,
    page: 2,
    pageSize: 20,
  );

  setUp(() {
    mockRepo = MockAdminRepository();
    container = ProviderContainer(
      overrides: [
        userSubscriptionsControllerProvider.overrideWith(
          (ref) => UserSubscriptionsController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('UserSubscriptionsController', () {
    test(
      'USR-SUB-01: load() sets state.users to AsyncData and loads tiers',
      () async {
        when(
          () => mockRepo.fetchUserSubscriptions(
            page: 1,
            pageSize: 20,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tPage);
        when(
          () => mockRepo.fetchTiers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [tTier]);

        final notifier = container.read(
          userSubscriptionsControllerProvider.notifier,
        );
        await notifier.load();

        final state = container.read(userSubscriptionsControllerProvider);
        expect(state.users, isA<AsyncData<List<UserSubscription>>>());
        expect(state.tiers, isNotEmpty);
        expect(state.tiers.first.id, 't1');
      },
    );

    test(
      'USR-SUB-02: loadMore() appends page 2 items without replacing page 1',
      () async {
        when(
          () => mockRepo.fetchUserSubscriptions(
            page: 1,
            pageSize: 20,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tPage);
        when(
          () => mockRepo.fetchUserSubscriptions(
            page: 2,
            pageSize: 20,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tPage2);
        when(
          () => mockRepo.fetchTiers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [tTier]);

        final notifier = container.read(
          userSubscriptionsControllerProvider.notifier,
        );
        await notifier.load();
        await notifier.loadMore();

        final state = container.read(userSubscriptionsControllerProvider);
        final items = (state.users as AsyncData<List<UserSubscription>>).value;
        expect(items.length, 2);
        expect(items[0].userId, 'u1');
        expect(items[1].userId, 'u2');
      },
    );

    test(
      'USR-SUB-03: assignTier(userId, tierId) calls repo.assignUserTier then load()',
      () async {
        when(
          () => mockRepo.assignUserTier(
            'u1',
            't1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        when(
          () => mockRepo.fetchUserSubscriptions(
            page: 1,
            pageSize: 20,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tPage);
        when(
          () => mockRepo.fetchTiers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [tTier]);

        final notifier = container.read(
          userSubscriptionsControllerProvider.notifier,
        );
        await notifier.assignTier('u1', 't1');

        verify(
          () => mockRepo.assignUserTier(
            'u1',
            't1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'USR-SUB-04: bulkAssign clears selectedUserIds after success',
      () async {
        when(
          () => mockRepo.bulkAssignTier(
            ['u1', 'u2'],
            't1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        when(
          () => mockRepo.fetchUserSubscriptions(
            page: 1,
            pageSize: 20,
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tPage);
        when(
          () => mockRepo.fetchTiers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [tTier]);

        final notifier = container.read(
          userSubscriptionsControllerProvider.notifier,
        );
        notifier.toggleSelect('u1');
        notifier.toggleSelect('u2');
        await notifier.bulkAssign(['u1', 'u2'], 't1');

        final state = container.read(userSubscriptionsControllerProvider);
        expect(state.selectedUserIds, isEmpty);
      },
    );

    test(
      'USR-SUB-05: toggleSelect adds and removes userId from selectedUserIds',
      () async {
        final notifier = container.read(
          userSubscriptionsControllerProvider.notifier,
        );

        notifier.toggleSelect('u1');
        expect(
          container.read(userSubscriptionsControllerProvider).selectedUserIds,
          contains('u1'),
        );

        notifier.toggleSelect('u1');
        expect(
          container.read(userSubscriptionsControllerProvider).selectedUserIds,
          isNot(contains('u1')),
        );
      },
    );
  });
}
