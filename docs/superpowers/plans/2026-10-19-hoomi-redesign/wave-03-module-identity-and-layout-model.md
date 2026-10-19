# Wave 3 — Module Identity & Customizable Layout Model Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Give every module its design identity (hue, glyph, group, name, description) and build the single state object that powers user customization: bottom-bar shortcuts, sidebar/drawer pins/order/hidden, and Home blocks — persisted locally and mirrored to the server.

**Architecture:** Pure data + a `StateNotifier` (matches `EnabledModulesController` style in `lib/features/_shared/enabled_modules_store.dart`). No UI in this wave except `ModIcon.module`/`BigTitle(module:)`. Rendering waves (4, 5, 11) only call the controller methods defined here.

**Tech Stack:** freezed + json_serializable, Riverpod `StateNotifierProvider`, SharedPreferences, `preferencesControllerProvider` (`lib/features/preferences/data/preferences_controller.dart`).

**Spec:** `hoomi-core.jsx:5-37` (module table, home presets, bar presets, default enabled), `hoomi-home.jsx:23-24` (Today pseudo-block), `:141-229` (block/add/all-apps semantics), `hoomi-screens2.jsx:195-199` (module toggle side effects), `hoomi-screens2.jsx:364` (onboarding finish layout), `00-overview.md` D2–D6.

## Global Constraints

See `00-overview.md`. Wave-specific:
- Design module id → app `HoomiModule` id: items→`inventory`, locations→`locations`, tags→`tags`, maintenance, calendar, pantry→`food`, shopping, recipes, supplies, expenses, subscriptions→`subscriptionTracker`, utilities, reports, wardrobe, printing, templates. `scanner` has no hue/group (it is the Scan button).
- Block ids are strings: a `HoomiModule.id`, `'today'`, or a legacy widget id (`'utilities.consumptionTrend'` …, registered in Wave 5). Unknown ids are kept in storage but not rendered (forward-compat).

## Review Focus

1. Disabling a module removes it from home, bar and pins; re-enabling adds only a home icon (design `ModulesScreen.toggle`), not back into the bar.
2. Collection switch to a home where a bar shortcut's module is off → rendering hides it, storage keeps it (switching back restores).
3. Corrupt JSON in `shell_layout_v1` → defaults, no crash; server `dashboard_layout` missing/garbage → ignored.
4. Two devices editing: last write wins via `updatedAt`; a stale server copy must not overwrite a newer local edit on resume.
5. Old dashboard customisation (section order + hidden) migrates into equivalent Home blocks on first launch.

---

### Task 3.1: Module identity

**Files:**
- Modify: `lib/features/_shared/module_definitions.dart`
- Modify: `lib/l10n/app_en.arb`, `app_ar.arb`, `app_de.arb`
- Modify: `lib/core/widgets/glass/glass_rows.dart` (`ModIcon.module`), `glass_text.dart` (`BigTitle.module` typed)
- Test: `test/features/_shared/module_identity_test.dart`

**Interfaces (produced):**
```dart
enum HoomiModuleGroup { home, foodShopping, money, hobbies }   // label(l10n): Home / Food & shopping / Money / Hobbies
extension on HoomiModule {
  double get hue;            // table below
  IconData get glyph;        // filled rounded icon (Icons.*_rounded)
  HoomiModuleGroup? get group;  // null for scanner
  String shortLabel(AppLocalizations l10n);   // design names
  String description(AppLocalizations l10n);  // design desc
}
const kTodayBlockId = 'today';   // hue 50, glyph wb_sunny_rounded, l10n "Today list"/"Things that need your attention"
ModIcon.module(HoomiModule m, {double size = 52})
```
| module | hue | glyph | group | shortLabel (EN) | description (EN) |
|---|---|---|---|---|---|
| inventory | 255 | inventory_2 | home | Items | Everything you own, with photos and where it is |
| locations | 175 | meeting_room | home | Rooms | Rooms, shelves and boxes in your home |
| tags | 305 | sell | home | Tags | Labels to group things your way |
| maintenance | 45 | build | home | Maintenance | Reminders to clean, service and repair |
| calendar | 10 | calendar_month | home | Calendar | All due dates in one place |
| food | 135 | kitchen | foodShopping | Pantry | Food you have and when it expires |
| shopping | 25 | shopping_cart | foodShopping | Shopping | Shared lists for the store |
| recipes | 60 | menu_book | foodShopping | Recipes | Your recipes, and what you can cook now |
| supplies | 205 | cleaning_services | foodShopping | Supplies | Soap, batteries, paper towels and more |
| expenses | 155 | account_balance_wallet | money | Money | Spending, wallets and monthly budgets |
| subscriptionTracker | 285 | autorenew | money | Subscriptions | Streaming, insurance and other regular payments |
| utilities | 88 | bolt | money | Utilities | Meter readings and bills for power, water, gas |
| reports | 230 | bar_chart | money | Reports | Summaries and printable lists |
| wardrobe | 335 | checkroom | hobbies | Wardrobe | Clothes, outfits and packing lists |
| printing | 270 | view_in_ar | hobbies | 3D printing | Filament spools and printers |
| templates | 215 | content_copy | hobbies | Templates | Reusable starting points for new items |

- [ ] **Step 1: Failing tests:** `every non-scanner module has a group and hue`; `hues match the design table` (table-driven); `scanner has no group`; `shortLabel for locations is Rooms in English`.
- [ ] **Step 2:** FAIL → **Step 3:** implement + ARB keys (`moduleShortItems`, …, `moduleDesc*`, `moduleGroupHome`, …, `todayBlockTitle`, `todayBlockDesc`) → `flutter gen-l10n` via build → **Step 4:** PASS.
- [ ] **Step 5:** Replace user-facing module names in drawer/More/dashboard labels with `shortLabel` (D6) — `grep -rn "\.label(l10n)" lib/` for module usages; keep `label()` where it names something else.

### Task 3.2: Layout model

**Files:**
- Create: `lib/features/shell/models/shell_layout.dart` (+ generated `.freezed.dart`, `.g.dart`)
- Test: `test/features/shell/shell_layout_test.dart`

**Interfaces (produced):**
```dart
enum HomeBlockKind { icon, widget }
enum HomeBlockSize { small, wide }
@freezed class HomeBlock with _$HomeBlock {
  const factory HomeBlock({required String id, required HomeBlockKind kind, HomeBlockSize? size}) = _HomeBlock;
  const factory HomeBlock.icon(String id) ...;  // helpers: HomeBlock.icon(id), HomeBlock.widget(id, size)
  factory HomeBlock.fromJson(Map<String, dynamic> json);
}
@freezed class ShellLayout with _$ShellLayout {
  const factory ShellLayout({
    @Default(<String>[]) List<String> barSlots,        // ≤ kMaxBarSlots, module ids
    @Default(<HomeBlock>[]) List<HomeBlock> home,
    @Default(<String>[]) List<String> sidebarPins,
    @Default(<String>[]) List<String> sidebarOrder,    // full order of "all apps"; missing ids appended in HoomiModule order
    @Default(<String>[]) List<String> sidebarHidden,
    @Default(0) int updatedAt,                          // ms since epoch
  }) = _ShellLayout;
  factory ShellLayout.fromJson(Map<String, dynamic> json);
}
const kMaxBarSlots = 3;
enum HomePreset { icons, widgets, mix }
List<HomeBlock> homePresetBlocks(HomePreset p);   // hoomi-core.jsx:30-34 with ids mapped
ShellLayout defaultShellLayout();                  // bar [locations, food, shopping] (frost), home icons(), pins = bar
```
- [ ] **Step 1: Tests:** `json round-trip keeps blocks and sizes`; `icons preset starts with wide today then 13 icons in design order`; `widgets preset: food wide, inventory small, shopping small, expenses wide, maintenance small, calendar small, subscriptionTracker small, utilities small, then recipes/supplies/wardrobe/reports icons`; `mix preset`; `unknown block kind in json is dropped, unknown id kept`.
- [ ] **Step 2:** FAIL → **Step 3:** implement + `dart run build_runner build --delete-conflicting-outputs` → **Step 4:** PASS.

### Task 3.3: Layout controller

**Files:**
- Create: `lib/features/shell/data/shell_layout_controller.dart`
- Create: `lib/features/shell/data/shell_layout_store.dart`
- Modify: `lib/core/env.dart` (`keyShellLayout = 'shell_layout_v1'`)
- Test: `test/features/shell/shell_layout_controller_test.dart`

**Interfaces (produced):**
```dart
class ShellLayoutStore { Future<ShellLayout?> read(); Future<void> write(ShellLayout l); }   // SharedPreferences JSON
class ShellLayoutController extends StateNotifier<ShellLayout> {
  // bar
  bool toggleBarSlot(String moduleId);          // false when adding to a full bar (UI shows "The bar holds 3 shortcuts. Remove one first.")
  void setBarSlots(List<String> ids);            // dedupe, take 3
  void moveBarSlot(int from, int to);
  // sidebar
  void togglePin(String moduleId);
  void reorderSidebar(List<String> orderedIds);
  void setHidden(String moduleId, bool hidden);
  void resetSidebar();                            // pins = barSlots, order = default, hidden = []
  // home
  void addHomeBlock(HomeBlock b);                 // no duplicates
  void removeHomeBlock(String id);
  void setHomeBlockShape(String id, HomeBlockKind kind, [HomeBlockSize? size]);  // today cannot be icon
  void reorderHome(List<String> visibleIdsInOrder);   // design setOrder: hidden (filtered) blocks appended after
  void applyHomePreset(HomePreset p);
  // modules
  void onModuleEnabled(String id);                // append HomeBlock.icon(id) if absent
  void onModuleDisabled(String id);               // remove from home, barSlots, sidebarPins
  void replaceAll(ShellLayout l);                 // onboarding finish / reset
}
final shellLayoutControllerProvider = StateNotifierProvider<ShellLayoutController, ShellLayout>(...);
// selectors (pure, used by UI):
List<String> visibleBarSlots(ShellLayout l, Set<String> usable);
List<HomeBlock> visibleHome(ShellLayout l, Set<String> usable, Set<String> registeredWidgetIds);
({List<String> pins, List<String> rest}) sidebarSections(ShellLayout l, Set<String> usable);  // rest excludes inventory, locations (fixed rows), pins and hidden
```
- Every mutation sets `updatedAt = clock.now()`, writes the store, and schedules a 1 s debounced server mirror: `preferencesController.patch(dashboardLayout: {...current, 'shell_v1': layout.toJson()})` (use the controller's existing partial-update method; `graphify query "preferences controller update dashboard_layout"`).
- `ref.listen(usableModulesProvider)` diff → `onModuleEnabled/Disabled` (only for user-initiated toggles; a collection switch changes `usable` too — distinguish by listening to `enabledModulesControllerProvider` writes, not to `usable`).
- Load order: local store → if null and server `shell_v1` present → server → if null → migration (Task 3.4) → `defaultShellLayout()`. On login/resume: if server `updatedAt` > local, adopt server.

- [ ] **Step 1: Failing tests** (with fake store, fake clock, fake preferences sink):
  - `toggleBarSlot returns false when 3 slots used and leaves state unchanged`.
  - `toggleBarSlot removes an existing slot`.
  - `onModuleDisabled removes from home, bar and pins`; `onModuleEnabled appends an icon only`.
  - `reorderHome keeps hidden blocks after visible ones`.
  - `setHomeBlockShape(today, icon) is ignored`.
  - `sidebarSections excludes inventory, locations, pins and hidden; keeps sidebarOrder`.
  - `visibleBarSlots filters disabled modules but storage keeps them`.
  - `server mirror is called once after rapid edits (debounce)`.
  - `newer server copy replaces local on resume; older does not`.
  - `corrupt local json falls back to defaults`.
- [ ] **Step 2:** FAIL → **Step 3:** implement → **Step 4:** PASS.

### Task 3.4: Migrate old dashboard customisation

**Files:**
- Modify: `lib/features/shell/data/shell_layout_controller.dart` (migration function)
- Read only: `lib/features/dashboard/data/dashboard_layout_controller.dart` (`DashboardSectionId`, keys `Env.keyDashboardSectionOrder`, `keyDashboardHiddenSections`)
- Test: same test file

**Interfaces:** `ShellLayout migrateFromDashboardSections(List<String> order, Set<String> hidden)` → home = sections in saved order minus hidden, mapped: upcoming→`today` wide, inventory→`inventory` small, expenses→`expenses` wide, wardrobe→`wardrobe` small, pantry→`food` wide, printing→`printing` small, subscriptions→`subscriptionTracker` small, utilities→`utilities.meterSummary` wide, maintenance→`maintenance` small; then icons for remaining enabled modules (design icons preset order). Bar/pins = defaults.

- [ ] **Step 1:** Tests `migrates saved order and drops hidden sections`; `no saved keys → defaults`.
- [ ] **Step 2:** FAIL → **Step 3:** implement (old keys left untouched until Wave 12 cleanup) → **Step 4:** PASS.

### Task 3.5: Wave exit

- [ ] Wave exit checklist. Commit `feat(redesign): wave 3 — module identity & layout model`.

**Smoke script:** drawer/More now say Items, Rooms, Pantry, Money, Subscriptions (EN) and translated in DE/AR; module tiles show coloured gradient icons wherever `ModIcon` is used; no visible layout features yet (wired in Wave 4/5); app starts with no errors after upgrading from a build with a customised dashboard.
