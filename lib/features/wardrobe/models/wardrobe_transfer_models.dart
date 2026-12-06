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
abstract class WardrobeImportCapabilities with _$WardrobeImportCapabilities {
  const WardrobeImportCapabilities._();

  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeImportCapabilities({
    @Default(false) bool paste,
    @Default(false) bool screenshot,
    @Default(false) bool invoice,
    @Default(false) bool receipt,
    // Reported from the host's crypto availability (WR57).
    @Default(false) bool email,
    @Default(false) bool barcode,
    @Default(false) bool url,
    // Per-site URL extraction rules (`/import/sites`); not shipped yet —
    // see .planning/BACKEND-HANDOFF-wardrobe-url-import.md (WI2).
    @Default(false) bool siteRules,
  }) = _WardrobeImportCapabilities;

  factory WardrobeImportCapabilities.fromJson(Map<String, dynamic> json) =>
      _$WardrobeImportCapabilitiesFromJson(json);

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
abstract class WardrobeImportField with _$WardrobeImportField {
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
abstract class WardrobeUrlDiagnostics with _$WardrobeUrlDiagnostics {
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
abstract class WardrobeImportPreview with _$WardrobeImportPreview {
  const WardrobeImportPreview._();

  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeImportPreview({
    required String sourceId,
    @Default('') String sourceType,
    @Default('') String sourceRef,
    @Default([]) List<WardrobeImportField> fields,
    String? itemId,
    @Default(false) bool unavailable,
    @Default('') String unavailableReason,
    WardrobeUrlDiagnostics? urlDiagnostics,

    /// Absolute product image URLs found on the page (URL source only, max
    /// 12). Never staged as fields: the app uploads the picked ones as item
    /// photos after apply.
    @Default([]) List<String> images,
  }) = _WardrobeImportPreview;

  factory WardrobeImportPreview.fromJson(Map<String, dynamic> json) =>
      _$WardrobeImportPreviewFromJson(json);

  /// True once staging actually produced a usable source (not a zero-UUID
  /// "nothing staged"/failed-fetch placeholder and not `unavailable`).
  bool get hasSource => !unavailable && sourceId != wardrobeZeroSourceId;
}

/// CSS selectors the backend runs on one shop's product page before the
/// generic JSON-LD/microdata/OpenGraph chain. Empty = not overridden.
@freezed
abstract class WardrobeImportSiteRules with _$WardrobeImportSiteRules {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeImportSiteRules({
    @Default('') String name,
    @Default('') String brand,
    @Default('') String price,
    @Default('') String color,
    @Default('') String description,
    @Default('') String images,

    /// Attribute holding the image URL on [images] matches (`src`,
    /// `data-src`, `srcset`, `content`, ...); empty means `src`.
    @Default('') String imageAttr,
  }) = _WardrobeImportSiteRules;

  factory WardrobeImportSiteRules.fromJson(Map<String, dynamic> json) =>
      _$WardrobeImportSiteRulesFromJson(json);
}

/// A shop the URL import has extraction rules for. Built-in sites ship with
/// the backend and are read-only; custom ones belong to the group and win
/// over a built-in for the same domain.
@freezed
abstract class WardrobeImportSite with _$WardrobeImportSite {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeImportSite({
    @Default('') String id,

    /// Bare host without `www.`, e.g. `soliver.de`; subdomains match too.
    required String domain,
    @Default('') String label,
    @Default(false) bool builtIn,
    @Default(WardrobeImportSiteRules()) WardrobeImportSiteRules rules,
  }) = _WardrobeImportSite;

  factory WardrobeImportSite.fromJson(Map<String, dynamic> json) =>
      _$WardrobeImportSiteFromJson(json);
}

/// One field-level accept/reject decision sent to `POST /import/apply`.
/// `value` is intentionally not modeled — the backend never reads it.
@freezed
abstract class WardrobeImportDecision with _$WardrobeImportDecision {
  const WardrobeImportDecision._();

  const factory WardrobeImportDecision({
    required String fieldKey,
    required String status,
  }) = _WardrobeImportDecision;

  Map<String, dynamic> toJson() => {'field_key': fieldKey, 'status': status};
}

@freezed
abstract class WardrobeSpreadsheetRowError with _$WardrobeSpreadsheetRowError {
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
abstract class WardrobeSpreadsheetImportedItem
    with _$WardrobeSpreadsheetImportedItem {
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
abstract class WardrobeSpreadsheetResult with _$WardrobeSpreadsheetResult {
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
abstract class WardrobeSharePolicy with _$WardrobeSharePolicy {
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

  /// Every flag `true` — the same as the server's default for an omitted
  /// policy (WR54); the client still sends it explicitly.
  factory WardrobeSharePolicy.strict({String viewerLabel = ''}) =>
      WardrobeSharePolicy(viewerLabel: viewerLabel);
}

@freezed
abstract class WardrobeShareCreateRequest with _$WardrobeShareCreateRequest {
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
abstract class WardrobeShare with _$WardrobeShare {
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
abstract class WardrobePublicShare with _$WardrobePublicShare {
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
abstract class WardrobeRedactedPhoto with _$WardrobeRedactedPhoto {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeRedactedPhoto({
    required String id,
    required String url,
  }) = _WardrobeRedactedPhoto;

  factory WardrobeRedactedPhoto.fromJson(Map<String, dynamic> json) =>
      _$WardrobeRedactedPhotoFromJson(json);
}

@freezed
abstract class WardrobeRedactedItem with _$WardrobeRedactedItem {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeRedactedItem({
    required String id,
    required String name,
    String? description,
    String? category,

    /// Free text the owner typed when [category] is `other`.
    String? categoryOther,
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

    /// Date-only `YYYY-MM-DD` (`redact.go`), or `''` when the share
    /// redacts exact timestamps.
    @Default('') String createdAt,
  }) = _WardrobeRedactedItem;

  factory WardrobeRedactedItem.fromJson(Map<String, dynamic> json) =>
      _$WardrobeRedactedItemFromJson(json);
}
