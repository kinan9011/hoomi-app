// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wardrobe_ai_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WardrobeAiLastCheck _$WardrobeAiLastCheckFromJson(Map<String, dynamic> json) =>
    _WardrobeAiLastCheck(
      status: json['status'] as String,
      checkedAt: json['checked_at'] == null
          ? null
          : DateTime.parse(json['checked_at'] as String),
      errorCode: json['error_code'] as String?,
    );

Map<String, dynamic> _$WardrobeAiLastCheckToJson(
  _WardrobeAiLastCheck instance,
) => <String, dynamic>{
  'status': instance.status,
  'checked_at': instance.checkedAt?.toIso8601String(),
  'error_code': instance.errorCode,
};

_WardrobeAiSettings _$WardrobeAiSettingsFromJson(Map<String, dynamic> json) =>
    _WardrobeAiSettings(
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

Map<String, dynamic> _$WardrobeAiSettingsToJson(_WardrobeAiSettings instance) =>
    <String, dynamic>{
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

_WardrobeAiSettingsUpdate _$WardrobeAiSettingsUpdateFromJson(
  Map<String, dynamic> json,
) => _WardrobeAiSettingsUpdate(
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

Map<String, dynamic> _$WardrobeAiSettingsUpdateToJson(
  _WardrobeAiSettingsUpdate instance,
) => <String, dynamic>{
  'provider': instance.provider,
  'base_url': instance.baseUrl,
  'api_key': ?instance.apiKey,
  'clear_api_key': instance.clearApiKey,
  'model': instance.model,
  'request_timeout_seconds': instance.requestTimeoutSeconds,
  'provider_enabled': instance.providerEnabled,
  'generative_enabled': instance.generativeEnabled,
  'perception_enabled': instance.perceptionEnabled,
};

_WardrobeAiConnectionTestRequest _$WardrobeAiConnectionTestRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeAiConnectionTestRequest(
  baseUrl: json['base_url'] as String? ?? '',
  apiKey: json['api_key'] as String? ?? '',
  model: json['model'] as String? ?? '',
  runLivePrompt: json['run_live_prompt'] as bool? ?? false,
);

Map<String, dynamic> _$WardrobeAiConnectionTestRequestToJson(
  _WardrobeAiConnectionTestRequest instance,
) => <String, dynamic>{
  'base_url': instance.baseUrl,
  'api_key': instance.apiKey,
  'model': instance.model,
  'run_live_prompt': instance.runLivePrompt,
};

_WardrobeAiModelOption _$WardrobeAiModelOptionFromJson(
  Map<String, dynamic> json,
) => _WardrobeAiModelOption(
  id: json['id'] as String,
  displayName: json['display_name'] as String? ?? '',
);

Map<String, dynamic> _$WardrobeAiModelOptionToJson(
  _WardrobeAiModelOption instance,
) => <String, dynamic>{'id': instance.id, 'display_name': instance.displayName};

_WardrobeAiConnectionTestResult _$WardrobeAiConnectionTestResultFromJson(
  Map<String, dynamic> json,
) => _WardrobeAiConnectionTestResult(
  status: json['status'] as String,
  errorCode: json['error_code'] as String? ?? '',
  models:
      (json['models'] as List<dynamic>?)
          ?.map(
            (e) => WardrobeAiModelOption.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <WardrobeAiModelOption>[],
  selectedModelAvailable: json['selected_model_available'] as bool? ?? false,
  livePrompt: json['live_prompt'] as String? ?? 'not_run',
  livePromptErrorCode: json['live_prompt_error_code'] as String? ?? '',
  persisted: json['persisted'] as bool? ?? false,
);

Map<String, dynamic> _$WardrobeAiConnectionTestResultToJson(
  _WardrobeAiConnectionTestResult instance,
) => <String, dynamic>{
  'status': instance.status,
  'error_code': instance.errorCode,
  'models': instance.models.map((e) => e.toJson()).toList(),
  'selected_model_available': instance.selectedModelAvailable,
  'live_prompt': instance.livePrompt,
  'live_prompt_error_code': instance.livePromptErrorCode,
  'persisted': instance.persisted,
};

_WardrobePerceptionFlag _$WardrobePerceptionFlagFromJson(
  Map<String, dynamic> json,
) => _WardrobePerceptionFlag(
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

Map<String, dynamic> _$WardrobePerceptionFlagToJson(
  _WardrobePerceptionFlag instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'last_batch_total': instance.lastBatchTotal,
  'last_batch_accepted': instance.lastBatchAccepted,
  'last_batch_rejected': instance.lastBatchRejected,
  'last_batch_suppressed': instance.lastBatchSuppressed,
  'last_batch_duration_ms': instance.lastBatchDurationMs,
  'last_batch_at': instance.lastBatchAt?.toIso8601String(),
};

_WardrobeSuggestionKindStat _$WardrobeSuggestionKindStatFromJson(
  Map<String, dynamic> json,
) => _WardrobeSuggestionKindStat(
  kind: json['kind'] as String,
  acceptRate: (json['accept_rate'] as num).toDouble(),
  total30d: (json['total_30d'] as num).toInt(),
  belowThreshold: json['below_threshold'] as bool,
);

Map<String, dynamic> _$WardrobeSuggestionKindStatToJson(
  _WardrobeSuggestionKindStat instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'accept_rate': instance.acceptRate,
  'total_30d': instance.total30d,
  'below_threshold': instance.belowThreshold,
};

_WardrobeSuggestionsFlag _$WardrobeSuggestionsFlagFromJson(
  Map<String, dynamic> json,
) => _WardrobeSuggestionsFlag(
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

Map<String, dynamic> _$WardrobeSuggestionsFlagToJson(
  _WardrobeSuggestionsFlag instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'per_kind': instance.perKind.map((e) => e.toJson()).toList(),
};

_WardrobeFeatureFlagUpdate _$WardrobeFeatureFlagUpdateFromJson(
  Map<String, dynamic> json,
) => _WardrobeFeatureFlagUpdate(enabled: json['enabled'] as bool);

Map<String, dynamic> _$WardrobeFeatureFlagUpdateToJson(
  _WardrobeFeatureFlagUpdate instance,
) => <String, dynamic>{'enabled': instance.enabled};

_WardrobeRawProposal _$WardrobeRawProposalFromJson(Map<String, dynamic> json) =>
    _WardrobeRawProposal(
      source: json['Source'] as String,
      fieldKey: json['FieldKey'] as String,
      value: json['Value'] as Object,
      confidence: (json['Confidence'] as num).toDouble(),
      rationale: json['Rationale'] as String?,
      provider: json['Provider'] as String,
      modelVersion: json['ModelVersion'] as String,
      aiShareableUsed: json['AIShareableUsed'] as bool,
    );

Map<String, dynamic> _$WardrobeRawProposalToJson(
  _WardrobeRawProposal instance,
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

_WardrobePerceptionSubmitRequest _$WardrobePerceptionSubmitRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobePerceptionSubmitRequest(
  itemId: json['item_id'] as String,
  batchKind: json['batch_kind'] as String,
  proposals: (json['proposals'] as List<dynamic>)
      .map((e) => WardrobeRawProposal.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$WardrobePerceptionSubmitRequestToJson(
  _WardrobePerceptionSubmitRequest instance,
) => <String, dynamic>{
  'item_id': instance.itemId,
  'batch_kind': instance.batchKind,
  'proposals': instance.proposals.map((e) => e.toJson()).toList(),
};

_WardrobePerceptionSubmitResponse _$WardrobePerceptionSubmitResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobePerceptionSubmitResponse(
  batchId: json['batch_id'] as String,
  itemId: json['item_id'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$WardrobePerceptionSubmitResponseToJson(
  _WardrobePerceptionSubmitResponse instance,
) => <String, dynamic>{
  'batch_id': instance.batchId,
  'item_id': instance.itemId,
  'status': instance.status,
};

_WardrobePerceptionProposal _$WardrobePerceptionProposalFromJson(
  Map<String, dynamic> json,
) => _WardrobePerceptionProposal(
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

Map<String, dynamic> _$WardrobePerceptionProposalToJson(
  _WardrobePerceptionProposal instance,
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

_WardrobePerceptionBatch _$WardrobePerceptionBatchFromJson(
  Map<String, dynamic> json,
) => _WardrobePerceptionBatch(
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

Map<String, dynamic> _$WardrobePerceptionBatchToJson(
  _WardrobePerceptionBatch instance,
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

_WardrobeOcrResult _$WardrobeOcrResultFromJson(Map<String, dynamic> json) =>
    _WardrobeOcrResult(
      text: json['text'] as String,
      unavailable: json['unavailable'] as bool,
      reason: json['reason'] as String?,
    );

Map<String, dynamic> _$WardrobeOcrResultToJson(_WardrobeOcrResult instance) =>
    <String, dynamic>{
      'text': instance.text,
      'unavailable': instance.unavailable,
      'reason': instance.reason,
    };

_WardrobeSuggestionCreateRequest _$WardrobeSuggestionCreateRequestFromJson(
  Map<String, dynamic> json,
) => _WardrobeSuggestionCreateRequest(
  kind: json['kind'] as String,
  hint: json['hint'] as String?,
  applyTargetId: json['apply_target_id'] as String?,
  payloadSeed: json['payload_seed'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$WardrobeSuggestionCreateRequestToJson(
  _WardrobeSuggestionCreateRequest instance,
) => <String, dynamic>{
  'kind': instance.kind,
  'hint': ?instance.hint,
  'apply_target_id': ?instance.applyTargetId,
  'payload_seed': ?instance.payloadSeed,
};

_WardrobeSuggestionCreateResponse _$WardrobeSuggestionCreateResponseFromJson(
  Map<String, dynamic> json,
) => _WardrobeSuggestionCreateResponse(
  id: json['id'] as String,
  kind: json['kind'] as String,
  correlationId: json['correlation_id'] as String,
  status: json['status'] as String,
);

Map<String, dynamic> _$WardrobeSuggestionCreateResponseToJson(
  _WardrobeSuggestionCreateResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'kind': instance.kind,
  'correlation_id': instance.correlationId,
  'status': instance.status,
};

_WardrobeSuggestion _$WardrobeSuggestionFromJson(Map<String, dynamic> json) =>
    _WardrobeSuggestion(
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

Map<String, dynamic> _$WardrobeSuggestionToJson(_WardrobeSuggestion instance) =>
    <String, dynamic>{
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

_WardrobeSuggestionAuditEntry _$WardrobeSuggestionAuditEntryFromJson(
  Map<String, dynamic> json,
) => _WardrobeSuggestionAuditEntry(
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

Map<String, dynamic> _$WardrobeSuggestionAuditEntryToJson(
  _WardrobeSuggestionAuditEntry instance,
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
