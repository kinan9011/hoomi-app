// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../core/env.dart';

part 'subscription_models.freezed.dart';
part 'subscription_models.g.dart';

enum SubscriptionTier { free, premium, selfHost }

extension SubscriptionTierAccess on SubscriptionTier {
  bool hasAccess(SubscriptionTier required) {
    if (!Env.paymentsEnabled || Env.devUnlockAll) return true;
    switch (this) {
      case SubscriptionTier.free:
        return required == SubscriptionTier.free;
      case SubscriptionTier.premium:
        return required == SubscriptionTier.free ||
            required == SubscriptionTier.premium;
      case SubscriptionTier.selfHost:
        return true;
    }
  }
}

/// GET /api/v1/subscription/status → `{tier, isActive, expiresAt}`.
@freezed
abstract class SubscriptionStatus with _$SubscriptionStatus {
  const factory SubscriptionStatus({
    @JsonKey(unknownEnumValue: SubscriptionTier.free)
    required SubscriptionTier tier,
    required bool isActive,
    String? expiresAt,
  }) = _SubscriptionStatus;

  factory SubscriptionStatus.fromJson(Map<String, dynamic> json) =>
      _$SubscriptionStatusFromJson(json);

  factory SubscriptionStatus.free() =>
      const SubscriptionStatus(tier: SubscriptionTier.free, isActive: true);
}
