// Wardrobe core models — items, media/photos, location, search/saved-views,
// status/timeline, and wear/cost-per-wear.
//
// Wire shapes are frozen by Phase 0 — see `docs/wardrobe/CONTRACT.md` and the
// per-capability fixtures under `test/features/wardrobe/fixtures/contracts/`.
// The Wardrobe backend uses snake_case JSON keys throughout (unlike Pantry's
// camelCase convention), so every class below opts into
// `@JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)`
// rather than per-field `@JsonKey(name: ...)` annotations.
//
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'wardrobe_core_models.freezed.dart';
part 'wardrobe_core_models.g.dart';

// ─── Private serialization helpers ───────────────────────────────────────────
//
// Date-only fields (`purchase_date`, `return_deadline`, `warranty_expires`,
// calendar `date`, plan `planned_on`) are `YYYY-MM-DD` on the wire — a hard
// distinction from RFC3339 timestamp fields (`moved_at`, `transitioned_at`,
// `worn_on`, etc). Never parse one with the other's helper.

DateTime? _nullableDateOnlyFromJson(Object? value) {
  if (value == null) return null;
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    final iso = trimmed.length >= 10 ? trimmed.substring(0, 10) : trimmed;
    return DateTime.tryParse(iso);
  }
  return null;
}

String? _dateOnlyToJson(DateTime? dt) {
  if (dt == null) return null;
  return '${dt.year.toString().padLeft(4, '0')}-'
      '${dt.month.toString().padLeft(2, '0')}-'
      '${dt.day.toString().padLeft(2, '0')}';
}

DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) return null;
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return DateTime.tryParse(trimmed);
  }
  return null;
}

DateTime _dateTimeFromJson(Object? value) =>
    _nullableDateTimeFromJson(value) ?? DateTime.fromMillisecondsSinceEpoch(0);

String? _nullableDateTimeToJson(DateTime? dt) => dt?.toUtc().toIso8601String();

String _dateTimeToJson(DateTime dt) => dt.toUtc().toIso8601String();

// ─── Items ────────────────────────────────────────────────────────────────────

/// Read-response attribute bundle. `wardrobe_type` is nested here on READ
/// but is a top-level sibling field on CREATE/UPDATE requests
/// (`WardrobeItemAttributesInput` does not carry it) — see items.md notes on
/// the confirmed-current DTO asymmetry.
@freezed
abstract class WardrobeItemAttributes with _$WardrobeItemAttributes {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeItemAttributes({
    required String wardrobeType,
    String? category,
    String? categoryOther,
    String? primaryColor,
    @Default(<String>[]) List<String> secondaryColors,
    String? pattern,
    String? patternOther,
    @Default(<String>[]) List<String> materials,
    String? sizeLabel,
    String? sizeSystem,
    String? fit,
    String? fitOther,
    String? usageFrequency,
    // Backend wire key is `usage_other` (itemsvc Attributes), not the
    // snake-cased `usage_frequency_other`.
    @JsonKey(name: 'usage_other') String? usageFrequencyOther,
    @Default(<String>[]) List<String> seasons,
    @Default(<String>[]) List<String> occasions,
    @Default(<String>[]) List<String> styleTags,
  }) = _WardrobeItemAttributes;

  factory WardrobeItemAttributes.fromJson(Map<String, dynamic> json) =>
      _$WardrobeItemAttributesFromJson(json);
}

/// Write-side attribute bundle (create/update request `attributes` object).
/// Every field is optional; on PUT, omitting the whole object leaves the
/// stored profile untouched, but including it replaces every sub-field
/// (any omitted enum sub-field is explicitly cleared) — see items.md.
@freezed
abstract class WardrobeItemAttributesInput with _$WardrobeItemAttributesInput {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeItemAttributesInput({
    String? category,
    String? categoryOther,
    String? primaryColor,
    List<String>? secondaryColors,
    String? pattern,
    String? patternOther,
    List<String>? materials,
    String? sizeLabel,
    String? sizeSystem,
    String? fit,
    String? fitOther,
    String? usageFrequency,
    // Backend wire key is `usage_other` (handler attributesBody).
    @JsonKey(name: 'usage_other') String? usageFrequencyOther,
    List<String>? seasons,
    List<String>? occasions,
    List<String>? styleTags,
  }) = _WardrobeItemAttributesInput;

  factory WardrobeItemAttributesInput.fromJson(Map<String, dynamic> json) =>
      _$WardrobeItemAttributesInputFromJson(json);
}

/// Read-response purchase section. Absent (`null`) from `WardrobeItem.purchase`
/// means "no purchase row exists" — a real state distinct from an empty
/// object. `currency`/`returnStatus` have no `omitempty` tag server-side and
/// are always present once a purchase exists.
@freezed
abstract class WardrobeItemPurchase with _$WardrobeItemPurchase {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeItemPurchase({
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? purchaseDate,
    int? priceMinor,
    required String currency,
    int? discountMinor,
    int? taxMinor,
    int? shippingMinor,
    String? store,
    String? paymentMethod,
    String? orderNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? returnDeadline,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? warrantyExpires,
    required String returnStatus,
    int? refundMinor,
  }) = _WardrobeItemPurchase;

  factory WardrobeItemPurchase.fromJson(Map<String, dynamic> json) =>
      _$WardrobeItemPurchaseFromJson(json);
}

/// Write-side purchase section. If present, on PUT every field is fully
/// overwritten (unconditional set) — sending `{}` blanks previously-set
/// fields. There is currently no way to remove a purchase entirely via PUT
/// (`ClearPurchase` exists server-side but is never wired) — see items.md
/// blockers.
@freezed
abstract class WardrobeItemPurchaseInput with _$WardrobeItemPurchaseInput {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeItemPurchaseInput({
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? purchaseDate,
    int? priceMinor,
    String? currency,
    int? discountMinor,
    int? taxMinor,
    int? shippingMinor,
    String? store,
    String? paymentMethod,
    String? orderNumber,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? returnDeadline,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? warrantyExpires,
    String? returnStatus,
    int? refundMinor,
  }) = _WardrobeItemPurchaseInput;

  factory WardrobeItemPurchaseInput.fromJson(Map<String, dynamic> json) =>
      _$WardrobeItemPurchaseInputFromJson(json);
}

/// Read response for GET /items (ordered by name, then id) and
/// GET /items/{id}. `updatedAt` covers the item, its wardrobe profile and its
/// purchase record.
@freezed
abstract class WardrobeItem with _$WardrobeItem {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeItem({
    required String id,
    required String groupId,
    required String name,
    String? description,

    /// Read-only host item manufacturer (written by import apply, WR57).
    String? brand,
    required WardrobeItemAttributes attributes,
    @Default(<String, dynamic>{}) Map<String, dynamic> longTail,
    WardrobeItemPurchase? purchase,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? updatedAt,

    /// Row version for optimistic concurrency (`If-Match`). Null from a
    /// backend that predates versions.
    int? version,
  }) = _WardrobeItem;

  factory WardrobeItem.fromJson(Map<String, dynamic> json) =>
      _$WardrobeItemFromJson(json);
}

/// Shared request body for both `POST /items` (create) and
/// `PUT /items/{id}` (update) — the backend uses one `itemBody` decoder for
/// both. `wardrobe_type` is immutable after create (sending the unchanged
/// value, or omitting it, is fine on update).
@freezed
abstract class WardrobeItemWriteRequest with _$WardrobeItemWriteRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeItemWriteRequest({
    required String name,
    String? description,
    required String wardrobeType,
    WardrobeItemAttributesInput? attributes,
    Map<String, dynamic>? longTail,

    /// PUT: a sent `purchase` fully replaces the stored one (null amounts and
    /// dates clear them); omitted leaves it unchanged.
    WardrobeItemPurchaseInput? purchase,

    /// PUT only: `true` deletes the purchase record (WR15).
    @JsonKey(includeIfNull: false) bool? clearPurchase,
  }) = _WardrobeItemWriteRequest;

  factory WardrobeItemWriteRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeItemWriteRequestFromJson(json);
}

// ─── Media / photos / cutout ─────────────────────────────────────────────────

/// A single item photo. NOTE (Phase 0 blocker, media.md): uploaded photo/
/// cutout bytes are currently discarded server-side — there is no display
/// URL field on this DTO because no storage backend is wired yet.
@freezed
abstract class WardrobePhoto with _$WardrobePhoto {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePhoto({
    required String id,
    required String attachmentId,
    required String photoType,
    @Default(false) bool aiShareable,
    @Default(false) bool private,
    @Default(true) bool exportable,
    @Default(false) bool isCover,
    @Default(0) int sortOrder,
    @Default(false) bool hasCutout,
    @Default(false) bool cutoutDiscarded,
  }) = _WardrobePhoto;

  factory WardrobePhoto.fromJson(Map<String, dynamic> json) =>
      _$WardrobePhotoFromJson(json);
}

@freezed
abstract class WardrobePhotosResponse with _$WardrobePhotosResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePhotosResponse({
    @Default(<WardrobePhoto>[]) List<WardrobePhoto> photos,
  }) = _WardrobePhotosResponse;

  factory WardrobePhotosResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobePhotosResponseFromJson(json);
}

/// `PATCH /items/{id}/photos/{photoID}` request. Despite being modeled with
/// nullable fields, this route is all-or-nothing for the
/// `private`/`exportable`/`ai_shareable` trio: if ANY of the three keys is
/// present, all three are recomputed together with defaults for the ones
/// left null — see media.md blockers. `cover` only acts when explicitly
/// `true`; there is no "unset cover" action.
@freezed
abstract class WardrobePhotoPatchRequest with _$WardrobePhotoPatchRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePhotoPatchRequest({
    bool? cover,
    String? photoType,
    bool? private,
    bool? exportable,
    bool? aiShareable,
  }) = _WardrobePhotoPatchRequest;

  factory WardrobePhotoPatchRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobePhotoPatchRequestFromJson(json);
}

// ─── Location ─────────────────────────────────────────────────────────────────

/// `GET /items/{id}/location` and the result of `POST /items/{id}/move`.
/// When `placed` is `false` (the server omits the key entirely, which
/// `@Default(true)` below resolves to `true` unless explicitly `false`),
/// only `wardrobeProfileId` is meaningful — every other field is absent.
/// `wardrobeProfileId` is a distinct internal id from the item id used in
/// the URL — never construct it client-side, only round-trip it.
@freezed
abstract class WardrobeLocationCurrent with _$WardrobeLocationCurrent {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLocationCurrent({
    required String wardrobeProfileId,
    @Default(true) bool placed,
    String? locationId,
    String? pseudoLocation,
    String? note,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? movedAt,
  }) = _WardrobeLocationCurrent;

  factory WardrobeLocationCurrent.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLocationCurrentFromJson(json);
}

/// `POST /items/{id}/move` request. Exactly one of `locationId` or a
/// non-`"none"` `pseudoLocation` must be set. `pseudoLocation: "other"`
/// requires a non-empty `note`.
@freezed
abstract class WardrobeMoveRequest with _$WardrobeMoveRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeMoveRequest({
    String? locationId,
    required String pseudoLocation,
    String? note,
  }) = _WardrobeMoveRequest;

  factory WardrobeMoveRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeMoveRequestFromJson(json);
}

/// One card-ready row of `GET /locations/unknown`, ordered by name.
@freezed
abstract class WardrobeUnknownLocationItem with _$WardrobeUnknownLocationItem {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeUnknownLocationItem({
    required String itemId,
    String? profileId,
    required String name,
    String? wardrobeType,
  }) = _WardrobeUnknownLocationItem;

  factory WardrobeUnknownLocationItem.fromJson(Map<String, dynamic> json) =>
      _$WardrobeUnknownLocationItemFromJson(json);
}

/// `GET /locations/unknown` — `{items, item_ids, profile_ids}`.
@freezed
abstract class WardrobeUnknownLocationsResponse
    with _$WardrobeUnknownLocationsResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeUnknownLocationsResponse({
    @Default(<WardrobeUnknownLocationItem>[])
    List<WardrobeUnknownLocationItem> items,
    @Default(<String>[]) List<String> itemIds,
    @Default(<String>[]) List<String> profileIds,
  }) = _WardrobeUnknownLocationsResponse;

  factory WardrobeUnknownLocationsResponse.fromJson(
    Map<String, dynamic> json,
  ) => _$WardrobeUnknownLocationsResponseFromJson(json);
}

// ─── Bulk operations (Wave 5 addition, not in the Phase 0 freeze) ────────────
//
// `POST /bulk` — owner-only. Only `move` and `soft_delete` exist server-side
// today (`add_tag`/`remove_tag`/`set_status` are Phase 6+, per the backend's
// own bulksvc header). `args.move` mirrors [WardrobeMoveRequest] verbatim.
// Each item is applied independently — one item failing never blocks the
// rest, so a partial result (some `applied`, some `skipped`/`errors`) is the
// normal case, not an error state.

@freezed
abstract class WardrobeBulkRequest with _$WardrobeBulkRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeBulkRequest({
    required String op,
    required List<String> itemIds,
    Map<String, dynamic>? args,
  }) = _WardrobeBulkRequest;

  factory WardrobeBulkRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeBulkRequestFromJson(json);
}

@freezed
abstract class WardrobeBulkIssue with _$WardrobeBulkIssue {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeBulkIssue({
    required String itemId,
    required String reason,
  }) = _WardrobeBulkIssue;

  factory WardrobeBulkIssue.fromJson(Map<String, dynamic> json) =>
      _$WardrobeBulkIssueFromJson(json);
}

/// `undoId`/`undoExpiresAt` are only meaningful when at least one item was
/// `applied` — the backend writes no undo row otherwise, but (due to Go's
/// `omitempty` not dropping a non-pointer zero value) may still send back a
/// zero uuid / zero time rather than omitting the fields. Treat the nil
/// uuid (`00000000-0000-0000-0000-000000000000`) as "no undo available".
@freezed
abstract class WardrobeBulkResult with _$WardrobeBulkResult {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeBulkResult({
    @Default(<String>[]) List<String> applied,
    @Default(<WardrobeBulkIssue>[]) List<WardrobeBulkIssue> skipped,
    @Default(<WardrobeBulkIssue>[]) List<WardrobeBulkIssue> errors,
    String? undoId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? undoExpiresAt,
  }) = _WardrobeBulkResult;

  factory WardrobeBulkResult.fromJson(Map<String, dynamic> json) =>
      _$WardrobeBulkResultFromJson(json);

  const WardrobeBulkResult._();

  static const _nilUuid = '00000000-0000-0000-0000-000000000000';

  /// Whether this result actually carries a usable undo token — guards
  /// against the backend's zero-value undoId/undoExpiresAt (see above).
  bool get hasUndo => undoId != null && undoId != _nilUuid;
}

// ─── Search + saved views ─────────────────────────────────────────────────────

/// A single filter clause: `{"op": "eq"|"in", "value": ...}` or
/// `{"op": "in", "values": [...]}`. `value`/`values` are opaque JSON —
/// their shape depends on the filtered field.
@freezed
abstract class WardrobeSearchFilterValue with _$WardrobeSearchFilterValue {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSearchFilterValue({
    required String op,
    Object? value,
    List<Object?>? values,
  }) = _WardrobeSearchFilterValue;

  factory WardrobeSearchFilterValue.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSearchFilterValueFromJson(json);
}

@freezed
abstract class WardrobeSearchSort with _$WardrobeSearchSort {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSearchSort({String? field, String? direction}) =
      _WardrobeSearchSort;

  factory WardrobeSearchSort.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSearchSortFromJson(json);
}

/// `POST /search` request body. `cursor` is a fully opaque base64 blob —
/// never construct or parse it client-side, only round-trip the value
/// returned as `next_cursor`.
@freezed
abstract class WardrobeSearchRequest with _$WardrobeSearchRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSearchRequest({
    String? query,
    Map<String, WardrobeSearchFilterValue>? filters,
    WardrobeSearchSort? sort,
    int? limit,
    String? cursor,
  }) = _WardrobeSearchRequest;

  factory WardrobeSearchRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSearchRequestFromJson(json);
}

/// A search hit — confirmed card-ready (name/wardrobe_type/category/
/// primary_color inlined), no N+1 detail hydration needed.
@freezed
abstract class WardrobeSearchHit with _$WardrobeSearchHit {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSearchHit({
    required String itemId,
    required String name,
    String? wardrobeType,
    String? category,
    String? primaryColor,
    @Default(0) double score,
    String? highlight,
  }) = _WardrobeSearchHit;

  factory WardrobeSearchHit.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSearchHitFromJson(json);
}

@freezed
abstract class WardrobeSearchResponse with _$WardrobeSearchResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSearchResponse({
    @Default(<WardrobeSearchHit>[]) List<WardrobeSearchHit> hits,
    String? nextCursor,
  }) = _WardrobeSearchResponse;

  factory WardrobeSearchResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSearchResponseFromJson(json);
}

/// A saved view row. `filterSpec` is an opaque server-owned blob — round
/// trip it, never construct it field-by-field. Views are scoped per user AND
/// per collection (group), so they must be reloaded on a group switch.
@freezed
abstract class WardrobeSavedView with _$WardrobeSavedView {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSavedView({
    required String id,
    required String userId,
    required String groupId,
    required String name,
    String? icon,
    @Default(0) int position,
    @Default(false) bool pinned,
    @Default(<String, dynamic>{}) Map<String, dynamic> filterSpec,
    @Default(false) bool isBuiltin,
  }) = _WardrobeSavedView;

  factory WardrobeSavedView.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSavedViewFromJson(json);
}

@freezed
abstract class WardrobeSavedViewCreateRequest
    with _$WardrobeSavedViewCreateRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSavedViewCreateRequest({
    required String name,
    String? icon,
    bool? pinned,
    Map<String, dynamic>? filterSpec,
  }) = _WardrobeSavedViewCreateRequest;

  factory WardrobeSavedViewCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSavedViewCreateRequestFromJson(json);
}

/// Genuinely partial-patch — only sent (non-null) fields change.
@freezed
abstract class WardrobeSavedViewUpdateRequest
    with _$WardrobeSavedViewUpdateRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSavedViewUpdateRequest({
    String? name,
    String? icon,
    bool? pinned,
    Map<String, dynamic>? filterSpec,
  }) = _WardrobeSavedViewUpdateRequest;

  factory WardrobeSavedViewUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSavedViewUpdateRequestFromJson(json);
}

@freezed
abstract class WardrobeSavedViewReorderRequest
    with _$WardrobeSavedViewReorderRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSavedViewReorderRequest({
    @Default(<String>[]) List<String> ids,
  }) = _WardrobeSavedViewReorderRequest;

  factory WardrobeSavedViewReorderRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSavedViewReorderRequestFromJson(json);
}

@freezed
abstract class WardrobeSavedViewPinRequest with _$WardrobeSavedViewPinRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSavedViewPinRequest({required bool pinned}) =
      _WardrobeSavedViewPinRequest;

  factory WardrobeSavedViewPinRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSavedViewPinRequestFromJson(json);
}

// ─── Status / timeline ────────────────────────────────────────────────────────

/// One append-only lifecycle status transition. `previousStatus`/`reason`/
/// `actorId` are nullable (the very first `create` event has no previous
/// status).
@freezed
abstract class WardrobeStatusEvent with _$WardrobeStatusEvent {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeStatusEvent({
    required String id,
    required String groupId,
    required String itemId,
    required String wardrobeProfileId,
    required String status,
    String? previousStatus,
    required String source,
    String? reason,
    String? actorId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime transitionedAt,
  }) = _WardrobeStatusEvent;

  factory WardrobeStatusEvent.fromJson(Map<String, dynamic> json) =>
      _$WardrobeStatusEventFromJson(json);
}

/// `GET /items/{id}/timeline` response, and the nested `timeline` field of
/// `POST /items/{id}/status`. `validNextStatuses` should drive the only
/// selectable options in a manual status-change UI — never hardcode all 16
/// statuses.
@freezed
abstract class WardrobeTimeline with _$WardrobeTimeline {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeTimeline({
    @Default(<WardrobeStatusEvent>[]) List<WardrobeStatusEvent> events,
    required String currentStatus,
    @Default(<String>[]) List<String> validNextStatuses,
  }) = _WardrobeTimeline;

  factory WardrobeTimeline.fromJson(Map<String, dynamic> json) =>
      _$WardrobeTimelineFromJson(json);
}

@freezed
abstract class WardrobeStatusChangeRequest with _$WardrobeStatusChangeRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeStatusChangeRequest({
    required String newStatus,
    String? reason,
  }) = _WardrobeStatusChangeRequest;

  factory WardrobeStatusChangeRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeStatusChangeRequestFromJson(json);
}

/// `POST /items/{id}/status` response — the full refreshed timeline is
/// returned in the same round trip; use it to update both the status badge
/// and the timeline view without a second GET.
@freezed
abstract class WardrobeStatusChangeResponse
    with _$WardrobeStatusChangeResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeStatusChangeResponse({
    required WardrobeStatusEvent event,
    String? previousStatus,
    required WardrobeTimeline timeline,
  }) = _WardrobeStatusChangeResponse;

  factory WardrobeStatusChangeResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeStatusChangeResponseFromJson(json);
}

// ─── Wear + cost-per-wear ─────────────────────────────────────────────────────

@freezed
abstract class WardrobeWearItemRef with _$WardrobeWearItemRef {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWearItemRef({
    required String itemId,
    String? itemName,
    String? itemType,
  }) = _WardrobeWearItemRef;

  factory WardrobeWearItemRef.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWearItemRefFromJson(json);
}

/// The full wear-event object — only present on a genuine new wear (HTTP
/// 201). A 200 idempotent response for a passive wear carries no event data
/// at all; see [WardrobeLogWearResult].
@freezed
abstract class WardrobeWearEvent with _$WardrobeWearEvent {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWearEvent({
    required String id,
    required String wardrobeProfileId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime wornOn,
    String? occasion,
    String? location,
    String? weather,
    int? rating,
    String? notes,
    bool? laundryRequired,
    required String kind,
    @Default(<WardrobeWearItemRef>[]) List<WardrobeWearItemRef> items,
  }) = _WardrobeWearEvent;

  factory WardrobeWearEvent.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWearEventFromJson(json);
}

/// `POST /items/{id}/wear` request. `wornOn` defaults to now server-side
/// when omitted — never force a client-side clock value.
@freezed
abstract class WardrobeWearRequest with _$WardrobeWearRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWearRequest({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? wornOn,
    String? occasion,
    String? location,
    String? weather,
    String? notes,
    int? rating,
    bool? laundryRequired,
  }) = _WardrobeWearRequest;

  factory WardrobeWearRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWearRequestFromJson(json);
}

/// `POST /items/{id}/wear` has two distinct success shapes distinguished
/// only by HTTP status: 201 with a full [WardrobeWearEvent], or 200 with a
/// bare `{"idempotent": true}` sentinel (no event data) for a passive wear
/// that already exists that day. The repository branches on status code —
/// [fromJson]/[toJson] are hand-written (not code-generated) so this class
/// can still round-trip both shapes for fixture tests.
class WardrobeLogWearResult {
  const WardrobeLogWearResult({required this.idempotent, this.event});

  final bool idempotent;
  final WardrobeWearEvent? event;

  factory WardrobeLogWearResult.fromJson(Map<String, dynamic> json) {
    if (json['idempotent'] == true && json['id'] == null) {
      return const WardrobeLogWearResult(idempotent: true);
    }
    return WardrobeLogWearResult(
      idempotent: false,
      event: WardrobeWearEvent.fromJson(json),
    );
  }

  Map<String, dynamic> toJson() {
    if (idempotent) return const {'idempotent': true};
    return event!.toJson();
  }
}

@freezed
abstract class WardrobeTodayCountResponse with _$WardrobeTodayCountResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeTodayCountResponse({required int count}) =
      _WardrobeTodayCountResponse;

  factory WardrobeTodayCountResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeTodayCountResponseFromJson(json);
}

/// One row of `GET /wear/today?tz=` — every active item (the daily
/// check-off list). `timesWorn` is the lifetime total; `wornTodayCount` is
/// the number of wears logged on the requested time zone's calendar day.
@freezed
abstract class WardrobeTodayItem with _$WardrobeTodayItem {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeTodayItem({
    required String profileId,
    required String itemId,
    required String name,
    @Default(0) int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWorn,
    @Default(0) int wornTodayCount,
  }) = _WardrobeTodayItem;

  factory WardrobeTodayItem.fromJson(Map<String, dynamic> json) =>
      _$WardrobeTodayItemFromJson(json);
}

@freezed
abstract class WardrobeTodayResponse with _$WardrobeTodayResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeTodayResponse({
    @Default(<WardrobeTodayItem>[]) List<WardrobeTodayItem> items,
    int? itemsTotal,

    /// Items with at least one wear today (server-computed).
    int? wornToday,
  }) = _WardrobeTodayResponse;

  factory WardrobeTodayResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeTodayResponseFromJson(json);
}

/// One row of `POST /wear/rebuild`'s `stats` array — a maintenance/admin
/// operation (see wear.md); do not surface as a casual quick action.
@freezed
abstract class WardrobeProfileStats with _$WardrobeProfileStats {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeProfileStats({
    required String profileId,
    @Default(0) int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWorn,
    int? costPerWearMinor,
  }) = _WardrobeProfileStats;

  factory WardrobeProfileStats.fromJson(Map<String, dynamic> json) =>
      _$WardrobeProfileStatsFromJson(json);
}

@freezed
abstract class WardrobeRebuildStatsResponse
    with _$WardrobeRebuildStatsResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeRebuildStatsResponse({
    @Default(<WardrobeProfileStats>[]) List<WardrobeProfileStats> stats,
  }) = _WardrobeRebuildStatsResponse;

  factory WardrobeRebuildStatsResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeRebuildStatsResponseFromJson(json);
}

/// Shared `statsvc.Coverage` shape — reused verbatim by the cost-per-wear
/// dashboard, the calendar month response, and every Reports verb.
@freezed
abstract class WardrobeCoverage with _$WardrobeCoverage {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeCoverage({
    @Default(0) int wornAtLeastOnce,
    @Default(0) int neverWorn,
    @Default(0) int daysSinceFirstLog,
    // FieldRename.snake mis-renders the digit boundary as wears_last30_days /
    // gaps_in_last90; the backend (statsvc/service.go) sends
    // wears_last_30_days / gaps_in_last_90 — pin explicitly (same bug class
    // fixed for WardrobeSuggestionKindStat.total30d in Wave 7).
    @Default(0) @JsonKey(name: 'wears_last_30_days') int wearsLast30Days,
    @Default(0) @JsonKey(name: 'gaps_in_last_90') int gapsInLast90,
    @Default(false) bool stale,
    @Default(0.0) double loggedFraction,
  }) = _WardrobeCoverage;

  factory WardrobeCoverage.fromJson(Map<String, dynamic> json) =>
      _$WardrobeCoverageFromJson(json);
}

@freezed
abstract class WardrobeCostPerWearHeadline with _$WardrobeCostPerWearHeadline {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeCostPerWearHeadline({
    int? avgCostPerWearMinor,
    @Default(0) int totalItems,
    @Default(0) int totalWears,
  }) = _WardrobeCostPerWearHeadline;

  factory WardrobeCostPerWearHeadline.fromJson(Map<String, dynamic> json) =>
      _$WardrobeCostPerWearHeadlineFromJson(json);
}

/// `priceMinor`/`currency`/`costPerWearMinor` are all nullable — an item
/// with no purchase record shows all three absent, not `0`.
/// `costPerWearMinor` is a precomputed stored counter, not derived live —
/// it can go stale until `POST /wear/rebuild` runs.
@freezed
abstract class WardrobeCostPerWearRow with _$WardrobeCostPerWearRow {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeCostPerWearRow({
    required String profileId,
    required String itemId,
    required String name,
    int? priceMinor,
    String? currency,
    @Default(0) int timesWorn,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWorn,
    int? costPerWearMinor,
  }) = _WardrobeCostPerWearRow;

  factory WardrobeCostPerWearRow.fromJson(Map<String, dynamic> json) =>
      _$WardrobeCostPerWearRowFromJson(json);
}

@freezed
abstract class WardrobeCostPerWearDashboard
    with _$WardrobeCostPerWearDashboard {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeCostPerWearDashboard({
    required WardrobeCostPerWearHeadline headline,
    @Default(<WardrobeCostPerWearRow>[]) List<WardrobeCostPerWearRow> rows,
    required WardrobeCoverage coverage,
  }) = _WardrobeCostPerWearDashboard;

  factory WardrobeCostPerWearDashboard.fromJson(Map<String, dynamic> json) =>
      _$WardrobeCostPerWearDashboardFromJson(json);
}

// ─── Style profile (Wave 5 addition, not in the Phase 0 freeze) ─────────────
//
// `GET/POST /style-profile(/recompute)` — owner-only, deterministic
// aggregation (no LLM). `profile` is kept as a raw map rather than a strict
// model: its keys (`counts.by_category/by_color/by_brand/by_pattern/
// by_material`, `cost_per_wear`, `wear_frequency`, `seasonal_coverage`,
// `unused_30d`/`unused_90d`) were not independently contract-frozen, so read
// them defensively. `display` resolves the unused-item id lists to
// name-bearing rows for direct rendering.

@freezed
abstract class WardrobeStyleProfileUnusedItem
    with _$WardrobeStyleProfileUnusedItem {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeStyleProfileUnusedItem({
    required String itemId,
    required String name,
  }) = _WardrobeStyleProfileUnusedItem;

  factory WardrobeStyleProfileUnusedItem.fromJson(Map<String, dynamic> json) =>
      _$WardrobeStyleProfileUnusedItemFromJson(json);
}

@freezed
abstract class WardrobeStyleProfileDisplay with _$WardrobeStyleProfileDisplay {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeStyleProfileDisplay({
    @Default(0) int totalItems,
    // `fieldRename: snake` doesn't split a letter/digit run like "30d", so
    // these need an explicit key to hit the real `unused_30d`/`unused_90d`.
    @JsonKey(name: 'unused_30d')
    @Default(<WardrobeStyleProfileUnusedItem>[])
    List<WardrobeStyleProfileUnusedItem> unused30d,
    @JsonKey(name: 'unused_90d')
    @Default(<WardrobeStyleProfileUnusedItem>[])
    List<WardrobeStyleProfileUnusedItem> unused90d,
  }) = _WardrobeStyleProfileDisplay;

  factory WardrobeStyleProfileDisplay.fromJson(Map<String, dynamic> json) =>
      _$WardrobeStyleProfileDisplayFromJson(json);
}

@freezed
abstract class WardrobeStyleProfileResponse
    with _$WardrobeStyleProfileResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeStyleProfileResponse({
    @Default(<String, dynamic>{}) Map<String, dynamic> profile,
    String? schemaVersion,
    @Default(false) bool empty,
    WardrobeStyleProfileDisplay? display,
  }) = _WardrobeStyleProfileResponse;

  factory WardrobeStyleProfileResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeStyleProfileResponseFromJson(json);
}

// ─── Derived helpers (no codegen) ────────────────────────────────────────────

extension WardrobeTodayItemWornToday on WardrobeTodayItem {
  bool get isWornToday => wornTodayCount > 0;

  /// Local fallback for when `?tz=` could not be sent (see
  /// `wardrobeTzParam`): `last_worn` on [now]'s local calendar day.
  bool wornOnDayOf(DateTime now) {
    final worn = lastWorn?.toLocal();
    if (worn == null) return false;
    final local = now.toLocal();
    return worn.year == local.year &&
        worn.month == local.month &&
        worn.day == local.day;
  }
}

extension WardrobeTodayResponseCounts on WardrobeTodayResponse {
  /// Number of items worn at least once today.
  int get wornTodayTotal =>
      wornToday ?? items.where((item) => item.isWornToday).length;
}
