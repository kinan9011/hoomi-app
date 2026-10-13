import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/user_subscriptions_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository repo;
  late ProviderContainer container;

  const alice = UserSubscription(
    userId: 'u1',
    userName: 'Alice',
    userEmail: 'a@test.com',
    subscription: AdminUserSubscriptionDetail(tierId: 't1', status: 'active'),
  );
  const bob = UserSubscription(
    userId: 'u2',
    userName: 'Bob',
    userEmail: 'b@test.com',
  );

  UserSubscriptionsController notifier() =>
      container.read(userSubscriptionsControllerProvider.notifier);
  UserSubscriptionsState state() =>
      container.read(userSubscriptionsControllerProvider);

  setUp(() {
    repo = MockAdminRepository();
    when(
      () => repo.fetchUserSubscriptions(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [alice, bob]);
    container = ProviderContainer(
      overrides: [
        userSubscriptionsControllerProvider.overrideWith(
          (ref) => UserSubscriptionsController(
            repository: repo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );
    container.listen(userSubscriptionsControllerProvider, (_, _) {});
  });

  tearDown(() => container.dispose());

  test('load() lists every user, with or without a subscription', () async {
    await notifier().load();
    expect(state().users.value, [alice, bob]);
    expect(state().users.value!.last.tierId, isNull);
  });

  test('search filters by name or email', () async {
    await notifier().load();
    notifier().setSearchQuery('b@');
    expect(state().visibleUsers, [bob]);
  });

  test('toggleSelectVisible selects then clears the visible users', () async {
    await notifier().load();
    notifier().toggleSelectVisible();
    expect(state().selectedUserIds, {'u1', 'u2'});
    notifier().toggleSelectVisible();
    expect(state().selectedUserIds, isEmpty);
  });

  test('assignTier forwards expiry and notes, then reloads', () async {
    final expiry = DateTime.utc(2027, 1, 31);
    when(
      () => repo.assignUserTier(
        'u2',
        't1',
        expiresAt: expiry,
        notes: 'comp',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    final ok = await notifier().assignTier(
      'u2',
      't1',
      expiresAt: expiry,
      notes: 'comp',
    );

    expect(ok, isTrue);
    expect(state().assigningUserId, isNull);
    verify(
      () => repo.fetchUserSubscriptions(cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  test('a failed assign returns false and clears the busy flag', () async {
    when(
      () => repo.assignUserTier(
        any(),
        any(),
        expiresAt: any(named: 'expiresAt'),
        notes: any(named: 'notes'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('422 tier is not active'));

    expect(await notifier().assignTier('u1', 't9'), isFalse);
    expect(state().isBusy, isFalse);
  });

  test('bulkAssign keeps only the failed users selected', () async {
    await notifier().load();
    notifier()
      ..toggleSelect('u1')
      ..toggleSelect('u2');
    when(
      () => repo.bulkAssignTier(
        any(),
        't1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => ['u2']);

    expect(await notifier().bulkAssign('t1'), 1);
    expect(state().selectedUserIds, {'u2'});
    expect(state().isBulkApplying, isFalse);
  });

  test('bulkAssign with nothing selected does nothing', () async {
    expect(await notifier().bulkAssign('t1'), isNull);
    verifyNever(
      () => repo.bulkAssignTier(
        any(),
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });
}
