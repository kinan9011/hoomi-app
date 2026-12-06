// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_offline_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardrobeOutboxAckRequest _$WardrobeOutboxAckRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeOutboxAckRequest(
  idempotencyKey: json['idempotency_key'] as String,
  operation: json['operation'] as String,
  payloadHash: json['payload_hash'] as String,
  responseStatus: (json['response_status'] as num).toInt(),
  responseBodyHash: json['response_body_hash'] as String,
  source: json['source'] as String,
);

Map<String, dynamic> _$WardrobeOutboxAckRequestToJson(
  _WardrobeOutboxAckRequest instance,
) => <String, dynamic>{
  'idempotency_key': instance.idempotencyKey,
  'operation': instance.operation,
  'payload_hash': instance.payloadHash,
  'response_status': instance.responseStatus,
  'response_body_hash': instance.responseBodyHash,
  'source': instance.source,
};

_WardrobeOutboxAckResult _$WardrobeOutboxAckResultFromJson(
  Map<String, dynamic> json,
) => _WardrobeOutboxAckResult(
  replay: json['replay'] as bool,
  responseStatus: (json['response_status'] as num).toInt(),
  responseBodyHash: json['response_body_hash'] as String,
);

Map<String, dynamic> _$WardrobeOutboxAckResultToJson(
  _WardrobeOutboxAckResult instance,
) => <String, dynamic>{
  'replay': instance.replay,
  'response_status': instance.responseStatus,
  'response_body_hash': instance.responseBodyHash,
};
