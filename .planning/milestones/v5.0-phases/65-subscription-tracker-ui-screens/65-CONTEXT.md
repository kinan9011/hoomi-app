# Phase 65: Subscription Tracker UI Screens - Context

**Gathered:** 2026-05-22
**Status:** Ready for planning
**Depends on:** Phase 64 (models, repo, controllers, routes)

<domain>
## Phase Boundary

Build all UI screens and widgets for the Subscription Tracker module. Phase 64 provides the data layer. This phase creates 5 screens + ~6 widgets + 1 dashboard integration widget.

Reference implementation: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/subscriptions/frontend/`

### Deliverables

**5 Screens:**
1. `subscription_tracker_dashboard_screen.dart` — Main `/subscription-tracker`: 4 stat cards, spend-by-category chart, multi-currency breakdown, upcoming renewals grid
2. `subscription_tracker_list_screen.dart` — `/subscription-tracker/all`: Full sortable list with search, filter by category/status
3. `subscription_tracker_create_screen.dart` — `/subscription-tracker/create`: Full form (also reusable for edit with optional ID)
4. `subscription_tracker_detail_screen.dart` — `/subscription-tracker/:id`: Status banner, key info, lifecycle actions (pause/resume/cancel/reactivate), edit, delete
5. `subscription_tracker_expenses_screen.dart` — `/subscription-tracker/expenses`: 12-month expense chart, subscriptions table with monthly amounts, export menu

**~6 Widgets:**
- `billing_cycle_badge.dart` — Localized billing cycle label pill
- `category_badge.dart` — Color-coded category pill (streaming=purple, software=blue, utilities=green, insurance=orange, fitness=red, other=gray)
- `spend_breakdown_chart.dart` — Horizontal bar chart per-category monthly spend
- `subscription_tracker_stats_grid.dart` — 4 stat cards (monthly total, yearly total, active count, cancelled count)
- `monthly_expense_chart.dart` — fl_chart BarChart, 12-month expense history
- `subscription_card.dart` — List card (name, provider, amount+currency, cycle badge, category badge, next billing)

**1 Dashboard Widget:**
- `subscription_tracker_widget.dart` — Monthly total + trend indicator (% vs last month), annual projection, next payment card

### Reference UI (Vue.js → Flutter mapping)

| Vue Page | Flutter Screen | Key Components |
|----------|---------------|----------------|
| `pages/subscriptions/index.vue` | `subscription_tracker_dashboard_screen.dart` | Stats grid, SpendBreakdown, upcoming renewals |
| `pages/subscriptions/all.vue` | `subscription_tracker_list_screen.dart` | Search, filter chips, sortable list |
| `pages/subscriptions/create.vue` | `subscription_tracker_create_screen.dart` | Full form, category selector, currency picker |
| `pages/subscriptions/[id].vue` | `subscription_tracker_detail_screen.dart` | Status banner, action buttons, edit form |
| `pages/subscriptions/expenses.vue` | `subscription_tracker_expenses_screen.dart` | Monthly chart, table, export |
| `dashboard/Subscriptions.vue` | `subscription_tracker_widget.dart` | Monthly total, trend, next payment |

</domain>

<decisions>
## Implementation Decisions

### Category Colors
- **D-01:** Hardcoded color map: streaming=purple, software=blue, utilities=green, insurance=orange, fitness=red, other=gray. Extensible — unknown categories get gray.

### Lifecycle Action UI
- **D-02:** Detail screen shows conditional action buttons based on state:
  - Active: show Pause + Cancel buttons
  - Paused: show Resume + Cancel buttons
  - Cancelled: show Reactivate button
- **D-03:** Pause action opens sheet with optional "pause until" date picker.

### Expense Export
- **D-04:** Export menu items (CSV/JSON/PDF) stubbed initially as disabled menu entries. Full implementation deferred to polish phase.

### Dashboard Integration
- **D-05:** Add `SubscriptionTrackerWidget` to `dashboard_screen.dart` wrapped in `SubscriptionGuard(requiredTier: SubscriptionTier.premium)`.

### Create/Edit Reuse
- **D-06:** Single `SubscriptionTrackerCreateScreen` handles both create and edit modes. When `subscriptionId` is provided, loads existing data and uses `updateSubscription()` on submit.

### Claude's Discretion
- Category selector: dropdown with existing categories + "Add new" option for inline category creation
- Currency selector: fetch from group currencies API (`/api/v1/group/currencies`)
- Billing cycle selector: dropdown or segmented control
- Contract duration: dropdown (none/monthly/quarterly/yearly/2yr/3yr)
- Amount formatting: use `NumberFormat.currency()` with currency code

</decisions>

<existing_patterns>
## Key Reference Files

| Purpose | Path |
|---------|------|
| Dashboard screen pattern | `lib/features/food/ui/food_dashboard_screen.dart` |
| List screen pattern | `lib/features/food/ui/food_items_screen.dart` |
| Create/edit screen | `lib/features/supplies/ui/supplies_item_create_screen.dart` |
| Detail screen pattern | `lib/features/supplies/ui/supplies_item_detail_screen.dart` |
| BarChart reference | `lib/features/shopping/ui/widgets/shopping_spending_chart.dart` |
| Dashboard widget pattern | `lib/features/dashboard/ui/widgets/` |
| Filter chip pattern | `lib/features/food/ui/widgets/food_filter_bar.dart` |
| ConfirmDeleteSheet | `lib/core/widgets/confirm_delete_sheet.dart` (or equivalent) |

</existing_patterns>
