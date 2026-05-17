// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AdminUserImpl _$$AdminUserImplFromJson(Map<String, dynamic> json) =>
    _$AdminUserImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      isBlocked: json['isBlocked'] as bool,
      isSuperuser: json['isSuperuser'] as bool,
      role: json['role'] as String,
    );

Map<String, dynamic> _$$AdminUserImplToJson(_$AdminUserImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'isBlocked': instance.isBlocked,
      'isSuperuser': instance.isSuperuser,
      'role': instance.role,
    };

_$PaginatedUsersImpl _$$PaginatedUsersImplFromJson(Map<String, dynamic> json) =>
    _$PaginatedUsersImpl(
      items: (json['items'] as List<dynamic>)
          .map((e) => AdminUser.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      page: (json['page'] as num).toInt(),
      pageSize: (json['pageSize'] as num).toInt(),
    );

Map<String, dynamic> _$$PaginatedUsersImplToJson(
  _$PaginatedUsersImpl instance,
) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$UnblockRequestImpl _$$UnblockRequestImplFromJson(Map<String, dynamic> json) =>
    _$UnblockRequestImpl(
      id: json['id'] as String,
      userName: json['userName'] as String,
      userEmail: json['userEmail'] as String,
      reason: json['reason'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$UnblockRequestImplToJson(
  _$UnblockRequestImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'userName': instance.userName,
  'userEmail': instance.userEmail,
  'reason': instance.reason,
  'createdAt': instance.createdAt.toIso8601String(),
};

_$AdminSubscriptionTierImpl _$$AdminSubscriptionTierImplFromJson(
  Map<String, dynamic> json,
) => _$AdminSubscriptionTierImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  limits: json['limits'] as Map<String, dynamic>? ?? const {},
  price: (json['price'] as num).toDouble(),
  stripeLink: json['stripeLink'] as String?,
);

Map<String, dynamic> _$$AdminSubscriptionTierImplToJson(
  _$AdminSubscriptionTierImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'limits': instance.limits,
  'price': instance.price,
  'stripeLink': instance.stripeLink,
};

_$AdminSubscriptionTierInputImpl _$$AdminSubscriptionTierInputImplFromJson(
  Map<String, dynamic> json,
) => _$AdminSubscriptionTierInputImpl(
  name: json['name'] as String,
  limits: json['limits'] as Map<String, dynamic>? ?? const {},
  price: (json['price'] as num).toDouble(),
  stripeLink: json['stripeLink'] as String?,
);

Map<String, dynamic> _$$AdminSubscriptionTierInputImplToJson(
  _$AdminSubscriptionTierInputImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'limits': instance.limits,
  'price': instance.price,
  'stripeLink': instance.stripeLink,
};

_$PaginatedSubscriptionTiersImpl _$$PaginatedSubscriptionTiersImplFromJson(
  Map<String, dynamic> json,
) => _$PaginatedSubscriptionTiersImpl(
  items: (json['items'] as List<dynamic>)
      .map((e) => AdminSubscriptionTier.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$$PaginatedSubscriptionTiersImplToJson(
  _$PaginatedSubscriptionTiersImpl instance,
) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$UserSubscriptionImpl _$$UserSubscriptionImplFromJson(
  Map<String, dynamic> json,
) => _$UserSubscriptionImpl(
  userId: json['userId'] as String,
  userEmail: json['userEmail'] as String,
  tierId: json['tierId'] as String,
  tierName: json['tierName'] as String,
);

Map<String, dynamic> _$$UserSubscriptionImplToJson(
  _$UserSubscriptionImpl instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'userEmail': instance.userEmail,
  'tierId': instance.tierId,
  'tierName': instance.tierName,
};

_$PaginatedUserSubscriptionsImpl _$$PaginatedUserSubscriptionsImplFromJson(
  Map<String, dynamic> json,
) => _$PaginatedUserSubscriptionsImpl(
  items: (json['items'] as List<dynamic>)
      .map((e) => UserSubscription.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
  page: (json['page'] as num).toInt(),
  pageSize: (json['pageSize'] as num).toInt(),
);

Map<String, dynamic> _$$PaginatedUserSubscriptionsImplToJson(
  _$PaginatedUserSubscriptionsImpl instance,
) => <String, dynamic>{
  'items': instance.items,
  'total': instance.total,
  'page': instance.page,
  'pageSize': instance.pageSize,
};

_$AdminCollectionImpl _$$AdminCollectionImplFromJson(
  Map<String, dynamic> json,
) => _$AdminCollectionImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  ownerEmail: json['ownerEmail'] as String,
  itemCount: (json['itemCount'] as num).toInt(),
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$$AdminCollectionImplToJson(
  _$AdminCollectionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'ownerEmail': instance.ownerEmail,
  'itemCount': instance.itemCount,
  'createdAt': instance.createdAt.toIso8601String(),
};

_$BrandingSettingsImpl _$$BrandingSettingsImplFromJson(
  Map<String, dynamic> json,
) => _$BrandingSettingsImpl(
  appName: json['appName'] as String,
  supportUrl: json['supportUrl'] as String,
  privacyUrl: json['privacyUrl'] as String,
  logoUrl: json['logoUrl'] as String?,
);

Map<String, dynamic> _$$BrandingSettingsImplToJson(
  _$BrandingSettingsImpl instance,
) => <String, dynamic>{
  'appName': instance.appName,
  'supportUrl': instance.supportUrl,
  'privacyUrl': instance.privacyUrl,
  'logoUrl': instance.logoUrl,
};

_$BrandingInputImpl _$$BrandingInputImplFromJson(Map<String, dynamic> json) =>
    _$BrandingInputImpl(
      appName: json['appName'] as String,
      supportUrl: json['supportUrl'] as String,
      privacyUrl: json['privacyUrl'] as String,
    );

Map<String, dynamic> _$$BrandingInputImplToJson(_$BrandingInputImpl instance) =>
    <String, dynamic>{
      'appName': instance.appName,
      'supportUrl': instance.supportUrl,
      'privacyUrl': instance.privacyUrl,
    };
