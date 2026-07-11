# Phase 65: Subscription Tracker UI Screens — Research

**Researched:** 2026-05-22
**Domain:** Flutter UI — Riverpod StateNotifier screens, fl_chart BarChart, Material 3 / Hoomi design system
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

- **D-01:** Category color map hardcoded: streaming=purple, software=blue, utilities=green, insurance=orange, fitness=red, other=gray. Unknown categories → gray.
- **D-02:** Detail screen lifecycle buttons conditioned on status (active→Pause+Cancel; paused→Resume+Cancel; cancelled→Reactivate).
- **D-03:** Pause action opens `PauseSubscriptionSheet` with optional "pause until" date picker via `SwitchListTile`.
- **D-04:** Export menu (CSV/JSON/PDF) stubbed as disabled `PopupMenuItem` entries — no tap action.
- **D-05:** `SubscriptionTrackerWidget` added to `dashboard_screen.dart` wrapped in `SubscriptionGuard(requiredTier: SubscriptionTier.premium)`.
- **D-06:** Single `SubscriptionTrackerCreateScreen` handles create and edit. When `subscriptionId` is provided → edit mode, loads existing data, calls `updateSubscription()` on submit.

### Claude's Discretion

- Category selector: dropdown with streaming/software/utilities/insurance/fitness/other options
- Currency selector: fetch from group currencies list (hardcoded list in `collection_screen.dart`; no separate API endpoint exists)
- Billing cycle selector: dropdown (weekly/monthly/quarterly/yearly)
- Contract duration: dropdown (none/monthly/quarterly/yearly/2yr/3yr)
- Amount formatting: `NumberFormat.simpleCurrency()` or `NumberFormat.compactCurrency()` — match existing codebase pattern

### Deferred Ideas (OUT OF SCOPE)

- Export CSV/JSON/PDF full implementation (Phase 65 stubs only)
- Inline category creation ("Add new" option) — not mentioned in CONTEXT.md
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| SUBT-05 | Dashboard screen: 4 stat cards, spend-by-category chart, multi-currency breakdown, upcoming renewals | `subscriptionTrackerStatsProvider` + `subscriptionTrackerUpcomingProvider` deliver all data; UI-SPEC defines layout precisely |
| SUBT-06 | List screen: searchable, filterable table with category and status chips | `subscriptionTrackerListControllerProvider` supports search + filter; filter state already in controller |
| SUBT-07 | Create/edit screen: full form + detail screen lifecycle actions + expenses screen + dashboard widget | Controllers for detail (`subscriptionTrackerDetailControllerProvider`) + list (create) exist; `subscriptionTrackerMonthlyHistoryProvider` for expenses; SubscriptionGuard for dashboard widget |
</phase_requirements>

---

## Summary

Phase 64 delivered a complete data layer: repository, two StateNotifier controllers, three FutureProvider aggregates (stats, upcoming, monthly history), and all routes pre-registered as placeholders in `app_router.dart`. Phase 65 replaces those placeholders with real screens and adds a dashboard integration widget.

All routes are already in `AppRoutes` and `app_router.dart`. The `subscriptionTrackerEdit` helper method is **missing** from `AppRoutes` — it must be added in Wave 0 alongside the `:id/edit` GoRoute. The l10n layer has 53 `subTracker*` keys in `app_en.arb` and `app_localizations.dart`; some UI-SPEC copywriting strings require new keys (e.g. "Save Subscription" CTA text, "Add subscription" FAB tooltip, section headers in their exact UI-SPEC wording). These must be audited per-screen in Wave 0.

The nearest parallel is `printing_dashboard_screen.dart` (Phase 63), which uses `SliverAppBar` + `CustomScrollView` + `SliverPadding(SliverList(SliverChildListDelegate(...)))` and a separate `PrintingSpoolsWidget` as the dashboard integration pattern. The subscription tracker screens should match this structure.

**Primary recommendation:** Follow the printing module pattern exactly. Use FutureProvider.autoDispose wrappers (already in `subscription_tracker_stats_provider.dart`) for dashboard data; use StateNotifier controllers for list and detail. Do NOT build a `subscriptionTrackerDashboardControllerProvider` — compose `subscriptionTrackerStatsProvider` + `subscriptionTrackerUpcomingProvider` directly in the dashboard screen.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Stats aggregation (monthly/yearly totals, counts) | API / Backend | — | `fetchStats()` returns `SubscriptionTrackerStats`; no client-side aggregation needed |
| Upcoming renewals list | API / Backend | — | `fetchUpcoming()` endpoint; client just renders |
| Monthly expense history (12 bars) | API / Backend | — | `fetchMonthlyHistory()` returns `List<MonthlySpend>` |
| Search + filter (name search, status, category) | Frontend (client-side + server-side hybrid) | — | Name search is client-side in `_applyLocalFilters()`; category/active filters trigger server refetch via `applyFilters()` |
| Subscription lifecycle (pause/resume/cancel/reactivate) | API / Backend | — | Controller delegates to repository; no optimistic updates |
| Status derivation (active/paused/cancelled) | Frontend Client | — | Derived from `isPaused` bool + `cancelledAt` nullability on `TrackedSubscriptionOut` — no explicit status field on model |
| Currency formatting | Frontend Client | — | `NumberFormat.simpleCurrency()` from `intl ^0.20.2` |
| Category badge colors | Frontend Client | — | Hardcoded Material Color map per D-01; not from API |
| Dashboard widget premium gate | Frontend Client | — | `SubscriptionGuard(requiredTier: SubscriptionTier.premium)` wraps widget in `dashboard_screen.dart` |

---

## Standard Stack

### Core (all already in pubspec — no new packages needed)

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| `flutter_riverpod` | ^2.6.1 | State management | Project-wide; all controllers use StateNotifier + FutureProvider |
| `go_router` | ^14.8.1 | Navigation | All routes already registered in `app_router.dart` |
| `fl_chart` | ^0.70.2 | `BarChart` for `MonthlyExpenseChart` | Already used in `shopping_spending_chart.dart`; exact same API |
| `intl` | ^0.20.2 | `NumberFormat` for currency formatting | Used in `items`, `dashboard`, `food` screens |
| `freezed_annotation` | ^2.4.4 | Model immutability | All subscription models already frozen |

### No New Packages

**This phase installs zero new packages.** All dependencies exist. [VERIFIED: pubspec.yaml]

---

## Package Legitimacy Audit

No packages added in this phase. Section not applicable.

---

## Architecture Patterns

### System Architecture Diagram

```
User interaction
       │
       ▼
Screen (ConsumerWidget / ConsumerStatefulWidget)
       │ ref.watch()
       ├─── FutureProvider.autoDispose ──► Repository.fetchStats() ──► GET /stats
       │       (subscriptionTrackerStatsProvider)
       ├─── FutureProvider.autoDispose ──► Repository.fetchUpcoming() ──► GET /upcoming
       │       (subscriptionTrackerUpcomingProvider)
       ├─── FutureProvider.autoDispose ──► Repository.fetchMonthlyHistory() ──► GET /monthly-history
       │       (subscriptionTrackerMonthlyHistoryProvider)
       ├─── StateNotifierProvider ──────► SubscriptionTrackerListController
       │       (subscriptionTrackerListControllerProvider)    │ load/refresh/search/filter
       │                                                      ▼
       │                                            Repository.fetchSubscriptions()
       └─── StateNotifierProvider.family ─► SubscriptionTrackerDetailController(id)
               (subscriptionTrackerDetailControllerProvider)   │ load/pause/resume/cancel/reactivate/update/delete
                                                               ▼
                                                     Repository.{lifecycle endpoints}
```

### Recommended Project Structure

```
lib/features/subscription_tracker/
├── data/
│   ├── subscription_tracker_repository.dart         [DONE — Phase 64]
│   ├── subscription_tracker_list_controller.dart    [DONE — Phase 64]
│   ├── subscription_tracker_detail_controller.dart  [DONE — Phase 64]
│   └── subscription_tracker_stats_provider.dart     [DONE — Phase 64]
├── models/
│   └── subscription_tracker_models.dart             [DONE — Phase 64]
└── ui/
    ├── subscription_tracker_dashboard_screen.dart   [MISSING — Phase 65]
    ├── subscription_tracker_list_screen.dart        [MISSING — Phase 65]
    ├── subscription_tracker_create_screen.dart      [MISSING — Phase 65]
    ├── subscription_tracker_detail_screen.dart      [MISSING — Phase 65]
    ├── subscription_tracker_expenses_screen.dart    [MISSING — Phase 65]
    └── widgets/
        ├── subscription_tracker_stats_grid.dart     [MISSING — Phase 65]
        ├── subscription_card.dart                   [MISSING — Phase 65]
        ├── category_badge.dart                      [MISSING — Phase 65]
        ├── billing_cycle_badge.dart                 [MISSING — Phase 65]
        ├── spend_breakdown_chart.dart               [MISSING — Phase 65]
        ├── monthly_expense_chart.dart               [MISSING — Phase 65]
        ├── pause_subscription_sheet.dart            [MISSING — Phase 65]
        └── subscription_tracker_widget.dart         [MISSING — Phase 65]
```

### Pattern 1: Dashboard Screen (FutureProvider composition)

The dashboard screen watches two FutureProviders and composes them. Do NOT add a new dashboard StateNotifier — use the existing `subscriptionTrackerStatsProvider` and `subscriptionTrackerUpcomingProvider` directly. [VERIFIED: codebase]

```dart
// Source: lib/features/subscription_tracker/data/subscription_tracker_stats_provider.dart
// Pattern matches printing_dashboard_screen.dart composition approach

class SubscriptionTrackerDashboardScreen extends ConsumerWidget {
  const SubscriptionTrackerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(subscriptionTrackerStatsProvider);
    final upcomingAsync = ref.watch(subscriptionTrackerUpcomingProvider);
    final density = ref.watch(appearanceNotifierProvider).density;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    // ...
  }
}
```

### Pattern 2: Status Derivation (no explicit status field)

`TrackedSubscriptionOut` has NO `status` field. Derive it from the two booleans: [VERIFIED: subscription_tracker_models.dart]

```dart
// Source: lib/features/subscription_tracker/models/subscription_tracker_models.dart
enum SubscriptionStatus { active, paused, cancelled }

SubscriptionStatus _statusOf(TrackedSubscriptionOut sub) {
  if (sub.cancelledAt != null) return SubscriptionStatus.cancelled;
  if (sub.isPaused) return SubscriptionStatus.paused;
  return SubscriptionStatus.active;
}
```

### Pattern 3: Router Wiring (placeholders → real screens)

All routes exist in `app_router.dart`. Replace `_buildPlaceholderScreen(...)` with actual screen constructors. The `:id/edit` sub-route is also needed (D-06) — currently MISSING from the registered routes. [VERIFIED: app_router.dart]

**Missing items in `app_router.dart`:**
1. `:id/edit` sub-route under `/subscription-tracker/:id` — needed for D-06 edit mode
2. `AppRoutes.subscriptionTrackerEdit(String id)` static method — needed for navigation

```dart
// In AppRoutes abstract class — add alongside subscriptionTrackerDetail:
static String subscriptionTrackerEdit(String id) => '/subscription-tracker/$id/edit';
```

```dart
// In GoRoute path: ':id' routes list — add:
GoRoute(
  path: 'edit',
  builder: (c, s) => SubscriptionTrackerCreateScreen(
    subscriptionId: s.pathParameters['id']!,
  ),
),
```

### Pattern 4: BarChart (MonthlyExpenseChart)

Directly matches `shopping_spending_chart.dart`. [VERIFIED: lib/features/shopping/ui/widgets/shopping_spending_chart.dart]

```dart
// Source: lib/features/shopping/ui/widgets/shopping_spending_chart.dart
SizedBox(
  height: 200,
  child: BarChart(
    BarChartData(
      barGroups: data.asMap().entries.map((e) => BarChartGroupData(
        x: e.key,
        barRods: [BarChartRodData(toY: e.value.total, color: colors.accent, width: 16)],
      )).toList(),
      titlesData: FlTitlesData(
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true,
          getTitlesWidget: (val, _) => Text(data[val.toInt()].month, ...))),
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      gridData: const FlGridData(show: false),
      borderData: FlBorderData(show: false),
      barTouchData: BarTouchData(enabled: true),
    ),
  ),
)
```

### Pattern 5: ConfirmDeleteSheet reuse

The `ConfirmDeleteSheet` core widget accepts `icon`, `title`, `description`, `onConfirm`, `destructiveLabel`, `keepLabel`. Reuse it for both the delete confirmation and the cancel-subscription confirmation. [VERIFIED: lib/core/widgets/confirm_delete_sheet.dart]

### Pattern 6: SpendBreakdownChart (NOT fl_chart)

`SpendBreakdownChart` uses `LinearProgressIndicator` per category row — not a `BarChart`. This is simpler and avoids fl_chart dependency for this widget. [VERIFIED: 65-UI-SPEC.md]

```dart
// Source: 65-UI-SPEC.md widget contract
LinearProgressIndicator(
  value: amount / maxAmount,
  minHeight: HoomiSpacing.xs,  // 4dp
  backgroundColor: colors.surfaceAlt,
  valueColor: AlwaysStoppedAnimation(_categoryColor(category)),
)
```

### Pattern 7: Dashboard Widget Integration

Match `PrintingSpoolsWidget` integration pattern in `dashboard_screen.dart`: [VERIFIED: lib/features/dashboard/ui/dashboard_screen.dart]

```dart
// In dashboard_screen.dart SliverList — add after PrintingSpoolsWidget section:
const SizedBox(height: HoomiSpacing.lg),
const SectionHeader(label: 'Subscriptions'),
const SizedBox(height: HoomiSpacing.sm),
const SubscriptionGuard(
  requiredTier: SubscriptionTier.premium,
  featureName: 'Subscriptions',
  child: SubscriptionTrackerWidget(),
),
```

### Pattern 8: Currency Selector

No `/api/v1/group/currencies` endpoint exists. The codebase uses a **hardcoded list** of 10 currencies in `collection_screen.dart`. [VERIFIED: lib/features/settings/ui/collection_screen.dart]

Use the same hardcoded list (or a shared constant):
```dart
static const _currencies = [
  ('USD', 'USD — US Dollar'), ('EUR', 'EUR — Euro'), ('GBP', 'GBP — British Pound'),
  ('AED', 'AED — UAE Dirham'), ('SAR', 'SAR — Saudi Riyal'), ('EGP', 'EGP — Egyptian Pound'),
  ('TRY', 'TRY — Turkish Lira'), ('INR', 'INR — Indian Rupee'),
  ('CNY', 'CNY — Chinese Yuan'), ('JPY', 'JPY — Japanese Yen'),
];
```

### Anti-Patterns to Avoid

- **Custom dashboard controller:** Don't create a `subscriptionTrackerDashboardControllerProvider` StateNotifier. The stats and upcoming data already have their own FutureProvider.autoDispose providers. Use them directly.
- **Optimistic updates for lifecycle actions:** The UI-SPEC explicitly disallows these. Wait for server confirmation before updating UI.
- **HoomiCard for stat cards:** The existing `StatCard` widget (`lib/features/dashboard/ui/widgets/stat_card.dart`) is reusable and already handles loading skeletons. Prefer it over a custom card — but note the UI-SPEC calls for `GridView.count(crossAxisCount: 2)` wrapping, not the row layout used in printing.
- **Raw hex values:** All colors must use `HoomiColors` tokens or Material Colors for the category map (D-01 acceptable exception).
- **Literal doubles in layout:** Use `HoomiSpacing.*` constants exclusively.
- **`context.go()` for push navigation:** Use `context.push()` for screen-to-screen navigation within the module (preserves back stack).

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Delete confirmation | Custom AlertDialog | `ConfirmDeleteSheet` | Already handles styling, danger button, keep button |
| Bar chart | Custom canvas drawing | `fl_chart BarChart` | Already used; exact pattern in `shopping_spending_chart.dart` |
| Spend breakdown | fl_chart horizontal bars | `LinearProgressIndicator` per row | UI-SPEC explicitly specifies LinearProgressIndicator, simpler |
| Premium gating | Custom tier check | `SubscriptionGuard(requiredTier: SubscriptionTier.premium)` | Already handles loading, error, and upgrade prompt |
| Loading state | Custom spinner | `LoadingView(message: ...)` | Core widget, used by all other module screens |
| Error state | Custom error UI | `ErrorView(message:, retryLabel:, onRetry:)` | Core widget |
| Empty state | Custom empty UI | `EmptyStateView(icon:, title:, subtitle:, action:)` | Core widget |
| Card container | Custom container | `HoomiCard` | Handles elevation, theme, density-aware padding |
| Currency formatting | Custom format function | `NumberFormat.simpleCurrency()` from `intl` | Established pattern in items and food screens |

---

## Common Pitfalls

### Pitfall 1: Status Derivation — No Enum on Model

**What goes wrong:** `TrackedSubscriptionOut` has no `status` field. Code that does `subscription.status` won't compile.

**Why it happens:** The backend encodes status via `isPaused` (bool) and `cancelledAt` (nullable DateTime).

**How to avoid:** Define a local helper or extension:
```dart
// cancelled = cancelledAt != null; paused = isPaused; else active
```
**Warning signs:** `NoSuchMethodError` on `status` at runtime.

### Pitfall 2: Missing Edit Route

**What goes wrong:** `AppRoutes.subscriptionTrackerEdit(id)` doesn't exist. Navigation to edit screen crashes with a null/method-not-found error.

**Why it happens:** Phase 64 only added routes up to `/:id` with a placeholder; no `/:id/edit` sub-route was registered, and no `subscriptionTrackerEdit` static method exists in `AppRoutes`.

**How to avoid:** Wave 0 must add both the static method and the GoRoute sub-route.

**Warning signs:** `flutter analyze` passes (it's a runtime error), but pressing "Edit" crashes the app.

### Pitfall 3: L10n Key Gaps

**What goes wrong:** UI-SPEC copywriting strings reference `AppLocalizations` getters that don't exist, causing compile errors.

**Why it happens:** Phase 64 added 53 `subTracker*` keys, but the UI-SPEC defines some strings that don't map directly. Examples:
- "Save Subscription" (AppBar CTA) — not in ARB; closest is `subTrackerCreateTitle` ("Add Subscription")
- "Add subscription" (FAB tooltip) — not in ARB
- "Spending by Category" section header — not in ARB (only `subTrackerSpendByCategory` exists, check casing)
- "Upcoming Renewals" section header — `subTrackerUpcoming` exists ("Upcoming Renewals") ✓
- "No subscriptions yet" — `subTrackerNoSubscriptions` exists ✓

**How to avoid:** Wave 0 must audit every string in the copywriting contract against the ARB, add missing keys to both `app_en.arb` and `app_ar.arb`, and run `flutter gen-l10n`.

**Warning signs:** Compile error `The getter 'subTrackerXxx' isn't defined for the type 'AppLocalizations'`.

### Pitfall 4: FutureProvider.autoDispose — Data Disappears on Navigation

**What goes wrong:** Navigating away from the dashboard and back re-fetches stats from scratch, causing a loading flash every time.

**Why it happens:** `FutureProvider.autoDispose` disposes when the widget tree no longer watches it. Returning to the screen creates a fresh fetch.

**How to avoid:** This is acceptable behavior for this phase (per architecture decision in Phase 64 provider design). Don't add `.keepAlive()` caching unless there's explicit user-visible jank. The `RefreshIndicator` wrapping handles pull-to-refresh.

**Warning signs:** Users report "loading spinner on every tab switch" — address in a polish phase.

### Pitfall 5: SubscriptionGuard Dashboard Import

**What goes wrong:** `SubscriptionTrackerWidget` is added to `dashboard_screen.dart` but the import is forgotten, causing a compile error.

**Why it happens:** The dashboard screen file already imports `PrintingSpoolsWidget` and `SubscriptionGuard`. Adding the tracker widget needs its import path.

**How to avoid:** Add import `'../../subscription_tracker/ui/widgets/subscription_tracker_widget.dart'` alongside the printing import in `dashboard_screen.dart`.

### Pitfall 6: `cancelledAt` vs `cancelBy` Confusion

**What goes wrong:** `cancelBy` is an optional future deadline date (when to cancel). `cancelledAt` is when it WAS cancelled. Using `cancelBy != null` to detect cancelled status is wrong.

**Why it happens:** Both are nullable DateTimes on `TrackedSubscriptionOut` and look similar.

**How to avoid:** `cancelledAt != null` → subscription is cancelled. `cancelBy` → contract end date (display in info section).

---

## Code Examples

### Currency Formatting (existing codebase pattern)

```dart
// Source: lib/features/items/ui/widgets/item_card.dart
final currencyFormat = NumberFormat.simpleCurrency(locale: locale);
final formatted = currencyFormat.format(amount);

// For subscription tracker — show amount + currency code explicitly:
// Since we know the currency code, use:
final formatted = NumberFormat.currency(symbol: currencyCode, decimalDigits: 2).format(amount);
// e.g. "USD 9.99" or use simpleCurrency if auto-detection is sufficient
```

### SectionHeader usage

```dart
// Source: lib/features/printing/ui/printing_dashboard_screen.dart
SectionHeader(label: l10n.subTrackerSpendByCategory),
```

`SectionHeader` takes `label` (required), optional `actionLabel` + `onAction`. [VERIFIED: lib/core/widgets/section_header.dart]

### ConfirmDeleteSheet for subscription cancel

```dart
// Source: lib/core/widgets/confirm_delete_sheet.dart
showModalBottomSheet<void>(
  context: context,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
  ),
  builder: (_) => ConfirmDeleteSheet(
    icon: Icons.cancel_outlined,
    title: 'Cancel "${subscription.name}"?',
    description: 'This marks the subscription as cancelled. You can reactivate it later.',
    destructiveLabel: 'Cancel subscription',
    keepLabel: 'Keep',
    onConfirm: () => ref.read(
      subscriptionTrackerDetailControllerProvider(id).notifier,
    ).cancel(),
  ),
);
```

---

## State of the Art

| Old Approach | Current Approach | Impact |
|--------------|------------------|--------|
| Custom status enum on model | Derive status from `isPaused` + `cancelledAt` | Must compute locally — no server status string |
| Separate create/edit screens | Single screen with optional `subscriptionId` (D-06) | Half the files; matches Food and Recipes pattern |
| fl_chart for all charts | LinearProgressIndicator for category breakdown, BarChart for monthly only | LinearProgressIndicator is simpler; fl_chart only where time-series bars are needed |

---

## Runtime State Inventory

Not applicable — greenfield UI files only. No rename/migration. No stored state to update.

---

## Environment Availability

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| `fl_chart` | `MonthlyExpenseChart` | ✓ | ^0.70.2 | — |
| `intl` | Currency formatting | ✓ | ^0.20.2 | — |
| `flutter_riverpod` | All screens | ✓ | ^2.6.1 | — |
| `go_router` | Navigation | ✓ | ^14.8.1 | — |
| Flutter gen-l10n | New ARB keys | ✓ | (Flutter SDK) | — |

All dependencies available. [VERIFIED: pubspec.yaml]

---

## Validation Architecture

Framework: `flutter analyze` (project has no unit test infrastructure for UI). Per project convention, passing `flutter analyze` with 0 errors is the gate.

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command |
|--------|----------|-----------|-------------------|
| SUBT-05 | Dashboard shows stats + chart + upcoming | Manual visual + analyze | `flutter analyze` |
| SUBT-06 | List screen search + filter | Manual visual + analyze | `flutter analyze` |
| SUBT-07 | Create/edit form, detail lifecycle, expenses, dashboard widget | Manual visual + analyze | `flutter analyze` |

### Sampling Rate

- Per task commit: `flutter analyze --no-fatal-infos`
- Phase gate: `flutter analyze` reports 0 errors before `/gsd:verify-work`

---

## Security Domain

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | No | Auth handled upstream by `authControllerProvider` redirect |
| V3 Session Management | No | Session managed by dio interceptors |
| V4 Access Control | Yes | `SubscriptionGuard(requiredTier: SubscriptionTier.premium)` for dashboard widget; router-level redirect already in place |
| V5 Input Validation | Yes | Form validation on create screen (name required, amount required, date required) |
| V6 Cryptography | No | No crypto in UI layer |

---

## Open Questions (RESOLVED)

1. **L10n key coverage for exact UI-SPEC strings**
   - What we know: 53 `subTracker*` keys exist; ARB has keys for most concepts.
   - What's unclear: Some UI-SPEC strings ("Save Subscription", "Add subscription" FAB tooltip, status banner labels "Active"/"Paused"/"Cancelled") may need new keys or reuse of existing generic keys.
   - Recommendation: Wave 0 task audits every string in the copywriting contract; adds missing keys before any screen is built.

2. **Currency picker UX — sheet vs inline dropdown**
   - What we know: No currencies API; hardcoded list of 10 in `collection_screen.dart`.
   - What's unclear: UI-SPEC says "tappable → sheet with group currencies from API" — but there's no API.
   - Recommendation: Use a `DropdownButtonFormField` with the hardcoded 10-currency list. Simpler than a sheet; no API call needed. This is Claude's discretion territory.

3. **`startedAt` field on create form**
   - What we know: `TrackedSubscriptionCreate` requires `startedAt`. UI-SPEC omits it from the form (only shows `nextBillingDate`).
   - What's unclear: Should `startedAt` default to today when creating, or be shown to the user?
   - Recommendation: Default `startedAt = DateTime.now()` silently on create; don't add a UI field (matches UI-SPEC intent).

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | Currency selector uses hardcoded 10-currency list (no `/api/v1/group/currencies` endpoint) | Architecture Patterns / Pitfalls | If endpoint exists, create a FutureProvider for it instead |
| A2 | `startedAt` defaults to `DateTime.now()` on create (not shown in form) | Open Questions | If backend rejects `now()` as invalid, form submission fails |
| A3 | `StatCard` widget can be reused for the 4 subscription stat cards (or a new implementation follows its pattern) | Architecture Patterns | Minor: worst case is a custom grid card |

---

## Sources

### Primary (HIGH confidence — verified in codebase)
- `lib/features/subscription_tracker/data/` — all Phase 64 controllers, repository, stats providers
- `lib/features/subscription_tracker/models/subscription_tracker_models.dart` — confirmed model fields
- `lib/core/routing/app_router.dart` — confirmed route registration, placeholder builders, AppRoutes constants
- `lib/features/shopping/ui/widgets/shopping_spending_chart.dart` — confirmed fl_chart BarChart pattern
- `lib/features/printing/ui/printing_dashboard_screen.dart` — confirmed SliverAppBar + CustomScrollView pattern
- `lib/features/printing/ui/widgets/printing_spools_widget.dart` — confirmed dashboard widget integration pattern
- `lib/features/dashboard/ui/dashboard_screen.dart` — confirmed SubscriptionGuard + SectionHeader pattern
- `lib/features/payments/ui/widgets/subscription_guard.dart` — confirmed SubscriptionGuard API
- `lib/core/widgets/confirm_delete_sheet.dart` — confirmed ConfirmDeleteSheet API
- `lib/core/widgets/hoomi_card.dart` — confirmed HoomiCard API
- `lib/features/dashboard/ui/widgets/stat_card.dart` — confirmed StatCard with skeleton support
- `lib/l10n/app_localizations.dart` — confirmed 53 subTracker getter signatures
- `lib/l10n/app_en.arb` — confirmed all 53 subTracker key values
- `lib/features/settings/ui/collection_screen.dart` — confirmed hardcoded currency list pattern
- `pubspec.yaml` — confirmed fl_chart ^0.70.2, intl ^0.20.2, all other deps

### Secondary (MEDIUM confidence)
- `65-CONTEXT.md` — locked decisions D-01 through D-06
- `65-UI-SPEC.md` — widget contracts, copywriting table, layout specs

---

## Metadata

**Confidence breakdown:**
- Phase 64 output (controllers/models/routes): HIGH — read all source files directly
- Standard stack: HIGH — verified in pubspec.yaml
- Architecture patterns: HIGH — verified against printing and dashboard module patterns
- L10n gaps: MEDIUM — 53 keys confirmed, exact gap set requires per-string audit in Wave 0
- Route gap (edit route): HIGH — confirmed absent from app_router.dart
- Currency API: HIGH — confirmed no endpoint; hardcoded list pattern verified

**Research date:** 2026-05-22
**Valid until:** 2026-06-22 (stable Flutter/Riverpod ecosystem; data layer locked by Phase 64)
