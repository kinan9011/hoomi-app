// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expenses_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WalletCreateImpl _$$WalletCreateImplFromJson(Map<String, dynamic> json) =>
    _$WalletCreateImpl(
      name: json['name'] as String,
      currency: json['currency'] as String,
      notes: json['notes'] as String? ?? '',
    );

Map<String, dynamic> _$$WalletCreateImplToJson(_$WalletCreateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'currency': instance.currency,
      'notes': instance.notes,
    };

_$WalletUpdateImpl _$$WalletUpdateImplFromJson(Map<String, dynamic> json) =>
    _$WalletUpdateImpl(
      name: json['name'] as String?,
      currency: json['currency'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$$WalletUpdateImplToJson(_$WalletUpdateImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'currency': instance.currency,
      'notes': instance.notes,
    };

_$WalletOutImpl _$$WalletOutImplFromJson(Map<String, dynamic> json) =>
    _$WalletOutImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      currency: json['currency'] as String,
      balance: (json['balance'] as num?)?.toDouble() ?? 0.0,
      isArchived: json['is_archived'] as bool? ?? false,
      notes: json['notes'] as String? ?? '',
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$WalletOutImplToJson(_$WalletOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'currency': instance.currency,
      'balance': instance.balance,
      'is_archived': instance.isArchived,
      'notes': instance.notes,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
    };

_$CategoryCreateImpl _$$CategoryCreateImplFromJson(Map<String, dynamic> json) =>
    _$CategoryCreateImpl(
      name: json['name'] as String,
      parentId: json['parent_id'] as String?,
      color: json['color'] as String? ?? '#F44336',
      icon: json['icon'] as String? ?? 'category_outlined',
    );

Map<String, dynamic> _$$CategoryCreateImplToJson(
  _$CategoryCreateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'parent_id': instance.parentId,
  'color': instance.color,
  'icon': instance.icon,
};

_$CategoryUpdateImpl _$$CategoryUpdateImplFromJson(Map<String, dynamic> json) =>
    _$CategoryUpdateImpl(
      name: json['name'] as String?,
      parentId: json['parent_id'] as String?,
      color: json['color'] as String?,
      icon: json['icon'] as String?,
    );

Map<String, dynamic> _$$CategoryUpdateImplToJson(
  _$CategoryUpdateImpl instance,
) => <String, dynamic>{
  'name': instance.name,
  'parent_id': instance.parentId,
  'color': instance.color,
  'icon': instance.icon,
};

_$CategoryOutImpl _$$CategoryOutImplFromJson(Map<String, dynamic> json) =>
    _$CategoryOutImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      parentId: json['parent_id'] as String?,
      color: json['color'] as String? ?? '#F44336',
      icon: json['icon'] as String? ?? 'category_outlined',
      transactionCount: (json['transaction_count'] as num?)?.toInt() ?? 0,
      createdAt: _nullableDateTimeFromJson(json['createdAt']),
      updatedAt: _nullableDateTimeFromJson(json['updatedAt']),
    );

Map<String, dynamic> _$$CategoryOutImplToJson(_$CategoryOutImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'parent_id': instance.parentId,
      'color': instance.color,
      'icon': instance.icon,
      'transaction_count': instance.transactionCount,
      'createdAt': _nullableDateTimeToJson(instance.createdAt),
      'updatedAt': _nullableDateTimeToJson(instance.updatedAt),
    };
