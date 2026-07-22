# Phase 149 — Filament/Manufacturer Metadata: Implementation Context

> Self-discuss output. Records gray-area decisions made before planning begins.
> Downstream planning and implementation agents must follow these decisions.

---

## Decision 1 — Enum representation: typed Dart enums (not raw strings)

**Decision:** Introduce three new Dart enums in `printing_models.dart`:

```dart
enum MultiColorDirection {
  @JsonValue('coaxial') coaxial,
  @JsonValue('longitudinal') longitudinal,
}

enum Finish {
  @JsonValue('matte') matte,
  @JsonValue('glossy') glossy,
}

enum Pattern {
  @JsonValue('marble') marble,
  @JsonValue('sparkle') sparkle,
}
```

Add `@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)` to all three nullable enum fields on `FilamentOut`, `FilamentCreate`, and `FilamentUpdate`. This decodes unknown future backend values as `null` rather than throwing a runtime exception.

**Why:** These enums are stable (2 values each, lowercase contract fixed in Phase 19). Typed enums give exhaustive switch coverage in UI label maps, IDE completion on form fields, and prevent accidental invalid strings reaching the wire. The `unknownEnumValue` guard maintains forward compatibility.

**Do not** keep as `String?` — raw strings add no safety and require duplicate validation everywhere a label is needed.

---

## Decision 2 — externalId normalization: form layer, not repository

**Decision:** `externalId` normalization (trim whitespace, blank→null, enforce ≤255 chars) happens in the form widget's submit handler before constructing the DTO. The repository receives already-normalized values and sends them verbatim.

```dart
// In FilamentFormDialog._submit():
final rawId = _externalIdController.text;
final externalId = rawId.trim().isEmpty ? null : rawId.trim();
if (externalId != null && externalId.length > 255) {
  // show inline validation error, do not submit
}
```

**Why:** Client-side normalization gives immediate form feedback without a server round-trip. Consistent with how other trimmed fields are handled in existing forms (e.g., comment fields). The server's normalization remains the authoritative safety net but should not be the first line of UX.

**Scope:** Apply the same pattern in `ManufacturerFormDialog` for Manufacturer `externalId`.

---

## Decision 3 — ManufacturerUpdate / FilamentUpdate: plain `String? externalId` (no triple-state)

**Decision:** Add `String? externalId` directly to `FilamentCreate`, `FilamentUpdate`, `ManufacturerCreate`, and `ManufacturerUpdate`. No `clearExternalId` boolean flag.

**Why:** These endpoints use PUT with full-replacement semantics. Every field is sent on every update. `null` on the wire unambiguously means "clear" — there is no "omit to preserve" semantic in PUT. Triple-state is only needed for PATCH endpoints where omission and clearing are different operations. Adding a redundant `clearExternalId` flag would be dead weight here.

**Note:** `ManufacturerUpdate` already has `clearEmptySpoolWeight` for its PATCH-like triple-state fields. `externalId` is simpler — do NOT follow that pattern for it.

---

## Decision 4 — multiColorDirection UI: auto-reset when colors drop below 2

**Decision:** In `FilamentFormDialog`, whenever the colors list changes, check `colors.length`. If `colors.length < 2`, immediately reset `multiColorDirection` to `null` in local form state.

```dart
void _onColorsChanged(List<String> newColors) {
  setState(() {
    _colors = newColors;
    if (newColors.length < 2) _multiColorDirection = null;
  });
}
```

The segmented control renders with `enabled: _colors.length >= 2`. When disabled, show a `Tooltip` with the localization key `printingMultiColorDirectionRequiresTwoColors`.

**Why:** Leaving a disabled-but-selected control is confusing and leads to a backend 422 on submit. Auto-clear gives immediate correct visual state. The tooltip explains the constraint. The server enforces the same rule — client reset is a UX improvement only.

---

## Decision 5 — FilamentOut.manufacturer: keep existing `ManufacturerOut?` nullable — no decoder changes

**Decision:** Leave `ManufacturerOut? manufacturer` in `FilamentOut` exactly as it is. Do not change nullability or add custom decoder logic.

**Why:** Freezed + json_serializable already handles both cases the backend can produce:
- `"manufacturer": { ... }` → decodes as `ManufacturerOut`
- `"manufacturer": null` → decodes as Dart `null`
- Key absent (old backend, defensive) → Freezed defaults to `null` for nullable field

Forcing non-nullable (`ManufacturerOut manufacturer`) would break responses from pre-v1.3 backends where the key was omitted. The Phase 19 contract says "key always present" — that is a forward guarantee, not a guarantee about cached/old responses. Keep the nullable guard.

**What does change:** `ManufacturerOut` gains `String? externalId` (Decision 3). When `FilamentOut` embeds a `ManufacturerOut`, the embedded object will now carry `externalId` — no structural change needed in `FilamentOut` itself.

---

## Scope boundaries for Phase 149

- **In scope:** `FilamentOut`, `FilamentCreate`, `FilamentUpdate`, `ManufacturerOut`, `ManufacturerCreate`, `ManufacturerUpdate` model changes; three new enums; `FilamentFormDialog` field additions + multiColorDirection validation; `ManufacturerFormDialog` externalId field; ARB keys; widget tests.
- **Out of scope:** External catalog sync/import (Phase 152/D, Phase 155/G). Phase 149 adds the reference fields only — no catalog UI, no browse screen, no bulk import.
- **LOC-01 ownership:** Phase 149 verifies `GET /locations` exists and is reachable. Phase 154 (F) consumes it in the spool create form. Do not add the spool-form location picker in Phase 149.

---

## Localization key plan (~18 keys)

```
printingMultiColorDirection          — section label
printingMultiColorDirectionCoaxial   — chip label
printingMultiColorDirectionLongitudinal — chip label
printingMultiColorDirectionRequiresTwoColors — tooltip/error
printingFinish                       — section label
printingFinishMatte                  — chip label
printingFinishGlossy                 — chip label
printingPattern                      — section label
printingPatternMarble                — chip label
printingPatternSparkle               — chip label
printingExternalId                   — field label
printingExternalIdHint               — placeholder
printingExternalIdTooLong            — validation error (>255 chars)
printingExternalIdDuplicate          — 422 inline error
printingTranslucent                  — field label / toggle
printingGlow                         — field label / toggle
printingManufacturerExternalId       — manufacturer form label
printingManufacturerExternalIdDuplicate — 422 inline error
```

Add all 18 to `app_en.arb`, `app_ar.arb`, `app_de.arb`.

---

*Written: 2026-07-21. Phase 149 planning agent should read this before producing plans.*
