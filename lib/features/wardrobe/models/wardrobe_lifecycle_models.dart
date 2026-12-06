// Wardrobe lifecycle models — care/wash/damage notes and lending/borrowing.
//
// Wire shapes are frozen by Phase 0 — see `docs/wardrobe/CONTRACT.md` and
// `test/features/wardrobe/fixtures/contracts/care.md` /
// `test/features/wardrobe/fixtures/contracts/lending.md`.
//
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'wardrobe_lifecycle_models.freezed.dart';
part 'wardrobe_lifecycle_models.g.dart';

// ─── Private serialization helpers (see wardrobe_core_models.dart for the
// date-only vs RFC3339 distinction — every timestamp in this capability is
// RFC3339, there are no date-only fields in care/wash/damage/lending). ────────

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

// ─── Care ─────────────────────────────────────────────────────────────────────

/// `GET`/`PUT /items/{id}/care` response. Every enum field is independently
/// optional/nullable; there is no way to clear an already-set enum back to
/// unset via PUT (only "leave unchanged" or "set new value") — see
/// care.md blockers.
@freezed
abstract class WardrobeCare with _$WardrobeCare {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeCare({
    required String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime updatedAt,
    required String groupId,
    required String itemId,
    String? washTemp,
    String? washProcess,
    String? bleach,
    String? dry,
    String? iron,
    String? professionalCare,
    String? symbolStandard,
    int? intervalDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastWashedAt,
    @Default(0) int timesWashed,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextReminderAt,
  }) = _WardrobeCare;

  factory WardrobeCare.fromJson(Map<String, dynamic> json) =>
      _$WardrobeCareFromJson(json);
}

/// `PUT /items/{id}/care` request — an upsert. Empty-string enum fields mean
/// "leave unchanged", not "clear" (skip-update semantics server-side); a
/// nullable Dart `String?` with the value simply omitted has the same
/// effect as sending an empty string here, so callers should omit fields
/// they don't want to touch rather than sending `""`.
@freezed
abstract class WardrobeCareUpdateRequest with _$WardrobeCareUpdateRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeCareUpdateRequest({
    String? washTemp,
    String? washProcess,
    String? bleach,
    String? dry,
    String? iron,
    String? professionalCare,
    String? symbolStandard,
    int? intervalDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextReminderAt,
  }) = _WardrobeCareUpdateRequest;

  factory WardrobeCareUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeCareUpdateRequestFromJson(json);
}

/// A wash event row. Genuinely append-only at the DB trigger layer — no
/// UPDATE/DELETE is possible, confirmed resolved in care.md.
@freezed
abstract class WardrobeWashEvent with _$WardrobeWashEvent {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWashEvent({
    required String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime updatedAt,
    required String groupId,
    required String itemId,
    required String wardrobeCareId,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime washedAt,
    String? notes,
  }) = _WardrobeWashEvent;

  factory WardrobeWashEvent.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWashEventFromJson(json);
}

/// `POST /items/{id}/wash` request. Fails 422 if no care row exists yet for
/// the item (a care row must be `PUT` first — no auto-create on first wash).
@freezed
abstract class WardrobeWashEventCreateRequest
    with _$WardrobeWashEventCreateRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWashEventCreateRequest({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? washedAt,
    String? notes,
  }) = _WardrobeWashEventCreateRequest;

  factory WardrobeWashEventCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWashEventCreateRequestFromJson(json);
}

/// `GET /items/{id}/wash` response — fixed server-side cap of 100 rows, no
/// cursor, not client-adjustable. Do not build "load more" UI against this.
@freezed
abstract class WardrobeWashEventsResponse with _$WardrobeWashEventsResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeWashEventsResponse({
    @Default(<WardrobeWashEvent>[]) List<WardrobeWashEvent> events,
  }) = _WardrobeWashEventsResponse;

  factory WardrobeWashEventsResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeWashEventsResponseFromJson(json);
}

/// A damage note row. Append-only by omission — there is no PUT/DELETE
/// route at all, only new notes.
@freezed
abstract class WardrobeDamageNote with _$WardrobeDamageNote {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDamageNote({
    required String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime updatedAt,
    required String groupId,
    required String itemId,
    required String note,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime notedAt,
  }) = _WardrobeDamageNote;

  factory WardrobeDamageNote.fromJson(Map<String, dynamic> json) =>
      _$WardrobeDamageNoteFromJson(json);
}

@freezed
abstract class WardrobeDamageNoteCreateRequest
    with _$WardrobeDamageNoteCreateRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDamageNoteCreateRequest({
    required String note,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? notedAt,
  }) = _WardrobeDamageNoteCreateRequest;

  factory WardrobeDamageNoteCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeDamageNoteCreateRequestFromJson(json);
}

/// `GET /items/{id}/damage-notes` response — fixed server-side cap of 50
/// rows, no cursor, same non-client-adjustable pagination caveat as wash.
@freezed
abstract class WardrobeDamageNotesResponse with _$WardrobeDamageNotesResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeDamageNotesResponse({
    @Default(<WardrobeDamageNote>[]) List<WardrobeDamageNote> notes,
  }) = _WardrobeDamageNotesResponse;

  factory WardrobeDamageNotesResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeDamageNotesResponseFromJson(json);
}

/// `GET /care/search` response — bare item-id list, no card data; callers
/// needing names/photos must hydrate per item.
@freezed
abstract class WardrobeCareSearchResponse with _$WardrobeCareSearchResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeCareSearchResponse({
    @Default(<String>[]) List<String> itemIds,
  }) = _WardrobeCareSearchResponse;

  factory WardrobeCareSearchResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeCareSearchResponseFromJson(json);
}

// ─── Lending (out) ────────────────────────────────────────────────────────────

/// A lending-out detail row. `hostLendingRecordId` is an opaque
/// server-issued token — `lendsvc.hostLendingCreate` is a hardcoded stub at
/// this backend snapshot (see lending.md blockers), never assume it
/// references a verifiable cross-system record.
///
/// `due_back`, `contact` and `return_notes` are stored since WR27/WR28;
/// `next_reminder_at` (= due_back - reminder_days) is cleared on return.
/// Use [dueBack] for "due on"/"overdue" copy, never [nextReminderAt]
/// directly — that date is `reminderDays` early.
@freezed
abstract class WardrobeLendingDetail with _$WardrobeLendingDetail {
  const WardrobeLendingDetail._();

  /// Server default when `reminder_days <= 0` (lendsvc `LendOut`).
  static const int defaultReminderDays = 3;

  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLendingDetail({
    required String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime updatedAt,
    required String groupId,
    required String itemId,
    required String hostLendingRecordId,
    int? depositMinor,
    String? currency,
    String? conditionBefore,
    String? conditionAfter,
    String? conditionNotes,
    int? reminderDays,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? nextReminderAt,

    /// Stored due-back instant (`due_back`). Older rows may lack it; read
    /// [dueBack] instead.
    @JsonKey(
      name: 'due_back',
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? storedDueBack,

    /// Who the item was lent to.
    String? contact,

    /// Notes written when the item came back (separate from the lend-time
    /// [conditionNotes]).
    String? returnNotes,
  }) = _WardrobeLendingDetail;

  factory WardrobeLendingDetail.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLendingDetailFromJson(json);

  /// The due-back instant: the stored `due_back`, else (rows written before
  /// WR27) reconstructed as `nextReminderAt + reminderDays`.
  DateTime? get dueBack {
    if (storedDueBack != null) return storedDueBack;
    final reminder = nextReminderAt;
    if (reminder == null) return null;
    final days = (reminderDays ?? 0) > 0 ? reminderDays! : defaultReminderDays;
    return reminder.add(Duration(days: days));
  }
}

/// `POST /items/{id}/lend` request. `dueBack` is effectively required
/// (rejected 422, not 400, if missing/before `lentOn`).
@freezed
abstract class WardrobeLendOutRequest with _$WardrobeLendOutRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLendOutRequest({
    String? contact,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lentOn,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime dueBack,
    String? conditionBefore,
    int? depositMinor,
    String? currency,
    String? notes,
    int? reminderDays,
  }) = _WardrobeLendOutRequest;

  factory WardrobeLendOutRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLendOutRequestFromJson(json);
}

/// `POST /items/{id}/lend` response. `hostRecordId` duplicates
/// `detail.hostLendingRecordId` — echoed twice for caller convenience.
@freezed
abstract class WardrobeLendOutResponse with _$WardrobeLendOutResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLendOutResponse({
    required WardrobeLendingDetail detail,
    required String hostRecordId,
  }) = _WardrobeLendOutResponse;

  factory WardrobeLendOutResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLendOutResponseFromJson(json);
}

/// `POST /items/{id}/lend/return` request. Both ids are required. `notes`
/// is stored as the lending's `return_notes` (the lend-time note is kept).
/// Unknown lending → 404; already returned → 409.
@freezed
abstract class WardrobeLendReturnRequest with _$WardrobeLendReturnRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeLendReturnRequest({
    required String lendingDetailId,
    required String hostRecordId,
    String? conditionAfter,
    String? notes,
  }) = _WardrobeLendReturnRequest;

  factory WardrobeLendReturnRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeLendReturnRequestFromJson(json);
}

/// `GET /lending/active` response — every open lending in the group, no
/// pagination/cursor.
@freezed
abstract class WardrobeActiveLendingsResponse
    with _$WardrobeActiveLendingsResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeActiveLendingsResponse({
    @Default(<WardrobeLendingDetail>[]) List<WardrobeLendingDetail> lendings,
  }) = _WardrobeActiveLendingsResponse;

  factory WardrobeActiveLendingsResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeActiveLendingsResponseFromJson(json);
}

// ─── Borrowing (in) ───────────────────────────────────────────────────────────

/// A borrowing record. Deliberately has no `item_id`/wardrobe-profile link
/// at all — borrowed items belong to someone else's wardrobe, so they never
/// appear in the user's owned item list.
@freezed
abstract class WardrobeBorrowingRecord with _$WardrobeBorrowingRecord {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeBorrowingRecord({
    required String id,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime createdAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime updatedAt,
    required String groupId,
    required String lenderName,
    String? lenderContact,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime borrowedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime dueBackAt,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? returnedAt,
    required String description,
    String? serialOrPhotoUrl,
    String? notes,
  }) = _WardrobeBorrowingRecord;

  factory WardrobeBorrowingRecord.fromJson(Map<String, dynamic> json) =>
      _$WardrobeBorrowingRecordFromJson(json);
}

/// `POST /borrowing` request — no path id (see [WardrobeBorrowingRecord]).
@freezed
abstract class WardrobeBorrowRequest with _$WardrobeBorrowRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeBorrowRequest({
    required String lenderName,
    String? lenderContact,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? borrowedAt,
    @JsonKey(fromJson: _dateTimeFromJson, toJson: _dateTimeToJson)
    required DateTime dueBackAt,
    required String description,
    String? serialOrPhotoUrl,
    String? notes,
  }) = _WardrobeBorrowRequest;

  factory WardrobeBorrowRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeBorrowRequestFromJson(json);
}

/// `POST /borrowing/{id}/return` request. Unknown record → 404; already
/// returned → 409.
@freezed
abstract class WardrobeBorrowReturnRequest with _$WardrobeBorrowReturnRequest {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeBorrowReturnRequest({
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? returnedAt,
  }) = _WardrobeBorrowReturnRequest;

  factory WardrobeBorrowReturnRequest.fromJson(Map<String, dynamic> json) =>
      _$WardrobeBorrowReturnRequestFromJson(json);
}

/// `GET /borrowing/active` response — every open borrowing, no
/// pagination/cursor.
@freezed
abstract class WardrobeActiveBorrowingResponse
    with _$WardrobeActiveBorrowingResponse {
  @JsonSerializable(fieldRename: FieldRename.snake, explicitToJson: true)
  const factory WardrobeActiveBorrowingResponse({
    @Default(<WardrobeBorrowingRecord>[])
    List<WardrobeBorrowingRecord> borrowed,
  }) = _WardrobeActiveBorrowingResponse;

  factory WardrobeActiveBorrowingResponse.fromJson(Map<String, dynamic> json) =>
      _$WardrobeActiveBorrowingResponseFromJson(json);
}
