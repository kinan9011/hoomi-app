# Wave 4 — Adaptive Shell (Top Bar, Custom Bottom Bar, Drawer, Sidebar, Quick Add) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Replace the navigation chrome with the design's shell and make it user-configurable: bottom bar with the user's 3 shortcuts, drawer and desktop sidebar with the user's pins/order/hidden apps, All apps sheet with pin mode, and the new Quick add sheet — while every module sub-page stays reachable.

**Architecture:** `AdaptiveShell` (`lib/core/routing/adaptive_shell.dart`) keeps its non-visual logic (sync timer, outbox flush, WS listener, keyboard shortcuts, Android back, branch handling) and swaps its widgets for new ones under `lib/features/shell/widgets/`. Navigation data comes from `shellLayoutControllerProvider` + `usableModulesProvider` + the manifest. Every module root is already a `StatefulShellBranch`, so a shortcut is just `context.go(module.rootRoute)`.

**Tech Stack:** go_router `StatefulNavigationShell`, Riverpod, Wave 2 primitives, Wave 3 layout controller.

**Spec:** `hoomi-core.jsx:319-340` (TopBar phone + desk), `:352-384` (BottomBar), `:415-453` (Drawer), `:455-458` (Toast), `hoomi-app.jsx:10-48` (DeskSidebar), `:87-96` (desk frame: sidebar 264 @ 12 px inset, main left 288), `:62-66` (⌘K / Esc), `hoomi-home.jsx:188-229` (AllAppsSheet), `:280-306` (QuickAddSheet), `00-overview.md` D2, D3, D7.

## Global Constraints

See `00-overview.md`. Wave-specific:
- Fixed entries never removable: bottom bar **Home**, **More**, **Scan**; drawer/sidebar **Home**, **Items**, **Rooms** (+ **Scan a code** on desktop), footer **Add or remove apps**, **Look & feel**, **Settings**.
- "Settings" footer row → `/more` (design `nav.tab('more')`). `/settings` route keeps working (same screen) — do not remove it.
- Desktop keyboard: Ctrl/⌘+K and Ctrl/⌘+F → search; Ctrl/⌘+N → quick add; Ctrl/⌘+/ → shortcuts dialog; Esc closes search/sheet.

## Review Focus

1. Deep sub-pages (e.g. `/expenses/categories`, `/3d-printing/printers`, `/shopping/stores`) must stay reachable from the drawer/sidebar expand chevron — test at least Expenses and 3D printing.
2. Bottom bar slot pointing to a module the current user lacks permission for (`reports:view`) → hidden, not a dead tab.
3. Android back: at a non-Home branch root → goes Home (existing behaviour); at Home → exits.
4. Phone landscape (medium, ~300 px tall): rail scrolls, no overflow.
5. RTL: drawer slides from the right, chevrons/back arrows mirror, bottom bar order mirrors (Home at start).

---

### Task 4.1: Glass top bar

**Files:**
- Create: `lib/features/shell/widgets/glass_top_bar.dart`
- Modify: `lib/core/routing/adaptive_shell.dart` (moduleBar / backButton variants render `GlassTopBar`)
- Test: `test/features/shell/glass_top_bar_test.dart`

**Interfaces (produced):**
```dart
enum TopBarLeading { menu, back, close, none }
class GlassTopBar extends StatelessWidget implements PreferredSizeWidget {
  const GlassTopBar({super.key, this.leading = TopBarLeading.menu, this.title, this.actions, this.onLeading});
  // compact: padding top = safe area + 10, h-pad 16, 44 px HIconButtons, centred 16/700 title, default actions = [search]
  // expanded: padding 22/32/14, Back/Cancel glass button, left-aligned title, actions, 280 px search pill with "Ctrl K"/"⌘K" kbd, bell, primary "Add" HButton
}
Widget shellTopBar(BuildContext context, {String? title, List<Widget>? actions, TopBarLeading? leading}); // for screens owning their chrome; leading defaults to menu at branch roots else back
```
- Home (dashboard) compact actions = search, bell (`NotificationBell` restyled as `HIconButton(badgeCount)`), accent `add` → quick add (`hoomi-home.jsx:75`).
- Existing `shellLeading(context)` keeps working (returns `HIconButton(menu)`).

- [ ] **Step 1: Tests:** `compact shows menu, centred title, search`; `back leading pops`; `expanded shows search pill, bell, Add button`; `search pill opens search overlay`; `Add opens quick add`.
- [ ] **Step 2:** FAIL → **Step 3:** implement → **Step 4:** PASS.

### Task 4.2: Customizable bottom bar

**Files:**
- Create: `lib/features/shell/widgets/glass_bottom_bar.dart`
- Delete (after switch-over): `lib/features/shell/widgets/hoomi_bottom_bar.dart`
- Modify: `lib/core/routing/bottom_nav_destinations.dart` → replace fixed list with `List<BottomNavDestination> bottomNavFor(List<String> visibleSlots)` (Home, slots…, More)
- Modify: `lib/core/routing/adaptive_shell.dart` (show bar when `isBranchRoot(currentRoute)` on compact and route ∉ {`/scan`, `/notifications`})
- Test: `test/features/shell/glass_bottom_bar_test.dart`

**Interfaces:**
- Consumes: `visibleBarSlots`, `HoomiModule.glyph/shortLabel`, `HoomiBarStyle`.
- Produces: `GlassBottomBar({required String currentRoute})`. Tab: 52×30 pill indicator (accentSoft when active), icon 23 filled when active, label `min(11.5*scale, 13)` 800/600; Scan button 62 px gradient (`accent → accentDeep`, 160°) with accent glow. Floating: inset 12/12/26, glass pill nav + scan to the end. Docked: full-width, top radius `min(r,24)`, scan raised −26. Active tab = longest `rootRoute` prefix match of `currentRoute`; Home = `/dashboard`; More = `/more`.

- [ ] **Step 1: Tests:** `shows Home, user slots and More` (slots [locations, food, shopping] → 5 tabs); `disabled module slot is hidden`; `tapping a slot navigates to its root route`; `active tab follows current route` (at `/pantry/food` the Pantry tab is active); `floating vs docked layout`; `bar hidden on /scan`; `scan button pushes /scan`; `semantic label "Scan a code"`.
- [ ] **Step 2:** FAIL → **Step 3:** implement; update `test/routing/shell_navigation_test.dart` expectations for the dynamic tab set (don't delete cases) → **Step 4:** PASS.

### Task 4.3: Navigation tree data (keeps sub-pages)

**Files:**
- Create: `lib/features/shell/data/module_nav_tree.dart` (move `_DrawerNode` building out of `lib/core/routing/module_drawer.dart`)
- Test: `test/features/shell/module_nav_tree_test.dart`

**Interfaces (produced):**
```dart
class ModuleNavNode { final HoomiModule module; final String route; final List<ModuleNavChild> children; }
class ModuleNavChild { final String route; final String Function(AppLocalizations) label; final IconData icon; final bool premium; }
List<ModuleNavNode> moduleNavTree({required Set<String> usable, required Set<String> permissions});  // from routeManifest show_in_drawer children
```
- [ ] **Step 1:** Tests `expenses node lists categories, budgets, envelopes, statistics…` (match current drawer children exactly — snapshot the list from the old `ModuleNavigationTree` before moving); `reports hidden without reports:view`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 4.4: Drawer (compact) + desktop sidebar + medium rail

**Files:**
- Create: `lib/features/shell/widgets/glass_drawer.dart`, `desk_sidebar.dart`, `household_header.dart`
- Delete (after switch-over): UI parts of `lib/core/routing/module_drawer.dart` (keep file only if still exporting helpers; otherwise delete)
- Modify: `lib/core/routing/adaptive_shell.dart`
- Test: `test/features/shell/navigation_menus_test.dart`

**Interfaces (produced):**
```dart
class HouseholdHeader({bool compact})   // logo 44/40, collection name 17/800, "{n} members · Switch", unfold icon → GroupSwitcherSheet (restyled with showGlassSheet)
class GlassDrawer({required String currentRoute})   // width 318, radius end r+6, top pad 58; rows: Home, Items, Rooms; "Your apps" = pins then rest; divider; Add or remove apps (/settings/modules), Look & feel (/appearance), Edit menu (SidebarEditorSheet), Settings (/more)
class DeskSidebar({required String currentRoute, bool collapsed = false})  // 264 wide at 12 px inset (collapsed: 76, icons + tooltips); rows 44 h; Home, Items, Rooms, Scan a code; "Favourites" = pins; "All apps" = rest; footer Add or remove apps / Look & feel / Settings + "Edit" icon
```
- Module rows with children show a trailing chevron toggle (row tap = navigate root, chevron = expand) — same interaction as the old tree. Children indented 44 px, 40 h, outlined icon 20, no ModIcon.
- Selected row: accentSoft fill, accentText (`hoomi-app.jsx:15`).
- Layout per `00-overview.md` D7: compact → drawer + bottom bar; medium → `DeskSidebar(collapsed: true)` + phone top bar without menu; expanded → `DeskSidebar` + desktop top bar, content starts at 288.

- [ ] **Step 1: Tests:** `drawer lists pins before other apps and omits hidden`; `drawer expand chevron reveals expenses sub-pages and tapping one navigates`; `sidebar shows Favourites and All apps sections at 1440`; `collapsed rail at 700 shows icons with tooltips`; `household header opens switcher sheet`; `Settings row goes to /more`.
- [ ] **Step 2:** FAIL → **Step 3:** implement → **Step 4:** PASS.

### Task 4.5: Sidebar editor + All apps sheet

**Files:**
- Create: `lib/features/shell/widgets/sidebar_editor_sheet.dart`, `all_apps_sheet.dart`
- Test: `test/features/shell/customize_sheets_test.dart`

**Interfaces:**
- `Future<void> showSidebarEditor(BuildContext)` — tall glass sheet: `ReorderableListView` of usable modules (drag handle), per row `HIconButton(push_pin)` (pin toggle, filled when pinned) and `HIconButton(visibility/visibility_off)`; footer "Reset" ghost button → `resetSidebar()`.
- `Future<void> showAllApps(BuildContext)` (design `AllAppsSheet`): pin-mode banner "Choose up to 3 shortcuts for the bottom bar." / "Tap to add or remove. {n} of 3 used." with Choose/Done; 4-col grid of `ModIcon.module(60)` with pin badge; tap = open (or toggle pin in pin mode, toast when full); "Not turned on" list with "Turn on" (→ `EnabledModulesController` enable + `onModuleEnabled`, toast "{name} turned on"); "Manage apps" → `/settings/modules`. Respect permissions: modules the user cannot enable (role) show no Turn on button.

- [ ] **Step 1: Tests:** `pin mode toggles bar slots and toasts when full`; `turn on enables module and adds home icon`; `editor reorder persists sidebarOrder`; `hide removes from drawer`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 4.6: Quick add sheet

**Files:**
- Create: `lib/features/shell/widgets/quick_add_sheet.dart`
- Delete (after switch-over): `quick_create_sheet.dart`, `quick_create_fab.dart` (move `_CreateFlags` permission logic into `quick_add_sheet.dart` as `quickAddEntries(ref)`)
- Modify: callers of `QuickCreateFab` (dashboard, items list) — dashboard uses top-bar add; Items gets `HFab` in Wave 7 (keep a temporary `HFab` → quick add until then)
- Test: `test/features/shell/quick_add_sheet_test.dart`

**Interfaces:**
```dart
class QuickAddEntry { final HoomiModule module; final String title; final String subtitle; final void Function(BuildContext) open; }
List<QuickAddEntry> quickAddEntries(WidgetRef ref, AppLocalizations l10n);   // filtered by usable modules + create permissions
Future<void> showQuickAdd(BuildContext context);
```
Order + copy (design first, then the remaining existing actions — none dropped):
1 inventory "Something I own / A thing with a photo and a place" → `Routes.itemsNew_` · 2 food "Food / With an expiry date" → `Routes.pantryFoodNew_` · 3 shopping "To shopping list / Weekly groceries" → `Routes.shoppingNew_` · 4 expenses "An expense / What you paid" → expense quick sheet (Wave 9; until then `Routes.expensesTransactionCreate_`) · 5 locations "A room or shelf / Where things live" → `'${Routes.locations_}?create=1'` · 6 maintenance "A reminder / Clean, service, repair" → maintenance create (find route via `graphify query "maintenance create task route"`) · 7 utilities "Meter reading / Power, water or gas" → existing meter-picker → reading chain · 8 subscriptionTracker "A subscription / Something you pay regularly" → `Routes.subscriptionTrackerCreate_` · 9 tags "A tag" → `'${Routes.tags_}?create=1'` · 10 supplies "A household supply" → `Routes.pantrySuppliesNew_` · 11 recipes "A recipe" → `Routes.recipesNew_` · 12 wardrobe "A piece of clothing" → `Routes.wardrobeItemNew_` · 13 printing "A filament spool" → `Routes.printingCreate_`.
Layout: 2-col `GlassCard`s (ModIcon 44, title 15.5/800, sub 13) + full-width glass "Scan a barcode instead" → `/scan`.

- [ ] **Step 1: Tests:** `lists only enabled + permitted entries`; `maintenance entry hidden when module off`; `scan button pushes /scan`; `Ctrl+N opens quick add on desktop`.
- [ ] **Step 2–4:** FAIL → implement → PASS.

### Task 4.7: Banners, switcher, toast wiring

**Files:**
- Modify: `adaptive_shell.dart` (`_WsReconnectionBanner` → `HBanner` strip, neutral info tone / danger with Retry), `lib/features/shell/widgets/group_switcher_sheet.dart` (→ `showGlassSheet`, rows `HRow` with home_work icon + check), `collection_switcher.dart`, `keyboard_shortcuts_dialog.dart` (glass dialog), global offline/network banner widget (find via `graphify query "network banner offline pending sync"`).
- Test: extend existing tests for these widgets.

- [ ] **Step 1:** Update tests' finders; add `switcher marks active collection with check`.
- [ ] **Step 2:** Implement restyles. **Step 3:** `flutter test -j 2 test/features/shell test/routing test/core` → baseline.

### Task 4.8: Wave exit

- [ ] Wave exit checklist. Commit `feat(redesign): wave 4 — adaptive shell & customizable navigation`.

**Smoke script (phone):** bottom bar shows Home · Rooms · Pantry · Shopping · More + Scan; open All apps from drawer → Choose → unpin Shopping, pin Money → bar updates instantly; switch bar style to Docked in Appearance → bar docks; drawer: Edit menu → hide Templates, pin Calendar → drawer updates; expand Money → Categories opens; quick add from Home `+`. **Desktop:** sidebar with Favourites + All apps, Ctrl+K search, Ctrl+N quick add, centred dialogs. **Tablet width 700:** icon rail. Switch collection → layout keeps, disabled modules hidden.
