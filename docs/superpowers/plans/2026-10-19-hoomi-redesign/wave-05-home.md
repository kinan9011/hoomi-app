# Wave 5 — Home Screen & User Widgets Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Rebuild `/dashboard` as the design's Home: greeting, a grid the user arranges (app icons, small widgets, wide widgets), edit mode with wiggle + drag + remove, block-shape sheet, add sheet with presets, All apps tile — fed by real data, with every old dashboard section still available as a widget.

**Architecture:** A `HomeWidgetRegistry` maps block ids → title/icon/hue/allowed sizes/body builder. Bodies reuse existing dashboard providers. A pure `packHomeGrid` function places blocks like CSS `grid-auto-flow: dense`; the screen renders placements with `Stack` + `Positioned` inside a `LayoutBuilder`. Layout state = Wave 3 `ShellLayoutController`.

**Tech Stack:** Riverpod, existing dashboard providers (`lib/features/dashboard/data/*`), Wave 2 primitives.

**Spec:** `hoomi-home.jsx:1-186` (reorder, attention, widget bodies, HomeScreen, OptionCard, HomeBlockSheet, HomeAddSheet), `hoomi-core.jsx:112-117` (attention item shape), `Hoomi Redesign.html:25-26` (wiggle ±1.4°, .28 s), `00-overview.md` D4.

## Global Constraints

See `00-overview.md`. Wave-specific:
- Grid: columns 4 (compact) / 6 (medium) / 8 (expanded); row height 96; gaps 14 v × 8 h (phone), 16 × 16 (desk). Icon = 1×1 (ModIcon 64 + 12.5/700 label), small = 2×2, wide = 4×2 (clamped to column count).
- Greeting: date line 14/600 inkSoft (locale-formatted, e.g. "Monday, 19 October"), title 28/800 (desk 36) "Good morning/afternoon/evening, {firstName}" (fallback: no name → "Good morning").
- Keep: pull-to-refresh, cached-data staleness pill, offline fallback, "no collections" state (`no_collections_screen.dart`, Create/Join home sheets), premium gating where present.

## Review Focus

1. A wide block in a 4-column phone grid followed by icons: dense packing must back-fill gaps (icons slide into holes) exactly like the design — covered by `packHomeGrid` tests.
2. Widget whose provider errors/loads: block shows a compact inline loading/error state inside the same size, never collapses the grid.
3. Edit mode + drag on Android with TalkBack: provide non-drag alternatives (block sheet has "Move earlier/Move later" buttons) for accessibility.
4. User removes every block → Home shows only the "All apps" tile and the Edit button; Add sheet lists everything.
5. Module disabled in this collection but on Home → block not rendered (layout keeps it).

---

### Task 5.1: Grid packing

**Files:**
- Create: `lib/features/dashboard/home/home_grid.dart`
- Test: `test/features/dashboard/home_grid_test.dart`

**Interfaces (produced):**
```dart
class HomeCell { final int col, row, colSpan, rowSpan; }
List<HomeCell> packHomeGrid(List<HomeBlock> blocks, int columns);   // icon 1x1, small 2x2, wide min(4,columns)x2; dense first-fit scan row-major
int homeGridRowCount(List<HomeCell> cells);
```
- [ ] **Step 1: Tests:** `icons fill rows of 4`; `wide today then 13 icons → today rows 0-1, icons from row 2`; `small then icons back-fill the 2 free columns`; `wide on 8 columns sits beside another wide`; `wide clamps to 4 on 4 columns`.
- [ ] **Step 2:** FAIL → **Step 3:** implement (occupancy grid `List<List<bool>>`, for each block find first (row, col) where span fits) → **Step 4:** PASS.

### Task 5.2: "Today" attention aggregator

**Files:**
- Create: `lib/features/dashboard/home/today_attention_provider.dart`
- Test: `test/features/dashboard/today_attention_test.dart`

**Interfaces (produced):**
```dart
enum AttentionKind { navigate, completeMaintenance, acknowledge }
class AttentionItem { final String id; final HoomiModule module; final String title; final String subtitle; final String actionLabel; final AttentionKind kind; final String? route; final String? maintenanceTaskId; }
final todayAttentionProvider = FutureProvider.autoDispose<List<AttentionItem>>(...);
final attentionDismissedProvider = StateNotifierProvider<..., Set<String>>(...);   // SharedPreferences, ids suffixed with yyyy-MM-dd so they reappear next day
Future<void> actOnAttention(WidgetRef ref, BuildContext context, AttentionItem a);   // navigate / complete (existing maintenance PATCH complete) / dismiss + toast "Marked as done" / "Got it"
```
Sources (only usable modules): food expiring ≤ 3 days (`dashboardExpiringFoodProvider`) → "N foods expire soon", names, action See → pantry; maintenance due ≤ 7 days (maintenance provider used by `MaintenanceAlertsSection`) → task name, "Due in N days", Done; subscriptions renewing ≤ 2 days (`dashboardUpcomingProvider` subscription entries) → OK; items lent > 7 days (lending data used by `AnalyticsLentCard`) → "X is still with Y", Open → item; budgets over limit (`budgetProgressProvider`) → "Eating out is over budget", See → budget. Order: overdue first, then by due date.

- [ ] **Step 1: Tests** with overridden source providers: `disabled module's items are excluded`; `dismissed item hidden today and back tomorrow`; `complete maintenance calls repository and removes item`; `empty sources → empty list`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 5.3: Widget registry + bodies

**Files:**
- Create: `lib/features/dashboard/home/home_widget_registry.dart`
- Create: `lib/features/dashboard/home/widget_bodies.dart`
- Test: `test/features/dashboard/home_widget_registry_test.dart`

**Interfaces (produced):**
```dart
class HomeWidgetSpec {
  final String id; final HoomiModule? module;            // null = today
  final Set<HomeBlockSize> sizes; final bool allowIcon;  // today: {small, wide}, no icon
  final String Function(AppLocalizations) title; final IconData icon; final double hue; final String? route;
  final Widget Function(BuildContext context, HomeBlockSize size) body;
}
Map<String, HomeWidgetSpec> homeWidgetRegistry(AppLocalizations l10n);  // keyed by block id
```
Bodies (`hoomi-home.jsx:31-63`; big figure 25/800 small, 28/800 wide; caption 13.5 inkSoft):
| id | small | wide | data source |
|---|---|---|---|
| today | "{n} things" + first title / "All done · Nothing needs you today" | first 2 attention rows (ModIcon 34) tappable | `todayAttentionProvider` |
| food | "{n} foods · need to be used soon" + 1 pill | + up to 4 pills (danger expired / warn) | `dashboardExpiringFoodProvider` |
| expenses | "€spent · spent this month" + HBar + "€left left" | "spent of €budget this month" | `expensesDashboardProvider` / `budgetProgressProvider` (currency via existing formatter, `HiddenAmountText` privacy kept) |
| shopping | "{n} · left to buy" | + first 4 names | active list provider used by `ActiveShoppingListWidget` |
| maintenance | "{n days} · next task" | same + item | maintenance alerts provider |
| inventory | "{count} · things in your home" | same | `dashboardControllerProvider` stats |
| calendar | next event day + title | same | `dashboardUpcomingProvider` |
| subscriptionTracker | "€x · a month" | "{n} regular payments a month" | upcoming/subscription totals |
| utilities | "{value unit} · {meter} this month" | same | `dashboardMeterRowsProvider` |
| recipes | "{n} · recipes you can cook now" | same | provider used by `ActiveRecipesWidget` |
| supplies | "{n} low · names" | same | supplies low-stock provider (`graphify query "supplies low stock provider"`) |
| wardrobe | "{n} · pieces of clothing" | same | wardrobe count provider |
| locations | "{n} · rooms" | same | locations provider |
| printing | "{n} low · filament spools" | same | printing spools provider |
| tags, templates, reports | "Open" + description | same | — |
| **legacy (wide only):** `analytics.overview` (Analytics*Card set), `utilities.meterSummary`, `utilities.consumptionTrend`, `utilities.costBreakdown`, `utilities.ingestionHealth`, `recentItems` (`RecentItemsSection`), `recentTransactions` (`RecentTransactionsWidget`), `lowBalance` (`LowBalanceAlertWidget`), `budgetProgress` (`BudgetProgressWidget`), `homePulse` (`HomePulseCard`), `foodWarnings` (`PantryFoodWarningsWidget`), `recentFood` (`PantryRecentFoodSection`), `stats` (`DashboardStatsGrid`) | existing widget inside the wide frame (height grows: legacy blocks use rowSpan 3 when content is taller — registry field `int rows = 2`) | existing providers |

- [ ] **Step 1: Tests:** `registry has a spec for every non-scanner module and today`; `today disallows icon`; `legacy ids are wide-only`; `food small body shows count from provider` (override provider); `expenses body respects privacy mode`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 5.4: Home screen

**Files:**
- Modify: `lib/features/dashboard/ui/dashboard_screen.dart` (rewrite body; keep refresh/offline/no-collection branches)
- Create: `lib/features/dashboard/home/home_block_view.dart` (icon tile, widget card with module-hue gradient wash `hoomi-home.jsx:108`, EditBadge), `lib/core/widgets/glass/wiggle.dart`
- Test: `test/features/dashboard/home_screen_test.dart`

**Interfaces:**
- Consumes: `packHomeGrid`, `homeWidgetRegistry`, `visibleHome`, `ShellLayoutController.{removeHomeBlock, reorderHome}`, `showAllApps`, `showQuickAdd`, `shellTopBar`.
- Produces: `class Wiggle({required bool active, required Widget child})` (±1.4°, 280 ms, staggered; static when reduce-motion).
- Behaviour: normal tap → `context.go(spec.route)` (today: no-op); edit mode: Glass bar "Drag to move. Tap a tile to make it an icon or a widget." + tonal Add + primary Done; tap → block sheet; drag = `LongPressDraggable<String>` (immediate drag in edit mode via `Draggable`) + `DragTarget` per block → on hover `reorderHome` (design `onDragOver` swap semantics); dragged block opacity .35. "All apps" tile (dashed/glass 64 px, `apps` icon) after blocks when not editing.

- [ ] **Step 1: Tests:** `renders blocks in layout order with all-apps tile`; `edit mode shows remove badges and Done`; `remove badge removes block`; `tap in edit opens block sheet`; `drag first icon onto third reorders`; `disabled module block is not rendered`; `greeting uses first name`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 5.5: Block & add sheets

**Files:**
- Create: `lib/features/dashboard/home/home_block_sheet.dart`, `home_add_sheet.dart`, `lib/core/widgets/glass/option_card.dart`
- Delete: `lib/features/dashboard/ui/widgets/customize_dashboard_sheet.dart`, `discover_modules_card.dart` (replaced by Add sheet + All apps "Not turned on"); stop reading `dashboardLayoutControllerProvider` (file removed in Wave 12)
- Test: `test/features/dashboard/home_sheets_test.dart`

**Interfaces:**
- `OptionCard({required bool selected, IconData? icon, required String title, String? subtitle, Widget? preview, VoidCallback? onTap})` (`hoomi-home.jsx:130`).
- `showHomeBlockSheet(context, blockId)`: options App icon / Small widget / Wide widget (only sizes in spec) with mini grid previews (`:147-152`), "Move earlier" / "Move later" ghost buttons (a11y), danger "Remove from Home" → toast "{name} removed from Home".
- `showHomeAddSheet(context)`: "Start from a layout" Icons/Widgets/Mix `OptionCard`s → `applyHomePreset`; "Not on Home yet" rows with Icon + Widget buttons (`:180-183`); "More widgets" section listing unused legacy widgets with a single Add button.

- [ ] **Step 1: Tests:** `block sheet switches icon to wide`; `today sheet has no icon option`; `add sheet preset Widgets replaces home`; `add legacy widget appends wide block`; `Move later shifts order by one`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 5.6: Wave exit

- [ ] Wave exit checklist. Commit `feat(redesign): wave 5 — home screen & widgets`.

**Smoke script:** fresh user sees Today wide widget + app icons; Edit → wiggle → drag Pantry before Items → Done → order persists after restart; tap Money tile in edit → Wide widget; Add → Widgets preset; Add → More widgets → "Utilities consumption trend" appears; Today "Done" on a maintenance task completes it; disable Wardrobe in Your apps → its tile disappears; desktop shows 8-column grid.
