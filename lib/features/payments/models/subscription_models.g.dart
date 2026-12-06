// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubscriptionStatus _$SubscriptionStatusFromJson(Map<String, dynamic> json) =>
    _SubscriptionStatus(
      tier: $enumDecode(
        _$SubscriptionTierEnumMap,
        json['tier'],
        unknownValue: SubscriptionTier.free,
      ),
      isActive: json['isActive'] as bool,
      expiresAt: json['expiresAt'] as String?,
    );

Map<String, dynamic> _$SubscriptionStatusToJson(_SubscriptionStatus instance) =>
    <String, dynamic>{
      'tier': _$SubscriptionTierEnumMap[instance.tier]!,
      'isActive': instance.isActive,
      'expiresAt': instance.expiresAt,
    };

const _$SubscriptionTierEnumMap = {
  SubscriptionTier.free: 'free',
  SubscriptionTier.premium: 'premium',
  SubscriptionTier.selfHost: 'selfHost',
};
