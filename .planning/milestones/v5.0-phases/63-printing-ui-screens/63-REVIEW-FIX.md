---
phase: 63-printing-ui-screens
fixed_at: 2026-05-22T00:00:00Z
review_path: .planning/phases/63-printing-ui-screens/63-REVIEW.md
iteration: 1
findings_in_scope: 9
fixed: 9
skipped: 0
status: all_fixed
---

# Phase 63: Code Review Fix Report

**Fixed at:** 2026-05-22T00:00:00Z
**Source review:** `.planning/phases/63-printing-ui-screens/63-REVIEW.md`
**Iteration:** 1

**Summary:**
- Findings in scope: 9 (3 Critical + 6 Warning)
- Fixed: 9
- Skipped: 0

---

## Fixed Issues

### CR-01: Weight-adjust sheet passes remaining weight as `weightUsed`

**Files modified:** `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart`
**Commit:** `189dfed`
**Applied fix:** Read current `weightRemaining` from spool state, compute `consumed = (currentRemaining - newRemaining).clamp(0.0, double.infinity)`, pass `consumed` to `WeightAdjustment(weightUsed: consumed)`. Fixed the variable name from `newWeight` to `newRemaining` for clarity. Also bundled WR-04 fix in this commit (see below).

---

### CR-02: Spend chart hardwired to empty list

**Files modified:** `lib/features/printing/ui/printing_dashboard_screen.dart`
**Commit:** `25aab95`
**Applied fix:** Added `final spendData = analyticsState.breakdown?.spendByQuarter ?? [];` alongside existing consumptionData/materialData extractions. Replaced `const PrintingSpendChart(data: [])` with `PrintingSpendChart(data: spendData)`.

---

### CR-03: `deleteJob` fire-and-forget, no `mounted` check

**Files modified:** `lib/features/printing/ui/printing_spool_detail_screen.dart`
**Commit:** `bf1acc7`
**Applied fix:** Changed `onConfirm` to `async`, added `await` before `deleteJob`, added `if (!context.mounted) return;` guard, added `ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.printingJobDeletedSnackbar)))` on success. Also bundled WR-03 fix in this commit (see below).

---

### WR-01: Hex color parsing silently wrong for non-`#RRGGBB` inputs

**Files modified:**
- `lib/features/printing/ui/widgets/printing_spool_card.dart`
- `lib/features/printing/ui/widgets/printing_filament_card.dart`
- `lib/features/printing/ui/widgets/printing_filament_picker_sheet.dart`
- `lib/features/printing/ui/widgets/printing_spools_widget.dart`
- `lib/features/printing/ui/printing_spool_detail_screen.dart`

**Commit:** `e0a5080`
**Applied fix:** Replaced `colorHex.replaceAll('#', '0xFF')` pattern in all 5 files with: strip optional `#` prefix, validate length is exactly 6 or 8 chars, prepend `FF` alpha for 6-char values, parse with `radix: 16`. Values that don't match fall through to the fallback color.

---

### WR-02: `_buildList` accepts `dynamic density`

**Files modified:** `lib/features/printing/ui/printing_materials_screen.dart`
**Commit:** `541cd2d`
**Applied fix:** Replaced `dynamic density` parameter type with `HoomiDensity density` (the concrete type from `hoomi_spacing.dart`). Import already present via `appearance_notifier.dart` re-export.

---

### WR-03: Delete-job dialog shows spool-deletion l10n strings

**Files modified:** `lib/features/printing/ui/printing_spool_detail_screen.dart`
**Commit:** `bf1acc7` (bundled with CR-03)
**Applied fix:** Replaced `l10n.printingDeleteSpoolMenu` / `l10n.printingDeleteSpoolConfirm` (x2 each) with `l10n.printingJobDeleteMenu` / `l10n.printingJobDeleteConfirm` in `_showDeleteJobConfirm`. Both keys already existed in the ARB files.

---

### WR-04: `_submitting` not reset before `!mounted` early return

**Files modified:** `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart`
**Commit:** `189dfed` (bundled with CR-01)
**Applied fix:** Changed `if (!mounted) return;` to `if (!mounted) { _submitting = false; return; }` so the submit button is not permanently disabled if the widget is disposed while awaiting.

---

### WR-05: `_remainingWeightCtrl` value discarded in create screen

**Files modified:**
- `lib/features/printing/ui/printing_spool_create_screen.dart`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
- `lib/l10n/app_localizations.dart`
- `lib/l10n/app_localizations_en.dart`
- `lib/l10n/app_localizations_ar.dart`

**Commits:** `b56a009`, `ec72eda`
**Applied fix:** `SpoolCreate` has no `weightRemaining` field so the value cannot be persisted. Added `printingRemainingWeightHint` l10n key ("Used to verify entry — not stored separately" / "للتحقق فقط — لا يُحفظ بشكل منفصل") and displayed it as `helperText` on the remaining weight field so users understand it is informational only. Added the abstract getter and both locale implementations to the generated l10n classes.

---

### WR-06: Chart semantics labels hardcoded English

**Files modified:**
- `lib/features/printing/ui/widgets/printing_consumption_chart.dart`
- `lib/features/printing/ui/widgets/printing_spend_chart.dart`
- `lib/features/printing/ui/widgets/printing_material_donut.dart`

**Commit:** `fc940a8`
**Applied fix:** Added `import '../../../../l10n/app_localizations.dart'` to each widget and replaced the hardcoded English string literals with `l10n.printingConsumptionChartSemantics`, `l10n.printingSpendChartSemantics`, and `l10n.printingMaterialDonutSemantics` respectively. All three keys already existed in the ARB files.

---

## Skipped Issues

None.

---

_Fixed: 2026-05-22T00:00:00Z_
_Fixer: Claude (gsd-code-fixer)_
_Iteration: 1_
