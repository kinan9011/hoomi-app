---
phase: 63-printing-ui-screens
plan: 06
status: complete
---

# 63-06 Summary: MaterialsScreen + SpoolsWidget + Dashboard Integration

## What Was Done

### Task 1: New Files

**`lib/features/printing/ui/printing_materials_screen.dart`**
- ConsumerWidget watching `printingFilamentsControllerProvider`
- Loading guard (status==loading && empty → LoadingView)
- Failure guard (status==failure && empty → ErrorView + retry)
- Main Scaffold: AppBar with add icon + FAB → `PrintingFilamentFormDialog()`
- RefreshIndicator body: EmptyStateView or ListView.separated of `_FilamentCardWithMenu`
- `_FilamentCardWithMenu` wraps `PrintingFilamentCard` in a Stack with PopupMenuButton (Edit/Delete)
- Tap card or Edit menu → `PrintingFilamentFormDialog(existing: filament)`
- Delete menu → AlertDialog confirm → `notifier.deleteFilament(id)` + SnackBar

**`lib/features/printing/ui/widgets/printing_spools_widget.dart`**
- ConsumerWidget watching `printingSpoolsControllerProvider`
- Filters `state.allSpools.where((s) => !s.archived).take(4)`
- Empty state: center text with `l10n.printingSpoolsWidgetEmpty`
- Column: header row (print icon + label + "View all" TextButton → `AppRoutes.threeDPrinting`)
- Each spool row: 24×24 color swatch + filament name (13sp) + SizedBox(80) PrintingWeightGauge

### Task 2: Dashboard Edit

**`lib/features/dashboard/ui/dashboard_screen.dart`** — 3 insertions:
1. Import `printing_spools_widget.dart` (after `pantry_expiry_widget.dart` import)
2. `SectionHeader(label: '3D Printing')` with spacing after ActiveShoppingListWidget block
3. `SubscriptionGuard(requiredTier: SubscriptionTier.premium, featureName: 'Printing', child: PrintingSpoolsWidget())`

## Verification

- `flutter analyze` clean on all 3 files
- `PrintingFilamentFormDialog` referenced 4× in materials screen
- `SectionHeader(label: '3D Printing')` present in dashboard
- `SubscriptionGuard` count increased from 2 to 3

## Key Field Names Confirmed

- `SpoolOut.archived` → `bool` with `@Default(false)` — filter: `!s.archived`
- `SpoolOut.weightRemaining`, `SpoolOut.weightTotal` — correct field names
- `spool.filament?.colorHex` — colorHex on nested FilamentOut
- `printingDeleteFilamentConfirm(String name)` — positional arg (not named)
