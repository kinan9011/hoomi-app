import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';

void main() {
  group('SubscriptionStatus', () {
    test(
      'fromJson round-trips correctly',
      () {},
      skip: 'Wave 0 stub — implement in plan 9.1',
    );

    test(
      'free() factory defaults to Free tier',
      () {},
      skip: 'Wave 0 stub — implement in plan 9.1',
    );

    test(
      'hasAccess returns true for Self-Host on Premium gate',
      () {},
      skip: 'Wave 0 stub — implement in plan 9.1',
    );
  });

  group('SubscriptionTierAccess.hasAccess', () {
    test('Free tier denies Premium (unless the app is free)', () {
      expect(
        SubscriptionTier.free.hasAccess(SubscriptionTier.premium),
        Env.paymentsEnabled ? isFalse : isTrue,
      );
    });
  });
}
