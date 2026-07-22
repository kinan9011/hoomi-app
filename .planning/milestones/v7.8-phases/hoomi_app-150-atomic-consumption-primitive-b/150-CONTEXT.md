# Phase 150 — Atomic Consumption Primitive (B): Implementation Context

> Self-discuss output. Records gray-area decisions made before planning begins.
> Downstream planning and implementation agents must follow these decisions.

**Mode:** `--auto` (autonomous, recommended options selected without user prompts)
**Source contract:** `~/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § Phase 20

---

## Decision 1 — Request DTOs: two separate Freezed classes, not one polymorphic DTO

**Decision:** Add two new Freezed DTOs to `printing_models.dart`:

```dart
@freezed
class SpoolUseRequest with _$SpoolUseRequest {
  const factory SpoolUseRequest({
    @JsonKey(name: 'useWeightG', includeIfNull: false)
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double? useWeightG,
    @JsonKey(name: 'useLengthMm', includeIfNull: false)
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    double? useLengthMm,
  }) = _SpoolUseRequest;

  factory SpoolUseRequest.fromJson(Map<String, dynamic> json) =>
      _$SpoolUseRequestFromJson(json);
}

@freezed
class SpoolMeasureRequest with _$SpoolMeasureRequest {
  const factory SpoolMeasureRequest({
    @JsonKey(name: 'grossWeightG', fromJson: _doubleFromJson, toJson: _doubleToJson)
    required double grossWeightG,
  }) = _SpoolMeasureRequest;

  factory SpoolMeasureRequest.fromJson(Map<String, dynamic> json) =>
      _$SpoolMeasureRequestFromJson(json);
}
```

`SpoolUseRequest` uses `includeIfNull: false` on both fields so the wire body is exactly `{"useWeightG": 10.5}` or `{"useLengthMm": 1500}` — never `{"useWeightG": null, "useLengthMm": null}`. The backend's "both or neither" 422 is enforced server-side; client validation just stops both being non-null.

**Why:** Two DTOs match the two distinct endpoints and prevent accidental field mixing. Polymorphic (one DTO with both) couples two unrelated use-cases and would tempt callers to set both. `includeIfNull: false` keeps the wire format identical to the backend's expected JSON without extra serialization glue.

**Do not** combine into a single `SpoolWriteRequest` with nullable `useWeightG|useLengthMm|grossWeightG` — the type system should make it impossible to send a measure body to the `/use` endpoint.

---

## Decision 2 — Weight-adjust sheet: 3-tab TabController, drop advanced-delta mode

**Decision:** `PrintingWeightAdjustSheet` is rebuilt with a `TabController(length: 3)` (or `DefaultTabController` if stateless is preferred) and three tabs:

1. **By weight (used)** — input `weightUsedG` (delta). Calls `/use` with `useWeightG`. This is the existing primary path, kept.
2. **By length** — input `lengthMm`. Calls `/use` with `useLengthMm`.
3. **From scale** — input `grossWeightG`. Calls `/measure` with `grossWeightG`.

The legacy "advanced delta" mode (which had a raw `currentWeightG` → `newWeightG` setpoint) is **removed**. The PATCH `/adjust-weight` endpoint is still callable via the existing controller method, but the sheet no longer exposes it.

**Tab content widgets:** Build three small stateless widgets (`_ByWeightTab`, `_ByLengthTab`, `_FromScaleTab`) each rendering its own `TextFormField`, validation, and submit button. The parent sheet owns the `TabController` + `TabBar` + `TabBarView` and orchestrates submit (calls the repository, listens to controller state, surfaces errors inline).

**Why:** A 3-tab UX matches the backend's three atomic primitives cleanly and keeps the user's mental model aligned with the wire-level operations. Removing advanced-delta mode eliminates the parallel code path the phase success criteria call out. Splitting tabs into separate widgets keeps each tab's form state independent and reviewable.

**Do not** keep the advanced-delta UI hidden behind a long-press or settings toggle. The success criterion 4 says "current advanced delta mode deprecated" — meaning removed, not hidden.

---

## Decision 3 — Sheet validation: client-side pre-check for both-or-neither and negatives

**Decision:** Both the by-weight and by-length tabs validate at submit time:

- If the user enters a value in **both** the weight field and the length field (across the relevant tab — within a single tab it's impossible since each tab has only one field), show inline error `"Choose one of: weight or length"` and do not submit.
- If the entered value is `< 0`, show inline error `"Value must be non-negative"` and do not submit.
- If the entered value is `0`, allow submit (no-op on backend — backend treats 0 as no consumption).

The from-scale tab validates `grossWeightG > emptySpoolWeight` if `emptySpoolWeight` is known on the spool; otherwise shows tooltip "Empty spool weight not set — backend will reject if invalid" and lets the request through (server enforces).

**Why:** Inline client-side validation catches obvious mistakes before a round-trip. The backend's 422 is still the source of truth, but client checks save a network call for the common case of accidental negative entries. Showing the specific error message ("Choose one of: weight or length") matches success criterion 2 verbatim.

**Do not** rely solely on backend 422 + error parsing — the sheet should prevent the obvious mistakes itself.

---

## Decision 4 — Optimistic-concurrency 409: inline retry button on sheet, single retry

**Decision:** Both `/use` and `/measure` can return HTTP 409 on optimistic-concurrency retry exhaustion. When the repository method throws the project's standard `PrintingApiException` with status 409:

1. The sheet displays an inline error message: `"Spool was modified by another operation. Retry?"` with a **Retry** button next to the message.
2. Pressing Retry refetches the spool (via `printingSpoolDetailControllerProvider`'s `refresh()`), re-derives the delta from the latest spool state, and resubmits.
3. After **one** failed retry, the Retry button is replaced with a plain error message and a `Close` button — no infinite retry loop. The user must close the sheet and re-open it to retry again.

**Repository contract:** Repository methods `useSpool` and `measureSpool` propagate the raw exception (status code + body) to the caller. The sheet (or a thin helper widget) inspects status 409 and shows the retry UI. No repository-level retry logic — that would mask transient 409s.

**Why:** 409 is rare in practice (only fires after 3-retry exhaustion on the server) but a real possibility under concurrent edits. A retry button gives the user a path forward without forcing them to re-enter values, while the one-shot cap prevents infinite loops. Surfacing it inline (not as a SnackBar) keeps the user in the sheet context where the action started.

**Do not** auto-retry silently — concurrency conflicts should be visible to the user. Do not retry more than once — repeated 409 indicates a deeper problem the user should notice.

---

## Decision 5 — adjustSpoolWeight: marked internal, kept for back-compat

**Decision:** `PrintingRepository.adjustSpoolWeight` stays in the repository but is renamed to `adjustSpoolWeightLegacy` (or annotated `// internal: routes to /adjust-weight PATCH, see useSpool for new path`). The existing `printingSpoolDetailController.dart` callsite (line 153) is updated to:

- If the new weight equals the current weight → no-op (just refresh, no PATCH).
- If the new weight is different → call `useSpool(id, SpoolUseRequest(useWeightG: delta))` where `delta = newWeight − currentWeight`.

If `delta < 0` (i.e., the user is "restoring" weight), `useSpool` will receive a positive value (since `/use` is consumption-only — passing negative is invalid). The controller converts: `delta = max(newWeight − currentWeight, 0)` and surfaces an inline error if `delta < 0` (restoration isn't supported by `/use`; backend would 422).

**Why:** The existing `adjustSpoolWeight` callsite is the only legacy caller. Routing it through `/use` collapses two code paths into one (success criterion 9). Renaming/annotating preserves the PATCH endpoint surface for any other future callers without making it the default.

**Do not** remove `adjustSpoolWeightLegacy` outright — keep it for any code path that needs the legacy absolute-setpoint semantics. The success criterion 9 wording is "marked internal — calls /use with computed delta", which is what this implementation does.

---

## Decision 6 — firstUsedAt / lastUsedAt: render on spool detail, no formatting widgets needed

**Decision:** Add `DateTime? firstUsedAt` and `DateTime? lastUsedAt` fields to `SpoolOut` in `printing_models.dart`, following the same pattern as the existing `lastUsedAt` field (already present, will be re-confirmed — actually checking, lastUsedAt is already on SpoolOut at line 397; firstUsedAt is new).

**Display:** In `PrintingSpoolDetailScreen`, in the existing metadata section, add a row for each timestamp:

- If both null → omit the row entirely.
- If only `lastUsedAt` is set → show "First used: not yet" + "Last used: <formatted>".
- If `firstUsedAt` is set → show "First used: <formatted>" + "Last used: <formatted>" (or "Last used: just now" if same timestamp).

Formatting: reuse the existing `DateFormat.yMMMd().add_Hm()` pattern used elsewhere in the printing module. No new widget needed — a `Text` widget with the formatted date is sufficient.

**Why:** The fields already exist on `SpoolOut` for `lastUsedAt`; adding `firstUsedAt` is a model-only change. The display is a one-liner in the existing detail screen's metadata block. No new widget or pattern needed.

---

## Scope boundaries for Phase 150

**In scope:**
- New repository methods (`useSpool`, `measureSpool`)
- New DTOs (`SpoolUseRequest`, `SpoolMeasureRequest`)
- New fields on `SpoolOut` (`firstUsedAt`)
- Refactored `PrintingWeightAdjustSheet` (3 tabs, advanced-delta removed)
- Refactored `printingSpoolDetailController` (routes legacy adjust-weight through `/use`)
- Display `firstUsedAt`/`lastUsedAt` on `PrintingSpoolDetailScreen`
- Inline error + retry UI for 409
- New localization keys (~10 keys)
- Repository mock tests for `/use` (weight + length paths), `/measure`, 409 retry

**Out of scope:**
- Auto-archive on empty (Phase 151)
- Settings UI for `autoArchiveEmpty` (Phase 151)
- External catalog browse/import (Phase 152)
- Label presets CRUD (Phase 153)
- WS events (Phase 154)
- SpoolmanDB sync (Phase 155)

---

## Canonical References

- `~/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § Phase 20 — full request/response shapes, validation rules, 409 retry semantics, length conversion math (client does not implement; server does)
- `.planning/phases/hoomi_app-150-atomic-consumption-primitive-b/` — phase directory (this file lives here)
- `.planning/ROADMAP.md` Phase 150 success criteria — authoritative acceptance checklist

## Existing Code Insights

### Reusable Assets
- `PrintingRepository._guard(...)` helper — wraps Dio calls with error normalization; reuse for new repo methods
- `PrintingApiPaths` constants class — add `spoolUse(id)` and `spoolMeasure(id)` constants here
- `PrintingApiException` (project-standard) — already carries status + body for 409 inspection
- `_doubleFromJson` / `_doubleToJson` helpers in `printing_models.dart` — reuse for new DTO double fields
- `_nullableDateTimeFromJson` / `apiDateTimeOrNull` — already used for `lastUsedAt`; reuse for `firstUsedAt`

### Established Patterns
- Freezed + json_serializable with explicit `@JsonKey(name: 'snake_case')` for non-Dart-conventional wire field names — same pattern for `useWeightG`, `useLengthMm`, `grossWeightG`
- `StateNotifier` + `StateNotifierProvider.autoDispose` for controllers (printing_spool_detail_controller is the model)
- Repository methods return `Future<T>`, throw on error, no silent fallbacks
- Locale keys use `printing*` prefix with camelCase suffix

### Integration Points
- `lib/features/printing/data/printing_repository.dart` — add `useSpool` and `measureSpool` after `adjustSpoolWeight` (line 277)
- `lib/features/printing/data/printing_spool_detail_controller.dart` — refactor line 153 callsite; add `useSpool`/`measureSpool` state methods
- `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart` — full rebuild for 3 tabs
- `lib/features/printing/ui/printing_spool_detail_screen.dart` — add `firstUsedAt`/`lastUsedAt` rows in metadata section
- `lib/features/printing/models/printing_models.dart` — add `SpoolUseRequest`, `SpoolMeasureRequest`, add `firstUsedAt` to `SpoolOut`
- `lib/core/api/printing_api_paths.dart` — add `spoolUse(id)`, `spoolMeasure(id)`
- `lib/l10n/app_en.arb` / `app_ar.arb` / `app_de.arb` — add new keys (~10)

## Deferred Ideas

None — discussion stayed within phase scope.

---

*Phase: 150-Atomic Consumption Primitive (B)*
*Context gathered: 2026-07-21*
