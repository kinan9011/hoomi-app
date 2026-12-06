import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/features/payments/models/subscription_models.dart';

void main() {
  group('SubscriptionStatus', () {
    test('fromJson round-trips, including selfHost', () {
      const status = SubscriptionStatus(
        tier: SubscriptionTier.selfHost,
        isActive: true,
        expiresAt: '2027-01-01T00:00:00Z',
      );
      expect(SubscriptionStatus.fromJson(status.toJson()), status);
    });

    test('free() factory defaults to an active Free tier', () {
      final free = SubscriptionStatus.free();
      expect(free.tier, SubscriptionTier.free);
      expect(free.isActive, isTrue);
    });

    test('Self-Host passes the Premium gate', () {
      expect(
        SubscriptionTier.selfHost.hasAccess(SubscriptionTier.premium),
        isTrue,
      );
    });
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
