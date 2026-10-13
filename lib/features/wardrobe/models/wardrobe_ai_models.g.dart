// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_ai_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WardrobeAiLastCheckImpl _$$WardrobeAiLastCheckImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeAiLastCheckImpl(
  status: json['status'] as String,
  checkedAt: json['checked_at'] == null
      ? null
      : DateTime.parse(json['checked_at'] as String),
  errorCode: json['error_code'] as String?,
);

Map<String, dynamic> _$$WardrobeAiLastCheckImplToJson(
  _$WardrobeAiLastCheckImpl instance,
) => <String, dynamic>{
  'status': instance.status,
  'checked_at': instance.checkedAt?.toIso8601String(),
  'error_code': instance.errorCode,
};

_$WardrobeAiSettingsImpl _$$WardrobeAiSettingsImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeAiSettingsImpl(
  provider: json['provider'] as String,
  baseUrl: json['base_url'] as String,
  apiKeyConfigured: json['api_key_configured'] as bool,
  model: json['model'] as String,
  requestTimeoutSeconds: (json['request_timeout_seconds'] as num).toInt(),
  providerEnabled: json['provider_enabled'] as bool,
  generativeEnabled: json['generative_enabled'] as bool,
  perceptionEnabled: json['perception_enabled'] as bool,
  lastCheck: WardrobeAiLastCheck.fromJson(
    json['last_check'] as Map<String, dynamic>,
  ),
  credentialStorageAvailable: json['credential_storage_available'] as bool,
);

Map<String, dynamic> _$$WardrobeAiSettingsImplToJson(
  _$WardrobeAiSettingsImpl instance,
) => <String, dynamic>{
  'provider': instance.provider,
  'base_url': instance.baseUrl,
  'api_key_configured': instance.apiKeyConfigured,
  'model': instance.model,
  'request_timeout_seconds': instance.requestTimeoutSeconds,
  'provider_enabled': instance.providerEnabled,
  'generative_enabled': instance.generativeEnabled,
  'perception_enabled': instance.perceptionEnabled,
  'last_check': instance.lastCheck.toJson(),
  'credential_storage_available': instance.credentialStorageAvailable,
};

_$WardrobeAiSettingsUpdateImpl _$$WardrobeAiSettingsUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeAiSettingsUpdateImpl(
  provider: json['provider'] as String,
  baseUrl: json['base_url'] as String,
  apiKey: json['api_key'] as String?,
  clearApiKey: json['clear_api_key'] as bool? ?? false,
  model: json['model'] as String,
  requestTimeoutSeconds: (json['request_timeout_seconds'] as num).toInt(),
  providerEnabled: json['provider_enabled'] as bool,
  generativeEnabled: json['generative_enabled'] as bool,
  perceptionEnabled: json['perception_enabled'] as bool,
);

Map<String, dynamic> _$$WardrobeAiSettingsUpdateImplToJson(
  _$WardrobeAiSettingsUpdateImpl instance,
) => <String, dynamic>{
  'provider': instance.provider,
  'base_url': instance.baseUrl,
  if (instance.apiKey case final value?) 'api_key': value,
  'clear_api_key': instance.clearApiKey,
  'model': instance.model,
  'request_timeout_seconds': instance.requestTimeoutSeconds,
  'provider_enabled': instance.providerEnabled,
  'generative_enabled': instance.generativeEnabled,
  'perception_enabled': instance.perceptionEnabled,
};

_$WardrobeAiConnectionTestRequestImpl
_$$WardrobeAiConnectionTestRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeAiConnectionTestRequestImpl(
      baseUrl: json['base_url'] as String? ?? '',
      apiKey: json['api_key'] as String? ?? '',
      model: json['model'] as String? ?? '',
      runLivePrompt: json['run_live_prompt'] as bool? ?? false,
    );

Map<String, dynamic> _$$WardrobeAiConnectionTestRequestImplToJson(
  _$WardrobeAiConnectionTestRequestImpl instance,
) => <String, dynamic>{
  'base_url': instance.baseUrl,
  'api_key': instance.apiKey,
  'model': instance.model,
  'run_live_prompt': instance.runLivePrompt,
};

_$WardrobeAiModelOptionImpl _$$WardrobeAiModelOptionImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeAiModelOptionImpl(
  id: json['id'] as String,
  displayName: json['display_name'] as String? ?? '',
);

Map<String, dynamic> _$$WardrobeAiModelOptionImplToJson(
  _$WardrobeAiModelOptionImpl instance,
) => <String, dynamic>{'id': instance.id, 'display_name': instance.displayName};

_$WardrobeAiConnectionTestResultImpl
_$$WardrobeAiConnectionTestResultImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeAiConnectionTestResultImpl(
      status: json['status'] as String,
      errorCode: json['error_code'] as String? ?? '',
      models:
          (json['models'] as List<dynamic>?)
              ?.map(
                (e) =>
                    WardrobeAiModelOption.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <WardrobeAiModelOption>[],
      selectedModelAvailable:
          json['selected_model_available'] as bool? ?? false,
      livePrompt: json['live_prompt'] as String? ?? 'not_run',
      livePromptErrorCode: json['live_prompt_error_code'] as String? ?? '',
      persisted: json['persisted'] as bool? ?? false,
    );

Map<String, dynamic> _$$WardrobeAiConnectionTestResultImplToJson(
  _$WardrobeAiConnectionTestResultImpl instance,
) => <String, dynamic>{
  'status': instance.status,
  'error_code': instance.errorCode,
  'models': instance.models.map((e) => e.toJson()).toList(),
  'selected_model_available': instance.selectedModelAvailable,
  'live_prompt': instance.livePrompt,
  'live_prompt_error_code': instance.livePromptErrorCode,
  'persisted': instance.persisted,
};

_$WardrobePerceptionFlagImpl _$$WardrobePerceptionFlagImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePerceptionFlagImpl(
  enabled: json['enabled'] as bool,
  lastBatchTotal: (json['last_batch_total'] as num?)?.toInt(),
  lastBatchAccepted: (json['last_batch_accepted'] as num?)?.toInt(),
  lastBatchRejected: (json['last_batch_rejected'] as num?)?.toInt(),
  lastBatchSuppressed: (json['last_batch_suppressed'] as num?)?.toInt(),
  lastBatchDurationMs: (json['last_batch_duration_ms'] as num?)?.toInt(),
  lastBatchAt: json['last_batch_at'] == null
      ? null
      : DateTime.parse(json['last_batch_at'] as String),
);

Map<String, dynamic> _$$WardrobePerceptionFlagImplToJson(
  _$WardrobePerceptionFlagImpl instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'last_batch_total': instance.lastBatchTotal,
  'last_batch_accepted': instance.lastBatchAccepted,
  'last_batch_rejected': instance.lastBatchRejected,
  'last_batch_suppressed': instance.lastBatchSuppressed,
  'last_batch_duration_ms': instance.lastBatchDurationMs,
  'last_batch_at': instance.lastBatchAt?.toIso8601String(),
};

_$WardrobeSuggestionKindStatImpl _$$WardrobeSuggestionKindStatImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSuggestionKindStatImpl(
  kind: json['kind'] as String,
  acceptRate: (json['accept_rate'] as num).toDouble(),
  total30d: (json['total_30d'] as num).toInt(),
  belowThreshold: json['below_threshold'] as bool,
);

Map<String, dynamic> _$$WardrobeSuggestionKindStatImplToJson(
  _$WardrobeSuggestionKindStatImpl instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'accept_rate': instance.acceptRate,
  'total_30d': instance.total30d,
  'below_threshold': instance.belowThreshold,
};

_$WardrobeSuggestionsFlagImpl _$$WardrobeSuggestionsFlagImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSuggestionsFlagImpl(
  enabled: json['enabled'] as bool,
  perKind:
      (json['per_kind'] as List<dynamic>?)
          ?.map(
            (e) =>
                WardrobeSuggestionKindStat.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobeSuggestionKindStat>[],
);

Map<String, dynamic> _$$WardrobeSuggestionsFlagImplToJson(
  _$WardrobeSuggestionsFlagImpl instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'per_kind': instance.perKind.map((e) => e.toJson()).toList(),
};

_$WardrobeFeatureFlagUpdateImpl _$$WardrobeFeatureFlagUpdateImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeFeatureFlagUpdateImpl(enabled: json['enabled'] as bool);

Map<String, dynamic> _$$WardrobeFeatureFlagUpdateImplToJson(
  _$WardrobeFeatureFlagUpdateImpl instance,
) => <String, dynamic>{'enabled': instance.enabled};

_$WardrobeRawProposalImpl _$$WardrobeRawProposalImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeRawProposalImpl(
  source: json['Source'] as String,
  fieldKey: json['FieldKey'] as String,
  value: json['Value'] as Object,
  confidence: (json['Confidence'] as num).toDouble(),
  rationale: json['Rationale'] as String?,
  provider: json['Provider'] as String,
  modelVersion: json['ModelVersion'] as String,
  aiShareableUsed: json['AIShareableUsed'] as bool,
);

Map<String, dynamic> _$$WardrobeRawProposalImplToJson(
  _$WardrobeRawProposalImpl instance,
) => <String, dynamic>{
  'Source': instance.source,
  'FieldKey': instance.fieldKey,
  'Value': instance.value,
  'Confidence': instance.confidence,
  'Rationale': instance.rationale,
  'Provider': instance.provider,
  'ModelVersion': instance.modelVersion,
  'AIShareableUsed': instance.aiShareableUsed,
};

_$WardrobePerceptionSubmitRequestImpl
_$$WardrobePerceptionSubmitRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobePerceptionSubmitRequestImpl(
      itemId: json['item_id'] as String,
      batchKind: json['batch_kind'] as String,
      proposals: (json['proposals'] as List<dynamic>)
          .map((e) => WardrobeRawProposal.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$WardrobePerceptionSubmitRequestImplToJson(
  _$WardrobePerceptionSubmitRequestImpl instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'batch_kind': instance.batchKind,
  'proposals': instance.proposals.map((e) => e.toJson()).toList(),
};

_$WardrobePerceptionSubmitResponseImpl
_$$WardrobePerceptionSubmitResponseImplFromJson(Map<String, dynamic> json) =>
    _$WardrobePerceptionSubmitResponseImpl(
      batchId: json['batch_id'] as String,
      itemId: json['item_id'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$WardrobePerceptionSubmitResponseImplToJson(
  _$WardrobePerceptionSubmitResponseImpl instance,
) => <String, dynamic>{
  'batch_id': instance.batchId,
  'item_id': instance.itemId,
  'status': instance.status,
};

_$WardrobePerceptionProposalImpl _$$WardrobePerceptionProposalImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePerceptionProposalImpl(
  id: json['id'] as String,
  itemId: json['item_id'] as String,
  source: json['source'] as String,
  fieldKey: json['field_key'] as String,
  value: json['value'],
  confidence: (json['confidence'] as num).toDouble(),
  rationale: json['rationale'] as String?,
  provider: json['provider'] as String? ?? '',
  modelVersion: json['model_version'] as String? ?? '',
  aiShareableUsed: json['ai_shareable_used'] as bool? ?? false,
  status: json['status'] as String,
  createdAt: DateTime.parse(json['created_at'] as String),
  decidedAt: json['decided_at'] == null
      ? null
      : DateTime.parse(json['decided_at'] as String),
  decidedBy: json['decided_by'] as String?,
);

Map<String, dynamic> _$$WardrobePerceptionProposalImplToJson(
  _$WardrobePerceptionProposalImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'item_id': instance.itemId,
  'source': instance.source,
  'field_key': instance.fieldKey,
  'value': instance.value,
  'confidence': instance.confidence,
  'rationale': instance.rationale,
  'provider': instance.provider,
  'model_version': instance.modelVersion,
  'ai_shareable_used': instance.aiShareableUsed,
  'status': instance.status,
  'created_at': instance.createdAt.toIso8601String(),
  'decided_at': instance.decidedAt?.toIso8601String(),
  'decided_by': instance.decidedBy,
};

_$WardrobePerceptionBatchImpl _$$WardrobePerceptionBatchImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobePerceptionBatchImpl(
  id: json['id'] as String,
  itemId: json['item_id'] as String,
  kind: json['kind'] as String,
  status: json['status'] as String,
  startedAt: DateTime.parse(json['started_at'] as String),
  finishedAt: json['finished_at'] == null
      ? null
      : DateTime.parse(json['finished_at'] as String),
  error: json['error'] as String?,
  proposalsTotal: (json['proposals_total'] as num).toInt(),
  proposalsSuppressed: (json['proposals_suppressed'] as num).toInt(),
  proposalsAccepted: (json['proposals_accepted'] as num).toInt(),
  proposalsRejected: (json['proposals_rejected'] as num).toInt(),
  durationMs: (json['duration_ms'] as num?)?.toInt(),
);

Map<String, dynamic> _$$WardrobePerceptionBatchImplToJson(
  _$WardrobePerceptionBatchImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'item_id': instance.itemId,
  'kind': instance.kind,
  'status': instance.status,
  'started_at': instance.startedAt.toIso8601String(),
  'finished_at': instance.finishedAt?.toIso8601String(),
  'error': instance.error,
  'proposals_total': instance.proposalsTotal,
  'proposals_suppressed': instance.proposalsSuppressed,
  'proposals_accepted': instance.proposalsAccepted,
  'proposals_rejected': instance.proposalsRejected,
  'duration_ms': instance.durationMs,
};

_$WardrobeOcrResultImpl _$$WardrobeOcrResultImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeOcrResultImpl(
  text: json['text'] as String,
  unavailable: json['unavailable'] as bool,
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$$WardrobeOcrResultImplToJson(
  _$WardrobeOcrResultImpl instance,
) => <String, dynamic>{
  'text': instance.text,
  'unavailable': instance.unavailable,
  'reason': instance.reason,
};

_$WardrobeSuggestionCreateRequestImpl
_$$WardrobeSuggestionCreateRequestImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeSuggestionCreateRequestImpl(
      kind: json['kind'] as String,
      hint: json['hint'] as String?,
      applyTargetId: json['apply_target_id'] as String?,
      payloadSeed: json['payload_seed'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$WardrobeSuggestionCreateRequestImplToJson(
  _$WardrobeSuggestionCreateRequestImpl instance,
) => <String, dynamic>{
  'kind': instance.kind,
  if (instance.hint case final value?) 'hint': value,
  if (instance.applyTargetId case final value?) 'apply_target_id': value,
  if (instance.payloadSeed case final value?) 'payload_seed': value,
};

_$WardrobeSuggestionCreateResponseImpl
_$$WardrobeSuggestionCreateResponseImplFromJson(Map<String, dynamic> json) =>
    _$WardrobeSuggestionCreateResponseImpl(
      id: json['id'] as String,
      kind: json['kind'] as String,
      correlationId: json['correlation_id'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$$WardrobeSuggestionCreateResponseImplToJson(
  _$WardrobeSuggestionCreateResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'correlation_id': instance.correlationId,
  'status': instance.status,
};

_$WardrobeSuggestionImpl _$$WardrobeSuggestionImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSuggestionImpl(
  id: json['id'] as String,
  groupId: json['group_id'] as String,
  kind: json['kind'] as String,
  payload:
      json['payload'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  reasoning: json['reasoning'] as String? ?? '',
  applyKind: json['apply_kind'] as String? ?? '',
  applyTargetId: json['apply_target_id'] as String?,
  applyDiff: json['apply_diff'] as Map<String, dynamic>?,
  status: json['status'] as String,
  provider: json['provider'] as String? ?? '',
  modelVersion: json['model_version'] as String? ?? '',
  manifestVersion: json['manifest_version'] as String? ?? '',
  promptHash: json['prompt_hash'] as String?,
  responseHash: json['response_hash'] as String?,
  correlationId: json['correlation_id'] as String? ?? '',
  createdAt: DateTime.parse(json['created_at'] as String),
  decidedAt: json['decided_at'] == null
      ? null
      : DateTime.parse(json['decided_at'] as String),
  decidedBy: json['decided_by'] as String?,
);

Map<String, dynamic> _$$WardrobeSuggestionImplToJson(
  _$WardrobeSuggestionImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'group_id': instance.groupId,
  'kind': instance.kind,
  'payload': instance.payload,
  'reasoning': instance.reasoning,
  'apply_kind': instance.applyKind,
  'apply_target_id': instance.applyTargetId,
  'apply_diff': instance.applyDiff,
  'status': instance.status,
  'provider': instance.provider,
  'model_version': instance.modelVersion,
  'manifest_version': instance.manifestVersion,
  'prompt_hash': instance.promptHash,
  'response_hash': instance.responseHash,
  'correlation_id': instance.correlationId,
  'created_at': instance.createdAt.toIso8601String(),
  'decided_at': instance.decidedAt?.toIso8601String(),
  'decided_by': instance.decidedBy,
};

_$WardrobeSuggestionAuditEntryImpl _$$WardrobeSuggestionAuditEntryImplFromJson(
  Map<String, dynamic> json,
) => _$WardrobeSuggestionAuditEntryImpl(
  id: json['id'] as String,
  kind: json['kind'] as String,
  provider: json['provider'] as String,
  modelVersion: json['model_version'] as String,
  promptHash: json['prompt_hash'] as String? ?? '',
  responseHash: json['response_hash'] as String?,
  inputBytes: (json['input_bytes'] as num?)?.toInt() ?? 0,
  outputBytes: (json['output_bytes'] as num?)?.toInt(),
  durationMs: (json['duration_ms'] as num).toInt(),
  status: json['status'] as String,
  error: json['error'] as String?,
  correlationId: json['correlation_id'] as String,
  occurredAt: DateTime.parse(json['occurred_at'] as String),
);

Map<String, dynamic> _$$WardrobeSuggestionAuditEntryImplToJson(
  _$WardrobeSuggestionAuditEntryImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'provider': instance.provider,
  'model_version': instance.modelVersion,
  'prompt_hash': instance.promptHash,
  'response_hash': instance.responseHash,
  'input_bytes': instance.inputBytes,
  'output_bytes': instance.outputBytes,
  'duration_ms': instance.durationMs,
  'status': instance.status,
  'error': instance.error,
  'correlation_id': instance.correlationId,
  'occurred_at': instance.occurredAt.toIso8601String(),
};
