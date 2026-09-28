// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_offline_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WardrobeOutboxAckRequestImpl _$$WardrobeOutboxAckRequestImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeOutboxAckRequestImpl(
  idempotencyKey: json['idempotency_key'] as String,
  operation: json['operation'] as String,
  payloadHash: json['payload_hash'] as String,
  responseStatus: (json['response_status'] as num).toInt(),
  responseBodyHash: json['response_body_hash'] as String,
  source: json['source'] as String,
);

Map<String, dynamic> _$$WardrobeOutboxAckRequestImplToJson(
  _$WardrobeOutboxAckRequestImpl instance,
) => <String, dynamic>{
  'idempotency_key': instance.idempotencyKey,
  'operation': instance.operation,
  'payload_hash': instance.payloadHash,
  'response_status': instance.responseStatus,
  'response_body_hash': instance.responseBodyHash,
  'source': instance.source,
};

_$WardrobeOutboxAckResultImpl _$$WardrobeOutboxAckResultImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeOutboxAckResultImpl(
  replay: json['replay'] as bool,
  responseStatus: (json['response_status'] as num).toInt(),
  responseBodyHash: json['response_body_hash'] as String,
);

Map<String, dynamic> _$$WardrobeOutboxAckResultImplToJson(
  _$WardrobeOutboxAckResultImpl instance,
) => <String, dynamic>{
  'replay': instance.replay,
  'response_status': instance.responseStatus,
  'response_body_hash': instance.responseBodyHash,
};
