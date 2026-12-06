// Wardrobe planning models — looks, rules, sets (typed transport only — the
// backend implementation is a non-functional stub, see below), calendar/
// plans, and reports.
//
// Wire shapes are frozen by Phase 0 — see `docs/wardrobe/CONTRACT.md` and
// `test/features/wardrobe/fixtures/contracts/{looks,rules,sets,calendar,
// reports}.md`.
//
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

import 'wardrobe_core_models.dart';

export 'wardrobe_core_models.dart' show WardrobeCoverage;

part 'wardrobe_planning_models.freezed.dart';
part 'wardrobe_planning_models.g.dart';

/// A single raw JSON row — used where the wire shape is not yet confirmed
/// (see [WardrobeLookListResponse]). A plain type alias (rather than the
/// nested-generic `List<Map<String, dynamic>>` written out inline) avoids a
/// `@Default`/freezed macro parser edge case with back-to-back `>>` tokens.
typedef WardrobeRawRow = Map<String, dynamic>;

// ─── Private serialization helpers ───────────────────────────────────────────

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

DateTime _dateOnlyFromJson(Object? value) =>
    _nullableDateOnlyFromJson(value) ?? DateTime.fromMillisecondsSinceEpoch(0);

String? _dateOnlyToJson(DateTime? dt) {
  if (dt == null) return null;
  return '${dt.year.toString().padLeft(4, '0')}-'
      '${dt.month.toString().padLeft(2, '0')}-'
      '${dt.day.toString().padLeft(2, '0')}';
}

String _requiredDateOnlyToJson(DateTime dt) => _dateOnlyToJson(dt)!;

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

String _dateTimeToJson(DateTime dt) => dt.toUtc().toIso8601String();

// ─── Looks ────────────────────────────────────────────────────────────────────

/// A single item's membership within a look. `available` is server-managed
/// only (flips to `false` when the item is marked sold elsewhere) — never
/// sent in a request body.
@freezed
abstract class WardrobeLookItem with _$WardrobeLookItem {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLookItem({
    required String itemId,
    required String role,
    String? slot,
    @Default(0) int position,
    @JsonKey(name: 'required') @Default(false) bool isRequired,
    bool? available,
  }) = _WardrobeLookItem;

  factory WardrobeLookItem.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLookItemFromJson(json);
}

/// A look-item entry as sent in a create/update/swap request body
/// (`lookItemBody`) — no `available` field, since that is server-managed.
@freezed
abstract class WardrobeLookItemInput with _$WardrobeLookItemInput {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLookItemInput({
    required String itemId,
    String? role,
    String? slot,
    int? position,
    @JsonKey(name: 'required') bool? isRequired,
  }) = _WardrobeLookItemInput;

  factory WardrobeLookItemInput.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLookItemInputFromJson(json);
}

/// A rule-evaluation finding. The backend `looksvc.Finding` struct now
/// carries snake_case `json:` tags (`severity`, `rule_id`, `subject_summary`,
/// `explanation`, `forced`); `rule_id` is a nullable uuid.
@freezed
abstract class WardrobeRuleFinding with _$WardrobeRuleFinding {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeRuleFinding({
    required String severity,
    String? ruleId,
    String? subjectSummary,
    String? explanation,
    @Default(false) bool forced,
    // Machine-readable reason (WR37): packing findings and wishlist advice
    // carry a stable `code` + `params`; the English text is the fallback.
    String? code,
    @Default(<String, dynamic>{}) Map<String, dynamic> params,
  }) = _WardrobeRuleFinding;

  factory WardrobeRuleFinding.fromJson(Map<String, dynamic> json) =>
      _$WardrobeRuleFindingFromJson(json);
}

/// Shared create/update request body (`lookBody`) for `POST /looks` and
/// `PUT /looks/{id}`. `occasion`/`season`/`weather`/`dressCode` default
/// server-side to `any`/`all_season`/`any`/`none` respectively when empty.
/// On update, an omitted `items` key leaves the existing item set untouched
/// (WR23); providing `items` (even `[]`) replaces the whole set. A null
/// [items] is therefore left out of the JSON.
@freezed
abstract class WardrobeLookWriteRequest with _$WardrobeLookWriteRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLookWriteRequest({
    required String name,
    String? occasion,
    String? season,
    String? weather,
    String? dressCode,
    String? notes,
    int? rating,
    String? coverPhotoMetaId,
    @JsonKey(includeIfNull: false) List<WardrobeLookItemInput>? items,
    bool? forceSave,
  }) = _WardrobeLookWriteRequest;

  factory WardrobeLookWriteRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLookWriteRequestFromJson(json);
}

/// `POST`/`PUT /looks(/{id})` response (`looksvc.SaveResult`). `look` is
/// typed `any` server-side — its nested shape was not independently
/// confirmed by Phase 0, so it is kept as a raw JSON value here rather than
/// a strict model. `warnings`/`blocks` carry [WardrobeRuleFinding] rows
/// (snake_case, per `looksvc.Finding`'s current `json:` tags).
@freezed
abstract class WardrobeLookSaveResult with _$WardrobeLookSaveResult {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLookSaveResult({
    Object? look,
    @Default(<WardrobeLookItem>[]) List<WardrobeLookItem> items,
    @Default(<WardrobeRuleFinding>[]) List<WardrobeRuleFinding> warnings,
    @Default(<WardrobeRuleFinding>[]) List<WardrobeRuleFinding> blocks,
  }) = _WardrobeLookSaveResult;

  factory WardrobeLookSaveResult.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLookSaveResultFromJson(json);
}

/// The 422 "would_be_blocked" error body — a bespoke shape that bypasses
/// the standard `{"error": "..."}` envelope entirely. Thrown by the
/// repository as a dedicated exception rather than a generic
/// `ValidationException` so the UI can render the specific rule findings
/// and offer a `force_save` retry.
@freezed
abstract class WardrobeLookBlockedBody with _$WardrobeLookBlockedBody {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLookBlockedBody({
    required String error,
    String? message,
    @Default(<WardrobeRuleFinding>[]) List<WardrobeRuleFinding> blocks,
  }) = _WardrobeLookBlockedBody;

  factory WardrobeLookBlockedBody.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLookBlockedBodyFromJson(json);
}

/// `GET /looks/{id}` response (`looksvc.LookDetail`, snake_case `look`/
/// `items` — WR34). `look` is the `looksvc.LookRow` wire shape, which sends
/// zero values (`rating: 0`, empty `notes`) explicitly (WR33).
@freezed
abstract class WardrobeLookDetail with _$WardrobeLookDetail {
  @JsonSerializable(explicitToJson: true)
  const factory WardrobeLookDetail({
    Object? look,
    @Default(<WardrobeLookItem>[]) List<WardrobeLookItem> items,
  }) = _WardrobeLookDetail;

  factory WardrobeLookDetail.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLookDetailFromJson(json);
}

/// `GET /looks` response. NOTE (looks.md, "could not verify"): the exact
/// per-row shape was not independently confirmed to match
/// [WardrobeLookDetail] — rows are kept as raw JSON maps until a future
/// contract pass confirms the shape.
@freezed
abstract class WardrobeLookListResponse with _$WardrobeLookListResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLookListResponse({
    @Default(<WardrobeRawRow>[]) List<WardrobeRawRow> looks,
  }) = _WardrobeLookListResponse;

  factory WardrobeLookListResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLookListResponseFromJson(json);
}

@freezed
abstract class WardrobeLookDeleteResponse with _$WardrobeLookDeleteResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLookDeleteResponse({
    required bool deleted,
    required String id,
  }) = _WardrobeLookDeleteResponse;

  factory WardrobeLookDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLookDeleteResponseFromJson(json);
}

/// `POST /looks/{id}/clone` response (`looksvc.CloneResult`, snake_case
/// `new_look_id`/`items` — WR34).
@freezed
abstract class WardrobeLookCloneResult with _$WardrobeLookCloneResult {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLookCloneResult({
    required String newLookId,
    @Default(<WardrobeLookItem>[]) List<WardrobeLookItem> items,
  }) = _WardrobeLookCloneResult;

  factory WardrobeLookCloneResult.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLookCloneResultFromJson(json);
}

@freezed
abstract class WardrobeLookSwapResponse with _$WardrobeLookSwapResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLookSwapResponse({
    required bool swapped,
    required String lookId,
    required String oldItemId,
    required String newItemId,
  }) = _WardrobeLookSwapResponse;

  factory WardrobeLookSwapResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLookSwapResponseFromJson(json);
}

@freezed
abstract class WardrobeLookRemoveItemResponse
    with _$WardrobeLookRemoveItemResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLookRemoveItemResponse({
    required bool removed,
    required String lookId,
    required String itemId,
  }) = _WardrobeLookRemoveItemResponse;

  factory WardrobeLookRemoveItemResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLookRemoveItemResponseFromJson(json);
}

// ─── Rules ────────────────────────────────────────────────────────────────────

/// A single outfit rule (`WardrobeOutfitRule`, standard ent JSON tags —
/// snake_case, unlike Looks). NOTE: `subject_kind` and `target_kind` use
/// two genuinely different (overlapping but not identical) value sets —
/// `subject_kind` has `subcategory` but no `any`; `target_kind` has `any`
/// but no `subcategory`. `colour` (not `color`) is the confirmed British
/// spelling on the wire — do not "correct" it.
///
/// The row is an ent struct with `omitempty` tags, so a DISABLED rule has
/// no `enabled` key at all (`false` is the zero value). `enabled` therefore
/// defaults to `false`, never `true`.
@freezed
abstract class WardrobeRule with _$WardrobeRule {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeRule({
    required String id,
    @Default('') String groupId,
    required String kind,
    required String subjectKind,
    required String subjectValue,
    required String targetKind,
    required String targetValue,
    required String severity,
    @Default('') String reason,
    @Default(false) bool enabled,
  }) = _WardrobeRule;

  factory WardrobeRule.fromJson(Map<String, dynamic> json) =>
      _$WardrobeRuleFromJson(json);
}

/// Shared create/update request body (`ruleBody`) for `POST /rules` and
/// `PUT /rules/{id}` — appears to be full-replacement, no nullable-pointer
/// partial-patch variant (unlike Looks/SavedViews).
@freezed
abstract class WardrobeRuleWriteRequest with _$WardrobeRuleWriteRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeRuleWriteRequest({
    required String kind,
    required String subjectKind,
    required String subjectValue,
    required String targetKind,
    required String targetValue,
    required String severity,
    required String reason,
    bool? enabled,
  }) = _WardrobeRuleWriteRequest;

  factory WardrobeRuleWriteRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeRuleWriteRequestFromJson(json);
}

/// Shared response envelope for `GET /rules` and `GET /items/{id}/rules`.
@freezed
abstract class WardrobeRulesListResponse with _$WardrobeRulesListResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeRulesListResponse({
    @Default(<WardrobeRule>[]) List<WardrobeRule> rules,
  }) = _WardrobeRulesListResponse;

  factory WardrobeRulesListResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeRulesListResponseFromJson(json);
}

@freezed
abstract class WardrobeRuleDeleteResponse with _$WardrobeRuleDeleteResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeRuleDeleteResponse({
    required bool deleted,
    required String id,
  }) = _WardrobeRuleDeleteResponse;

  factory WardrobeRuleDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeRuleDeleteResponseFromJson(json);
}

// ─── Sets — non-functional stub. Typed transport only; NEVER wire any UI
// against these per the Phase 0 blockers ledger (sets.md): ListSets never
// reads real data, MoveSet/WearSet can never succeed, and there is no
// create/update/delete route at all. ────────────────────────────────────────

/// `GET /sets` response — always `{"sets": [], "note": "..."}` at this
/// backend snapshot, regardless of group data.
@freezed
abstract class WardrobeSetsListResponse with _$WardrobeSetsListResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSetsListResponse({
    @Default(<Object?>[]) List<Object?> sets,
    String? note,
  }) = _WardrobeSetsListResponse;

  factory WardrobeSetsListResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSetsListResponseFromJson(json);
}

/// `POST /sets/{id}/move` response — always a fake 202 accept; nothing is
/// actually moved server-side.
@freezed
abstract class WardrobeSetMoveResponse with _$WardrobeSetMoveResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSetMoveResponse({
    required bool accepted,
    required String parentId,
    String? pendingHost,
  }) = _WardrobeSetMoveResponse;

  factory WardrobeSetMoveResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSetMoveResponseFromJson(json);
}

/// `POST /sets/{id}/wear` response — always a fake 202 accept; nothing is
/// actually logged server-side.
@freezed
abstract class WardrobeSetWearResponse with _$WardrobeSetWearResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeSetWearResponse({
    required bool accepted,
    required String parentId,
    String? pendingHost,
  }) = _WardrobeSetWearResponse;

  factory WardrobeSetWearResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeSetWearResponseFromJson(json);
}

// ─── Calendar / plans ─────────────────────────────────────────────────────────

/// A plan row — shared shape for both the top-level `POST/PUT /plans`
/// response and the `plans` array nested inside each calendar day.
@freezed
abstract class WardrobePlanEntry with _$WardrobePlanEntry {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePlanEntry({
    required String id,
    String? lookId,
    String? lookName,
    String? note,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,
  }) = _WardrobePlanEntry;

  factory WardrobePlanEntry.fromJson(Map<String, dynamic> json) =>
      _$WardrobePlanEntryFromJson(json);
}

@freezed
abstract class WardrobeCalendarActual with _$WardrobeCalendarActual {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeCalendarActual({
    required String eventId,
    required String profileId,
    required String itemId,
    String? itemName,
    String? itemType,
    required String kind,
  }) = _WardrobeCalendarActual;

  factory WardrobeCalendarActual.fromJson(Map<String, dynamic> json) =>
      _$WardrobeCalendarActualFromJson(json);
}

/// `state` is one of `matched`, `different`, `not_logged`, or an EMPTY
/// STRING meaning "future / not yet evaluated" — a distinct meaning from
/// `not_logged` (past day, zero wear events). Never render an empty state
/// the same as `not_logged`.
@freezed
abstract class WardrobeCalendarPlanState with _$WardrobeCalendarPlanState {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeCalendarPlanState({
    required String planId,
    @Default('') String state,
  }) = _WardrobeCalendarPlanState;

  factory WardrobeCalendarPlanState.fromJson(Map<String, dynamic> json) =>
      _$WardrobeCalendarPlanStateFromJson(json);
}

/// One day cell of the month calendar. `date` is date-only (`YYYY-MM-DD`) —
/// a distinct convention from `plans[].createdAt`, which is RFC3339. Two
/// different date conventions coexist in this one response.
@freezed
abstract class WardrobeCalendarDay with _$WardrobeCalendarDay {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeCalendarDay({
    @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
    required DateTime date,
    @Default(<WardrobePlanEntry>[]) List<WardrobePlanEntry> plans,
    @Default(<WardrobeCalendarActual>[]) List<WardrobeCalendarActual> actuals,
    @Default(<WardrobeCalendarPlanState>[])
    List<WardrobeCalendarPlanState> planStates,
  }) = _WardrobeCalendarDay;

  factory WardrobeCalendarDay.fromJson(Map<String, dynamic> json) =>
      _$WardrobeCalendarDayFromJson(json);
}

/// `GET /calendar` response (query param `month=YYYY-MM`, defaults to
/// current UTC month).
@freezed
abstract class WardrobeCalendarMonthResponse
    with _$WardrobeCalendarMonthResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeCalendarMonthResponse({
    required String month,
    required WardrobeCoverage coverage,
    @Default(<WardrobeCalendarDay>[]) List<WardrobeCalendarDay> days,
  }) = _WardrobeCalendarMonthResponse;

  factory WardrobeCalendarMonthResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeCalendarMonthResponseFromJson(json);
}

/// `POST /plans` request. `plannedOn` accepts either `YYYY-MM-DD` or
/// RFC3339 on the wire (the one field in the whole Wardrobe API confirmed
/// to accept two formats) — this client always sends date-only for
/// consistency with the rest of the API.
@freezed
abstract class WardrobePlanCreateRequest with _$WardrobePlanCreateRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePlanCreateRequest({
    required String lookId,
    @JsonKey(fromJson: _dateOnlyFromJson, toJson: _requiredDateOnlyToJson)
    required DateTime plannedOn,
    String? note,
  }) = _WardrobePlanCreateRequest;

  factory WardrobePlanCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobePlanCreateRequestFromJson(json);
}

/// `PUT /plans/{id}` request — partial patch: a null field is left out of
/// the JSON and keeps the stored value. `note: ""` clears the note (WR24).
@freezed
abstract class WardrobePlanUpdateRequest with _$WardrobePlanUpdateRequest {
  @JsonSerializable(
    fieldRename: FieldRename.snake,
    explicitToJson: true,
    includeIfNull: false,
  )
  const factory WardrobePlanUpdateRequest({
    String? lookId,
    @JsonKey(fromJson: _nullableDateOnlyFromJson, toJson: _dateOnlyToJson)
    DateTime? plannedOn,
    String? note,
  }) = _WardrobePlanUpdateRequest;

  factory WardrobePlanUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobePlanUpdateRequestFromJson(json);
}

@freezed
abstract class WardrobePlanDeleteResponse with _$WardrobePlanDeleteResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobePlanDeleteResponse({
    required bool deleted,
    required String id,
  }) = _WardrobePlanDeleteResponse;

  factory WardrobePlanDeleteResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobePlanDeleteResponseFromJson(json);
}

// ─── Reports ──────────────────────────────────────────────────────────────────

/// One candidate row for a decision report. `metric` and
/// `costPerWearMinor` are both absent (not `null`) when the item has zero
/// wears — the UI must render its own "Never worn" copy. `sourceRuleId` is
/// populated only for Repair/Buy candidates.
@freezed
abstract class WardrobeReportCandidate with _$WardrobeReportCandidate {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeReportCandidate({
    required String itemId,
    required String name,
    required String reason,
    String? metric,
    @Default(0) int daysOwned,
    @Default(0) int wears,
    int? costPerWearMinor,
    String? sourceRuleId,
    // WR38: ISO currency of costPerWearMinor (the item's purchase currency).
    String? currency,
    // WR37: stable reason code + params; `reason` is the English fallback.
    String? code,
    @Default(<String, dynamic>{}) Map<String, dynamic> params,
  }) = _WardrobeReportCandidate;

  factory WardrobeReportCandidate.fromJson(Map<String, dynamic> json) =>
      _$WardrobeReportCandidateFromJson(json);
}

/// `GET /reports/{verb}` response — identical shape for all six verbs
/// (`keep`, `repair`, `sell`, `donate`, `replace`, `buy`). `reason` at the
/// top level was observed as never populated by any verb implementation —
/// treat as reserved/always-empty; the per-candidate `reason` carries real
/// text.
@freezed
abstract class WardrobeReport with _$WardrobeReport {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeReport({
    required String verb,
    @Default('') String reason,
    required WardrobeCoverage coverage,
    @Default(<WardrobeReportCandidate>[])
    List<WardrobeReportCandidate> candidates,
  }) = _WardrobeReport;

  factory WardrobeReport.fromJson(Map<String, dynamic> json) =>
      _$WardrobeReportFromJson(json);
}
