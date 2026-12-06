import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/subscription_tiers_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository repo;
  late ProviderContainer container;

  const pro = SubscriptionTier(id: 't1', name: 'Pro', slug: 'pro');
  const legacy = SubscriptionTier(
    id: 't2',
    name: 'Legacy',
    slug: 'legacy',
    isActive: false,
  );
  const input = SubscriptionTierInput(name: 'Pro', slug: 'pro');

  SubscriptionTiersController notifier() =>
      container.read(subscriptionTiersControllerProvider.notifier);
  SubscriptionTiersState state() =>
      container.read(subscriptionTiersControllerProvider);

  setUpAll(() => registerFallbackValue(input));

  setUp(() {
    repo = MockAdminRepository();
    when(
      () => repo.fetchTiers(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [pro, legacy]);
    container = ProviderContainer(
      overrides: [
        subscriptionTiersControllerProvider.overrideWith(
          (ref) => SubscriptionTiersController(
            repository: repo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );
    container.listen(subscriptionTiersControllerProvider, (_, _) {});
  });

  tearDown(() => container.dispose());

  test(
    'load() keeps inactive tiers but only active ones are assignable',
    () async {
      await notifier().load();
      expect(state().tiers.value, [pro, legacy]);
      expect(state().assignableTiers, [pro]);
    },
  );

  test('load() sets AsyncError when the repo throws', () async {
    when(
      () => repo.fetchTiers(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('fail'));
    await notifier().load();
    expect(state().tiers.hasError, isTrue);
  });

  test('createTier returns true, reloads and clears isSubmitting', () async {
    when(
      () => repo.createTier(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => pro);

    expect(await notifier().createTier(input), isTrue);
    expect(state().isSubmitting, isFalse);
    // The override skips the initial load, so this is the post-save reload.
    verify(
      () => repo.fetchTiers(cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  test('a double submit only sends one request', () async {
    when(
      () =>
          repo.updateTier(any(), any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer(
      (_) => Future.delayed(const Duration(milliseconds: 10), () => pro),
    );

    final first = notifier().updateTier('t1', input);
    expect(await notifier().updateTier('t1', input), isFalse);
    expect(await first, isTrue);
    verify(
      () =>
          repo.updateTier(any(), any(), cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  test('a failed save returns false and clears isSubmitting', () async {
    when(
      () => repo.createTier(any(), cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('500'));

    expect(await notifier().createTier(input), isFalse);
    expect(state().isSubmitting, isFalse);
  });

  test('deleteTier returns true and clears deletingId', () async {
    when(
      () => repo.deleteTier('t1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});

    expect(await notifier().deleteTier('t1'), isTrue);
    expect(state().deletingId, isNull);
  });
}
