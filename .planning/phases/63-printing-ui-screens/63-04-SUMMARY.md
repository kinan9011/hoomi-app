---
phase: 63-printing-ui-screens
plan: 04
status: complete
---

# 63-04 Summary: PrintingDashboardScreen + Smoke Test

## Artifacts

- `lib/features/printing/ui/printing_dashboard_screen.dart` — Main 3D Printing module dashboard screen
- `test/features/printing/printing_dashboard_screen_test.dart` — Smoke test for PrintingDashboardScreen

## What Was Done

### Task 1: PrintingDashboardScreen

Implemented as ConsumerWidget following the `food_dashboard_screen.dart` analog pattern.

**State guards (3):**
1. Loading: `status == loading && allSpools.isEmpty` → `Scaffold(body: LoadingView(...))`
2. Failure: `status == failure && allSpools.isEmpty` → `Scaffold(body: ErrorView(..., onRetry: controller.load))`
3. Empty: `status == empty` → `Scaffold(appBar, body: EmptyStateView(...), FAB)`

**Main scaffold:**
- `RefreshIndicator` → `controller.refresh`
- `CustomScrollView` with `AlwaysScrollableScrollPhysics`
- `SliverAppBar` (pinned, bgRaised) with Materials icon → threeDPrintingMaterials, Add icon → threeDPrintingCreate
- `SliverPadding` with breakpoint-responsive horizontal padding (md/lg/xl)
- `SliverChildListDelegate` sections: PrintingStatsGrid → ConsumptionChart → SpendChart → MaterialDonut → spool cards + low stock rows
- FAB → threeDPrintingCreate

**Key design decisions:**
- `PrintingStatsGrid` expects `AsyncValue<AnalyticsSummary>` — derived from `PrintingAnalyticsState` (not from `printingStatsProvider` which returns `PrintingStats`)
- `PrintingSpendChart` receives empty list (no spend data in analytics state) — chart handles it with `SizedBox.shrink()`
- Low stock derived client-side: `weightRemaining / weightTotal < 0.10`
- Analytics watched as `PrintingAnalyticsState` (StateNotifier, not AsyncValue)

### Task 2: Smoke Test

Single `testWidgets` test using:
- `ProviderScope(overrides: [...])` with fake controller subclasses
- `_FakeSpoolsController` extends `PrintingSpoolsController`, overrides `load()` to set `empty` status (no network)
- `_FakeAnalyticsController` extends `PrintingAnalyticsController`, overrides `load()` to no-op
- `MaterialApp` with `HoomiColors.light` + localization delegates
- `pumpAndSettle()` + asserts `find.byType(PrintingDashboardScreen)` present

## Verification

- `flutter analyze lib/features/printing/ui/printing_dashboard_screen.dart` → No issues found
- `flutter test test/features/printing/printing_dashboard_screen_test.dart` → All tests passed
