---
phase: 65-subscription-tracker-ui-screens
reviewed: 2026-05-22T00:00:00Z
depth: standard
files_reviewed: 13
files_reviewed_list:
  - lib/features/subscription_tracker/ui/subscription_tracker_dashboard_screen.dart
  - lib/features/subscription_tracker/ui/subscription_tracker_list_screen.dart
  - lib/features/subscription_tracker/ui/subscription_tracker_expenses_screen.dart
  - lib/features/subscription_tracker/ui/subscription_tracker_create_screen.dart
  - lib/features/subscription_tracker/ui/subscription_tracker_detail_screen.dart
  - lib/features/subscription_tracker/ui/widgets/subscription_tracker_widget.dart
  - lib/features/subscription_tracker/ui/widgets/pause_subscription_sheet.dart
  - lib/features/subscription_tracker/ui/widgets/category_badge.dart
  - lib/features/subscription_tracker/ui/widgets/billing_cycle_badge.dart
  - lib/features/subscription_tracker/ui/widgets/subscription_tracker_stats_grid.dart
  - lib/features/subscription_tracker/ui/widgets/spend_breakdown_chart.dart
  - lib/features/subscription_tracker/ui/widgets/monthly_expense_chart.dart
  - lib/features/subscription_tracker/ui/widgets/subscription_card.dart
findings:
  critical: 1
  warning: 5
  info: 3
  total: 9
status: fixes_applied
---

# Phase 65: Code Review Report

**Reviewed:** 2026-05-22
**Depth:** standard
**Files Reviewed:** 13
**Status:** issues_found

## Summary

13 files reviewed covering 5 screens, 8 widgets, plus routing and dashboard integration. Status derivation (`cancelledAt != null` / `isPaused`) is correct throughout. `mounted` checks are present after all async gaps. `TextEditingController` instances are all disposed. Route wiring is structurally sound.

Three classes of real bugs found:

1. **Expense table data source bug** — the expenses screen reads `filteredSubscriptions` instead of `allSubscriptions` from the list controller, causing the table to silently show 0 rows when no filter is active or to show a stale/partial subset when filters were applied elsewhere.
2. **Amount validator bypassed** — the form validator rejects empty/non-numeric input but `_submit` then falls through with `double.tryParse(...) ?? 0.0`, silently submitting amount=0.0 if the validator is somehow bypassed (e.g., programmatic submit, future refactor).
3. **Pause sheet — hardcoded English strings** — two user-visible strings in `PauseSubscriptionSheet` are not localized (`"Subscription paused"`, `"Could not pause subscription. Try again."`), causing them to display in English regardless of locale.

---

## Critical Issues

### CR-01: Expense table shows filtered/empty subscriptions instead of all subscriptions

`lib/features/subscription_tracker/ui/subscription_tracker_expenses_screen.dart:102`

**Issue:** `_ExpenseTable` is fed `listState.filteredSubscriptions` from `subscriptionTrackerListControllerProvider`. That field starts as an empty list (`SubscriptionTrackerListState.initial()`), and it reflects whatever server-side and client-side filters were last set — potentially by the list screen. On first load of the expenses screen the table will show 0 rows because the list controller hasn't been initialized. If the user previously filtered by category on the list screen, only that category's subs appear here. The expense table is meant to show all subscriptions; it has no filter UI of its own.

**Fix:** Use `allSubscriptions` instead of `filteredSubscriptions`, or read directly from the repo/stats data that is already loaded for this screen:

```dart
// expenses_screen.dart line 24 — replace:
final listState = ref.watch(subscriptionTrackerListControllerProvider);

// with:
final listState = ref.watch(subscriptionTrackerListControllerProvider);
// ...and line 102 — replace:
subscriptions: listState.filteredSubscriptions,
// with:
subscriptions: listState.allSubscriptions,
```

---

## Warnings

### WR-01: Amount validator uses field label as error message

`lib/features/subscription_tracker/ui/subscription_tracker_create_screen.dart:252-253,282-288`

**Issue:** Both the name validator (line 253) and the amount validator (line 286-287) return `l10n.subTrackerName` / `l10n.subTrackerAmount` — the field *label* string — as the validation error. Users see "Name" and "Amount" as inline error text instead of actionable messages like "Name is required" or "Enter a valid number".

**Fix:** Use a dedicated error string, or compose one inline:

```dart
// name validator:
validator: (v) => (v == null || v.trim().isEmpty) ? l10n.subTrackerNameRequired : null,

// amount validator:
validator: (v) {
  if (v == null || v.trim().isEmpty) return l10n.subTrackerAmountRequired;
  if (double.tryParse(v.trim()) == null) return l10n.subTrackerAmountInvalid;
  return null;
},
```

Add `subTrackerNameRequired`, `subTrackerAmountRequired`, `subTrackerAmountInvalid` to ARB files.

---

### WR-02: `_submit` falls back to amount=0.0 if validator is bypassed

`lib/features/subscription_tracker/ui/subscription_tracker_create_screen.dart:151`

**Issue:** `double.tryParse(_amountController.text.trim()) ?? 0.0` — if the validator is ever bypassed (programmatic `submit()` call, future refactor removing the `validate()` guard), a zero-amount subscription is silently created or updated. This is a data integrity risk.

**Fix:** Assert or throw instead of falling back to 0.0:

```dart
final amountStr = _amountController.text.trim();
final amountValue = double.tryParse(amountStr);
if (amountValue == null) {
  // validator should have caught this; bail defensively
  setState(() => _isSubmitting = false);
  return;
}
```

---

### WR-03: Pause sheet strings not localized

`lib/features/subscription_tracker/ui/widgets/pause_subscription_sheet.dart:60-61,66-69`

**Issue:** Three user-visible strings are hardcoded English: `'Subscription paused'` (line 61), `'Could not pause subscription. Try again.'` (line 68), `'Pause Subscription'` title (line 105), `'Pausing stops billing reminders.'` (line 120), `'Pause until a date'` (line 129), `'Resume on'` (line 148), `'Dismiss'` (line 166), `'Pause subscription'` button (line 174). The rest of the codebase uses `AppLocalizations`; this widget does not import or use it.

**Fix:** Import `AppLocalizations` and replace all hardcoded strings with `l10n.subTrackerPause*` keys. Add corresponding entries to ARB files.

---

### WR-04: `_populateForm` reads `.detail` without null-checking load status

`lib/features/subscription_tracker/ui/subscription_tracker_create_screen.dart:91-95`

**Issue:** `_populateForm` is called via `addPostFrameCallback` in `initState`. It does `ref.read(...).detail` and returns early if `detail == null`. However, if the detail controller hasn't loaded yet when the post-frame fires (network is slow, provider is freshly created), `detail` will be null and the form silently stays blank. The user sees an empty edit form that will overwrite existing data with blanks on save.

**Fix:** Listen to the provider and populate once detail arrives:

```dart
// In build(), watch the detail provider and populate on first non-null load.
// Or use ref.listen in initState (requires ConsumerStatefulWidget which this already is):
@override
void initState() {
  super.initState();
  // ... controllers ...
  if (_isEditing) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final detail = ref
          .read(subscriptionTrackerDetailControllerProvider(widget.subscriptionId!))
          .detail;
      if (detail != null) {
        _populateForm();
      } else {
        // Listen for when detail loads
        ref.listenManual(
          subscriptionTrackerDetailControllerProvider(widget.subscriptionId!),
          (_, next) {
            if (next.detail != null && !_populated) {
              _populated = true;
              _populateForm();
            }
          },
        );
      }
    });
  }
}
```

---

### WR-05: `_isSubmitting` not reset to `false` on success path

`lib/features/subscription_tracker/ui/subscription_tracker_create_screen.dart:149,171,193`

**Issue:** `setState(() => _isSubmitting = true)` is set at line 149. On success (lines 171/193), `context.pop()` is called without first resetting `_isSubmitting = false`. In normal operation this is fine because the widget is disposed. However if `pop()` fails (e.g., already at root, or go_router state mismatch) the button stays permanently disabled/spinning with no way for the user to retry or dismiss.

**Fix:**

```dart
if (mounted) {
  setState(() => _isSubmitting = false); // reset before pop
  ScaffoldMessenger.of(context)..clearSnackBars()..showSnackBar(...);
  context.pop();
}
```

---

## Info

### IN-01: `_localizedLabel` in CategoryBadge ignores AppLocalizations parameter

`lib/features/subscription_tracker/ui/widgets/category_badge.dart:62-65`

**Issue:** `_localizedLabel` receives `AppLocalizations l10n` but never uses it — it only capitalizes the raw string. The `l10n` parameter is dead weight. Either use it to return a proper translated label, or remove the parameter.

**Fix:** Remove the `l10n` parameter from `_localizedLabel` and from the call site. Add proper localized category name lookups when the ARB strings are available.

---

### IN-02: `_TrendChip` treats 0% change as "down" (green)

`lib/features/subscription_tracker/ui/widgets/subscription_tracker_widget.dart:197`

**Issue:** `final isUp = percent > 0` — a 0% change shows the "trending down" icon and info color. A flat month could mislead users into thinking spend decreased. This is a minor UX inaccuracy but causes incorrect icon display.

**Fix:**

```dart
final isUp = percent > 0;
final isFlat = percent == 0.0;
// use a neutral icon and color when isFlat, e.g., Icons.trending_flat and colors.inkMuted
```

---

### IN-03: `_ExpenseTable` header labels "Name", "Monthly", "Annual" are hardcoded English

`lib/features/subscription_tracker/ui/subscription_tracker_expenses_screen.dart:159,165,172`

**Issue:** Three column header strings are hardcoded English, consistent with WR-03 but in a different file. Not critical but inconsistent with localization policy.

**Fix:** Add `subTrackerColName`, `subTrackerColMonthly`, `subTrackerColAnnual` to ARB files and use `l10n.*` in the widget build.

---

_Reviewed: 2026-05-22_
_Reviewer: Claude (gsd-code-reviewer)_
_Depth: standard_
