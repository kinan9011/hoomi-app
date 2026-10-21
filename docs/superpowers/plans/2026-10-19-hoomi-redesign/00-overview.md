# Hoomi Redesign — Overview & Wave Index

> **For agentic workers:** Read this file first, then the wave file you are executing. Every wave inherits **Global Constraints**, **Decisions** and **Screen Patterns** below. REQUIRED SUB-SKILL per wave: superpowers:subagent-driven-development (recommended) or superpowers:executing-plans.

**Goal:** Rebuild the whole Hoomi Flutter app in the new "glass" design from `docs/design/`, keep every existing feature, route and option, and let each user choose their own bottom bar, sidebar/drawer and Home widgets.

**Branch:** `redesign/hoomi-glass` (created from `master` on 2026-10-19). One commit per wave.

**Spec (design source of truth):**
- `docs/design/project/Hoomi Redesign.html` → imports, in order: `hoomi-core.jsx` (tokens + primitives + shell), `hoomi-home.jsx` (home, sheets, search, quick add), `hoomi-screens1.jsx` (items, rooms, scanner), `hoomi-screens2.jsx` (pantry, shopping list, money, apps, look & feel, more, onboarding), `hoomi-screens3.jsx` (maintenance, calendar, recipes, subscriptions, utilities, reports, wardrobe, tags, printing, templates, notifications), `hoomi-details1.jsx` (food, shopping home, recipe, cook mode, task), `hoomi-details2.jsx` (spool, meter, subscription, clothing, outfit, transaction, budget), `hoomi-app.jsx` (desktop sidebar, app frame, navigation model).
- `docs/design/project/uploads/DESIGN_HANDOFF.md` (also `docs/DESIGN_HANDOFF.md`) — inventory of the **current** app: every module, screen and option that must survive.
- Pixel values: prototype CSS px = Flutter logical px, 1:1. Plans cite `file.jsx:line`; that line is the spec for sizes, colours, copy.

---

## Waves

| # | File | Delivers | Depends on |
|---|------|----------|-----------|
| 0 ✅ `c3c64be3` | `wave-00-baseline.md` | Baseline test/analyze record, route-inventory guard test, design bundle committed | — |
| 1 ✅ | `wave-01-theme-engine.md` | Hue-based OKLCH tokens, `HoomiGlass` theme extension, new appearance model + migration, presets, Material component themes | 0 |
| 2 ✅ | `wave-02-glass-primitives.md` | `lib/core/widgets/glass/` primitive library, glass background, all shared widgets re-skinned (whole app changes look) | 1 |
| 3 ✅ | `wave-03-module-identity-and-layout-model.md` | Module hue/glyph/group/copy, `ShellLayout` model + controller (bar slots, sidebar, home blocks), persistence + server mirror, migration | 2 |
| 4 ✅ | `wave-04-adaptive-shell.md` | Top bar, customizable bottom bar, drawer, desktop sidebar, medium rail, sidebar editor, All apps, Quick add, switcher | 3 |
| 5 ✅ | `wave-05-home.md` | Home grid (icons / small / wide widgets), edit mode, drag reorder, block & add sheets, Today aggregator, legacy dashboard widgets as options | 4 |
| 6 ✅ | `wave-06-search-scanner-notifications.md` | Search overlay, phone + desktop scanner, notifications inbox + prefs | 4 |
| 7 ✅ | `wave-07-inventory-core.md` | Items list/detail/form, Rooms (locations) + room detail, Tags, Templates, Trash, item activity/lending | 5 |
| 8 ✅ | `wave-08-food-and-shopping.md` | Pantry (food + supplies), food detail, shopping home + list + trip, recipes, recipe detail, cook mode | 5 |
| 9 ✅ | `wave-09-money.md` | Money (expenses) hub + all 28 expenses screens, subscriptions, utilities, reports | 5 |
| 10 ✅ | `wave-10-home-and-hobbies.md` | Maintenance + task detail, calendar, wardrobe (24 screens), 3D printing (13 screens) | 5 |
| 11 ✅ | `wave-11-settings-account-onboarding.md` | More, Your apps, Look & feel, onboarding, auth, profile/security, all settings sub-screens, admin, payments, shared viewer | 4 |
| 12 ✅ | `wave-12-polish-and-hardening.md` | RTL, a11y, reduce-motion, performance, dark contrast, goldens, dead-code removal, docs | 1–11 |

Waves 6–11 only depend on 4/5 and touch disjoint feature folders; they may run in parallel **in separate git worktrees** (never `git stash` while a subagent edits — see memory `git-stash-vs-parallel-agents`). Merge back to `redesign/hoomi-glass` in wave order.

---

## Decisions (made for this plan — review before Wave 1)

| # | Decision | Why |
|---|----------|-----|
| D1 | **Appearance axes = design axes + old extras kept.** New: accent hue (0–359, 7 swatches + slider), light/dark (+ **System** kept), background (blobs/gradient/plain), card style (glass/solid/outline), blur 0–40, card cover 15–95 %, glass tint (neutral/tinted), corner radius 6–32, text size (standard/large/largest), bar style (floating/docked), presets Frost/Aurora/Daylight. Kept from old app: System theme mode, **density** (compact/comfortable/cozy), **custom colour** (hex → hue), language. Old values migrate: palettes → hues (terracotta 38, forest 160, indigo 275, graphite 50, tan 65); card elevated→glass, flat→solid, outlined→outline; bar notched/liquidGlass→floating, flat→docked. | User: keep every option; design replaces the visual axes. Migration means no user loses their choice. |
| D2 | **Bottom bar** = Home + up to **3 user shortcuts** (any enabled module, incl. Items, Rooms, Calendar…) + More, plus the Scan button. Shown at every branch root on compact (design: `stack.length === 1`), hidden on Scan and Notifications. | Design `BottomBar` (`hoomi-core.jsx:352`) + user wish "set his own bottom menu". |
| D3 | **Sidebar / drawer are user-customizable:** pinned favourites (own list, default = bar shortcuts), reorder all apps, hide apps. Module rows keep an expand chevron that reveals the module's sub-pages from the manifest (e.g. Expenses → Categories, Envelopes…). | Design sidebar has no sub-pages; dropping them would hide ~60 screens. |
| D4 | **Home** = grid of blocks: app icon (1×1), small widget (2×2), wide widget (4×2); presets Icons/Widgets/Mix; drag to reorder; every old dashboard section (analytics, utilities widgets, recent items, recent transactions, low balance, budget progress, home pulse…) becomes a selectable "more widgets" block. | Design `HomeScreen` + "keep all features". |
| D5 | **Layout persistence:** device-local `SharedPreferences` (`shell_layout_v1`), mirrored best-effort to server `preferences.dashboard_layout['shell_v1']` (field already exists, partial PATCH). Fresh install with server copy → server wins; otherwise local wins and pushes. Layout is per user, not per collection; rendering filters by the collection's enabled modules. | Syncs across devices with zero backend change. |
| D6 | **User-facing names follow the design:** Inventory→**Items**, Locations→**Rooms**, Food→**Pantry**, Expenses→**Money**, Subscription Tracker→**Subscriptions**. Routes, ids and permissions unchanged. AR/DE get equivalent translations. | Design copy. |
| D7 | **Breakpoints:** compact < 600 = phone design; medium 600–899 = phone content + **76 px icon rail** (collapsed sidebar, same config); expanded ≥ 900 = desktop design (264 px sidebar, desktop top bar, centred dialogs, ⌘/Ctrl K). | Design shows phone + desktop only. |
| D8 | **No fake features.** Prototype data (Becker home, Anna, €) is replaced by real data. Design-only actions (e.g. "Split" a transaction, "Dry it" a spool, "Plan for a day", cost-per-wear) are built only when the app/backend already supports them; otherwise omitted. Each wave lists them under "Design-only — verify". | Prototype is a mock. |
| D9 | **Icons:** built-in Material `Icons.*_rounded` (filled-on-active via `*_rounded` vs `*_outlined`). No new icon dependency. Logo: `docs/design/project/assets/hoomi-logo.png` → `assets/branding/hoomi_logo.png`. | Ponytail: no new deps. |

---

## Global Constraints (every task implicitly includes these)

- Flutter 3.41.5 / Dart 3.11.3, Riverpod 2, go_router 14, freezed. **No new pub dependencies.** Blur grouping via Flutter's `BackdropGroup` + `BackdropFilter.grouped`; reorder via already-installed `flutter_reorderable_grid_view` or plain `LongPressDraggable`.
- **Never delete a route id** from `lib/core/routing/generated/manifest.yaml` and never delete a user-reachable action. Undesigned screens get restyled, not removed. `test/redesign/route_inventory_test.dart` (Wave 0) enforces the route set.
- Chrome rule (`.claude/CLAUDE.md`) still holds: shell draws the top bar only for `show_drawer`/`show_back_button` routes; screens with their own bar use `GlassTopBar` (Wave 4) and `shellLeading(context)` at branch roots.
- **Keep-list rule (Waves 6–11, Step 0 of every screen task):** read the `DESIGN_HANDOFF.md` lines the task names plus the current screen file; write one widget-test expectation per user action that exists today (`find.byTooltip`, `find.text`, menu item) into the task's test file **before** rewriting. The rewritten screen must pass them. This is how "keep all features" is verified.
- Every new user-facing string goes into `lib/l10n/app_en.arb`, `app_ar.arb`, `app_de.arb`. No hard-coded copy.
- RTL-safe: `EdgeInsetsDirectional`, `AlignmentDirectional`, `PositionedDirectional`; directional icons (`arrow_back`, `chevron_right`) must mirror in Arabic.
- Tap targets ≥ 44 px (design `IconBtn` size). Every icon-only control gets `Semantics`/`tooltip` with the design's `aria-label` text.
- Motion honours `MediaQuery.disableAnimationsOf(context)` (design `prefers-reduced-motion` block, `Hoomi Redesign.html:30`).
- Codegen: `dart run build_runner build --delete-conflicting-outputs` — **never** `--build-filter` (it deletes outputs). After manifest changes: `flutter pub get`, then `dart format lib/core/routing/generated/manifest.dart`.
- Before reading code, orient with `graphify query "<question>"` (project rule). After each wave: `graphify update .`.

## Wave exit checklist (last task of every wave — the user asked "commit and test after each wave")

1. `dart format lib/ test/`
2. `flutter analyze` → passes the `BASELINE.md` analyze pass rule.
3. `flutter test -j 2` → failures ⊆ `BASELINE.md` list; the wave's new tests pass.
4. Manual smoke on Linux desktop **and** a phone emulator: `flutter run -d linux` and `flutter run -d <android-id>`; walk the wave's "Smoke script". Toggle dark mode, Arabic, text size Largest once.
5. `graphify update .`
6. Stage only the wave's files (explicit paths, never `git add -A` — unrelated working-tree changes stay unstaged) and commit on `redesign/hoomi-glass` as `feat(hoomi-redesign): complete wave-XX - <wave-name>` (format from `execution-progress.md`; it overrides the per-wave `feat(redesign): …` lines).
7. Tick the wave row in this file's table (append ✅ and the commit hash).

---

## Screen patterns (for screens the design does not draw)

The design covers ~45 screens; the app has ~200. Undesigned screens are rebuilt from these patterns using Wave 2 primitives. Pick the pattern, keep every field/action the screen has today.

| Pattern | Recipe | Design reference |
|---------|--------|------------------|
| **List** | `GlassScreen` → `BigTitle(module:)` with count subtitle → `HField` search → horizontal `HChip` filter row → "N shown" + list/grid `HSeg` → `GlassList` of `HRow` (thumb 50, title, sub, `HPill` status, chevron) or grid of `GlassCard` tiles → `HFab` "Add …". Empty: `EmptyStateView`. Existing filter sheet/sort/bulk-select stay, opened from a `HIconButton(tune)` in the top bar. | `ItemsScreen` `hoomi-screens1.jsx:13` |
| **Detail** | `DetailScreen` (back + overflow `more_horiz` with Edit/Share/Delete) → `DetailLayout(hero: HeroBox/HeroTitle/HBanner/HActions, body: SecTitle + HFacts / HHistory / GlassList)`. Desktop: 400 px hero column. | `FoodDetail` `hoomi-details1.jsx:134`, `DetailLayout` `:121` |
| **Form** | Top bar `close` + title + small primary "Save" → photo `HPlaceholder` + Take photo / Scan → question-style labels (14.5/800, `ItemNew` `hoomi-screens1.jsx:132`) → `HField`, chip pickers, `HStepper` → advanced fields inside a "More details" `ExpansionTile` restyled → full-width primary Save. Validation: danger text row with `error` icon (`:142`). | `ItemNew` `hoomi-screens1.jsx:118` |
| **Hub / settings** | `BigTitle` → `SecTitle` groups → `GlassList` of `HRow(leading: 40 px accentSoft square r12 icon)` with chevron / `HToggle`. | `MoreScreen` `hoomi-screens2.jsx:317` |
| **Dashboard-like** | Hero `GlassCard` (big figure 38–40/800 + `HBar`) → `SecTitle` sections → horizontal carousels of 138–150 px `GlassCard`s → lists. | `ExpensesScreen` `hoomi-screens2.jsx:113` |
| **Picker / small create** | `showGlassSheet` with `HField` + chip group + full-width Save. | `QuickFormSheet` `hoomi-home.jsx:308` |
| **Charts** | Keep `fl_chart`; colours from module hue `oklch(0.66 0.16 hue)` for highlight, hair for others; axis text 12/700 inkMuted; wrapped in `GlassCard`. | `MeterDetail` bars `hoomi-details2.jsx:73` |

---

## Feature coverage matrix (nothing gets lost)

Every module and its current screens → wave that owns it. "Designed" = rebuilt to a prototype screen; "Pattern" = rebuilt with a Screen pattern above.

| Module (design name) | Designed screens | Pattern screens (existing files) | Wave |
|---|---|---|---|
| Shell | top bar, bottom bar, drawer, desktop sidebar, All apps, Quick add, toast | collection switcher, keyboard shortcuts, notification bell, WS/network banners | 4 |
| Home | HomeScreen, HomeBlockSheet, HomeAddSheet | no_collections, analytics cards, utilities widgets, staleness pill | 5 |
| Search / Scanner / Notifications | SearchOverlay, PhoneScanner, DeskScanner, NotificationsScreen | printing_qr_scan, qr_label, notification_preferences, notification_channel_settings | 6 |
| Items | ItemsScreen, ItemDetail, ItemNew | item_form (edit), item_activity, item_lending, trash_bin | 7 |
| Rooms (locations) | LocationsScreen, RoomScreen | floor_plan, location tree (nested children) | 7 |
| Tags, Templates | TagsScreen, TemplatesScreen | tag_detail, template_detail | 7 |
| Pantry (food) + Supplies | PantryScreen (Food/Supplies), FoodDetail | food_dashboard, food_items_list, food_item_create, food_batches, food_by_location, food_categories, food_audit, food_barcode_scan, supplies_list, supply_item_create, supply_item_detail, supplies_categories | 8 |
| Shopping | ShoppingHome, ShoppingScreen | shopping_trip, shopping_stores, shopping_store_detail, shopping_analytics, shopping_templates | 8 |
| Recipes | RecipesScreen, RecipeDetail, CookMode (new route) | recipe_create, recipe_tags, meal_plan_calendar | 8 |
| Money (expenses) | ExpensesScreen, ExpenseSheet, TxDetail, BudgetDetail | the other 24 expenses_* screens | 9 |
| Subscriptions | SubscriptionsScreen, SubDetail | subscription_tracker_create, _budgets, _calendar, _expenses, _import, _dashboard | 9 |
| Utilities | UtilitiesScreen, ReadingSheet, MeterDetail | utilities_stats, _reading_history, _contract_form, _contract_list, _device_list, _meter_form | 9 |
| Reports | ReportsScreen | label-sheet PDF flow | 9 |
| Maintenance | MaintenanceScreen, TaskDetail | maintenance form/sheets | 10 |
| Calendar | CalendarScreen | — | 10 |
| Wardrobe | WardrobeScreen (Clothes/Outfits), ClothDetail, OutfitDetail | the other 21 wardrobe_* screens (today, lending, trips, wishlist, AI, import, shares, rules, reports, calendar, care search, public share) | 10 |
| 3D printing | PrintingScreen, SpoolDetail | printing_catalog, _materials, _inventory, _label_presets, _spool_create, _settings, _locations, _dashboard, _printers_list, _printer_detail, _weight_history, _manufacturers | 10 |
| More / Settings | MoreScreen, ModulesScreen ("Your apps"), AppearanceScreen ("Look & feel") | settings hub + collection, members, invites, roles, api_keys, notifiers, shares, tools, imports, trash, notification_log, subscription, about, change_password, sync_diagnostics, currencies_bootstrap | 11 |
| Onboarding / Auth / Profile | OnboardingScreen (4 steps) | splash, login, register, two_factor, forgot_password, blocked, profile, edit_profile, security | 11 |
| Admin / Payments / Shared | — | 13 admin_* screens, paywall, self_host_purchase, shared_item_viewer | 11 |
