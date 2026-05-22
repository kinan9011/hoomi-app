---
phase: 63-printing-ui-screens
reviewed: 2026-05-22T00:00:00Z
depth: standard
files_reviewed: 19
files_reviewed_list:
  - lib/features/printing/ui/widgets/printing_weight_gauge.dart
  - lib/features/printing/ui/widgets/printing_stats_grid.dart
  - lib/features/printing/ui/widgets/printing_consumption_chart.dart
  - lib/features/printing/ui/widgets/printing_spend_chart.dart
  - lib/features/printing/ui/widgets/printing_material_donut.dart
  - lib/features/printing/ui/widgets/printing_spool_card.dart
  - lib/features/printing/ui/widgets/printing_low_stock_row.dart
  - lib/features/printing/ui/widgets/printing_filament_card.dart
  - lib/features/printing/ui/widgets/printing_filament_picker_sheet.dart
  - lib/features/printing/ui/widgets/printing_job_tile.dart
  - lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart
  - lib/features/printing/ui/widgets/printing_job_form_sheet.dart
  - lib/features/printing/ui/widgets/printing_filament_form_dialog.dart
  - lib/features/printing/ui/printing_dashboard_screen.dart
  - lib/features/printing/ui/printing_spool_create_screen.dart
  - lib/features/printing/ui/printing_spool_detail_screen.dart
  - lib/features/printing/ui/printing_materials_screen.dart
  - lib/features/printing/ui/widgets/printing_spools_widget.dart
  - lib/features/dashboard/ui/dashboard_screen.dart
findings:
  critical: 3
  warning: 6
  info: 4
  total: 13
status: issues_found
---

# Phase 63: Code Review Report

**Reviewed:** 2026-05-22T00:00:00Z
**Depth:** standard
**Files Reviewed:** 19
**Status:** issues_found

## Summary

19 UI files for the 3D Printing module reviewed. The implementation is generally solid — state guards, semantics labels, defensive hex parsing, and dispose hygiene are all present. Three blockers were found: a semantic inversion in the weight-adjust sheet (submitting "new remaining weight" as `weightUsed`), the spend chart being hardwired to an empty constant list on the dashboard instead of consuming real data, and missing `mounted` checks after `await` in `_showDeleteJobConfirm`. Six warnings cover logic gaps, a `dynamic` type leak, inconsistent l10n hardcoding, and missing validation constraints.

---

## Critical Issues

### CR-01: Weight-adjust sheet passes remaining weight as `weightUsed` — API receives wrong value

**File:** `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart:64-70`

**Issue:** The field label says "New weight (g)" and the UX intent is that the user types the *remaining* weight on the spool. But the value is sent to the controller as `WeightAdjustment(weightUsed: newWeight)`. Looking at the model (`printing_models.dart:241-248`), `WeightAdjustment.weightUsed` is the *consumed* weight, not the remaining weight. The backend presumably subtracts `weightUsed` from the current total; passing the remaining weight as `weightUsed` will produce an incorrect (and possibly negative) result on the server.

**Fix:** Either (a) compute the actual weight consumed before submitting:
```dart
// In _doSubmit, after parsing newWeight (remaining):
final spoolState = ref.read(printingSpoolDetailControllerProvider(widget.spoolId));
final currentRemaining = spoolState.spool?.weightRemaining ?? widget.currentWeight;
final consumed = (currentRemaining - newWeight).clamp(0.0, double.infinity);
await ref
    .read(printingSpoolDetailControllerProvider(widget.spoolId).notifier)
    .adjustWeight(WeightAdjustment(weightUsed: consumed));
```
Or (b) rename the parameter in the model/API to `weightRemaining` if that is the contract — but verify against the backend first.

---

### CR-02: Spend chart hardwired to empty list — quarterly spend data never renders

**File:** `lib/features/printing/ui/printing_dashboard_screen.dart:182`

**Issue:** The `PrintingSpendChart` widget is instantiated with `const PrintingSpendChart(data: [])`. The `BreakdownResponse` model carries `spendByQuarter` which is read from `analyticsState.breakdown`, but `breakdown?.spendByQuarter` is never extracted and passed to the chart. As a result the spend chart section header is always shown but the chart always renders as `SizedBox.shrink()`, making the section permanently empty even when real data is available.

**Fix:**
```dart
// After line 97, add:
final spendData = analyticsState.breakdown?.spendByQuarter ?? [];

// Replace line 182:
PrintingSpendChart(data: spendData),
```

---

### CR-03: `_showDeleteJobConfirm` calls `deleteJob` without `await` and has no `mounted` check

**File:** `lib/features/printing/ui/printing_spool_detail_screen.dart:278-283`

**Issue:** Inside the `onConfirm` callback of `ConfirmDeleteSheet`, `deleteJob` is called without `await` and without a `context.mounted` / `ref.context.mounted` guard. This is a non-`StatefulWidget` context (`ConsumerWidget` + closure), but the callback executes after an async sheet interaction. If the widget is disposed before the callback fires, using `ref` can cause a "Provider was disposed" error or a Riverpod assertion. Additionally, because `deleteJob` is not awaited, any navigation or snackbar that should follow success will never be triggered — the job deletion is fire-and-forget with no user feedback.

**Fix:**
```dart
onConfirm: () async {
  await ref
      .read(printingSpoolDetailControllerProvider(spoolId).notifier)
      .deleteJob(jobId);
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(l10n.printingJobDeletedSnackbar)),
  );
},
```

---

## Warnings

### WR-01: Hex color parsing silently accepts malformed 3-char or 6-char strings without `#`

**File:** `lib/features/printing/ui/widgets/printing_spool_card.dart:36` (same pattern in `printing_filament_card.dart:33`, `printing_spools_widget.dart:97`, `printing_spool_detail_screen.dart:305`, `printing_filament_picker_sheet.dart:120`, `printing_filament_form_dialog.dart:212`)

**Issue:** The hex replacement `colorHex.replaceAll('#', '0xFF')` only works when the string is exactly `#RRGGBB` or `#AARRGGBB`. A stored value of `FF0000` (no prefix) produces `FF0000` after replacement, which `int.parse` parses as decimal 16711680 — a valid-looking color but wrong. A value of `#F00` (3-char shorthand) produces `0XFFF00`, which parses as a completely different color. These silent fallback failures mean the swatch appears in the wrong color with no indication to the user or developer.

**Fix:** Add a length/prefix guard before parsing:
```dart
String normalized = colorHex.trim();
if (normalized.startsWith('#')) normalized = normalized.substring(1);
if (normalized.length == 6) normalized = 'FF$normalized'; // add alpha
if (normalized.length == 8) {
  swatchColor = Color(int.parse('0x$normalized'));
}
// else: leave fallback color
```
Alternatively enforce `#RRGGBB` format in the form validator (`printing_filament_form_dialog.dart:209-216`) with a regex check, so invalid data never reaches the display layer.

---

### WR-02: `_buildList` accepts `dynamic density` — loses type safety

**File:** `lib/features/printing/ui/printing_materials_screen.dart:103`

**Issue:** The `_buildList` helper declares `dynamic density` as its last parameter. This bypasses the type system entirely — `density.gap` is a dynamic dispatch call that will only fail at runtime if the actual type changes. All other callers in the codebase use the concrete type from `appearanceNotifierProvider`.

**Fix:**
```dart
Widget _buildList(
  BuildContext context,
  WidgetRef ref,
  AppLocalizations l10n,
  List<FilamentOut> filaments,
  PrintingFilamentsController notifier,
  AppDensity density, // replace `dynamic` with the actual type
)
```

---

### WR-03: Delete-spool confirmation dialog reuses job-related l10n strings

**File:** `lib/features/printing/ui/printing_spool_detail_screen.dart:273-277`

**Issue:** `_showDeleteJobConfirm` passes `l10n.printingDeleteSpoolMenu` as the title and `l10n.printingDeleteSpoolConfirm` as the description — both refer to spool deletion, not job deletion. A user sees "Delete spool" when intending to delete a job. This is a copy-paste logic error.

**Fix:** Add dedicated l10n keys (`printingDeleteJobMenu`, `printingDeleteJobConfirm`) and use them in `_showDeleteJobConfirm`.

---

### WR-04: `_doSubmit` in weight-adjust sheet reads `_submitting = false` after `!mounted` return, leaving button permanently disabled on widget re-mount

**File:** `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart:72-75`

**Issue:** After `await adjustWeight(...)`, if `!mounted` returns early (line 72), `setState(() => _submitting = false)` on line 75 is never reached. If the sheet is somehow kept alive (e.g. nested navigators, deferred unmounting), the save button stays disabled with no spinner. The same pattern exists in `printing_job_form_sheet.dart:111-115`.

**Fix:** Set `_submitting = false` before the `!mounted` guard, not after:
```dart
if (!mounted) {
  _submitting = false; // safe, no setState needed — widget is gone
  return;
}
setState(() => _submitting = false);
```

---

### WR-05: `PrintingSpoolCreateScreen` ignores `_remainingWeightCtrl` value — field is collected but never used

**File:** `lib/features/printing/ui/printing_spool_create_screen.dart:115-125`

**Issue:** The form collects "Remaining weight" in `_remainingWeightCtrl` (field 3, line 212-231). A UX validation compares it against initial weight. However the value is never read in `_doSubmit` — it is not included in the `SpoolCreate` request. If the intent was to send it as an initial remaining weight, it is silently discarded. If it is intentionally display-only, the field misleads users into thinking it is persisted.

**Fix:** Either pass it to `SpoolCreate` if the backend supports an initial remaining weight parameter, or add an explanatory hint text making clear the field is informational only (e.g. "Used to verify entry — not stored separately").

---

### WR-06: `PrintingConsumptionChart` semantics label is a hardcoded English string

**File:** `lib/features/printing/ui/widgets/printing_consumption_chart.dart:26`

**Issue:** `label: 'Monthly filament consumption bar chart'` is a raw string literal, bypassing the l10n system. The same issue exists in `printing_spend_chart.dart:34` (`'Quarterly spend line chart'`) and `printing_material_donut.dart:32` (`'Usage by material type donut chart'`). In an Arabic-locale build these labels remain in English, breaking accessibility for RTL users.

**Fix:** Add l10n keys (`printingConsumptionChartSemantics`, `printingSpendChartSemantics`, `printingMaterialDonutSemantics`) and pass `AppLocalizations.of(context)!` through to the Semantics widget.

---

## Info

### IN-01: `PrintingLowStockRow` is not tappable despite documentation claiming parent handles taps

**File:** `lib/features/printing/ui/widgets/printing_low_stock_row.dart:9`

**Issue:** The docstring says "Parent is responsible for handling taps — this widget is display-only." In the dashboard (`printing_dashboard_screen.dart:200-202`) these rows are rendered with no gesture wrapper. Tapping a low-stock row does nothing. Whether this is intentional or an omission is unclear, but it is inconsistent with user expectation of a tappable alert row.

**Fix:** Either wrap the row at the call site with an `InkWell` or `GestureDetector` that navigates to the spool detail, or add an `onTap` parameter to `PrintingLowStockRow` and handle it internally.

---

### IN-02: `PrintingDashboardScreen` "See All" action is a no-op stub

**File:** `lib/features/printing/ui/printing_dashboard_screen.dart:194`

**Issue:** `onAction: () {}` — the "See All" button on the active spools section header does nothing. This will be visible to users in production.

**Fix:** Route to the full spools list: `onAction: () => context.push(AppRoutes.threeDPrinting)`.

---

### IN-03: `PrintingFilamentPickerSheet` shows `f.material` as subtitle instead of `f.type`

**File:** `lib/features/printing/ui/widgets/printing_filament_picker_sheet.dart:96`

**Issue:** `subtitle: Text(f.material)` — the `FilamentOut.material` field is a free-text type description (e.g. "PLA", "PETG"), while `f.type` differentiates "filament" vs "resin". Depending on which is more useful in context, one may be preferred. This is a minor UX inconsistency with the rest of the material cards which badge by `type`.

**Fix:** Use `Text('${f.type} · ${f.material}')` to surface both, or swap to `f.type` alone for consistency with `PrintingFilamentCard._typeBadge`.

---

### IN-04: Magic number `280` for picker sheet list height is unresponsive

**File:** `lib/features/printing/ui/widgets/printing_filament_picker_sheet.dart:65`

**Issue:** `height: 280` is a fixed pixel value. On devices with small screens or large text scale factors, the list may be clipped before showing all items, and on tablets it will leave a large gap. No minimum or maximum constraint adapts to content.

**Fix:** Use `ConstrainedBox(constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.4))` with a `shrinkWrap: true` `ListView`, or use `Flexible` within the Column.

---

_Reviewed: 2026-05-22T00:00:00Z_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
