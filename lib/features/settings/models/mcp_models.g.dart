// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mcp_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$McpConfigImpl _$$McpConfigImplFromJson(Map<String, dynamic> json) =>
    _$McpConfigImpl(
      enabled: json['enabled'] as bool? ?? false,
      accessLevel: json['accessLevel'] as String? ?? 'read',
      adminOperations: json['adminOperations'] as bool? ?? false,
      modules: json['modules'] as Map<String, dynamic>? ?? const {},
      version: (json['version'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$McpConfigImplToJson(_$McpConfigImpl instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'accessLevel': instance.accessLevel,
      'adminOperations': instance.adminOperations,
      'modules': instance.modules,
      'version': instance.version,
    };
