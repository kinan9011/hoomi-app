// Wardrobe transfer models (Wave 6) — staged import (paste/barcode/url/
// spreadsheet), synchronous CSV export, and owner + public sharing.
//
// Wire shapes are frozen by the Wave 6 contract fixtures under
// `test/features/wardrobe/fixtures/contracts/{import,export,shares}.md`.
//
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'wardrobe_transfer_models.freezed.dart';
part 'wardrobe_transfer_models.g.dart';

// ─── Import ───────────────────────────────────────────────────────────────

/// The zero UUID the backend uses to mean "nothing staged" — a failed/
/// blocked URL fetch returns 200 with this id instead of an error.
const String wardrobeZeroSourceId = '00000000-0000-0000-0000-000000000000';

@freezed
class WardrobeImportCapabilities with _$WardrobeImportCapabilities {
  const WardrobeImportCapabilities._();

  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeImportCapabilities({
    @Default(false) bool paste,
    @Default(false) bool screenshot,
    @Default(false) bool invoice,
    @Default(false) bool receipt,
    // ponytail: the backend reports this true but `StageEmail` always 422s
    // (crypto dependency is nil on the installed host) — hardcode false
    // rather than let the source chip lie to the user. Backend ask in
    // shares.md/import.md; flip this once the backend fixes the report.
    @Default(false) bool email,
    @Default(false) bool barcode,
    @Default(false) bool url,
  }) = _WardrobeImportCapabilities;

  factory WardrobeImportCapabilities.fromJson(Map<String, dynamic> json) =>
      _$WardrobeImportCapabilitiesFromJson(json).copyWith(email: false);

  /// The response envelope is `{"capabilities": {...}}`; unwrap before
  /// decoding. Spreadsheet import has no capability flag — the route is
  /// always mounted (see import.md) — so it's not modeled here; the UI
  /// always shows that source chip.
  factory WardrobeImportCapabilities.fromResponse(Map<String, dynamic> json) {
    final raw = json['capabilities'] as Map<String, dynamic>? ?? json;
    return WardrobeImportCapabilities.fromJson(raw);
  }
}

@freezed
class WardrobeImportField with _$WardrobeImportField {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeImportField({
    required String fieldKey,
    required String value,
    required String kind,
    required String status,
  }) = _WardrobeImportField;

  factory WardrobeImportField.fromJson(Map<String, dynamic> json) =>
      _$WardrobeImportFieldFromJson(json);
}

@freezed
class WardrobeUrlDiagnostics with _$WardrobeUrlDiagnostics {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeUrlDiagnostics({
    @Default([]) List<String> contributors,
    @Default(0) int fieldsFilled,
    @Default(0) int fieldsSupported,
    @Default(0) int coveragePct,
    @Default(false) bool sparse,
    required String outcome,
    String? finalUrl,
  }) = _WardrobeUrlDiagnostics;

  factory WardrobeUrlDiagnostics.fromJson(Map<String, dynamic> json) =>
      _$WardrobeUrlDiagnosticsFromJson(json);
}

@freezed
class WardrobeImportPreview with _$WardrobeImportPreview {
  const WardrobeImportPreview._();

  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeImportPreview({
    required String sourceId,
    required String sourceType,
    required String sourceRef,
    @Default([]) List<WardrobeImportField> fields,
    String? itemId,
    @Default(false) bool unavailable,
    @Default('') String unavailableReason,
    WardrobeUrlDiagnostics? urlDiagnostics,
  }) = _WardrobeImportPreview;

  factory WardrobeImportPreview.fromJson(Map<String, dynamic> json) =>
      _$WardrobeImportPreviewFromJson(json);

  /// True once staging actually produced a usable source (not a zero-UUID
  /// "nothing staged"/failed-fetch placeholder and not `unavailable`).
  bool get hasSource => !unavailable && sourceId != wardrobeZeroSourceId;
}

/// One field-level accept/reject decision sent to `POST /import/apply`.
/// `value` is intentionally not modeled — the backend never reads it.
@freezed
class WardrobeImportDecision with _$WardrobeImportDecision {
  const WardrobeImportDecision._();

  const factory WardrobeImportDecision({
    required String fieldKey,
    required String status,
  }) = _WardrobeImportDecision;

  Map<String, dynamic> toJson() => {'field_key': fieldKey, 'status': status};
}

@freezed
class WardrobeSpreadsheetRowError with _$WardrobeSpreadsheetRowError {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSpreadsheetRowError({
    required int row,
    required String column,
    required String reason,
  }) = _WardrobeSpreadsheetRowError;

  factory WardrobeSpreadsheetRowError.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSpreadsheetRowErrorFromJson(json);
}

@freezed
class WardrobeSpreadsheetImportedItem with _$WardrobeSpreadsheetImportedItem {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSpreadsheetImportedItem({
    required String profileId,
    required String itemId,
    required String name,
    String? photoId,
  }) = _WardrobeSpreadsheetImportedItem;

  factory WardrobeSpreadsheetImportedItem.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSpreadsheetImportedItemFromJson(json);
}

@freezed
class WardrobeSpreadsheetResult with _$WardrobeSpreadsheetResult {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSpreadsheetResult({
    required String importSourceId,
    @Default([]) List<WardrobeSpreadsheetImportedItem> items,
    @Default([]) List<WardrobeSpreadsheetRowError> errors,
    @Default([]) List<int> skippedRows,
  }) = _WardrobeSpreadsheetResult;

  factory WardrobeSpreadsheetResult.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSpreadsheetResultFromJson(json);
}

// ─── Sharing ──────────────────────────────────────────────────────────────

@freezed
class WardrobeSharePolicy with _$WardrobeSharePolicy {
  const WardrobeSharePolicy._();

  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSharePolicy({
    @Default(true) bool redactPurchase,
    @Default(true) bool redactPrivatePhotos,
    @Default(true) bool redactInternalNotes,
    @Default(true) bool redactAiSuggestions,
    @Default(true) bool redactSellData,
    @Default(true) bool redactLendData,
    @Default(true) bool redactExactTimestamps,
    @Default('') String viewerLabel,
  }) = _WardrobeSharePolicy;

  factory WardrobeSharePolicy.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSharePolicyFromJson(json);

  /// Every flag `true` — the backend has no server-side default-deny (see
  /// shares.md blockers), so the client always sends this explicitly rather
  /// than relying on server defaults.
  factory WardrobeSharePolicy.strict({String viewerLabel = ''}) =>
      WardrobeSharePolicy(viewerLabel: viewerLabel);
}

@freezed
class WardrobeShareCreateRequest with _$WardrobeShareCreateRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeShareCreateRequest({
    required List<String> itemIds,
    required String recipientLabel,
    required WardrobeSharePolicy policy,
    String? expiresAt,
  }) = _WardrobeShareCreateRequest;

  factory WardrobeShareCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeShareCreateRequestFromJson(json);
}

@freezed
class WardrobeShare with _$WardrobeShare {
  const WardrobeShare._();

  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeShare({
    required String id,
    required String shareToken,
    required String recipientLabel,
    @Default(0) int itemCount,
    String? expiresAt,
    String? revokedAt,
    required String createdAt,
  }) = _WardrobeShare;

  factory WardrobeShare.fromJson(Map<String, dynamic> json) =>
      _$WardrobeShareFromJson(json);

  bool get isRevoked => revokedAt != null;

  bool get isExpired {
    final raw = expiresAt;
    if (raw == null) return false;
    final parsed = DateTime.tryParse(raw);
    return parsed != null && parsed.isBefore(DateTime.now().toUtc());
  }
}

@freezed
class WardrobePublicShare with _$WardrobePublicShare {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePublicShare({
    required String id,
    required String recipientLabel,
    required WardrobeSharePolicy policy,
    String? expiresAt,
  }) = _WardrobePublicShare;

  factory WardrobePublicShare.fromJson(Map<String, dynamic> json) =>
      _$WardrobePublicShareFromJson(json);
}

@freezed
class WardrobeRedactedPhoto with _$WardrobeRedactedPhoto {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeRedactedPhoto({
    required String id,
    required String url,
  }) = _WardrobeRedactedPhoto;

  factory WardrobeRedactedPhoto.fromJson(Map<String, dynamic> json) =>
      _$WardrobeRedactedPhotoFromJson(json);
}

@freezed
class WardrobeRedactedItem with _$WardrobeRedactedItem {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeRedactedItem({
    required String id,
    required String name,
    String? description,
    String? category,
    String? primaryColor,
    @Default([]) List<String> secondaryColors,
    String? pattern,
    @Default([]) List<String> materials,
    String? sizeLabel,
    String? sizeSystem,
    String? fit,
    @Default([]) List<String> seasons,
    @Default([]) List<String> occasions,
    @Default([]) List<String> styleTags,
    @Default([]) List<WardrobeRedactedPhoto> photos,
    @Default('') String createdAt,
  }) = _WardrobeRedactedItem;

  factory WardrobeRedactedItem.fromJson(Map<String, dynamic> json) =>
      _$WardrobeRedactedItemFromJson(json);
}
