// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subscription_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SubscriptionStatusImpl _$$SubscriptionStatusImplFromJson(
  Map<String, dynamic> json,
) => _$SubscriptionStatusImpl(
  tier: $enumDecode(
    _$SubscriptionTierEnumMap,
    json['tier'],
    unknownValue: SubscriptionTier.free,
  ),
  isActive: json['isActive'] as bool,
  expiresAt: json['expiresAt'] as String?,
);

Map<String, dynamic> _$$SubscriptionStatusImplToJson(
  _$SubscriptionStatusImpl instance,
) => <String, dynamic>{
  'tier': _$SubscriptionTierEnumMap[instance.tier]!,
  'isActive': instance.isActive,
  'expiresAt': instance.expiresAt,
};

const _$SubscriptionTierEnumMap = {
  SubscriptionTier.free: 'free',
  SubscriptionTier.premium: 'premium',
  SubscriptionTier.selfHost: 'selfHost',
};
