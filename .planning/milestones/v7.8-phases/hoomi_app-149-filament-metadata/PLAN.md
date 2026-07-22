# PLAN.md — Phase 149: Filament/Manufacturer Metadata (v1.3 Phase 19)

**Phase:** 149 (A) — Filament/Manufacturer Metadata
**Milestone:** v7.8 Printing v1.3 Frontend
**Created:** 2026-07-21
**Status:** Ready for execution

---

## Locked Decisions (NON-NEGOTIABLE — from CONTEXT.md)

1. **Enum representation:** Typed Dart enums with `@JsonValue` annotations + `@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)` on all nullable enum fields. NOT `String?`.
2. **externalId normalization:** In the form submit handler (trim, blank→null, ≤255 chars). Repository receives already-normalized values.
3. **ManufacturerUpdate externalId:** Plain `String? externalId` — NO `clearExternalId` flag. PUT is full-replacement; `null` on wire means clear. Include `externalId` unconditionally in `manufacturerUpdateToJson` output: `json['externalId'] = u.externalId;`
4. **multiColorDirection auto-reset:** When `_colors.length < 2`, immediately set `_multiColorDirection = null` in `setState`.
5. **FilamentOut.manufacturer:** Keep `ManufacturerOut? manufacturer` as-is (nullable). No decoder changes needed.

---

## Dependency Graph

```
Plan 1 (Wave 1) ──┬── Task 1.1: Models (printing_models.dart)
                  └── Task 1.2: Localization (18 ARB keys)
                        │
                        ▼
Plan 2 (Wave 2) ──── Task 2.1: build_runner + FilamentFormDialog + ManufacturerFormDialog
                        │
                        ▼
Plan 3 (Wave 3) ──┬── Task 3.1: Model tests
                  └── Task 3.2: UI widget tests
                        │
                        ▼
                     Task 3.3: flutter analyze (gate)
```

Plans 1 tasks run in parallel. Plan 2 runs after Plan 1 completes. Plan 3 runs after Plan 2 completes.

---

## Plan 1 — Models + Localization (parallel)

### Task 1.1 — Extend `printing_models.dart`

**File:** `lib/features/printing/models/printing_models.dart`

**You are adding fields and enums to existing @freezed classes. Do not change unrelated fields.**

#### Step 1: Add three new enums (insert near top of file, before `FilamentOut`)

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

#### Step 2: Extend `FilamentOut` — add 6 nullable fields after `extraFields`

```dart
@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
MultiColorDirection? multiColorDirection,
@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
Finish? finish,
@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
Pattern? pattern,
bool? translucent,   // ← NO @Default — must preserve tri-state (null/false/true)
bool? glow,          // ← NO @Default — must preserve tri-state (null/false/true)
String? externalId,
```

**Critical:** `translucent` and `glow` must be `bool?` with NO `@Default(false)`. Adding `@Default` destroys tri-state and makes null and false indistinguishable on the wire.

#### Step 3: Extend `FilamentCreate` — same 6 nullable fields (same annotations)

Add after `extraFields`:
```dart
@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
MultiColorDirection? multiColorDirection,
@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
Finish? finish,
@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)
Pattern? pattern,
bool? translucent,
bool? glow,
String? externalId,
```

#### Step 4: Extend `FilamentUpdate` — same 6 nullable fields (same annotations)

Add after the last existing nullable field (following the pattern of other nullable fields in FilamentUpdate).

#### Step 5: Extend `ManufacturerOut` — add `externalId`

Add after `emptySpoolWeight`:
```dart
String? externalId,
```

#### Step 6: Extend `ManufacturerCreate` — add `externalId`

Add after `emptySpoolWeight`:
```dart
String? externalId,
```

#### Step 7: Extend `ManufacturerUpdate` — add `externalId` (plain, no triple-state)

Add `String? externalId` after `clearEmptySpoolWeight` in the factory:
```dart
String? externalId,
```

Update `manufacturerUpdateToJson` — add unconditional emit at the end (null means "clear"):
```dart
json['externalId'] = u.externalId;
```

This must be added to `manufacturerUpdateToJson`, NOT auto-serialized by Freezed. The function already manually builds the map; add this line alongside the other explicit assignments.

**Done condition:** File compiles without errors after `flutter pub run build_runner build`. All 6 model classes have the new fields. `manufacturerUpdateToJson` emits `externalId` unconditionally.

---

### Task 1.2 — Add 18 ARB localization keys

**Files:** `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`, `lib/l10n/app_de.arb`

Add these keys to all three ARB files. English values are authoritative. Arabic and German may be stub translations (same as English) if translations are not available.

Add the following block near other `printing*` metadata keys (after the last `printingBackup*` key is fine):

**app_en.arb additions:**
```json
"printingMetadataSection": "Metadata",
"printingMultiColorDirection": "Multi-Color Direction",
"printingMultiColorDirectionCoaxial": "Coaxial",
"printingMultiColorDirectionLongitudinal": "Longitudinal",
"printingMultiColorDirectionTooltip": "Requires ≥ 2 colors",
"printingFinish": "Finish",
"printingFinishMatte": "Matte",
"printingFinishGlossy": "Glossy",
"printingPattern": "Pattern",
"printingPatternMarble": "Marble",
"printingPatternSparkle": "Sparkle",
"printingTranslucent": "Translucent",
"printingGlow": "Glow",
"printingTriStateNotSet": "Not specified",
"printingExternalId": "External ID",
"printingExternalIdHint": "Catalog reference (optional)",
"printingExternalIdTooLong": "Max 255 characters",
"printingExternalIdDuplicate": "Already used in this group"
```

**app_ar.arb additions** (Arabic stubs — use English values until translated):
```json
"printingMetadataSection": "Metadata",
"printingMultiColorDirection": "Multi-Color Direction",
"printingMultiColorDirectionCoaxial": "Coaxial",
"printingMultiColorDirectionLongitudinal": "Longitudinal",
"printingMultiColorDirectionTooltip": "Requires ≥ 2 colors",
"printingFinish": "Finish",
"printingFinishMatte": "Matte",
"printingFinishGlossy": "Glossy",
"printingPattern": "Pattern",
"printingPatternMarble": "Marble",
"printingPatternSparkle": "Sparkle",
"printingTranslucent": "Translucent",
"printingGlow": "Glow",
"printingTriStateNotSet": "Not specified",
"printingExternalId": "External ID",
"printingExternalIdHint": "Catalog reference (optional)",
"printingExternalIdTooLong": "Max 255 characters",
"printingExternalIdDuplicate": "Already used in this group"
```

**app_de.arb additions** (German stubs):
```json
"printingMetadataSection": "Metadaten",
"printingMultiColorDirection": "Mehrfarb-Richtung",
"printingMultiColorDirectionCoaxial": "Koaxial",
"printingMultiColorDirectionLongitudinal": "Längsachse",
"printingMultiColorDirectionTooltip": "Benötigt ≥ 2 Farben",
"printingFinish": "Oberfläche",
"printingFinishMatte": "Matt",
"printingFinishGlossy": "Glänzend",
"printingPattern": "Muster",
"printingPatternMarble": "Marmor",
"printingPatternSparkle": "Glitzer",
"printingTranslucent": "Transluzent",
"printingGlow": "Leuchtend",
"printingTriStateNotSet": "Nicht angegeben",
"printingExternalId": "Externe ID",
"printingExternalIdHint": "Katalogreferenz (optional)",
"printingExternalIdTooLong": "Max. 255 Zeichen",
"printingExternalIdDuplicate": "Bereits in dieser Gruppe verwendet"
```

**Done condition:** All 18 keys present in all three ARB files. JSON is valid (no trailing commas). Keys follow the existing `printing*` alphabetical grouping.

---

## Plan 2 — Code Generation + UI Forms (sequential after Plan 1)

### Task 2.1 — Run build_runner and update UI forms

#### Step 1: Run code generation

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Verify: No errors. Check that `printing_models.freezed.dart` and `printing_models.g.dart` regenerated successfully. Check that AppLocalizations now includes all 18 new printing keys.

If there are errors, fix them before proceeding with UI changes.

#### Step 2: Update `PrintingFilamentFormDialog`

**File:** `lib/features/printing/ui/printing_filament_form_dialog.dart`

**2a. Add state variables** (in the `_PrintingFilamentFormDialogState` class body, alongside existing `_type`, `_colors`, etc.):

```dart
MultiColorDirection? _multiColorDirection;
Finish? _finish;
Pattern? _pattern;
bool? _translucent;
bool? _glow;
final TextEditingController _externalIdController = TextEditingController();
String? _externalIdError;
```

**2b. Initialize from `widget.existing`** (in `initState`, alongside existing field initialization):

```dart
_multiColorDirection = widget.existing?.multiColorDirection;
_finish = widget.existing?.finish;
_pattern = widget.existing?.pattern;
_translucent = widget.existing?.translucent;
_glow = widget.existing?.glow;
_externalIdController.text = widget.existing?.externalId ?? '';
```

**2c. Dispose** — add `_externalIdController.dispose();` in `dispose()`.

**2d. Colors change handler** — find where `_colors` is updated in `setState` (the color picker callback). Add the auto-reset logic:

```dart
void _onColorsChanged(List<String> newColors) {
  setState(() {
    _colors = newColors;
    if (newColors.length < 2) _multiColorDirection = null;
  });
}
```

Replace the existing inline `setState(() => _colors = ...)` with a call to `_onColorsChanged(...)`.

**2e. Add "Metadata" section** — insert a new form section between the Color section and the Filament temps / Resin section. Pattern follows existing sections (Padding + Column with section heading + fields):

```dart
// ── Metadata section ─────────────────────────────────────────────────────
Padding(
  padding: const EdgeInsets.symmetric(vertical: 8),
  child: Text(
    l10n.printingMetadataSection,
    style: Theme.of(context).textTheme.labelLarge,
  ),
),

// multiColorDirection — disabled when colors < 2
Tooltip(
  message: _colors.length < 2 ? l10n.printingMultiColorDirectionTooltip : '',
  child: IgnorePointer(
    ignoring: _colors.length < 2,
    child: Opacity(
      opacity: _colors.length < 2 ? 0.5 : 1.0,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.printingMultiColorDirection,
              style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 4),
          SegmentedButton<MultiColorDirection?>(
            segments: [
              ButtonSegment(
                value: MultiColorDirection.coaxial,
                label: Text(l10n.printingMultiColorDirectionCoaxial),
              ),
              ButtonSegment(
                value: MultiColorDirection.longitudinal,
                label: Text(l10n.printingMultiColorDirectionLongitudinal),
              ),
            ],
            selected: {_multiColorDirection},
            emptySelectionAllowed: true,
            onSelectionChanged: (s) => setState(() =>
                _multiColorDirection = s.isEmpty ? null : s.first),
          ),
        ],
      ),
    ),
  ),
),

const SizedBox(height: 12),

// finish
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(l10n.printingFinish,
        style: Theme.of(context).textTheme.bodyMedium),
    const SizedBox(height: 4),
    SegmentedButton<Finish?>(
      segments: [
        ButtonSegment(
          value: Finish.matte,
          label: Text(l10n.printingFinishMatte),
        ),
        ButtonSegment(
          value: Finish.glossy,
          label: Text(l10n.printingFinishGlossy),
        ),
      ],
      selected: {_finish},
      emptySelectionAllowed: true,
      onSelectionChanged: (s) =>
          setState(() => _finish = s.isEmpty ? null : s.first),
    ),
  ],
),

const SizedBox(height: 12),

// pattern
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(l10n.printingPattern,
        style: Theme.of(context).textTheme.bodyMedium),
    const SizedBox(height: 4),
    SegmentedButton<Pattern?>(
      segments: [
        ButtonSegment(
          value: Pattern.marble,
          label: Text(l10n.printingPatternMarble),
        ),
        ButtonSegment(
          value: Pattern.sparkle,
          label: Text(l10n.printingPatternSparkle),
        ),
      ],
      selected: {_pattern},
      emptySelectionAllowed: true,
      onSelectionChanged: (s) =>
          setState(() => _pattern = s.isEmpty ? null : s.first),
    ),
  ],
),

const SizedBox(height: 12),

// translucent (tri-state dropdown)
DropdownButtonFormField<bool?>(
  decoration: InputDecoration(labelText: l10n.printingTranslucent),
  value: _translucent,
  items: [
    DropdownMenuItem(value: null, child: Text(l10n.printingTriStateNotSet)),
    DropdownMenuItem(value: false, child: Text(l10n.no)),
    DropdownMenuItem(value: true, child: Text(l10n.yes)),
  ],
  onChanged: (v) => setState(() => _translucent = v),
),

const SizedBox(height: 12),

// glow (tri-state dropdown)
DropdownButtonFormField<bool?>(
  decoration: InputDecoration(labelText: l10n.printingGlow),
  value: _glow,
  items: [
    DropdownMenuItem(value: null, child: Text(l10n.printingTriStateNotSet)),
    DropdownMenuItem(value: false, child: Text(l10n.no)),
    DropdownMenuItem(value: true, child: Text(l10n.yes)),
  ],
  onChanged: (v) => setState(() => _glow = v),
),

const SizedBox(height: 12),

// externalId text field
TextFormField(
  controller: _externalIdController,
  decoration: InputDecoration(
    labelText: l10n.printingExternalId,
    hintText: l10n.printingExternalIdHint,
    errorText: _externalIdError,
  ),
  onChanged: (_) => setState(() => _externalIdError = null),
),
```

**Note on `l10n.no` / `l10n.yes`:** Check if these keys already exist in `app_en.arb`. If not, use `'No'` / `'Yes'` string literals directly, or add `no`/`yes` keys if they are absent globally. Do not block on this — use literals if the keys are missing.

**2f. Update `_doSubmit` (or `_submit`)** — thread new fields through DTO construction:

Before constructing the DTO, add:
```dart
// externalId normalization (Decision 2 from CONTEXT.md)
final rawExternalId = _externalIdController.text.trim();
final externalId = rawExternalId.isEmpty ? null : rawExternalId;
if (externalId != null && externalId.length > 255) {
  setState(() => _externalIdError = l10n.printingExternalIdTooLong);
  return;
}
```

In `FilamentCreate(...)` constructor call, add:
```dart
multiColorDirection: _multiColorDirection,
finish: _finish,
pattern: _pattern,
translucent: _translucent,
glow: _glow,
externalId: externalId,
```

In `FilamentUpdate(...)` constructor call, add the same fields.

**2g. 422 inline error for externalId** — after calling the repo method and detecting a failure, check if the error message from the server contains `externalId` (or however the existing `ApiErrorMapper` surfaces field errors). If the 422 body includes a field key matching `externalId`, surface it via `setState(() => _externalIdError = serverMessage)`. If field-level 422 parsing is not yet implemented in this form, show the 422 message in a snackbar (acceptable fallback for Phase A) and add a TODO comment: `// TODO(phase-149): parse 422 field errors for externalId`.

**Done condition:** FilamentFormDialog compiles, shows the Metadata section, multiColorDirection segment is disabled when colors < 2 and auto-resets, externalId validates client-side ≤255, all new fields are included in both Create and Update DTO construction.

#### Step 3: Update `PrintingManufacturerFormDialog`

**File:** `lib/features/printing/ui/printing_manufacturer_form_dialog.dart`

**3a. Add state variable:**
```dart
final TextEditingController _externalIdController = TextEditingController();
String? _externalIdError;
```

**3b. Initialize from `widget.existing`** (in `initState`):
```dart
_externalIdController.text = widget.existing?.externalId ?? '';
```

**3c. Dispose:** add `_externalIdController.dispose();` in `dispose()`.

**3d. Add `externalId` field to the form** (after the empty spool weight field):
```dart
const SizedBox(height: 12),
TextFormField(
  key: const ValueKey('manufacturerExternalId'),
  controller: _externalIdController,
  decoration: InputDecoration(
    labelText: l10n.printingExternalId,
    hintText: l10n.printingExternalIdHint,
    errorText: _externalIdError,
  ),
  onChanged: (_) => setState(() => _externalIdError = null),
),
```

**3e. Update `_submit`** — add externalId normalization before DTO construction:
```dart
final rawExternalId = _externalIdController.text.trim();
final externalId = rawExternalId.isEmpty ? null : rawExternalId;
if (externalId != null && externalId.length > 255) {
  setState(() => _externalIdError = l10n.printingExternalIdTooLong);
  return;
}
```

In `ManufacturerCreate(...)`:
```dart
externalId: externalId,
```

In `ManufacturerUpdate(...)`:
```dart
externalId: externalId,
```

For 422 duplicate errors from server: surface via `setState(() => _externalIdError = l10n.printingExternalIdDuplicate)` when the 422 body indicates a duplicate externalId. If field-level 422 parsing is unavailable, use a snackbar fallback with a TODO comment.

**Done condition:** ManufacturerFormDialog compiles, shows the externalId field, normalizes client-side, threads through to both Create and Update DTOs.

---

## Plan 3 — Tests + Verification (sequential after Plan 2)

### Task 3.1 — Update model tests

**Files to update:**
- `test/features/printing/models/printing_models_filament_test.dart`
- `test/features/printing/models/printing_models_manufacturer_test.dart`

#### Filament model tests — add to existing test file:

```dart
group('FilamentOut new metadata fields', () {
  test('round-trips multiColorDirection coaxial', () {
    final json = {
      'id': '1', 'name': 'F', 'material': 'PLA',
      'multiColorDirection': 'coaxial',
    };
    final f = FilamentOut.fromJson(json);
    expect(f.multiColorDirection, MultiColorDirection.coaxial);
    expect(f.toJson()['multiColorDirection'], 'coaxial');
  });

  test('unknown multiColorDirection decodes as null', () {
    final json = {
      'id': '1', 'name': 'F', 'material': 'PLA',
      'multiColorDirection': 'diagonal', // unknown
    };
    final f = FilamentOut.fromJson(json);
    expect(f.multiColorDirection, isNull);
  });

  test('translucent null is distinct from false on wire', () {
    final withNull = FilamentOut(id: '1', name: 'F', material: 'PLA').toJson();
    final withFalse = FilamentOut(id: '1', name: 'F', material: 'PLA', translucent: false).toJson();
    final withTrue  = FilamentOut(id: '1', name: 'F', material: 'PLA', translucent: true).toJson();
    expect(withNull['translucent'], isNull);
    expect(withFalse['translucent'], false);
    expect(withTrue['translucent'], true);
    // All three must be distinct
    expect(withNull['translucent'] == withFalse['translucent'], isFalse);
  });

  test('glow null is distinct from false on wire', () {
    final withNull = FilamentOut(id: '1', name: 'F', material: 'PLA').toJson();
    final withFalse = FilamentOut(id: '1', name: 'F', material: 'PLA', glow: false).toJson();
    expect(withNull['glow'], isNull);
    expect(withFalse['glow'], false);
    expect(withNull['glow'] == withFalse['glow'], isFalse);
  });

  test('externalId round-trips', () {
    final json = {'id': '1', 'name': 'F', 'material': 'PLA', 'externalId': 'abc-123'};
    expect(FilamentOut.fromJson(json).externalId, 'abc-123');
  });

  test('Finish and Pattern enums encode to lowercase', () {
    final f = FilamentOut(id: '1', name: 'F', material: 'PLA',
        finish: Finish.glossy, pattern: Pattern.sparkle);
    expect(f.toJson()['finish'], 'glossy');
    expect(f.toJson()['pattern'], 'sparkle');
  });
});
```

#### Manufacturer model tests — add to existing test file:

```dart
group('ManufacturerUpdate externalId', () {
  test('manufacturerUpdateToJson emits externalId when set', () {
    final u = ManufacturerUpdate(name: 'Brand', externalId: 'ext-1');
    final json = manufacturerUpdateToJson(u);
    expect(json['externalId'], 'ext-1');
  });

  test('manufacturerUpdateToJson emits null externalId when null (clear)', () {
    final u = ManufacturerUpdate(name: 'Brand', externalId: null);
    final json = manufacturerUpdateToJson(u);
    expect(json.containsKey('externalId'), isTrue);
    expect(json['externalId'], isNull);
  });

  test('ManufacturerOut round-trips externalId', () {
    final json = {'id': '1', 'name': 'B', 'externalId': 'ext-xyz'};
    expect(ManufacturerOut.fromJson(json).externalId, 'ext-xyz');
  });
});
```

**Done condition:** `flutter test test/features/printing/models/` passes with 0 failures.

---

### Task 3.2 — Update UI widget tests

**Files to update:**
- `test/features/printing/ui/printing_filament_form_dialog_test.dart`
- `test/features/printing/ui/printing_manufacturers_screen_test.dart`

#### Filament form dialog tests — add:

```dart
group('Phase 149: multiColorDirection UI', () {
  testWidgets('multiColorDirection segment is disabled when colors < 2', (tester) async {
    // Pump dialog with 1 color
    await tester.pumpWidget(/* wrap in ProviderScope + Material + Localizations */
        PrintingFilamentFormDialog(groupId: 'g1'));
    await tester.pump();

    // Find the IgnorePointer wrapping multiColorDirection
    final ignorePointer = tester.widget<IgnorePointer>(
        find.ancestor(
          of: find.text('Coaxial'),
          matching: find.byType(IgnorePointer),
        ));
    expect(ignorePointer.ignoring, isTrue);
  });

  testWidgets('externalId > 255 chars shows inline error and does not submit', (tester) async {
    await tester.pumpWidget(/* wrap */
        PrintingFilamentFormDialog(groupId: 'g1'));
    await tester.pump();

    final longId = 'x' * 256;
    await tester.enterText(find.byType(TextFormField).last, longId);
    await tester.tap(find.text('Save'));
    await tester.pump();

    expect(find.text('Max 255 characters'), findsOneWidget);
  });

  testWidgets('externalId blank is normalized to null on submit', (tester) async {
    // Verify the normalization logic: stub repo, submit with whitespace-only externalId,
    // assert the captured FilamentCreate.externalId is null.
    // Use existing mocktail stub pattern from this test file.
  });
});
```

Note: Adapt the test scaffolding (ProviderScope, mock providers) to match the existing test file's pattern exactly. Do not introduce new mock infrastructure.

#### Manufacturer screen tests — add:

```dart
testWidgets('ManufacturerFormDialog shows externalId field', (tester) async {
  // Open the add-manufacturer dialog and verify the External ID label is present.
  // Adapt to existing test scaffold.
  expect(find.text('External ID'), findsOneWidget);
});
```

**Done condition:** `flutter test test/features/printing/ui/` passes with 0 failures. New tests cover multiColorDirection disable/enable and externalId blank normalization.

---

### Task 3.3 — Run `flutter analyze` (gate)

```bash
flutter analyze lib
```

**Expected:** 0 new errors beyond the 166 baseline (info/warnings are acceptable). Any new `error`-level diagnostics must be fixed before this task is considered done.

Common issues to watch for in Phase 149 code:
- `@Default` accidentally applied to `bool?` fields (would be a Freezed warning/error)
- Unused import from new enum file (if enums were extracted — they should be inline)
- Missing `const` on `ButtonSegment` constructors
- `DropdownMenuItem` null value type inference issue (use explicit `DropdownMenuItem<bool?>(value: null, ...)`)

**Done condition:** `flutter analyze lib` output contains 0 lines with `error` severity beyond the pre-existing baseline.

---

## Phase 149 Success Criteria Checklist

Before marking Phase 149 complete, verify ALL of the following are true:

- [ ] SC-1: `FilamentOut` has `multiColorDirection?`, `finish?`, `pattern?`, `translucent?`, `glow?`, `externalId?` — all nullable; `translucent`/`glow` are `bool?` with NO `@Default`
- [ ] SC-2: `ManufacturerOut` has `externalId?`
- [ ] SC-3: `FilamentCreate` / `FilamentUpdate` accept all 6 new fields; in Update, all fields are threaded through `_doSubmit`
- [ ] SC-4: Three enums in `printing_models.dart`: `MultiColorDirection` (coaxial/longitudinal), `Finish` (matte/glossy), `Pattern` (marble/sparkle) — exact lowercase `@JsonValue` encoding
- [ ] SC-5: `FilamentOut.manufacturer` remains `ManufacturerOut?` (no change); embedded manufacturer now carries `externalId` field automatically
- [ ] SC-6: `FilamentFormDialog` Metadata section shows: multiColorDirection segmented (disabled+tooltip when colors < 2, auto-resets when < 2), finish segmented, pattern segmented, translucent tri-state dropdown, glow tri-state dropdown, externalId text field
- [ ] SC-7: `ManufacturerFormDialog` has `externalId` text field with trim+blank→null normalization and ≤255 client validation; 422 duplicate surfaced as inline error or snackbar
- [ ] SC-8: 18 ARB keys present in `app_en.arb`, `app_ar.arb`, `app_de.arb`
- [ ] SC-9: `flutter analyze lib` returns 0 new errors (166 baseline held); filament + manufacturer model and widget tests pass

---

*Plan written: 2026-07-21. Executor must read CONTEXT.md before starting — locked decisions are non-negotiable.*
