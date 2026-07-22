# PLAN.md — Phase 151: Auto-Archive & Weight Cascade (v1.3 Phase 21)

**Phase:** 151 (C) — Auto-Archive & Weight Cascade
**Milestone:** v7.8 Printing v1.3 Frontend
**Created:** 2026-07-21
**Status:** Ready for execution

---

## Locked Decisions (NON-NEGOTIABLE — from CONTEXT.md)

1. **Settings model:** Add `autoArchiveEmpty: bool` (default `true`) to `SettingsOut`, `SettingsCreate`, `SettingsUpdate`. All three Freezed models required (no factory-level default-only).
2. **Spool model:** Add `autoArchived: bool` (default `false`) to `SpoolOut`. Required field — JSON wire shape always includes the key.
3. **Card distinction:** `PrintingSpoolCard` shows auto-archive chip (outlined, `colors.info`) vs manual-archive chip (filled, `colors.error`). Manual wins when both flags are true.
4. **Weight cascade:** Create forms send `null` for omitted cascade fields. Backend enforces cascade. NO client math.
5. **Update forms:** PUT always sends current values back. Existing `SettingsUpdate` / `FilamentUpdate` / `SpoolUpdate` partial-update semantics preserved.
6. **WS event handler:** `printing_spool_event_listener.dart` handles `printing.spool.updated` payload. Snackbar fires ONLY when `previousAutoArchived=false && autoArchived=true && autoArchiveEmpty=true`.
7. **Toggle UX:** `SwitchListTile` placed below the months fields, above the "Extra field definitions" link. No optimistic UI — wait for PUT.
8. **No auto-unarchive:** UI never offers unarchive on auto-archived spools. Manual "Unarchive" only on `archived=true && autoArchived=false`.

---

## Dependency Graph

```
Plan 1 (Wave 1) ──── Task 1.1: Settings model + Spool model + ARB keys
                        │
                        ▼
Plan 2 (Wave 2) ─┬── Task 2.1: PrintingSettingsScreen toggle UI + save
                 └── Task 2.2: PrintingSpoolCard auto-archive chip
                        │
                        ▼
Plan 3 (Wave 3) ──── Task 3.1: WS event listener auto-archive snackbar + form cascade verification
                        │
                        ▼
Plan 4 (Wave 4) ──┬── Task 4.1: Widget tests (settings toggle, card chip, snackbar)
                  └── Task 4.2: Repository tests (updateSettings with autoArchiveEmpty)
                        │
                        ▼
                  Task 4.3: flutter analyze (gate)
```

Plans execute sequentially. Tasks within a wave run in parallel.

---

## Plan 1 — Models + Localization

### Task 1.1 — Add autoArchiveEmpty to Settings trio + autoArchived to SpoolOut + ARB keys

**Files:**
- `lib/features/printing/models/printing_models.dart`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
- `lib/l10n/app_de.arb`

#### Step 1.1.1: Add `autoArchiveEmpty` to Settings models

**File:** `lib/features/printing/models/printing_models.dart`

`SettingsCreate` (line 748):
```dart
const factory SettingsCreate({
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  @Default(0.10)
  double lowStockThreshold,
  @Default(3) int analyticsWindowMonths,
  @Default(12) int historyRetentionMonths,
  @Default(true) bool autoArchiveEmpty,    // NEW
}) = _SettingsCreate;
```

`SettingsUpdate` (line 762):
```dart
const factory SettingsUpdate({
  @JsonKey(fromJson: _nullableDoubleFromJson, toJson: _nullableDoubleToJson)
  double? lowStockThreshold,
  int? analyticsWindowMonths,
  int? historyRetentionMonths,
  bool? autoArchiveEmpty,    // NEW
}) = _SettingsUpdate;
```

`SettingsOut` (line 775):
```dart
const factory SettingsOut({
  @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
  @Default(0.10)
  double lowStockThreshold,
  @Default(3) int analyticsWindowMonths,
  @Default(12) int historyRetentionMonths,
  @Default(true) bool autoArchiveEmpty,    // NEW
}) = _SettingsOut;
```

Then run `flutter pub run build_runner build` to regenerate `*.freezed.dart` and `*.g.dart`.

#### Step 1.1.2: Add `autoArchived` to SpoolOut

**File:** `lib/features/printing/models/printing_models.dart` (line 359)

Add to `SpoolOut` factory:
```dart
@Default(false) bool autoArchived,
```

Place it immediately after the existing `@Default(false) bool archived,` line (line 382). Then regenerate.

#### Step 1.1.3: Add ARB keys (3 files)

**File:** `lib/l10n/app_en.arb`

Add:
```json
"printingAutoArchiveEmpty": "Auto-archive empty spools",
"printingAutoArchiveExplanation": "When a spool runs out, it's archived automatically. You can still unarchive manually.",
"printingSpoolCardAutoArchived": "Auto-archived",
"printingSpoolCardUserArchived": "Archived",
"printingSpoolAutoArchivedSnackbar": "Spool \"{name}\" auto-archived (empty)",
"@printingSpoolAutoArchivedSnackbar": {
  "placeholders": {
    "name": {"type": "String"}
  }
}
```

**File:** `lib/l10n/app_ar.arb` — Arabic translations:
- `printingAutoArchiveEmpty`: "أرشفة الملفات الفارغة تلقائياً"
- `printingAutoArchiveExplanation`: "عند نفاد الملف، يتم أرشفته تلقائياً. يمكنك إلغاء الأرشفة يدوياً."
- `printingSpoolCardAutoArchived`: "مؤرشف تلقائياً"
- `printingSpoolCardUserArchived`: "مؤرشف"
- `printingSpoolAutoArchivedSnackbar`: "الملف \"{name}\" مؤرشف تلقائياً (فارغ)"

**File:** `lib/l10n/app_de.arb` — German translations:
- `printingAutoArchiveEmpty`: "Leere Spulen automatisch archivieren"
- `printingAutoArchiveExplanation`: "Wenn eine Spule leer ist, wird sie automatisch archiviert. Du kannst sie weiterhin manuell zurückholen."
- `printingSpoolCardAutoArchived`: "Auto-archiviert"
- `printingSpoolCardUserArchived`: "Archiviert"
- `printingSpoolAutoArchivedSnackbar`: "Spule \"{name}\" automatisch archiviert (leer)"

After all ARB changes: run `flutter pub run build_runner build` to regenerate `app_localizations*.dart` files.

---

## Plan 2 — UI Surfaces (Settings Toggle + Card Chip)

### Task 2.1 — Settings screen toggle row + save

**File:** `lib/features/printing/ui/printing_settings_screen.dart`

#### Step 2.1.1: Add local toggle state + dirty tracking

In `_PrintingSettingsScreenState`:
- Add `bool _autoArchiveEmpty = true;` (local seeded state).
- Add `bool _autoArchiveSeeded = false;` (matches existing `_seeded` pattern).
- In the seed block (around line 86), set `_autoArchiveEmpty = settings.autoArchiveEmpty;` and `_autoArchiveSeeded = true;`.
- Update `dirty` calculation to include `_autoArchiveEmpty != settings.autoArchiveEmpty`.

#### Step 2.1.2: Add toggle widget to form

Insert AFTER the `_MonthsField` for history retention (line 133), BEFORE the `_footerSummary` (line 134):

```dart
const SizedBox(height: HoomiSpacing.lg),
_AutoArchiveToggle(
  value: _autoArchiveEmpty,
  label: l10n.printingAutoArchiveEmpty,
  explanation: l10n.printingAutoArchiveExplanation,
  enabled: !_submitting,
  onChanged: (v) => setState(() => _autoArchiveEmpty = v),
),
```

#### Step 2.1.3: New private widget `_AutoArchiveToggle`

```dart
class _AutoArchiveToggle extends StatelessWidget {
  const _AutoArchiveToggle({
    required this.value,
    required this.label,
    required this.explanation,
    required this.enabled,
    required this.onChanged,
  });

  final bool value;
  final String label;
  final String explanation;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return SwitchListTile(
      title: Text(label,
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600)),
      subtitle: Text(explanation,
          style: textTheme.bodySmall?.copyWith(color: colors.inkMuted)),
      value: value,
      onChanged: enabled ? onChanged : null,
      secondary: Icon(Icons.archive_outlined, color: colors.inkMuted),
      contentPadding: EdgeInsets.zero,
    );
  }
}
```

#### Step 2.1.4: Update `_onSubmit` to send new field

In `_onSubmit` (line 169), add `autoArchiveEmpty: _autoArchiveEmpty,` to the `SettingsUpdate(...)` constructor call.

### Task 2.2 — Spool card archive chip distinction

**File:** `lib/features/printing/ui/widgets/printing_spool_card.dart`

#### Step 2.2.1: Add chip widget at end of card build

After the existing `PrintingWeightGauge(...)` in the build method, before the final `Padding` close, add:

```dart
if (spool.archived || spool.autoArchived) ...[
  const SizedBox(height: HoomiSpacing.xs),
  Align(
    alignment: Alignment.centerLeft,
    child: _ArchiveChip(
      isAuto: spool.autoArchived && !spool.archived,
      autoLabel: l10n.printingSpoolCardAutoArchived,
      manualLabel: l10n.printingSpoolCardUserArchived,
    ),
  ),
],
```

#### Step 2.2.2: New private widget `_ArchiveChip`

```dart
class _ArchiveChip extends StatelessWidget {
  const _ArchiveChip({
    required this.isAuto,
    required this.autoLabel,
    required this.manualLabel,
  });

  final bool isAuto;
  final String autoLabel;
  final String manualLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final label = isAuto ? autoLabel : manualLabel;
    final bg = isAuto
        ? colors.info.withValues(alpha: 0.08)
        : colors.error.withValues(alpha: 0.12);
    final fg = isAuto ? colors.info : colors.error;
    final icon = isAuto ? Icons.archive_outlined : Icons.archive;
    return Tooltip(
      message: isAuto
          ? 'Spool was archived automatically when empty'
          : 'Spool was archived manually',
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
          border: isAuto
              ? Border.all(color: fg.withValues(alpha: 0.4), width: 1)
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: HoomiSpacing.xs),
            Text(
              label,
              style: textTheme.labelSmall?.copyWith(
                color: fg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## Plan 3 — WS Event Handler + Form Cascade Verification

### Task 3.1 — Wire auto-archive snackbar in spool event listener

**File:** `lib/features/printing/data/printing_spool_event_listener.dart`

#### Step 3.1.1: Read existing listener structure

The listener (143 lines) already handles `printing.spool.low` and `printing.spool.empty`. The pattern uses local notifications via `flutter_local_notifications`.

For Phase 151, the new event is `printing.spool.updated` (a WS event the server broadcasts when a spool changes). The handler must:
1. Parse payload (shape: `{spool_id: String, previous_auto_archived: bool, auto_archived: bool, auto_archive_empty: bool}` — exact keys verified against backend contract during execution).
2. If `previous_auto_archived=false && auto_archived=true && auto_archive_empty=true`, surface a snackbar with spool name.

**Implementation note:** Snackbar surfacing requires a `BuildContext` and a `ScaffoldMessenger`. The existing listener doesn't hold a `BuildContext`. Two options:
- (a) Use a global key (`scaffoldMessengerKey`) — already exists in `lib/app.dart` for this purpose; reuse it.
- (b) Add a `printingAutoArchiveEventProvider` stream; the dashboard listens and shows the snackbar.

Choose (a) — simpler, fewer moving parts. Verify `scaffoldMessengerKey` exists in `lib/app.dart`; if not, create it.

#### Step 3.1.2: Add handler method

In `PrintingSpoolEventListener` class:
```dart
void _handleSpoolUpdated(Map<String, dynamic> payload) {
  final prevAuto = payload['previous_auto_archived'] as bool? ?? false;
  final currAuto = payload['auto_archived'] as bool? ?? false;
  final autoEmpty = payload['auto_archive_empty'] as bool? ?? true;
  final spoolId = payload['spool_id'] as String?;
  if (prevAuto || !currAuto || !autoEmpty || spoolId == null) return;

  final messenger = scaffoldMessengerKey.currentState;
  if (messenger == null) return;
  final name = payload['spool_name'] as String? ?? spoolId;
  final l10n = lookupL10n();    // ponytail: helper to resolve AppLocalizations outside a widget context — see app.dart for the lookup function
  messenger
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        content: Text(l10n.printingSpoolAutoArchivedSnackbar(name)),
        backgroundColor: _primaryColor(),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
      ),
    );
}
```

If `lookupL10n()` doesn't exist, use the global `AppLocalizations.of(scaffoldMessengerKey.currentContext!)!` pattern with a null guard.

#### Step 3.3: Wire to event dispatch

In the existing event routing (around line 90+ where `printing.spool.low` / `printing.spool.empty` are handled), add:

```dart
case 'printing.spool.updated':
  _handleSpoolUpdated(payload);
  break;
```

### Task 3.2 — Verify cascade wiring (no new code, just lock in)

#### Step 3.2.1: Verify `PrintingSpoolCreate` sends null for omitted emptySpoolWeight

**File:** `lib/features/printing/ui/printing_spool_create_screen.dart`

Read existing form. Confirm: when user omits the empty spool weight field, the request body sends `emptySpoolWeight: null` (or omits the key). If it sends `0.0` or the field's default, fix to send `null`. Add a code comment marking the cascade contract.

#### Step 3.2.2: Verify `PrintingFilamentCreate` (dialog) sends null for omitted spoolWeight

**File:** `lib/features/printing/ui/widgets/printing_filament_form_dialog.dart`

Read existing form. Confirm: when user omits the spool weight field, the request body sends `spoolWeight: null`. If it sends a default, fix to send `null`. Add a code comment marking the cascade contract.

#### Step 3.2.3: Verify update forms send current values (no silent cascade)

**Files:**
- `lib/features/printing/ui/widgets/printing_filament_form_dialog.dart` (PUT path)
- `lib/features/printing/ui/printing_spool_detail_screen.dart` (PUT path)

Read both update forms. Confirm: when editing, both forms always send all current field values (never omit a field hoping the cascade will fill it in). If they rely on "PUT only sends changed fields", add a comment that this is intentional (server treats omitted fields as kept, not cascaded — different semantic).

---

## Plan 4 — Tests + Analyze Gate

### Task 4.1 — Widget tests (settings toggle, card chip, snackbar)

**File:** `test/features/printing/ui/printing_settings_screen_test.dart` (extend existing)

Add test cases:
- `autoArchiveEmpty toggle persists via PUT` — render screen, toggle, tap save, verify controller `save()` called with `autoArchiveEmpty: true`.
- `autoArchiveEmpty default true on first load` — render with settings loaded, verify toggle is on by default.

**File:** `test/features/printing/ui/widgets/printing_spool_card_test.dart` (NEW if not exists; else extend)

Add test cases:
- `autoArchived=true renders auto-archive chip` — render card, find chip text "Auto-archived", verify it has outlined style (Border.all exists in widget tree).
- `archived=true autoArchived=false renders manual chip` — find chip text "Archived", verify solid background.
- `archived=true autoArchived=true renders manual chip` (priority) — manual wins.

**File:** `test/features/printing/data/printing_spool_event_listener_test.dart` (NEW if not exists)

Add test case:
- `printing.spool.updated with auto-archive transition triggers snackbar` — mock `scaffoldMessengerKey`, dispatch event, verify `showSnackBar` called with expected text.

### Task 4.2 — Repository tests

**File:** `test/features/printing/data/printing_repository_atomic_consumption_test.dart` or new `printing_repository_settings_test.dart`

Add test case:
- `updateSettings accepts autoArchiveEmpty` — mock Dio, call `updateSettings(SettingsUpdate(autoArchiveEmpty: false))`, verify PUT body contains `"autoArchiveEmpty": false`.

### Task 4.3 — flutter analyze (gate)

```bash
flutter analyze lib/features/printing/ lib/l10n/
```

Must return 0 new critical/warning issues introduced by Phase 151. Pre-existing info-level lints are acceptable.

---

## Verification Strategy

After all plans complete:
1. `flutter analyze lib/features/printing/ lib/l10n/` → 0 new critical/warning.
2. `flutter test test/features/printing/` → all tests pass (Phase 149/150 baseline + new Phase 151 tests).
3. Manual smoke: render settings screen, toggle, verify dirty + save; render spool card with auto-archived=true, verify chip appears.
4. Backend round-trip (integration): PUT `/v1/printing/settings` with `autoArchiveEmpty: false`, verify response returns the new value; create spool that hits weight=0, verify `autoArchived=true` in GET response.

---

## Risk & Mitigation

| Risk | Mitigation |
|------|------------|
| `scaffoldMessengerKey` not available at WS event time | Use `globalKey.currentState` null check; drop snackbar if no messenger (existing listener pattern). |
| `SpoolOut.autoArchived` missing from some server responses (older backend) | Default `false` in Freezed handles missing key. |
| PUT body sends `autoArchiveEmpty: null` when user doesn't change toggle | Use `bool?` in `SettingsUpdate` (omit-when-unchanged). When toggled, set explicitly. |
| Filament form cascade: existing form might already send `0.0` | Verify in Step 3.2.2; fix if needed. Tests catch this. |