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
