// Wardrobe AI models — settings, per-group feature flags, perception
// (photo/label/receipt proposals), and generative suggestions. See
// `docs/wardrobe/CONTRACT.md` and
// `test/features/wardrobe/fixtures/contracts/ai.md` for the frozen wire
// contract.
//
// Headline reality this whole file is built around (ai.md): on the
// installed host, perception submit always 503s (nil run callback) and
// suggestion create typically 409s (its create-side gate reads a *global*
// AppSetting key this app's flag PUT can never write — a different setting
// than the per-group flag GET/PUT below). Every route is still modeled and
// wired so the app can show an honest unavailable/disabled state rather
// than hiding the action or, worse, pretending it works.
//
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'wardrobe_ai_models.freezed.dart';
part 'wardrobe_ai_models.g.dart';

// ─── AI settings ──────────────────────────────────────────────────────────────

@freezed
abstract class WardrobeAiLastCheck with _$WardrobeAiLastCheck {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeAiLastCheck({
    /// `never` | `ready` | `error`.
    required String status,
    DateTime? checkedAt,
    String? errorCode,
  }) = _WardrobeAiLastCheck;

  factory WardrobeAiLastCheck.fromJson(Map<String, dynamic> json) =>
      _$WardrobeAiLastCheckFromJson(json);
}

/// `GET /ai/settings` response. `apiKeyConfigured` is the only signal about
/// the stored key — the key value itself is never returned.
@freezed
abstract class WardrobeAiSettings with _$WardrobeAiSettings {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeAiSettings({
    required String provider,
    required String baseUrl,
    required bool apiKeyConfigured,
    required String model,
    required int requestTimeoutSeconds,
    required bool providerEnabled,
    required bool generativeEnabled,
    required bool perceptionEnabled,
    required WardrobeAiLastCheck lastCheck,
    required bool credentialStorageAvailable,
  }) = _WardrobeAiSettings;

  factory WardrobeAiSettings.fromJson(Map<String, dynamic> json) =>
      _$WardrobeAiSettingsFromJson(json);
}

/// `PUT /ai/settings` request. This is a FULL REPLACE, not a patch — every
/// field left out resets to its zero value server-side, except the stored
/// API key when [apiKey] is omitted and [clearApiKey] is false (ai.md). The
/// repository always builds this from the last [WardrobeAiSettings] GET
/// plus the one field being changed; never send a partial object.
@freezed
abstract class WardrobeAiSettingsUpdate with _$WardrobeAiSettingsUpdate {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory WardrobeAiSettingsUpdate({
    required String provider,
    required String baseUrl,

    /// Omit to keep the currently stored key. Cannot be combined with
    /// [clearApiKey].
    String? apiKey,
    @Default(false) bool clearApiKey,
    required String model,
    required int requestTimeoutSeconds,
    required bool providerEnabled,
    required bool generativeEnabled,
    required bool perceptionEnabled,
  }) = _WardrobeAiSettingsUpdate;

  factory WardrobeAiSettingsUpdate.fromJson(Map<String, dynamic> json) =>
      _$WardrobeAiSettingsUpdateFromJson(json);
}

/// `POST /ai/settings/test` request. A blank field falls back to the saved
/// settings row server-side.
@freezed
abstract class WardrobeAiConnectionTestRequest
    with _$WardrobeAiConnectionTestRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeAiConnectionTestRequest({
    @Default('') String baseUrl,
    @Default('') String apiKey,
    @Default('') String model,
    @Default(false) bool runLivePrompt,
  }) = _WardrobeAiConnectionTestRequest;

  factory WardrobeAiConnectionTestRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeAiConnectionTestRequestFromJson(json);
}

@freezed
abstract class WardrobeAiModelOption with _$WardrobeAiModelOption {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeAiModelOption({
    required String id,

    /// `omitempty` server-side — fall back to [id] when blank.
    @Default('') String displayName,
  }) = _WardrobeAiModelOption;

  factory WardrobeAiModelOption.fromJson(Map<String, dynamic> json) =>
      _$WardrobeAiModelOptionFromJson(json);
}

/// `POST /ai/settings/test` response. HTTP status is 200 when
/// `status == "ready"`, 422 otherwise — the repository parses the body on
/// both, it never treats 422 as a generic failure here (ai.md).
@freezed
abstract class WardrobeAiConnectionTestResult
    with _$WardrobeAiConnectionTestResult {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeAiConnectionTestResult({
    /// `ready` | `error`.
    required String status,
    @Default('') String errorCode,
    @Default(<WardrobeAiModelOption>[]) List<WardrobeAiModelOption> models,
    @Default(false) bool selectedModelAvailable,

    /// `not_run` | `ok` | `error`.
    @Default('not_run') String livePrompt,
    @Default('') String livePromptErrorCode,
    @Default(false) bool persisted,
  }) = _WardrobeAiConnectionTestResult;

  factory WardrobeAiConnectionTestResult.fromJson(Map<String, dynamic> json) =>
      _$WardrobeAiConnectionTestResultFromJson(json);
}

// ─── Feature flags ────────────────────────────────────────────────────────────
//
// Deliberately separate from `WardrobeAiSettings.perceptionEnabled`/
// `generativeEnabled` in the type system even though both surfaces write
// the same per-group setting server-side (ai.md) — a flag PUT should never
// require round-tripping the whole settings object.

@freezed
abstract class WardrobePerceptionFlag with _$WardrobePerceptionFlag {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePerceptionFlag({
    required bool enabled,
    int? lastBatchTotal,
    int? lastBatchAccepted,
    int? lastBatchRejected,
    int? lastBatchSuppressed,
    int? lastBatchDurationMs,
    DateTime? lastBatchAt,
  }) = _WardrobePerceptionFlag;

  factory WardrobePerceptionFlag.fromJson(Map<String, dynamic> json) =>
      _$WardrobePerceptionFlagFromJson(json);
}

@freezed
abstract class WardrobeSuggestionKindStat with _$WardrobeSuggestionKindStat {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSuggestionKindStat({
    required String kind,
    required double acceptRate,
    // `FieldRename.snake` has a known digit-boundary bug (no prior
    // uppercase before the digit means no split): it would otherwise emit
    // `total30d`, not the backend's actual `total_30d` (ai.md). Explicit
    // override, same fix already applied to the style-profile models.
    @JsonKey(name: 'total_30d') required int total30d,
    required bool belowThreshold,
  }) = _WardrobeSuggestionKindStat;

  factory WardrobeSuggestionKindStat.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSuggestionKindStatFromJson(json);
}

@freezed
abstract class WardrobeSuggestionsFlag with _$WardrobeSuggestionsFlag {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSuggestionsFlag({
    required bool enabled,
    @Default(<WardrobeSuggestionKindStat>[])
    List<WardrobeSuggestionKindStat> perKind,
  }) = _WardrobeSuggestionsFlag;

  factory WardrobeSuggestionsFlag.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSuggestionsFlagFromJson(json);
}

/// Shared `PUT` body for both `/perception/flag` and `/suggestions/flag`.
@freezed
abstract class WardrobeFeatureFlagUpdate with _$WardrobeFeatureFlagUpdate {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeFeatureFlagUpdate({required bool enabled}) =
      _WardrobeFeatureFlagUpdate;

  factory WardrobeFeatureFlagUpdate.fromJson(Map<String, dynamic> json) =>
      _$WardrobeFeatureFlagUpdateFromJson(json);
}

// ─── Perception ───────────────────────────────────────────────────────────────

/// `POST /perception/proposals` request. `RawProposal` on the backend has
/// **no `json:` tags at all** — the wire format is the capitalized Go
/// field names, not snake_case. The app has no on-device perception that
/// produces proposals yet, so nothing submits these today.
@freezed
abstract class WardrobeRawProposal with _$WardrobeRawProposal {
  const factory WardrobeRawProposal({
    @JsonKey(name: 'Source') required String source,
    @JsonKey(name: 'FieldKey') required String fieldKey,
    @JsonKey(name: 'Value') required Object value,
    @JsonKey(name: 'Confidence') required double confidence,
    @JsonKey(name: 'Rationale') String? rationale,
    @JsonKey(name: 'Provider') required String provider,
    @JsonKey(name: 'ModelVersion') required String modelVersion,
    @JsonKey(name: 'AIShareableUsed') required bool aiShareableUsed,
  }) = _WardrobeRawProposal;

  factory WardrobeRawProposal.fromJson(Map<String, dynamic> json) =>
      _$WardrobeRawProposalFromJson(json);
}

@freezed
abstract class WardrobePerceptionSubmitRequest
    with _$WardrobePerceptionSubmitRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePerceptionSubmitRequest({
    required String itemId,

    /// `photo` | `label` | `receipt`.
    required String batchKind,
    required List<WardrobeRawProposal> proposals,
  }) = _WardrobePerceptionSubmitRequest;

  factory WardrobePerceptionSubmitRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobePerceptionSubmitRequestFromJson(json);
}

@freezed
abstract class WardrobePerceptionSubmitResponse
    with _$WardrobePerceptionSubmitResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePerceptionSubmitResponse({
    required String batchId,
    required String itemId,
    required String status,
  }) = _WardrobePerceptionSubmitResponse;

  factory WardrobePerceptionSubmitResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$WardrobePerceptionSubmitResponseFromJson(json);
}

@freezed
abstract class WardrobePerceptionProposal with _$WardrobePerceptionProposal {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePerceptionProposal({
    required String id,
    required String itemId,

    /// `vision_ocr` | `vision_classify` | `vision_colour` | `vision_material`
    /// | `vision_gen`.
    required String source,
    required String fieldKey,

    /// Raw JSON (`interface{}` server-side): a string, number, list or
    /// object — never assume a type when rendering.
    Object? value,
    required double confidence,
    String? rationale,
    @Default('') String provider,
    @Default('') String modelVersion,
    @Default(false) bool aiShareableUsed,

    /// `pending` | `accepted` | `rejected` | `suppressed` | `failed`.
    required String status,
    required DateTime createdAt,
    DateTime? decidedAt,
    String? decidedBy,
  }) = _WardrobePerceptionProposal;

  factory WardrobePerceptionProposal.fromJson(Map<String, dynamic> json) =>
      _$WardrobePerceptionProposalFromJson(json);
}

@freezed
abstract class WardrobePerceptionBatch with _$WardrobePerceptionBatch {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePerceptionBatch({
    required String id,
    required String itemId,
    required String kind,

    /// `running` | `succeeded` | `failed`.
    required String status,
    required DateTime startedAt,
    DateTime? finishedAt,
    String? error,
    required int proposalsTotal,
    required int proposalsSuppressed,
    required int proposalsAccepted,
    required int proposalsRejected,
    int? durationMs,
  }) = _WardrobePerceptionBatch;

  factory WardrobePerceptionBatch.fromJson(Map<String, dynamic> json) =>
      _$WardrobePerceptionBatchFromJson(json);
}

@freezed
abstract class WardrobeOcrResult with _$WardrobeOcrResult {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeOcrResult({
    required String text,
    required bool unavailable,
    String? reason,
  }) = _WardrobeOcrResult;

  factory WardrobeOcrResult.fromJson(Map<String, dynamic> json) =>
      _$WardrobeOcrResultFromJson(json);
}

// ─── Generative suggestions ─────────────────────────────────────────────────

@freezed
abstract class WardrobeSuggestionCreateRequest
    with _$WardrobeSuggestionCreateRequest {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory WardrobeSuggestionCreateRequest({
    /// `outfit_idea` | `gap_analysis` | `resale_copy` | `packing_list` |
    /// `capsule_wardrobe`.
    required String kind,
    String? hint,
    String? applyTargetId,
    Map<String, dynamic>? payloadSeed,
  }) = _WardrobeSuggestionCreateRequest;

  factory WardrobeSuggestionCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSuggestionCreateRequestFromJson(json);
}

@freezed
abstract class WardrobeSuggestionCreateResponse
    with _$WardrobeSuggestionCreateResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSuggestionCreateResponse({
    required String id,
    required String kind,
    required String correlationId,
    required String status,
  }) = _WardrobeSuggestionCreateResponse;

  factory WardrobeSuggestionCreateResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$WardrobeSuggestionCreateResponseFromJson(json);
}

@freezed
abstract class WardrobeSuggestion with _$WardrobeSuggestion {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSuggestion({
    required String id,
    required String groupId,
    required String kind,

    /// A nil Go map marshals as `null` (every `pending-runner` row) —
    /// defaulted so one such row never breaks the whole list decode.
    @Default(<String, dynamic>{}) Map<String, dynamic> payload,

    /// `pending-runner` while the host has no usable LLM client.
    @Default('') String reasoning,

    /// `create_look` | `add_pack_items` | `update_resale_listing` |
    /// `add_wishlist_items` | `create_capsule_look`.
    @Default('') String applyKind,
    String? applyTargetId,
    Map<String, dynamic>? applyDiff,

    /// `pending` | `accepted` | `rejected` | `failed`.
    required String status,
    @Default('') String provider,
    @Default('') String modelVersion,
    @Default('') String manifestVersion,
    String? promptHash,
    String? responseHash,
    @Default('') String correlationId,
    required DateTime createdAt,
    DateTime? decidedAt,
    String? decidedBy,
  }) = _WardrobeSuggestion;

  factory WardrobeSuggestion.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSuggestionFromJson(json);
}

@freezed
abstract class WardrobeSuggestionAuditEntry
    with _$WardrobeSuggestionAuditEntry {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSuggestionAuditEntry({
    required String id,
    required String kind,
    required String provider,
    required String modelVersion,
    @Default('') String promptHash,
    String? responseHash,
    @Default(0) int inputBytes,
    int? outputBytes,
    required int durationMs,
    required String status,
    String? error,
    required String correlationId,
    required DateTime occurredAt,
  }) = _WardrobeSuggestionAuditEntry;

  factory WardrobeSuggestionAuditEntry.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSuggestionAuditEntryFromJson(json);
}
