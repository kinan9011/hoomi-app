# RESEARCH.md — Phase 149 (A): Filament/Manufacturer Metadata

**Phase:** 149 — Filament/Manufacturer Metadata (v1.3 Phase 19)
**Researcher:** GSD Phase Researcher
**Date:** 2026-07-21
**Confidence tags:** HIGH = verified in codebase this session | MEDIUM = verified partially | LOW = assumed

---

## 1. Source of Truth Read

Backend contract: `~/Other/Develope/Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § Phase 19 [VERIFIED: file read]

Key deltas from contract:
- Filament gains 6 nullable fields: `multiColorDirection?`, `finish?`, `pattern?`, `translucent?`, `glow?`, `externalId?` [VERIFIED: contract §Phase 19]
- Manufacturer gains 1 nullable field: `externalId?` [VERIFIED: contract §Phase 19]
- Three new enums: `MultiColorDirection` (`coaxial`/`longitudinal`), `Finish` (`matte`/`glossy`), `Pattern` (`marble`/`sparkle`) [VERIFIED: contract §Phase 19]
- `translucent` and `glow` are **tri-state** (`null`/`false`/`true`) — `false` is meaningful, not "unset" [VERIFIED: contract §Phase 19]
- PUT remains full-replacement — sending `null` or omitting clears stored value [VERIFIED: contract §Phase 19]
- `manufacturer` key always present on Filament responses (object or `null`, never omitted) [VERIFIED: contract §Phase 19]

---

## 2. Current Model State

**File:** `lib/features/printing/models/printing_models.dart` [VERIFIED: file read]

### What already exists

| Model | Status |
|-------|--------|
| `FilamentOut` | Missing all 6 new fields |
| `FilamentCreate` | Missing all 6 new fields |
| `FilamentUpdate` | Missing all 6 new fields |
| `ManufacturerOut` | Missing `externalId` |
| `ManufacturerCreate` | Missing `externalId` |
| `ManufacturerUpdate` | Missing `externalId` + `clearExternalId` |

`FilamentOut` already has `ManufacturerOut? manufacturer` — the embedded manufacturer field is present but `ManufacturerOut` lacks `externalId`. [VERIFIED: file read]

### Triple-state pattern precedent

`ManufacturerUpdate` already uses the `clearEmptySpoolWeight: bool` + `emptySpoolWeight: double?` triple-state pattern, enforced by `manufacturerUpdateToJson()`. [VERIFIED: file read]

**`externalId` for `ManufacturerUpdate` needs the same triple-state**: when a user removes an existing `externalId`, the wire must emit explicit `null` — not omit the key. Add `clearExternalId: bool` and update `manufacturerUpdateToJson`. [VERIFIED: pattern analysis]

### `FilamentCreate`/`FilamentUpdate` new String? fields

Currently `FilamentUpdate.manufacturerId: String?` is included in the auto-generated `toJson()` without `@JsonKey(includeIfNull: false)`, so null serializes as JSON `null`. The new `String?` fields (`multiColorDirection`, `finish`, `pattern`, `externalId`) follow this same pattern — no special serializer needed. [VERIFIED: file read]

The enum fields on the wire are plain strings (e.g., `"matte"`), so they should be typed as `String?` in Create/Update models (simpler, avoids a Freezed enum codec for write DTOs). [VERIFIED: contract §Phase 19]

**Alternative:** Use Dart enums with `@JsonEnum` in all models. This is cleaner but adds complexity; the planner should decide.

---

## 3. Critical Pitfall: `translucent` and `glow` Tri-State

`bool?` fields must NOT have `@Default(false)` — that would make `false` and `null` indistinguishable on the wire. [VERIFIED: contract §Phase 19 + Freezed behavior analysis]

**Correct:**
```dart
bool? translucent,
bool? glow,
```

**Wrong (destroys tri-state):**
```dart
@Default(false) bool translucent,  // ← NEVER DO THIS for these fields
```

Verify that the generated `.g.dart` serializes `null` as JSON `null` and `false` as JSON `false`. Run `flutter test test/features/printing/models/printing_models_filament_test.dart` after adding these fields to catch regressions. [ASSUMED — standard Freezed/json_serializable behavior]

---

## 4. Enum Dart Implementation Options

Three options for the new enums (`MultiColorDirection`, `Finish`, `Pattern`):

**Option A — Dart enum with `@JsonValue` (recommended):**
```dart
enum MultiColorDirection {
  @JsonValue('coaxial') coaxial,
  @JsonValue('longitudinal') longitudinal,
}
```
Used in `FilamentOut.fromJson` automatically. Clean, type-safe. Requires `@JsonEnum` or per-value `@JsonValue` annotations.

**Option B — Dart enum with `@JsonEnum(fieldRename: FieldRename.none)` (simpler):**
Works if enum case names exactly match wire strings (they do for all three enums — `coaxial`, `longitudinal`, `matte`, `glossy`, `marble`, `sparkle` are all valid Dart identifiers).

**Option C — Typed as `String?` everywhere (least safe, most pragmatic):**
No enum definition. Create/Update models stay `String?`. `FilamentOut` stays `String?`. UI code reads the string directly. No codec needed.

**Recommendation for planner:** Option B for `FilamentOut` (display safety), Option C for `FilamentCreate`/`FilamentUpdate` (avoids codec on write path). The phase criteria says "Three new enums registered in `printing_models.dart`" (SC-4), so the planner must include full enum definitions. [ASSUMED — implementation strategy]

---

## 5. Existing API Paths — No New Paths Needed

`printing_api_paths.dart` already has `materials`, `material(id)`, `manufacturers`, `manufacturer(id)`. Phase A adds no new endpoints. [VERIFIED: file read]

---

## 6. UI Form Additions

### `PrintingFilamentFormDialog` [VERIFIED: file read]

Current structure: Basics → Color → Filament temps / Resin → Costs/Misc → Notes.

**New section "Metadata" (after Basics or Color):**

| Field | Widget | Condition |
|-------|--------|-----------|
| `multiColorDirection` | `SegmentedButton<String?>` with `coaxial`/`longitudinal` options + null reset | Enabled only when `_colors.length >= 2`; disabled with tooltip "Requires ≥ 2 colors" otherwise |
| `finish` | `SegmentedButton<String?>` with `matte`/`glossy` + null reset | Always enabled |
| `pattern` | `SegmentedButton<String?>` with `marble`/`sparkle` + null reset | Always enabled |
| `translucent` | Tri-state `ToggleButtons` or `DropdownButton` for null/false/true | Always enabled |
| `glow` | Same as `translucent` | Always enabled |
| `externalId` | `TextFormField` with client-side validator (trim, blank→null, maxLength 255) | Always enabled |

**`SegmentedButton` already used in the form** (type selector: filament/resin). The pattern is established — use it for `multiColorDirection`, `finish`, `pattern`. [VERIFIED: file read]

**Tri-state for `translucent`/`glow`:** No existing tri-state widget in this codebase. Options:
- `DropdownButtonFormField<bool?>` with items: `[null → "Not specified", false → "No", true → "Yes"]`
- Custom `ToggleButtons` with 3 states

**`_doSubmit`:** The new fields must be included in both `FilamentCreate(...)` and `FilamentUpdate(...)` constructors in `_doSubmit`. `multiColorDirection` in the Update must be sent as-is (null clears it server-side). [VERIFIED: contract §Phase 19 PUT semantics]

### `PrintingManufacturerFormDialog` [VERIFIED: file read]

Current structure: Name → Comment → Empty spool weight.

**Add:** `externalId` text field with validator (trim, blank→null, maxLength 255).

**Triple-state in submit for ManufacturerUpdate:** Mirror the `clearEmptySpoolWeight` pattern:
```dart
clearExternalId: hadExternalId && externalId == null,
```

---

## 7. `externalId` Normalization Rules

From contract §Phase 19 [VERIFIED]:
- Trim leading/trailing whitespace before sending
- If trimmed result is empty → send `null` (not empty string)
- Validate max 255 chars client-side — show inline error if exceeded
- 422 on server for duplicates within group → surface as inline field-level error

**Current error handling gap:** `PrintingFilamentFormDialog._doSubmit` catches all exceptions and shows a generic snackbar. Phase A requires **inline field-level errors** for 422 responses. The planner must decide whether to:
1. Parse the 422 response body and set an inline error on the `externalId` field (recommended)
2. Show a snackbar with the server error message (simpler, already done elsewhere)

The `ApiErrorMapper` maps `DioException` to `AppException`. Check `app_exception.dart` for the 422 error shape. [ASSUMED — need to verify 422 error body shape]

---

## 8. `manufacturer` Embedded Object

`FilamentOut.manufacturer: ManufacturerOut?` already exists. [VERIFIED: file read]

Once `ManufacturerOut` gains `externalId?`, the embedded manufacturer on `FilamentOut` responses will automatically include it since the same `ManufacturerOut.fromJson` is used for both standalone GET and embedded deserialization. No structural change needed — just add the field to `ManufacturerOut`. [VERIFIED: code analysis]

The backend always emits `"manufacturer": null` when no manufacturer is linked (never omits the key). The Dart decoder handles both — `ManufacturerOut?` deserializes `null` JSON as `null`. No extra tolerance needed. [VERIFIED: contract §Phase 19 + Freezed behavior]

---

## 9. Localization Keys Needed (~18)

Current printing ARB keys do NOT include any metadata fields. [VERIFIED: file read]

New keys needed in `app_en.arb`, `app_ar.arb`, `app_de.arb`:

```
printingMultiColorDirection          — "Multi-Color Direction"
printingMultiColorDirectionCoaxial   — "Coaxial"
printingMultiColorDirectionLong      — "Longitudinal"
printingMultiColorDirectionTooltip   — "Requires ≥ 2 colors"
printingFinish                       — "Finish"
printingFinishMatte                  — "Matte"
printingFinishGlossy                 — "Glossy"
printingPattern                      — "Pattern"
printingPatternMarble                — "Marble"
printingPatternSparkle               — "Sparkle"
printingTranslucent                  — "Translucent"
printingGlow                         — "Glow"
printingExternalId                   — "External ID"
printingExternalIdHint               — "Catalog reference (optional)"
printingExternalIdTooLong            — "Max 255 characters"
printingExternalIdDuplicate          — "Already used in this group"
printingMetadataSection              — "Metadata"
printingTriStateNotSet               — "Not specified"
```

That's 18 keys. Arabic and German translations may be stubs initially.

---

## 10. Code Generation Requirement

After modifying `printing_models.dart`:
1. Run `flutter pub run build_runner build` to regenerate `printing_models.freezed.dart` and `printing_models.g.dart`
2. Also regenerates localizations after ARB edits
3. Watch mode is available: `flutter pub run build_runner watch`

**Risk:** If the generator fails (e.g., conflicting annotations), all downstream `.g.dart` consumers break. Test generation before committing. [ASSUMED — standard build_runner risk]

---

## 11. Existing Tests

Test files relevant to Phase A [VERIFIED: test directory glob]:

| File | Coverage | Phase A impact |
|------|----------|----------------|
| `test/features/printing/models/printing_models_filament_test.dart` | Round-trip JSON for FilamentCreate/Update/Out | Extend with 6 new fields + enum encoding + tri-state bool |
| `test/features/printing/models/printing_models_manufacturer_test.dart` | Round-trip JSON for Manufacturer models | Extend with externalId + clearExternalId triple-state |
| `test/features/printing/ui/printing_filament_form_dialog_test.dart` | UI submission + validation | Extend with multiColorDirection enable/disable logic + externalId validation |
| `test/features/printing/ui/printing_manufacturers_screen_test.dart` | Manufacturer screen | Light extension for externalId field presence |
| `test/features/printing/data/printing_repository_filaments_test.dart` | Repository filament methods | Verify new fields pass through (no repo method changes needed) |

New tests to add:
- `MultiColorDirection` disabled when `colors.length < 2`, enabled when `≥ 2` (widget test)
- `externalId` blank→null normalization (unit test)
- `externalId` max-length validation (unit test)
- `translucent`/`glow` tri-state round-trip: null/false/true all serialize distinctly (model test)
- `manufacturerUpdateToJson` includes `clearExternalId: true` when user removes existing externalId (unit test)

---

## 12. `flutter analyze` Baseline

Current baseline: **166 info/warnings** (from STATE.md). New code must not add new errors.

Key lint risks for Phase A:
- Using `@Default` on `bool?` fields (wrong — see §3)
- Unguarded `String` enum values on wire (no issue if typed as `String?`)
- Missing `const` constructors on new segmented button segments
- Unused imports from Freezed-generated files

---

## 13. Dependency Chain

Phase A has **no dependencies** — it is the first v7.8 phase. [VERIFIED: ROADMAP.md]

Phase B (Atomic Consumption) depends on Phase A because it needs `density`/`diameter` from the new metadata fields for length→weight conversion.

---

## 14. Out-of-Scope Risks

| Risk | Status |
|------|--------|
| External catalog sync (Phase D/G) | Out of scope — only `externalId` field, no sync UI |
| `multiColorDirection` backend 422 cross-field | Backend-enforced; client shows tooltip as guard, but cannot prevent 422 |
| Import/export of new fields in backup | Backend already handles (contract §Phase 19) — Flutter only reads/writes the fields |

---

## 15. Planner Recommendations

1. **Add fields to all three model tiers** (Create, Update, Out) in one commit — partial updates break code generation.
2. **Use `bool?` without `@Default`** for `translucent` and `glow` — document this decision explicitly in the plan.
3. **Add `clearExternalId` to `ManufacturerUpdate` + update `manufacturerUpdateToJson`** — mirrors `clearEmptySpoolWeight` pattern exactly.
4. **For FilamentCreate/Update new String fields** — no custom serializer needed; Freezed includes null values by default.
5. **`multiColorDirection` disabled state**: wire it to `_colors.length >= 2` in `setState` — when colors drop below 2, reset `_multiColorDirection = null` to avoid sending a value the backend will reject.
6. **422 error handling**: implement inline error display on `externalId` field at minimum; the generic snackbar is acceptable for other 422 causes in Phase A (per-field 422 parsing is complex — scope carefully).
7. **Plan for ~3 new model tests, ~2 UI tests** beyond the existing suite to satisfy SC-9.
8. **Don't forget to add all 6 fields to `FilamentUpdate._doSubmit`** — the form currently builds `FilamentUpdate(...)` from all controller fields; new fields must be threaded through.
