# Phase 94: Batch Screens + Meal-Plan Polish + L10n Cleanup — UI Design Contract

**Phase:** 94 of v7.3 Pantry Parity
**Status:** Approved (autonomous — no UI-researcher subagent available; defaults applied from CONTEXT.md and existing pantry widget patterns)
**Date:** 2026-07-11

---

## Purpose

Lock the visual + interaction contracts for three deliverables before implementation:

1. `FoodBatchesScreen` + `SuppliesBatchesScreen` (replace placeholder routes)
2. `MealPlanDaySheet` notes field + coverUrl placeholder resolution
3. Hardcoded-string cleanup in `locations_screen.dart`, dashboard widgets, and navigation destinations

---

## 1. Existing System Tokens (locked — reuse, do not redefine)

All spacing/typography/color come from existing Hoomi design tokens. No new tokens.

### Spacing (`HoomiSpacing`)
- `xs` 4, `sm` 8, `md` 12, `lg` 16, `xl` 24, `xxl` 32
- `radiusSm` 8, `radiusMd` 12, `radiusLg` 16, `radiusXl` 24, `radiusFull` 999

### Typography (Material TextTheme)
- `titleLarge` (22/w700) — page titles, sheet titles
- `titleMedium` (16/w700) — section titles, card titles
- `bodyLarge` (16/w400) — body content, primary values
- `bodyMedium` (14/w400) — secondary body
- `bodySmall` (12.5/w400) — captions, meta
- `labelLarge` (14/w600) — button labels
- `labelSmall` (11/w500) — SectionHeader uppercase

### Color (`HoomiColors`)
- `surface` — page background
- `surfaceAlt` — alt surface (form fills, chip backgrounds)
- `ink` — primary text
- `inkSoft` — secondary text
- `inkMuted` — tertiary text / placeholders
- `accent` / `accentSoft` / `accentInk` — primary actions
- `success`, `warning`, `danger`, `info` — semantic
- `hairlineSoft` — borders, dividers, drag handles

### Components (reuse existing)
- `LoadingView` (full-screen skeleton + label)
- `ErrorView` (icon + message + retry button)
- `SectionHeader` (uppercase 12.5/w500 + optional right action)
- `ConfirmDeleteSheet` (destructive confirmation)
- `PantryBatchFormSheet` (extended this phase — see §3)

---

## 2. FoodBatchesScreen + SuppliesBatchesScreen

### Layout

```
┌──────────────────────────────────────────────────┐
│ ← Batches                              [+] Add    │  ← SliverAppBar.large 28/w800
├──────────────────────────────────────────────────┤
│ ┌──────────────────────────────────────────────┐ │
│ │ Qty 2.5                       [edit] [×]     │ │  ← PantryBatchCard
│ │ Lot ABC123 • Manufacturer Foo                │ │
│ │ Expires Mar 15, 2026                         │ │
│ │ Notes: Optional free text                    │ │
│ └──────────────────────────────────────────────┘ │
│ ┌──────────────────────────────────────────────┐ │
│ │ Qty 1.0                       [edit] [×]     │ │
│ │ ...                                          │ │
│ └──────────────────────────────────────────────┘ │
└──────────────────────────────────────────────────┘
```

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Screen pattern | `Scaffold(body: RefreshIndicator(child: CustomScrollView(slivers: [SliverAppBar.large, SliverList])))` — matches FoodItemsListScreen and SuppliesListScreen |
| TopBar | SliverAppBar.large, 28/w800 title `Batches` (l10n), back arrow auto, trailing `+` IconButton opens `PantryBatchFormSheet(mode: addBatch)` |
| Loading state | `LoadingView(message: l10n.pantryBatchesLoading)` |
| Error state | `ErrorView(message: l10n.pantryBatchesError, retryLabel: l10n.commonRetry, onRetry: controller.refresh)` |
| Empty state | Centered Column: icon `Icons.inventory_2_outlined` 64dp `colors.inkMuted` + titleLarge "No batches yet" + bodyMedium subtitle + FilledButton "Add first batch" |
| Card spacing | HoomiSpacing.md vertical gap between cards; horizontal padding HoomiSpacing.lg |
| Card content | Qty (numberLarge), batch meta row (lot • manufacturer), expiry date with relative color (red <7d, orange <30d, ink otherwise) |
| Card actions | IconButton edit (pencil) + IconButton delete (trash, danger color) — same row, trailing |
| FAB | None — use TopBar `+` instead, matches existing food/supplies list pattern |
| Pull-to-refresh | `RefreshIndicator` on controller.refresh |
| FEFO ordering | Server returns ordered — display as-is. No client sort. |
| Edit flow | Tap edit → `PantryBatchFormSheet(mode: editBatch, initialBatch: batch)` |
| Delete flow | Tap delete → `ConfirmDeleteSheet(title, description, onConfirm: () => controller.deleteBatch(...))` |

### Food vs Supplies Batch Row Differences

| Field | Food | Supplies |
|-------|------|----------|
| Expiry date | Required prominent (FEFO critical) | Hidden (not a model field) |
| Price | Shown when present | Shown when present |
| Lot/batch/manufacturer | All shown | All shown |

**Implementation:** Two screens share a base `PantryBatchListView` widget that takes a header-less vs expiry-row-having variant. See §3 for form sheet sharing.

### l10n Keys (new)

```
pantryBatchesTitle           "Batches"  (food + supplies)
pantryBatchesLoading         "Loading batches..."
pantryBatchesError           "Could not load batches."
pantryBatchesEmptyTitle      "No batches yet"
pantryBatchesEmptyBody       "Add a batch to track stock and expiry."
pantryBatchesEmptyCta        "Add first batch"
pantryBatchExpiredPrefix     "Expired {0}"       (placeholder date string)
pantryBatchExpiresIn         "Expires {0}"       (date format)
pantryBatchLotLabel          "Lot"
pantryBatchManufacturerLabel "Manufacturer"
pantryBatchPriceLabel        "Price"
```

---

## 3. PantryBatchFormSheet Refactor

### Goal

Current sheet hardcodes `SupplyItemBatchCreate/Update/Out`. Extend to accept both Food and Supplies batches via a sealed-class payload.

### Decision: Generic type parameter (NOT sealed class)

The CONTEXT.md leaves the choice open: "pick whichever is shorter; default to sealed if both yield ~similar line count". A sealed-class payload introduces an extra discriminator type and `switch` boilerplate. A generic with `FoodItemBatchCreate | SupplyItemBatchCreate` is simpler: same union, no extra adapter. Ponytail pick: **generic + union**.

### API Surface

```dart
class PantryBatchFormSheet<T> extends ConsumerStatefulWidget {
  PantryBatchFormSheet({
    required PantryBatchFormMode mode,
    T? initialBatch,  // FoodItemBatchOut? | SupplyItemBatchOut?
    required Future<void> Function(FoodItemBatchCreate | SupplyItemBatchCreate) onSubmit,
    this.kind = PantryBatchKind.supplies,  // toggles which fields are shown
  });
}

enum PantryBatchKind { food, supplies }
```

`food` shows expiry date field; `supplies` hides it. Both reuse the same quantity / notes / purchaseDate / batchNumber / lotNumber / manufacturer fields.

### Visual Contracts (unchanged from existing sheet)

- Same `Padding(EdgeInsets.fromLTRB(md, lg, md, viewInsets.bottom + lg))` shell
- Same `SingleChildScrollView(Column)` with `titleLarge` + `TextField(qty)` + `TextField(notes, maxLines: 2)` + `ListTile(purchaseDate)` + Cancel/Save row
- Cancel button = `OutlinedButton`, Save button = `FilledButton` with accent
- Validation: qty required + > 0 (existing messages reused)
- Save button shows `CircularProgressIndicator(strokeWidth: 2, color: colors.accentInk)` during submit

### Caller Pattern

```dart
showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  builder: (_) => PantryBatchFormSheet<FoodItemBatchOut>(
    mode: PantryBatchFormMode.addBatch,
    kind: PantryBatchKind.food,
    onSubmit: (req) async {
      // req is dynamic FoodItemBatchCreate here; narrow with switch on kind
      await ref.read(foodDetailControllerProvider(id).notifier).addBatch(req as FoodItemBatchCreate);
    },
  ),
);
```

Ponytail: the union return type forces `as` cast in caller; that cast is the ceiling. Add a typed wrapper per domain if/when callers multiply.

---

## 4. MealPlanDaySheet — Notes + coverUrl Resolution

### Existing Flow (already in code)

- Tap calendar day → `showModalBottomSheet(MealPlanDaySheet(selectedDate, rangeKey))`
- Existing entries list with delete X button
- Dropdown: recipe + meal slot
- FilledButton "Assign"

### Additions

1. **Notes field** — multi-line `TextField(maxLines: 3)` between meal slot dropdown and Assign button. Bound to `MealPlanCreate.notes`. Default empty.
2. **Recipe coverUrl resolution** — when rendering existing entries, if `entry.coverUrl` is non-null:
   - Treat as relative path → resolve via `Uri.parse(currentBaseUrl + coverUrl)` (helper in `meal_plan_calendar_screen.dart`)
   - Render as 48dp circular `CircleAvatar(backgroundImage: NetworkImage(...))` next to recipe name in entry ListTile
   - When null → render 48dp `CircleAvatar(backgroundColor: colors.surfaceAlt, child: Icon(Icons.restaurant, color: colors.inkMuted))` placeholder

### Helper

```dart
String resolveCoverUrl(String? relativeOrNull) {
  if (relativeOrNull == null || relativeOrNull.isEmpty) return '';
  if (relativeOrNull.startsWith('http://') || relativeOrNull.startsWith('https://')) {
    return relativeOrNull;
  }
  // currentBaseUrl read from AppConfig (existing accessor)
  return '${AppConfig.currentBaseUrl}$relativeOrNull';
}
```

Ponytail: 1 guard covers three cases (null/empty/absolute/relative). Add unit test for the helper.

### Visual Contracts

| Aspect | Decision |
|--------|----------|
| Notes field | Insert between meal-slot dropdown and Assign button. Filled, surfaceAlt bg, radiusMd. labelText "Notes (optional)" |
| Notes row in existing entry | If non-empty, render bodyMedium below entry title in inkSoft italic |
| Cover avatar | 48dp CircleAvatar leading on entry ListTile. When null → placeholder icon avatar (inkMuted bg + Icons.restaurant) |
| Cover loading | Use existing `CachedNetworkImage` if available, else plain `Image.network`. Keep it simple — placeholder while loading. |

### l10n Keys (new)

```
mealPlanNotesLabel           "Notes (optional)"
```

---

## 5. L10n Cleanup

### Files

- `lib/l10n/app_en.arb` — add keys
- `lib/l10n/app_de.arb` — selective German pattern (per STATE.md line 161: file is partial stub, English fallback)
- `lib/l10n/app_ar.arb` — translate all new keys

### Hardcoded Strings to Replace

#### `lib/features/locations/ui/locations_screen.dart`

| Line | Current | Replacement key |
|------|---------|-----------------|
| 40 | `'Failed to refresh locations. Check your connection.'` | `locationsRefreshError` |
| 46 | `'Retry'` | `commonRetry` (check existence; fallback add `commonRetry`) |
| 61 | `'Loading locations...'` | `locationsLoading` |
| 63 | `'Loading locations...'` (semantics) | reuse `locationsLoading` |
| 75 | `'Hoomi could not load locations...'` | `locationsLoadError` |
| 78 | `'Reload Locations'` | `locationsReloadAction` |
| 89 | `'Add Location'` (tooltip) | `locationsAddTooltip` |
| 157 | `'Tags'` | `navTags` |

#### `lib/features/dashboard/ui/widgets/`

| File | Current | Replacement key |
|------|---------|-----------------|
| `active_shopping_list_widget.dart:45` | `'No active shopping list'` | `dashboardNoActiveShoppingList` |
| `gated_stats_section.dart:51` | `'Maintenance Costs'` | `dashboardMaintenanceCostsLabel` |
| `gated_stats_section.dart:83` | `'Upcoming Maintenance'` | `dashboardUpcomingMaintenanceLabel` |
| `maintenance_alerts_section.dart:33` | `'Maintenance Alerts'` | `dashboardMaintenanceTitle` |
| `maintenance_alerts_section.dart:105` | `'Maintenance alert for {itemName}. Status: {status}.'` | `dashboardMaintenanceAlertSemantics` |
| `stat_card.dart:141` | `'Upgrade to unlock'` | `upgradeToUnlock` |

#### `lib/features/dashboard/ui/widgets/active_shopping_list_widget.dart`

Also count → `dashboardShoppingListItemsCount(int)` — currently hardcoded `${count} items`.

#### `lib/core/routing/navigation_destinations.dart`

| Line | Current | Replacement key |
|------|---------|-----------------|
| 295 | `'Tags'` | `navTags` |

### Existing l10n Keys to Verify (CONTEXT.md mentions `foodWarningViewAll`)

Already exists per `grep`. No action. Run `flutter gen-l10n` and confirm no missing-key warnings in analyze.

### New l10n Keys Summary

```
dashboardPantryExpiryTitle            "Pantry Expiry"
dashboardNoActiveShoppingList         "No active shopping list"
dashboardShoppingListItemsCount       "{count} items"     (int param)
dashboardMaintenanceTitle             "Maintenance Alerts"
dashboardMaintenanceCostsLabel        "Maintenance Costs"
dashboardUpcomingMaintenanceLabel     "Upcoming Maintenance"
dashboardMaintenanceAlertSemantics    "Maintenance alert for {itemName}. Status: {status}."  (multiline placeholder)
upgradeToUnlock                       "Upgrade to unlock"
navTags                               "Tags"
commonRetry                           "Retry"             (if not already present)
locationsRefreshError                 "Failed to refresh locations. Check your connection."
locationsLoading                      "Loading locations..."
locationsLoadError                    "Hoomi could not load locations. Check the connection and try again."
locationsReloadAction                 "Reload Locations"
locationsAddTooltip                   "Add Location"
pantryBatchesTitle                    "Batches"
pantryBatchesLoading                  "Loading batches..."
pantryBatchesError                    "Could not load batches."
pantryBatchesEmptyTitle               "No batches yet"
pantryBatchesEmptyBody                "Add a batch to track stock and expiry."
pantryBatchesEmptyCta                 "Add first batch"
pantryBatchLotLabel                   "Lot"
pantryBatchManufacturerLabel          "Manufacturer"
pantryBatchPriceLabel                 "Price"
mealPlanNotesLabel                    "Notes (optional)"
```

Total new keys: ~22 (en + ar). German: reuse selective pattern (add German for selected major strings only).

---

## 6. Verification Checklist

After implementation, verify:

- [ ] Both batch screens render with SliverAppBar.large 28/w800 title
- [ ] `LoadingView`, `ErrorView`, and empty state all use the same skeleton pattern as existing Food/Supplies list screens
- [ ] FEFO order is preserved (no client sort)
- [ ] `PantryBatchFormSheet` works for both food and supplies without code duplication
- [ ] `MealPlanDaySheet` shows notes field + coverUrl avatar
- [ ] All hardcoded strings in scope replaced with `l10n.fooBar` references
- [ ] `flutter gen-l10n` succeeds; en/ar key counts match
- [ ] `flutter analyze` passes (no missing-key warnings)
- [ ] `flutter test` passes for new + existing tests
- [ ] No new routes added without router registration

---

## 7. Out of Scope (deferred)

- Visual polish beyond spec above (no animations, no hero transitions)
- Bulk batch actions (delete all, edit all) — single-row only
- Search/filter for batch list — FEFO order is the only sort
- Reorder batch rows — server-side ordering is authoritative
- New German translations for non-critical strings (selective pattern per STATE.md)