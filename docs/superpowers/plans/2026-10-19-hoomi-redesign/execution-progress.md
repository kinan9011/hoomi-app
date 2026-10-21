# Hoomi Redesign — Execution Progress (handoff)

Branch `redesign/hoomi-glass`. One fresh Orca worker session per wave, strictly sequential 00 → 12.
Commit format: `feat(hoomi-redesign): complete wave-XX - <wave-name>`. Each wave updates its row + section below and commits this file with the wave.

Baseline: commit `b9fcf449` + format-only `d01ad4f3`, see `BASELINE.md` (analyze 155 info + pass rule; tests 0 failures allowed).

## Status

| Wave | Name | Status | Commit | Tests |
|------|------|--------|--------|-------|
| 00 | baseline | done | `c3c64be3` (+ `d01ad4f3` style) | analyze 155 info = baseline; `flutter test -j 2` +5158 ~27 0 fail; guard 3/3 |
| 01 | theme-engine | done | `177e4017` | analyze 155 info = baseline (per-rule identical); `flutter test -j 2` +5199 ~27 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 02 | glass-primitives | done | `4565b74d` | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +5252 ~27 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 03 | module-identity-and-layout-model | done | `83fd8dd8` | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +5294 ~27 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 04 | adaptive-shell | done | `8cb6738a` | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +5370 ~27 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 05 | home | done | `379986f3` | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +5427 ~27 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 06 | search-scanner-notifications | done | `58abd354` | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +5510 ~27 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 07 | inventory-core | done | `66ae7a57` | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +5612 ~27 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 08 | food-and-shopping | done | `494778ae` | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +5882 ~27 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 09 | money | done | `8cfece0e` | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +6186 ~28 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 10 | home-and-hobbies | done | `dbb1afd0` | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +6501 ~28 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 11 | settings-account-onboarding | done | `c79b1bb2` | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +6903 ~29 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 12 | polish-and-hardening | done | `32a2a788` | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +7033 ~29 0 fail; `route_inventory_test` pass; goldens 12/12 stable x2; `flutter build linux --debug` ok |
| final | verification | done | fixes `8c68959f` `e880389b` `ff25c639` `3b9504c1` + report (see git log) | `dart format` 0 changed; analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +7039 ~29 0 fail (1 flaky run, see below); `flutter build linux --release` ok; `flutter build apk --debug` ok |

## Orchestrator notes

- Waves 6–11 could run in parallel per `00-overview.md`, but this run executes them sequentially on the one branch (no worktrees, no merges).
- Manual GUI smoke (overview exit step 4) may be impossible headless; workers record what they actually ran (e.g. `flutter build linux`) instead of claiming a smoke walk.
- Pre-existing unrelated working-tree changes, if any appear, are left unstaged.
- Commit hashes: workers do NOT amend. A wave leaves its own hash as "see git log"; the orchestrator writes it in and the next wave commits that edit.
- Wave 12 / final verification MUST check: one-tap shortcuts the old dashboard sections had (wardrobe today/lending/item, printing create/spool, maintenance item detail, upcoming event route, subscription widget actions) are reachable from the new Home widgets or restored there before dead dashboard code is deleted (D4 "keep all features").

## Wave handoffs

<!-- Each wave appends: ### Wave XX — name / decisions / info for later waves / limitations -->

### Wave 00 — baseline

- **Commits:** `d01ad4f3` `style: dart format lib/ test/ (pre-existing drift)` — 51 tracked files (22 lib, 29 test) were not `dart format`-clean at b9fcf449; verified whitespace/trailing-comma only (token stream identical), analyze + full tests identical before/after; committed on its own per orchestrator. Then `c3c64be3` wave commit (design bundle incl. old-prototype deletions, `docs/DESIGN_HANDOFF.md`, plans, `test/redesign`, graphify-out). No `lib/` semantic change.
- **Baseline (BASELINE.md):** analyze 155 info, 0 warn/err — use the **pass rule** at top of `## Analyze` (per rule × non-generated file count, ignore line/col, `*.g.dart`/`*.freezed.dart` infos always allowed). Tests: +5158 passed, 27 skipped, **0 failures allowed** (no pre-existing failures; the old ≈21 printing/tags/templates failures are gone). `flutter test -j 2` takes 11–13 min.
- **Route guard:** `test/redesign/route_inventory_test.dart` (3 tests): snapshot has 204 ids; every baseline id still in `routeManifest`; no baseline id newly turned into `redirect_to` (6 pre-existing redirect aliases whitelisted). Never edit `route_ids_baseline.txt`.
- **Doc fixes:** overview exit step 6 now = stage explicit paths + `feat(hoomi-redesign): complete wave-XX - <name>` (overrides per-wave `feat(redesign): …` lines); step 2 points to the analyze pass rule. `docs/design/README.md` path fixed (`project/Hoomi Redesign.html`).
- **For later waves:** `expanded` reporter with `-j 2` omits many fast-test name lines — judge by `[E]` lines + final totals. `flutter build linux --debug` failed at install with `/usr/local/hoomi_app: Permission denied` (stale CMakeCache prefix); fixed by `rm -rf build/linux/x64/debug` (gitignored) — now builds `build/linux/x64/debug/bundle/hoomi_app`.
- **Limitations:** no GUI smoke (headless; wave has no smoke script). Design-tool state files (`.design-canvas.state.json`, `.thumbnail`, `screenshots/check.jpg`) committed as part of the bundle; harmless.

### Wave 01 — theme-engine

- **Decisions:**
  - Glass enums live in `lib/core/theme/glass_options.dart`. The old `HoomiCardStyle{flat,outlined,elevated}` and `HoomiBottomBarStyle` are gone from `hoomi_spacing.dart`.
  - `HoomiAccentPalette` / `forAccent` are deleted. Legacy palette names only exist as the migration map in `appearance_notifier.dart`.
  - `AppearanceState` now has a `const` constructor; its defaults are Frost + `ThemeMode.system` + comfortable density. `Env.defaultBottomBarStyle` is `floating` and `Env.defaultAccentHue` is 340.
  - A custom hex is used as the exact accent; its hue (`effectiveHue`) drives the other tokens. `setAccentHue` clears the custom hex, and `setCustomAccentHex` sets `accentHue = hueOf(hex)`.
  - Migration runs in `load()`. It writes `accent_hue`, removes `accent_palette`, and rewrites `card_style` / `bottom_bar_style` values in place. An explicit `accent_hue` always wins. If the user changes a setting during load, migration is skipped for that session and retried next launch.
  - Numbers are clamped (blur 0–40, opacity 0.15–0.95, radius 6–32, hue wrapped to 0–360). NaN, Infinity and garbage fall back to defaults.
- **APIs for later waves:**
  - `context.glass` (`HoomiGlass`) exposes `card({radius})`, `cardBlur`, `bar` / `barBlur`, `sheet` / `sheetBlur`, `modTone(hue)`, `ok/warn/danger/info` tones (`HoomiTone.fg/bg`), `ink*`, `hair`, `rim`, `field`, `accent*`, `scrim`, `glassBase`, `shadow`, `textScale`, `bgStyle`, `barStyle`, `dark` and `hue`.
  - Decorations carry no blur; wrap them in a `BackdropFilter` yourself. `bar` and `sheet` have no radius, so callers add their own shape.
  - `HoomiGlass.copyWith` / `lerp` are trivial on purpose: lerp snaps at the midpoint.
  - `HoomiColors.forHue(hue, b)`, `hueOf(color)` and `oklch(l,c,h,[a])`. `HoomiColors.hairline`, `hairlineSoft` and `accentSoft` are now translucent, so they look faint when used as fills.
  - `AppearanceNotifier` setters: `setAccentHue`, `setBlur`, `setOpacity` and `setRadius` take `{persist}`; `setBgStyle`, `setCardStyle`, `setGlassTint`, `setTextSize`, `setBarStyle`, `applyPreset` and `resetToDefault` persist directly. `AppearanceState.presets` and `withPreset` are also available.
  - `HoomiTypography.buildTextTheme(scale:)`.
- **Deviations from the wave doc (from review):**
  - No global `showDragHandle` (many sheets draw their own handle). The handle colour and size are themed for sheets that opt in.
  - No fixed button padding, so Material's text-scale-aware default keeps 2x labels on one line.
  - The AppBar theme has no title or icon styles, because theme values beat a widget's `foregroundColor` (the image viewer is white on black). The title is `titleLarge` tinted by `foregroundColor`, so Wave 4's `GlassTopBar` should set 16/700.
  - The input border is a single `WidgetStateInputBorder` with no enabled/focused overrides, so `border: InputBorder.none` still works.
  - Disabled chips and switches get 0.38 alpha.
  - The appearance screen got 7 hue swatches, a text-size selector and the new card/bar enums. The other axes (bg, blur, cover, tint, radius, presets) have no UI until Wave 11.
- **Collateral fixes (bigger type ramp):**
  - Borderless fields got `filled: false` in `printing_spool_create`, `expenses_transaction_form`, `global_search_overlay` and `wardrobe_rules`.
  - Pinned `SliverAppBar`s got an opaque background in `printing_inventory`, `printing_catalog` and `printing_dashboard`.
  - `bulk_selection_bar` hides button icons at large text.
  - `budget_progress_widget` stacks the value under the label at large text.
  - `meal_plan_calendar` shows the load error above the grid on phones.
  - `subscription_tracker_widget` stacks the next-payment row at ≥1.5x text and scales the amount down.
  - Tests updated: the settings German-labels list (new labels), and `subscription_tracker_list_dashboard_test`, which now `ensureVisible`s the stats grid (it no longer fits a 640px viewport at 2x). No test expectation was weakened.
- **Tests:**
  - New: `test/core/theme/hoomi_glass_test.dart` (13), `appearance_notifier_test.dart` (16), `app_theme_test.dart` (10).
  - Old palette/bar tests were rewritten to the new API.
  - Final full run with the JSON reporter: **+5199, 27 skipped, 0 failed**.
  - An earlier full run had 1 failure inside `test/core` that the expanded reporter left unnamed. `test/core` re-ran 4x (`-j 2`) clean, and so did the final full run, so it is treated as flaky; the name is unknown.
  - Analyze: 155 info, identical per rule and file to the baseline.
- **Contrast (Review Focus 4/5, for Wave 12):** white on the light accent is 5.14 at hue 340, **4.87 at 60 (amber)**, 4.58 at 250, but **4.22 at 150, ≈4.03 at 160 (migrated Forest), 3.82 at 185 (teal / Daylight)**, so the last three fail AA. In dark Aurora (accent tint, cover 0.42 over blobs), ink is 9–10.7:1, inkSoft about 6–7, and inkMuted 3.97–4.67 (borderline). Grey custom hexes get an arbitrary hue (`hueOf` has no chroma threshold).
- **Limitations:**
  - No GUI smoke walk. `flutter build linux --debug` succeeds. The bundle ran for 30 s under Xvfb with no Flutter exceptions (only backend connection-refused), but the Xvfb screenshot was black (no GL), so nothing visual was verified.
  - `HoomiCard` and the bottom bar only had their enums remapped; they get re-skinned in Waves 2 and 4.
  - Legacy ARB keys (`appearancePalette*`, `appearanceCardFlat/Outlined/Elevated`, `appearanceBottomBar*`) and `Env.defaultCardStyle` are now unused; Wave 12 cleans them up.

### Wave 02 — glass-primitives

- **Decisions:**
  - Primitives live in `lib/core/widgets/glass/` (barrel `glass.dart`; the gallery is not exported). Names and defaults follow the wave doc. Additive extras: the named ctors `HButton.tonal/.glass/.ghost/.danger`, `HButton.tooltip` (needed for icon-only buttons), `HSegOption.tooltip`, `HBanner.margin` (default top 16), `HBar.semanticLabel`, `GlassSurface` (decoration + grouped blur, shadow drawn only outside the shape like CSS), `hText(context, size, weight:, color:)` (design size × user text size, on the theme font), and `context.glass.tone(HTone)`.
  - `BigTitle` takes `Widget? leading` for now; Wave 3 adds the module param and `ModIcon.module`.
  - Blur: `GlassScreen` wraps its body in one `BackdropGroup`. `GlassCard` blurs only when `cardStyle == glass && blur > 0`. Bars, icon buttons and sheets always blur at `barBlur`/`sheetBlur` (the design's `max(blur, 20/24)`). The CSS `saturate(170%)` is skipped.
  - `scaffoldBackgroundColor` is now transparent and `canvasColor` = bg. `GlassBackground` wraps `NetworkBanner` in `MaterialApp.router(builder:)`.
  - `context.glass` falls back to the default-appearance tokens when a theme has no `HoomiGlass` (plain `MaterialApp` in tests or previews).
  - `ConfirmDeleteSheet` keeps its widget API (its 43 callers still use their own `showModalBottomSheet`, and the theme makes those sheets glass). Its new `ConfirmDeleteSheet.show(...)` returns `Future<bool>` through `showGlassSheet`; no caller uses it yet.
  - `EmptyStateView` gains optional `actionLabel/actionIcon/onAction` and `secondaryAction*` (`HButton`s). A passed `action` button is stretched to full width. The `iconSize` default is 40 (was 48).
  - New l10n keys: `commonBack`, `commonClear` (en/ar/de).
  - Logo copied to `assets/branding/hoomi_logo.png`, and `assets/branding/` added to the pubspec.
  - `/dev/glass` (`GlassGalleryScreen`) is registered in `standaloneTopLevelRoutes` only under `kDebugMode`. It is not a manifest route, it requires login, and it has a mini Look & feel (hue, dark, card style, text size).
- **For later waves:**
  - **Tests:** `GlassBackground` drifts forever, so a test that pumps the full `HoomiApp` and calls `pumpAndSettle` must first call `stillGlassBackground()` (`test/helpers/still_background.dart`, which turns reduce-motion on for that test). It was added to 7 app-level test files, to one test in `app_smoke_test`, and inline in `integration_test/module_journey_e2e_test.dart`. Don't call it in tests that depend on route-transition timing: `app_smoke_test`'s login test would then see the onboarding redirect.
  - Theme changes animate in `MaterialApp`, so `HoomiGlass` snaps at the midpoint. Tests that re-pump with a new appearance need `pumpAndSettle`.
  - **`showGlassSheet`:** the content is wrapped in a `SingleChildScrollView`, so builders must not return an unbounded scrollable.
  - **`HFab`:** it adds its own bottom offset (104 floating / 112 docked minus Scaffold's 16), assuming the Wave 4 bottom bar overlays the content. Re-check this once the shell exists. `showHToast` uses a 110 bottom margin on phones for the same reason.
  - `GlassScreen` is a body, not a `Scaffold`. Put it in `Scaffold(backgroundColor: Colors.transparent)`. `DetailScreen` already includes that Scaffold and a simple back bar; Wave 4's `GlassTopBar` should replace that bar.
  - Shared widget mapping deviations:
    - `HoomiFilterButton` uses a 50 px tonal button, not the small one, for the 48 dp a11y guideline.
    - `HoomiViewToggle` is a local HSeg-style toggle with 48 px segments that is not `Expanded`-based.
    - `InlineErrorBanner` is a local danger banner in the HBanner look that keeps live-region semantics and stacks.
    - `SectionHeader` keeps its 4/8 spacing to avoid double gaps.
    - `ShimmerBox` is unchanged: `baseColor` is required, so call sites pass `glass.field` when they're redone.
    - One UI `FormSection` now always draws a `GlassCard`.
  - Test finders updated (no expectation removed): `ElevatedButton`/`FilledButton`→`HButton` in 9 feature tests; uppercase section-header text→sentence case in the dashboard, shopping analytics and trip tests; `Badge`→`HoomiFilterButton` in the subscription tracker test.
- **Tests:**
  - New files: `test/core/widgets/glass/` `glass_background_test` (5), `primitives_test` (26), `overlays_test` (10), `gallery_test` (8); `test/core/widgets/reskin_test` (4).
  - Final full run (JSON reporter, `-j 2`): **+5252, 27 skipped, 0 failed**. The route guard passes 3/3.
  - Analyze: 155 info, identical per rule and file to the baseline.
  - The primitive tests were written right after the implementation, not test-first.
- **Review (code-review subagent) fixes applied:**
  - `HIconButton`, the icon-only `HSeg` options and `HoomiViewToggle` used `excludeSemantics`, which dropped the tap action; it is now re-exported, and a test now covers it.
  - `HSlider` now has a semantics label.
  - The `SecTitle` action now ellipsizes.
  - Badge bubbles now use a min height, not a fixed one.
  - `EmptyStateView` keeps the action's tooltip.
  - Deliberately not changed: bar/sheet blur stays on when the user's blur is 0 (that is the design); there is no per-card `RepaintBoundary` (`ListView` already adds one).
- **Limitations:**
  - No GUI smoke walk: this run was headless, and the earlier Xvfb attempt in Wave 1 rendered black. `flutter build linux --debug` succeeds.
  - Not built: the design's `EditBadge` (Review Focus 4, Wave 5 home edit mode).
  - Tap targets below 44 come from the design itself: `HButton.small` and `HChip` are 40, the sheet close button is 40, `HStepper` ± is 42, and `HSeg` segments are 42 inside a 50 px pill. Wave 12 should decide whether to pad their hit areas.
  - With transparent scaffolds, the old page shows through during route transitions. This is accepted for now; Wave 12 should check it.

### Wave 03 — module-identity-and-layout-model

- **Decisions:**
  - Identity lives on `HoomiModule` itself (enum members, same API as the doc's extension): `hue`, `glyph` (`Icons.*_rounded`), `group` (`HoomiModuleGroup{home,foodShopping,money,hobbies}` + `label(l10n)`), `shortLabel(l10n)` (D6 names), static `HoomiModule.fromId(id)`. `description(l10n)` now returns the design blurbs (`moduleDesc*`); scanner keeps its old label/description and has hue 0 / group null. `kTodayBlockId = 'today'`, `kTodayBlockHue = 50`, `kTodayBlockGlyph`; l10n `todayBlockTitle/Desc`. `icon` (outlined) and `label()` (old names) remain for non-nav uses.
  - D6 rename (`shortLabel` / `moduleShort*`): drawer module roots (`drawerLabel`), bottom-nav items/locations, More, module picker card, module-off notice, discover card, dashboard section labels that named a module, catalog chips, onboarding chosen-module chips, search-overlay section headers. Shell-drawn titles on module roots therefore show the short name ("Money" on `/expenses`). `pantryFood` drawer row stays "Food" (child of "Pantry"). Screen-own titles left for their waves (e.g. Locations screen title, "Inventory Snapshot"). AR/DE reuse the app's existing terms (Artikel, العناصر, العلامات, Speisekammer, Vorräte).
  - Layout model `lib/features/shell/models/shell_layout.dart` (freezed): `HomeBlock{id, kind, size?}` + `HomeBlock.icon(id)` / `HomeBlock.widget(id, [size=small])`, `ShellLayout{barSlots, home, sidebarPins, sidebarOrder, sidebarHidden, updatedAt}`, `kMaxBarSlots`, `HomePreset` + `homePresetBlocks`, `kDefaultBarSlots`, `defaultShellLayout()` (updatedAt 0). JSON: block with unknown kind dropped, unknown size → null, unknown id kept.
  - Controller `lib/features/shell/data/shell_layout_controller.dart`: all doc methods + selectors `visibleBarSlots`, `visibleHome` (today, usable modules, registered `module.widget` ids whose module is usable), `sidebarSections` (also drops scanner), `migrateFromDashboardSections`. Store `shell_layout_store.dart` (`Env.keyShellLayout = 'shell_layout_v1'`, also `readLegacyDashboard()`).
  - Sync (D5): edits stamp `updatedAt`, write the store, debounce 1 s, then `PreferencesController.patchDashboardLayout({...cached dashboard_layout, 'shell_v1': …})` — a new **dashboard_layout-only PATCH** (`PreferencesRepository.patchDashboardLayout`), because the normal `patch` always resends `enabled_modules`. Mirror refuses until `PreferencesController.loaded` (new flag). Reconcile on every loaded prefs state: server newer (or local untouched defaults) → adopt; local newer / server missing → push; the last pushed `updatedAt` is never re-pushed (no loop if the server doesn't echo). Edits made before `load()` finishes are queued and replayed on the loaded layout. Migration result keeps `updatedAt` 0 so another device's server copy wins.
  - Module toggles: `EnabledModulesController.userToggles` stream (emits for `toggle`/`setAll` only, not load/backfill); provider maps it to `onModuleEnabled/Disabled`. `onModuleEnabled` follows the design (`hoomi-screens2.jsx:196`): replaces any stale block with an icon at the end; never re-adds to the bar.
  - Per user: provider rebuilds on auth user id; `AuthController._clearSession` now calls `PreferencesController.clear()` (resets `loaded`, drops in-flight load) and removes `shell_layout_v1`. Re-login → server copy (or migration/defaults).
  - Resume: `adaptive_shell.dart` resume handler now also reloads preferences (picks up a newer server layout).
- **For later waves:**
  - Wave 4/5 must keep `shellLayoutControllerProvider` alive from the shell root (watch it in `AdaptiveShell`); toggles while nothing watches it are not seen (rendering filters by usable modules anyway). Pass `usableModulesProvider` (or `permittedModulesProvider` for reports) to the selectors.
  - Wave 5 registers legacy widget ids (`utilities.meterSummary` is produced by migration) and passes them as `registeredWidgetIds`.
  - Wave 11 onboarding finish: `replaceAll(ShellLayout(...))` per `hoomi-screens2.jsx:364`.
  - `toggleBarSlot` returns `true` (queued) if called before load; UI shows the "bar holds 3" toast only on `false`.
  - UI widgets: `ModIcon.module(m, {size})`, `BigTitle(module: m)` (48 px icon; `leading` wins if both set).
- **Tests:** new `test/features/_shared/module_identity_test.dart` (8), `test/features/shell/shell_layout_test.dart` (6), `shell_layout_controller_test.dart` (28). Updated finders for renamed labels in `module_drawer_test`, `adaptive_shell_test`, `global_search_overlay_test`, `dashboard_screen_test`; `patchDashboardLayout` stubs added to two onboarding fakes. Full run (JSON reporter, `-j 2`): **+5294, 27 skipped, 0 failed**; route guard 3/3; analyze 155 info = baseline. Tests were written alongside the implementation (not strictly test-first).
- **Review (subagent) fixes applied:** load/edit race (queue), migration timestamp, whole-prefs PATCH → dashboard-only, logout leak between users, re-push loop, design re-enable semantics; tests added for each.
- **Limitations:** no GUI smoke (headless); `flutter build linux --debug` ok. Unpushed edits in the last <1 s before logout are lost. Old dashboard keys untouched (Wave 12 cleanup). Old `*ModuleDescription` ARB keys (non-scanner) now unused (Wave 12).

### Wave 04 — adaptive-shell

- **Decisions:**
  - Shell (`lib/core/routing/adaptive_shell.dart`) keeps its non-visual logic; chrome is new: `GlassTopBar` (shell-drawn bars), `GlassBottomBar`, `GlassDrawer`, `DeskSidebar` (expanded 264 @ 12 inset → content at 288; medium = `collapsed` 76 px rail). Old `HoomiBottomBar`, `ModuleDrawer`/`ModuleNavigationTree`, `QuickCreateFab`/`QuickCreateSheet` deleted; `module_drawer.dart` now only exports `drawerEntries` / `drawerIcon` / `drawerLabel` (labels added for items/locations/more).
  - **Bar placement:** the bar is `Scaffold.bottomNavigationBar` (takes its own space), not `extendBody`, so screens not yet on `GlassScreen` keep last rows/FABs clear. Hence `HFab` adds no phone offset (Scaffold's 16 over the ~88 px floating bar ≈ design 104) and `GlassScreen` pads phones 40 (its `bottomBar` flag is currently a no-op). Wave 12 may flip to `extendBody` once every root uses `GlassScreen` (then restore 130 / HFab offset).
  - **Tab roots:** `isTabRoot(path)` = shell branch root **or** any `HoomiModule.rootRoute` (`/pantry/food`, `/pantry/supplies` are not manifest-primary). It drives bar visibility, drawer edge-swipe, Android back → Home, and menu-instead-of-back in the shell bar. Bar hidden on `/scan`, `/notifications` and below tab roots.
  - Tabs navigate with `context.go(rootRoute)` (no branch-state restore). Active tab = longest route prefix (`activeDestination`). Labels capped (`TextScaler.clamp(1.15)`).
  - Home (compact/medium) shell bar: no title, actions search · bell · accent add (`ShellAddButton`, hidden when quick add has nothing). Other shell bars: title = module short label, default action search. Desktop bar: Back/Cancel glass button, search pill (`Flexible`, max 280, Ctrl K / ⌘K), bell, Add (hidden when nothing to add).
  - **Medium:** top bar has no menu; the rail's first row "Open menu" opens the full `GlassDrawer` (module sub-pages live there). Desktop/medium sidebar shows search + bell rows (`showActions`) only on routes where the shell draws no top bar (screens with their own AppBar) — remove once Waves 6–11 move screens to `shellTopBar`.
  - Nav data: `lib/features/shell/data/module_nav_tree.dart` → `moduleNavTree({usable, permissions})` (one node per module with a group, children = manifest `show_in_drawer` routes under the module root, manifest order; `/pantry` food dashboard becomes an "Overview" child of the first pantry module), `shellModulesProvider` (enabled ∩ role-permitted ∩ tier-usable), `moduleNavTreeProvider`. Drawer/sidebar order = fixed Home/Items/Rooms (+ Scan on sidebar), pins, rest (`sidebarSections`), footer Add or remove apps (`/settings/modules`), Look & feel (`/appearance`), Edit menu (`showSidebarEditor`), Settings (`/more`). Drawer also has "All apps" (`showAllApps`, the only UI to change bar shortcuts in this wave) and the design's search pill.
  - `ShellLayoutController.toggleBarSlot(id, {usable})`: stored slots the user can't open in this collection don't count and give way to a new pick. The editor's reorder keeps stored places of modules off in this collection.
  - `showHToast` now renders in the root `Overlay` (above sheets/dialogs, timer owned by a State so tests don't leak timers; lifts over the keyboard). Callers may pass a navigator's own context.
  - Collection switcher: `showGroupSwitcher(context)` (glass sheet, `HRow`s, check on active, toast). Shortcuts help is a glass sheet/dialog. `NetworkBanner` is a compact toned strip; app content wrapped in `Semantics(container: true)` so its live region is announced. WS reconnect banner = `HBanner` (info / danger + Retry); `AnimatedSize` is skipped under reduce-motion (it asserts on zero duration).
  - Maintenance gained `/maintenance?create=1` (quick add "A reminder").
  - Household header shows "Switch" instead of the design's "{n} members" (no member count without an extra fetch). Child nav rows are 44 high (design 40) for tap targets.
- **For later waves:**
  - Screens owning chrome: use `shellTopBar(context, title:, actions:, leading:)` (menu at roots, back otherwise) or `shellLeading(context)` (now a 44 px `HIconButton`). Shell exports `ShellSearchButton`, `ShellAddButton`, `ShellSearchPill`, `ShellKbd`, `NotificationBell` (glass, `badgeCount`).
  - Quick add: `quickAddEntries(ref, l10n)` / `showQuickAdd(context)` in `quick_add_sheet.dart` (13 entries, same gates as old quick-create). Items list has a temporary `HFab` → quick add (Wave 7 replaces). Expense entry still pushes the transaction form (Wave 9 swaps in the expense sheet).
  - Wave 5 Home edit mode / onboarding can reuse `showAllApps` and the editor.
  - Unused now (Wave 12 cleanup): l10n `openModuleDrawer`, `quickCreate*`, `shortcutsClose`; premium lock/guard paths in `nav_rows.dart` are unreachable while `shellModulesProvider` hides tier-locked modules (payments off).
- **Tests:** new `test/features/shell/` `glass_top_bar_test` (9), `glass_bottom_bar_test` (9), `module_nav_tree_test` (6), `navigation_menus_test` (13), `customize_sheets_test` (7), `quick_add_sheet_test` (32), `keyboard_shortcuts_dialog_test` (4); shell tests added to `adaptive_shell_test` (Pantry tab keeps bar, Android back ×3, bar hidden on /notifications and sub-pages, desktop sidebar actions), `adaptive_shell_shortcuts_test` (Ctrl+N, Ctrl+K/F, Ctrl+/), `shell_navigation_test` (dynamic tab set, kept all old cases), controller, maintenance `openCreate`, group switcher, network banner. Deleted (ported): `module_drawer_test`, `hoomi_bottom_bar_test`, 4 `quick_create_*` tests. Finder-only updates: `app_smoke_test` (Items via drawer), `auth_app_flow_test` (More via sidebar "Settings"), adaptive shell tests (tooltips "Open menu" / "Scan a code"). Fixed a Wave 3 test-isolation leak in `shell_layout_controller_test` (undisposed controllers' mirror timers fired into the next test) — it failed 1× in a full run. Final full run (JSON, `-j 2`): **+5370, 27 skipped, 0 failed**; route guard 3/3; analyze 155 info = baseline; `flutter build linux --debug` ok. Tests were written alongside the code (not strictly test-first); a code-review subagent pass found 1 critical + 7 important issues, all fixed with tests (Pantry tab root, All apps entry point, pin capacity across collections, chevron semantics, side safe areas/RTL, desktop search/bell on own-bar screens, narrow desktop top bar, Android back incl. open drawer).
- **Limitations:** no GUI smoke walk (headless); the smoke script's "switch bar style to Docked in Appearance" is covered only by widget tests. Toast position on phones is 110 from the window bottom regardless of whether the bar is showing. Unpinned-in-other-collection bar slots are evicted when the user pins past 3 in the current one (by design, see above).


### Wave 05 — home

- **Decisions:**
  - New code lives in `lib/features/dashboard/home/`: `home_grid.dart` (`HomeCell`, `packHomeGrid(blocks, columns, {rowsOf})` dense first-fit, `homeGridRowCount`), `today_attention_provider.dart`, `home_widget_registry.dart` + `widget_bodies.dart`, `home_block_view.dart`, `home_block_sheet.dart`, `home_add_sheet.dart`. Glass: `OptionCard` / `OptionCardGrid` (`option_card.dart`, `selected` is nullable = plain button) and `Wiggle` (`wiggle.dart`), both exported from `glass.dart`.
  - **Legacy widget ids are prefixed with their owning module**, so `visibleHome` hides them when that module is off. The ids: `reports.overview` (the old analytics cards), `utilities.{meterSummary,consumptionTrend,costBreakdown,ingestionHealth}`, `inventory.{recentItems,homePulse,stats}`, `expenses.{recentTransactions,lowBalance,budgetProgress}`, `food.{foodWarnings,recentFood}`. They are wide-only and `HomeWidgetSpec.rows` is 2 or 3. `kHomeLegacyWidgetIds` sets the order of "More widgets", and `kHomeRegisteredWidgetIds` is what gets passed to `visibleHome`.
  - **Usable modules come from `shellModulesProvider` everywhere**: the grid, both sheets and Today.
  - **Module widgets are premium-gated** through `homePremiumGate`: `SubscriptionGuard(useOverlay: true)` when `module.isPremium`, which has no effect while payments are off. Legacy blocks keep their own guard.
  - **Legacy blocks don't scroll.** They are top-aligned and clipped with a bottom fade, controls inside them still work, and tapping the block opens its route. Deep routes are pushed; branch roots use `openModuleRoute`.
  - **Today.** Sources: food (`attentionFoodProvider`, the server totals for expired items plus those expiring within 3 days), maintenance alerts from `dashboardControllerProvider`, subscriptions via `fetchUpcoming(days: 2)`, open loans more than 7 days old and past their return date (`attentionLendingProvider`), and budgets over limit from `expensesDashboardRawProvider`. A failing source counts as empty. Dismissals are stored in SharedPreferences as `id@yyyy-MM-dd`. Maintenance "Done" sends the same PATCH as `markComplete` and ignores a second tap while the first is in flight.
  - **Money widget.** The figure is `spentThisMonth` (a new optional field on the expenses dashboard data plus `monthSpent()`). Budget = the overall monthly budget if there is one, otherwise the sum of the monthly category budgets (`homeMonthBudget`). The app has no global privacy mode, so the widget shows month totals only.
  - **Screen.** Columns are 4 / 6 / 8 at <600 / 600–899 / ≥900. Gaps are 14×8 below 900 and 16×16 at 900 and up. Today's card header reads "Today" (`homeTodayTitle`).
  - **Dragging uses one `LongPressDraggable` in both modes**: a normal long press outside edit mode (which turns edit mode on), a 150 ms hold inside it. This deviates from the plan's "immediate `Draggable`", which left the page unscrollable and lost the drag when edit mode switched on. Each hover over a new target triggers one swap (the design's `onDragOver` semantics). In edit mode, widget bodies ignore taps, so tapping a card opens the block sheet.
  - **Accessibility:** the block sheet has Move earlier / Move later buttons, which move the block within the visible order.
  - **Removed:** `customize_dashboard_sheet.dart` and `discover_modules_card.dart`. Their jobs move to edit mode, the Add sheet and All apps "Not turned on". The screen no longer reads `dashboardLayoutControllerProvider`.
- **For later waves:**
  - Wave 12 can delete the dead code: `UpcomingStrip`, `ExpensesDashboardSection`, `WardrobeDashboardCard`, `dashboard_layout_controller.dart`, `registry.dart` and the `dashboardCustomize*` / `dashboardAllHidden*` ARB keys.
  - Some one-tap shortcuts that the old sections had are now only inside their modules: wardrobe today/lending/item, printing create/spool, maintenance item detail, the upcoming event's own route, and subscription widget actions. Don't lose track of them when the dead widgets go.
  - Tests that build Today must override `sharedPreferencesProvider`. Food/maintenance/subscription/lending sources can be overridden (`attentionFoodProvider`, `attentionSubscriptionsProvider`, `attentionLendingProvider`, `attentionClockProvider`).
- **Tests:**
  - New: `test/features/dashboard/` `home_grid_test` (8), `today_attention_test` (10), `home_widget_registry_test` (15), `home_sheets_test` (12, including 320 px at 2× in de/ar), `home_screen_test` (15); `test/core/widgets/glass/wiggle_test` (2); and `monthSpent` cases in `dashboard_expenses_provider_test`.
  - Old dashboard tests: `dashboard_screen_test`, the a11y matrix and `app_smoke_test` were ported to Home blocks. Expectations were dropped only for UI this wave removed on purpose: masonry/column helpers, hidden sections, the customize sheet, the discover chips and two section headers. In the smoke test, Items is now tapped inside the drawer, because Home also has an Items tile.
  - Final full run (JSON reporter, `-j 2`): **+5427, 27 skipped, 0 failed**. Route guard 3/3. Analyze: 155 info, identical per rule and file. `flutter build linux --debug` ok.
  - Each task got a task review plus one fix round (a subagent each), followed by a final whole-wave review, a fix wave and a re-review.
- **Limitations:**
  - No GUI smoke walk (headless): the smoke script is covered only by widget tests.
  - The lent row reads "An item is still with {name}", because the lending API sends no item name (needs a backend handoff).
  - Budgets after the first 10 aren't checked for being over limit.
  - A food item with both an expired batch and a batch expiring soon is counted twice.
  - Utilities "this month" uses the server's default period.
  - The wardrobe count can go stale after a collection switch (Wave 10).
  - Small `HButton`s (Edit/Add/Done, the Icon/Widget buttons in sheet rows) are 40 px, per the Wave 2 primitive (Wave 12).
  - Once payments are on: legacy blocks use the full upgrade card, which can overflow at large text, and locked module bodies still fetch behind the blur.

### Wave 06 — search-scanner-notifications

- **Decisions:**
  - **Search** (`global_search_overlay.dart`, `search_result_tile.dart`): `GlobalSearchOverlay.show(context)` unchanged. Data layer, debounce, `_searchSeq`/CancelToken stale guard and recent store untouched. Chips All · Apps · Items · Food · Rooms · Money, then one chip per other existing source (tags, maintenance, supplies, recipes, shopping+stores, wardrobe, subscriptions, spools+printers, utilities, Screens). The chip/group says "Food" (spec), while the module row still says "Pantry". Apps group = `shellModulesProvider` modules matching `shortLabel`/`description` → `context.go(rootRoute)`. Phone sheet capped at 720 px on 600–899. Desktop 680×600 panel at top 70 with Esc. Enter still means "search now"; it never meant "open first result".
  - **Scanner:** new `ScanOverlay` (`widgets/scan_overlay.dart`, `enum ScanMode {things, food}`, optional `busy`) is shared by `/scan`, `/scan/printing` (spool hint) and `food_barcode_scan_screen.dart` (overlay swap only). It clips itself (`ClipRect`); `ScanFrame`'s dim paints far outside its box. New widgets: `scan_result_view.dart` (`ScanResultView` + actions), `scan_type_code_sheet.dart`, `desk_scanner.dart`, `scan_top_bar.dart`. `scan_not_found_sheet.dart` and `torch_button.dart` were deleted; their actions now live in the result card ("Add as new", "Scan again") and the Light pill.
  - `DeskScanner` is used when `context.isExpanded || !scannerCameraSupported()`, which includes landscape phones ≥900 (plan rule). Its phone-QR card encodes `hoomi://scan`. **New deep link:** `lib/app.dart` maps host `scan` to the fixed `Routes.scan_`, ignoring path and query, and `AndroidManifest.xml` gained the intent filter. iOS already registered the `hoomi` scheme.
  - Food mode uses the existing `lookupBarcode` and opens `/pantry/food/new?…` with the food form's existing prefill params. The pill only shows when Pantry is on. The design's **"You already have N" is omitted (D8)** because the food list `q` only matches name, description and notes (backend `repo_food_items.go:465-469`), so there is no barcode filter.
  - `ScanResult` gained optional `itemName`/`locationName`, filled by `scanner_controller.dart`, so there is no second `GET /items/{id}`. `scanWindow` was removed from the item and spool scanners: it is the same mobile_scanner 6.x Android bug already fixed for food, and the frame is now a visual guide only. Codes inside running text are LTR-isolated (`ltrCode`).
  - **Notifications:** the inbox is `BigTitle` + `notifNewCount` (ICU plural, "Nothing new" at 0), with Today/Earlier groups; yesterday folds into Earlier, so `notificationsSectionYesterday` is now unused. Rows use `ModIcon.module(42)` with an unread dot. The module comes from the resolved route (`notification_module.dart` → `moduleForRoute(notificationRoute(n))`, longest `rootRoute` prefix), a single source with `data/notification_route.dart`.
  - Tapping a row marks it read and opens the route. If the module is off, a toast appears and the screen stays. If there is no route, a `notifNothingToOpen` toast appears.
  - **Back on every width (deviation from the doc's "desk none"):** `/notifications` is standalone with no sidebar, so dropping Back would strand desktop users. On 900–1099 px "Mark all read" becomes an icon button with the same tooltip to avoid overflow.
  - Age is shown as relative time, not clock time, because existing semantics labels depend on it. Swipe-delete + undo keeps its `SnackBar`.
  - Preferences and channels use the Hub pattern with `HToggle`. Preferences autosave as before; channels keep explicit Save. Dimmed rows are truly disabled (no tap, `enabled:false` semantics).
- **For later waves:**
  - All breakpoint checks in these files use `context.isExpanded`. `glass_top_bar.dart:49` still has a literal `>= 900` (Wave 12).
  - **Desktop bell on `/notifications` pushes another copy** (shell `notification_bell.dart`). It should skip the push when already on `/notifications` (Wave 12).
  - Unused l10n keys for Wave 12: `globalSearchHint`, `globalSearchHintBody`, `globalSearchNoResults`, `globalSearchNoResultsBody`, `globalSearchPlaceholder`, `scanAddItemButton`, `scanNotFoundTitle/Body/ScannedCodeLabel`, `notificationsSectionYesterday`.
  - Tap targets: `test/a11y/notifications_root_matrix_test.dart` now checks ≥44 px instead of Android's 48, because the shell `HIconButton` is 44. Other a11y matrices still use 48. Wave 12 should decide on 48 px hit areas. Scanner mode segments are 44×44. `HChip` (40) and `HButton.small` (40, scanner desktop Back) are still under 44.
- **Tests:** search overlay 49, scanner +92 → +97 incl. new desk/overlay/result/clip tests, notifications +88, new `test/features/food/food_barcode_scan_clip_test.dart`. Finder-only updates: `app_router_test` (/scan on Linux shows the desk scanner), search group-scoped finders, "Nothing found for “q”", Pantry→Food chip. Final full run (JSON reporter, `-j 2`): **+5510, 27 skipped, 0 failed**. Route guard 3/3. Analyze: 155 info, identical per rule and file. `flutter build linux --debug` ok.
  - Process: 3 parallel implementers (search / scanner / notifications), a task review each, one fix round each for scanner and notifications, then a final whole-wave review (1 critical: desktop inbox Back; 2 important: scan dim leak, second typed code ignored; plus minors), one fix wave and a scoped re-review, all addressed.
- **Limitations:** no GUI smoke walk (headless); the smoke script is covered only by widget tests. Not device-tested: the `hoomi://scan` link from the desk QR, item/spool scanning without `scanWindow`, and the food screen camera path (it has no camera test hook). Android permission-denied has no "Open settings" (unchanged; iOS has it). On ≥900 Android tablets "Use this computer's camera" then Close leaves the scanner. On short screens with camera denied, the result card can cover "Type the code instead"; "Scan again" clears it.

### Wave 07 — inventory-core

- **Decisions:**
  - **Shared pieces (made first by the controller):** `lib/features/locations/ui/widgets/room_identity.dart` (`kRoomHues`, `roomFor(TaxonomyState, locationId)` → `RoomRef` with top-level room, hue and spot path) and `lib/features/items/ui/widgets/item_status_pill.dart` (`ItemStatusPill`). `ItemCard` takes an optional `room:`; `ItemsResultsGrid` resolves it for each row, and room detail and tag detail use those same rows.
  - **HFab** (`glass_buttons.dart`): it measures its label, and if the pill does not fit the FAB width it becomes a 54 px accent `HIconButton` with the label as tooltip and semantics. No caller wraps it anymore: the `FittedBox` wrappers and `LocationFab` were removed.
  - **Items list:**
    - The "Needs attention" and "Lent out" chips are omitted, because there is no server filter (Review Focus 3/D8). The room chips use the same `locations` server filter the filter sheet uses.
    - The list status pill shows only warranty, because `ItemSummary` has no lent or service data.
    - List vs grid is not persisted; table is still persisted, as the third segment at ≥600 px. The switch is `HoomiViewToggle` (48 px), not `HSeg` (42 px).
    - Read-only users cannot select items, so they lose "Export selected". "Export CSV" of everything stays.
  - **Item detail:**
    - The 5 tabs are now sections. `tabs/item_history_section.dart` and `item_section_states.dart` are new; `details_tab_view`, `activity_tab_view`, `condition_history_tab_view` and `item_tab_fab` were deleted.
    - Move is a partial PATCH called from the screen and guarded against double taps. Lend needs `items:edit` as well as `lending:create`.
    - Delete Undo is still a `SnackBar`, because `showHToast` has no action.
  - **Item form:**
    - Name, worth and quantity are `TextFormField`s styled like `HField`, not `HField`/`HStepper`. This keeps the 255 limit, the formatters, scroll-to-error and a typed quantity.
    - It has its own small top bar, because the desktop `GlassTopBar` adds search, bell and Add.
    - `screen_factories` `'itemsNew'` now passes `parentId` and `locationId` (`ItemFormArgs.create(initialLocationId:)`). This fixes an old bug where both were dropped.
    - Scan barcode opens `/scan/food`, and is hidden when Pantry is off.
  - **Rooms:**
    - The Rooms/Tree switch is `HoomiViewToggle`.
    - A spot chip filters through the spot's own detail controller; long-press opens the spot.
    - The floor plan's Replace and Delete are in the overflow menu.
    - The sheets and dialogs were not restructured; they get the glass themes.
  - **Tags, templates, trash:**
    - The tag swatches are the 7 Look & feel hues, plus a custom colour.
    - Template rows show the description, because the list model has no defaults; the per-row detail fetch was removed. Template detail shows the defaults as `HFacts`.
    - Trash restore uses `showHToast`. On phones the trash row puts its actions under the subtitle.
    - The a11y tag and template matrices check 44 px (`kHoomiTapTargetGuideline` in `test/helpers/screen_matrix.dart`).
- **For later waves:**
  - `test/helpers/screen_matrix.dart` `pumpScreenAt` now adds hermetic fakes for notifications and subscription status, so ≥900 runs no longer build Dio. A test's own override still wins.
  - Wave 12:
    - `HChip` is 40 px (under 44). Decide whether hit areas are 48 or 44.
    - The trash row is duplicated between items and settings; it needs a core widget.
    - `curatedTagColors` is unused.
    - The room-detail bulk bar has no direct Delete for delete-only users (this was already so).
    - The `tabs/` folder name is legacy.
    - Unused l10n keys: `copyItemLinkTooltip`, `itemFormLocationLabel`, `itemFormNoLocationSelected`, `itemFormSectionBasics`, `itemFormSectionPlacement`, `itemFormTitleCreate`, `itemFormTitleEdit`, `itemInsuranceCoverageLabel`, `itemInsuranceProviderLabel`, `itemLocationSection`, `itemPurchaseFromLabel`, `itemsClearSelection`, `itemsSearchHint`, `itemValueLabel`, `locationsUiSubLocations`.
  - **Backend handoff TPL-R1:** add the default fields to `ItemTemplateSummary` / `GET /templates`, so template rows can show the "Brand, model, location…" summary.
  - **Not verifiable locally:** whether the backend `locations=` filter includes sub-locations.
- **Tests:**
  - New files: `items_list_redesign` 26, `item_detail_redesign` 17, `item_form_redesign` 20, `rooms_redesign` 15, `room_identity` 3, `tags_redesign` 6, `templates_redesign` 8, `trash_redesign` 5, `hfab` 3 (incl. RTL).
  - Finder-only and expectation updates in the existing items, locations, tags, templates and settings tests, `app_router_test` and `hoomi_network_image_test` (thumb 50).
  - Final full run (`-j 2`): **+5612, 27 skipped, 0 failed**. Route guard 3/3. Analyze: 155 info, identical per rule and file. `flutter build linux --debug` ok.
  - Process: 5 parallel implementers, then a task review and 1–2 fix rounds for each task, plus a scoped re-review of 7.5. After that came the integration fixes:
    - the bulk quantity accepts digits only;
    - the archived toggle is dimmed and locked while submitting;
    - `Semantics` labels on the hint-only fields;
    - the HFab wrappers were removed.
  - The final whole-wave review found 0 Critical/Important. Its minors were fixed (tag-detail room rows, Move guard, HFab RTL test) or deferred (above).
- **Limitations:**
  - No GUI smoke walk (headless); the smoke script is covered only by widget tests.
  - The history preview shares the activity filter state with `/items/:id/activity`.
  - Opening item detail now makes up to 4 extra GETs, because the sections used to load lazily as tabs.
  - A condition change can appear twice in History (as the event and as the entry).
  - Not device-tested: the floor-plan thumbnail, and the camera/OCR paths in the form.

### Wave 08 — food-and-shopping

- **Decisions:**
  - **Pantry routing:** `HoomiModule.food.rootRoute` stays `/pantry/food` (module definitions are Wave 3/4 territory). `/pantry` (`FoodDashboardScreen`, same class name) is now the design's PantryScreen with a Food | Supplies switch and an `initialTab` param. `/pantry/supplies` opens the same screen on Supplies. The switch shows only the usable modules and is a 48 px `HoomiViewToggle`, not `HSeg`. The cost: the bottom-bar "Pantry" tab still opens the food list (`/pantry/food`), not the Pantry screen. Wave 12 may point `food.rootRoute` at `/pantry`.
  - **Pantry tabs:**
    - The Supplies tab embeds the full supplies list (search, filter/sort/columns sheets, list/grid/table, pagination, row menu).
    - On the Food tab, "−" calls the existing consume (server FEFO). The row stays busy until the reload finishes, and stray taps are swallowed. Reaching 0 shows a SnackBar with "Add to list"; nothing is written to shopping silently.
    - "+" opens the existing add-batch form with quantity 1.
    - The overview makes a 4th GET (`limit=200`) to group items by location. Above 200 items a "See all" row appears.
  - **Supplies stock:** the model has only `lowStockThreshold`, so the bar is full at 2 × threshold. Shared helpers in `supplies/ui/widgets/supplies_formatters.dart`: `supplyStockFraction` (null when threshold ≤ 0, which shows the count only), `supplyStockTone` (danger < 0.3, warn while low) and `supplyStockHue`. The list card and the supply detail both use them.
  - **Expiry:** a single helper, `food/ui/expiry_format.dart` (`expiryLabel`, `expiryTone`). `FoodExpiryInfo.hTone` and the batch chips use it too, with warn at ≤ 3 days. The list's "Expiring soon" filter window (7 days) is unchanged.
  - **Food detail:**
    - "Cook it" uses the new read-only `food/data/food_recipe_matches_provider.dart`. It searches recipes by the food name and checks ingredients (at most 6 requests, only when recipes is usable). Recall is low → **backend handoff FD-R1:** add a `foodItemId=` filter to `GET /recipes`.
    - "Throw away" consumes all stock after a confirm; the audit log shows it as consumed, because the API has no waste reason.
    - "Freeze it" is omitted (locations have no freezer type).
  - **Shopping:**
    - The home keeps its Active/Completed/Archived toggle.
    - "Finish shopping trip" runs the existing complete-list wizard.
    - The "You often buy" chips and the "Running out at home" Add open `AddToShoppingListSheet`. That sheet's pantry-link assert was removed; its constructor and return value are unchanged.
    - New `shoppingRunningOutProvider` (3 food GETs, only when food is usable).
    - Custom order is a sliver reorderable list again (drag auto-scrolls).
    - The design's "shared with · schedule" line and the `person_add` button are omitted (no data).
    - Analytics segment colours use a fixed hue-offset table (≥ 3:1 on the light and dark cards).
  - **Recipes:**
    - "Start cooking" opens the new cook mode at `/recipes/:id/cook` (route `recipesCook`, child of `recipesRoot`). The old in-page tick-off mode moved to More → "Tick off while cooking".
    - Cook mode keeps its step per recipe and keeps the screen awake through the shared `RecipeWakelock` (released by the last holder).
    - Its timer regex accepts EN/DE/AR units, is case-insensitive, has a non-letter lookahead and handles Arabic digits and tashkeel.
    - Timer alerts are in-app only (vibration, system sound, toast): the notification service has no show-now API, and leaving cook mode cancels a running timer.
    - Servings scaling never shows NaN ("handful ×1.5").
  - **Shared primitives changed this wave (backward compatible):**
    - `HButton(loading:)` on all named ctors: no taps, not dimmed, same size, spinner in the icon slot or centred over a hidden label.
    - `showGlassSheet(dismissible: ValueListenable<bool>?)`: blocks Close, the barrier and back while false; passing it disables drag-to-dismiss for that sheet.
    - `FitLongWordsText` in `glass_text.dart`, used by `BigTitle` and the sheet header: scales down only when one word cannot fit, e.g. German at 2x.
    - `GlassTopBar` caps its text scale at 1.25x on desk.
  - **Process:** 8 parallel slices with disjoint file ownership. Each got a task review and 1–2 fix rounds, then a whole-wave review, a fix wave and a re-review. Data layers are unchanged except the overview `limit=200` query and the two read-only providers above.
- **For later waves:**
  - Use `HButton(loading:)` and `showGlassSheet(dismissible:)` instead of local spinners or sheet copies.
  - `ShoppingSheetFrame` (`shopping_store_form_sheet.dart`) is still a second glass-sheet frame with a pinned footer and no desk dialog. Hoist it to core in Wave 12.
  - The close + title form bar is copied 4× (items, food, supplies, `RecipeFormTopBar`), because the desk `GlassTopBar` always adds search, bell and Add. Wave 12 should give `GlassTopBar` an opt-out and hoist the bar.
  - Food and supplies have no permission providers, so nothing on these screens is permission-gated.
- **Wave 12:**
  - `HButton.small` and `HChip` are 40 px (several new uses this wave).
  - `AddToShoppingListSheet` still has the Material look, and its callers pass different options.
  - The supply stock danger/warn hues (25/70) mirror the glass tones as literals.
  - Each lazily built supplies row does its own `BackdropFilter`.
  - Each Pantry −/+ reloads 7 requests.
  - The food/supply category rows duplicate their stack logic.
  - At 320 px / 2x text, the first checklist row on a shopping list sits below the fold, and long quantities truncate (semantics keep the full text).
- **Tests:**
  - New files:

    | File | Tests |
    |------|-------|
    | `food/pantry_redesign_test` | 33 |
    | `food/expiry_format_test` | 2 |
    | `food/pantry_lists_redesign_test` | 53 |
    | `food/food_detail_redesign_test` | 31 |
    | `supplies/supply_detail_redesign_test` | 28 |
    | `shopping/shopping_redesign_test` | 31 |
    | `shopping/shopping_secondary_redesign_test` | 32 |
    | `recipes/recipes_redesign_test` | 13 |
    | `recipes/cook_mode_test` | 9 |
    | `recipes/recipes_secondary_redesign_test` | 23 |
    | `core/widgets/glass/fit_long_words_test` | 4 |

    Primitive tests were added in `primitives_test`, `overlays_test` and `glass_top_bar_test`.
  - Existing tests got finder-only updates (type/text changed by the design). `food_wire_contract_test` gained the `limit=200` query.
  - The a11y food dashboard / day-sheet matrices moved from 48 to 44 px, following the Wave 07 precedent.
  - Final full run (JSON reporter, `-j 2`): **+5882, 27 skipped, 0 failed**. Route guard 3/3. Analyze: 155 info, identical per rule and file. `flutter build linux --debug` ok.
  - Some keep-list tests (food categories, audit, batches, supply categories) were written right after the rewrite. Parallel edits blocked compiling the old UI, but the existing suites for those screens were green before.
- **Limitations:**
  - No GUI smoke walk (headless); the smoke script is covered only by widget tests.
  - Not device-tested: cook-mode wakelock, the timer sound and haptics, the barcode → food form path.

### Wave 09 — money

- **Decisions:**
  - **Money hub:** `MoneyHubScreen` (`expenses/ui/money_hub_screen.dart`) is the `/expenses` root. The wallets list stays at `/expenses/wallets` and `manifest.yaml` is unchanged; its `screen:` text for `expensesRoot` is informational only.
    - Hero data comes from new read-only `expenses/data/money_hub_provider.dart`. It mirrors Home's `monthSpent` and `homeMonthBudget` and uses the server's per-currency totals, never a client-side mixed-currency sum.
    - The hero currency is the first wallet's, with an `EUR` fallback, the same as Home. `GroupInfo.currency` exists; Wave 12 should switch Home and the hub together.
    - With no budget, the hero shows spent only and a "Set a monthly budget" CTA.
    - "Money tools" links all 15 tool screens.
    - Every push from the hub, and the quick sheet's save, "More options" and "Add wallet", invalidates `moneyHubProvider` on return.
  - **Quick sheet:** `showExpenseQuickSheet` (`expenses/ui/widgets/expense_quick_sheet.dart`) uses the transaction form's own amount parser (Arabic-Indic digits and comma decimal) and the same `saveCreate`. Quick add's expense entry opens it. "More options" passes amount, account and the new `categoryId` query param to `expensesTransactionCreate`.
  - **Privacy:** there is no global privacy mode. Single-transaction amounts (hub Recent, rows, table, calendar, detail) use `HiddenAmountText(hidden: tx.hideAmount, revealKey: tx.id)`. Aggregates (hero, budgets, charts) show real numbers. Map points can't be masked, because `TransactionMapPoint` has no `hideAmount` (same as HEAD).
  - **Signs and tones:**
    - Expenses show `−` (U+2212) and income `+` in the ok tone, both via `transactionAmountSign`. Transfers and balance changes are unsigned.
    - Expense amounts in rows are ink, not red, and negative wallet balances use the danger tone.
  - **Transaction and budget detail:**
    - The transaction detail's Edit sits in the bottom row beside Delete, because the shell draws the bar and that bar takes no per-screen actions.
    - Geotagged transactions show the new public `TransactionLocationPreview(lat:, lng:, height:)` (in `expenses_transactions_map_view.dart`).
    - The budget fact respects the budget's wallet.
    - Budget detail: the ±50 limit stepper uses the existing partial `updateBudget`. "Spent on" shows the latest 20 for the category and wallet, via the read-only `budgetSpendingProvider`.
  - **D8 omitted (evidence in the slice reports):**
    - Transaction Split (the update API has no splits), "Added by", budget "Past months".
    - Subscription reminder toggle (no field). Its plan test is kept with `skip:` next to a companion "omitted" test.
    - Subscription "Paid so far" and payments history.
    - Meter reading photo pill and author.
  - **Subscriptions:**
    - The design root is in `subscription_tracker_dashboard_screen.dart` (the manifest root), with the new read-only `subscriptionTrackerRootListProvider`. `/all` keeps the filtered list.
    - The monthly hero uses the server stats. Other currencies appear as pills.
    - "Renewing soon" means ≤ 7 calendar days, counted DST-safe with UTC dates.
    - The calendar link opens `/calendar`, because the subscription calendar route redirects. It is hidden when Calendar isn't usable.
  - **Utilities:**
    - Meter hues are electricity 88, water 220 and gas 30; other meters use the module hue.
    - The photo button is gated on `meterOcrSupported`. Quick add's reading entry opens `showUtilitiesReadingSheet`.
    - The bars show up to 6 months from the backend stats window, titled "Recent months", because the backend clamps the window to the contract period. The change pill appears only when the meter has a contract.
  - **Reports:**
    - The Summary | Export switch is a `HoomiViewToggle`, because `HSeg` segments are 42 px. At ≥ 900 px the two sit side by side with no switch.
    - The spending card uses the read-only `reportsBudgetsProvider` (reports → expenses import, the same precedent as dashboard and subscription_tracker). It shows monthly budgets only and takes no grid slot when hidden.
    - The cached-copy notice is an `HBanner(info)`.
  - **Bug fixed:**
    - Deep-linking to `expensesExplorerEdit` with an empty cache threw "modified a provider while building" (HEAD bug).
    - The first load is now post-frame and waits for the list, so the screen no longer shows "not found" while loading.
  - **Process:** 8 parallel slices with disjoint ownership, each with a task review and 0–2 fix rounds. Then an integration round (7 cross-slice items), the S9 route-build test, a whole-wave review, one fix wave and its re-review. 91 new ARB keys in en/ar/de.
- **For later waves:**
  - `test/features/expenses/expenses_routes_build_test.dart` pumps every `expenses*` factory, so new expenses routes get covered automatically.
  - New shared helpers:
    - `WalletThumb`, `formatWalletMoney` and `KeyboardDismissOnDrag` (`expenses_account_list_screen.dart`).
    - `categoryIconFromName` (`widgets/category_tile.dart`).
    - `widgets/expenses_chart_style.dart` (module-hue chart colours).
    - `subscriptionDaysUntil` (`subscription_tracker/ui/widgets/subscription_row.dart`).
  - The `expensesMap` route now uses `ExpensesMapScreen` (a transparent Scaffold with `shellTopBar`).
  - Still Material, for Wave 12: the budget form fields, the template form's `SwitchListTile`, the tag picker, the utilities edit/CSV/columns/sort sheets and a few subscription sheets. Forms use `shellTopBar(leading: close)`, so the desktop bar still adds search, bell and Add, which is the open Wave 12 item.
  - The expenses module has no permission providers, so nothing in money (including the new limit stepper) is permission-gated, the same as HEAD.
- **Tests:**
  - `flutter analyze`: 155 info, identical per rule and file to the baseline.
  - `flutter test -j 2`: +6186 ~28 (the 27 baseline skips plus the 1 D8 reminder skip), 0 failed, on the final tree.
  - Guard `test/redesign`: 3/3. `flutter build linux --debug` ok.
- **Limitations:**
  - No GUI smoke walk (headless). Not device-tested: meter OCR and camera, and the map tiles.
  - Deferred minors for Wave 12:
    - An unknown `categoryId` deep link is not validated on create.
    - The quick-add reading sheet doesn't receive `meters`, so there is no in-sheet meter switch (the same as before).
    - "Spent on" excludes subcategories.
    - The filter sheet's Reset/Apply aren't pinned (`showGlassSheet` scrolls its content). They are reachable, and a test checks it.
    - Explorer results and amount charts show no currency, and the rate titles' `→` doesn't mirror in RTL (both HEAD).

### Wave 10 — home-and-hobbies

- **Decisions:**
  - **Maintenance:** new route `maintenanceDetail` `/maintenance/:id` (`MaintenanceTaskDetailScreen`, own chrome, child of `maintenance`). The list is grouped Late / This week / Later with a tonal "Done" on each row, and tapping a row opens the detail. The row kebab is gone; Snooze, Edit and Delete are reached by long-press (plus a screen-reader action) and from the detail overflow. A recurring "Done" toasts "Done. Next one in N days", and the next occurrence lands in its group from the PATCH response. One-off tasks keep the SnackBar with Undo; recurring tasks never had Undo. There is no single-entry GET, so a deep-linked detail pages through the list (`status=both`) until it finds the entry, with a bar in the loading, error and not-found states. **D8 omitted:** "Done before" history, "Last done", "Takes about", Reminder, item photo.
  - **Calendar:**
    - The custom month grid is kept rather than theming `table_calendar`, for the plan Step 3 decision; it keeps one screen-reader node per day.
    - Dots and legend use `HoomiColors.oklch(0.65, 0.16, module.hue)`. A cell shows at most 3 dots plus "+N".
    - Legend chips are the new calendar-local `CalendarFilterChip` (an `HChip` with a dot) and filter client-side. Desktop uses 1.5fr / 1fr columns, and "Go to today" is always shown, disabled on today.
    - Event rows keep the existing status line, where "Overdue" in danger is the design's "Late", instead of the design's module short name. Maintenance events still open the item.
  - **Wardrobe** (Clothes | Outfits home, Today's outfit card, colour-swatch tiles, top-bar tools menu with every sub-screen; clothing and outfit detail redesigned; the other 20 screens restyled with the patterns):
    - New read-only `wardrobeHomeTodayProvider` (`ui/home/wardrobe_home_today.dart`). It is refreshed after a wear from Today, the clothing detail or the outfit detail, and on return from any screen opened from home (`pushFromWardrobeHome`).
    - There is now one colour table, `wardrobeColorLch` in `wardrobe_item_format.dart`, which the tiles use too. Khaki is now olive and teal was added.
    - The public share page (`/shared/wardrobe/:token`) has a route-local `_PublicBar`, with no shell search, bell or add button at any width.
    - Wardrobe reports: the verb `TabBar` became an `HChip` row, tap only.
    - Shared form bar: `ui/widgets/wardrobe_form_top_bar.dart`.
    - **D8 omitted:**
      - "Another idea": there is no re-suggest call.
      - Tile photos: the list has no cover field.
      - Outfit-row mini tiles and last worn, and the looks-list collage: summaries carry no item ids.
      - Clothing "Outfit" action: creating a look needs a name.
      - "In these outfits" and outfit "Worn" history: no data for either.
      - Rule sentence builder: nothing in the API supports it.
    - **Built:** "Wash" (hidden for lent, sold or donated items), cost per wear in the facts, and "Plan it for a day" (`createPlan`; chips stay disabled until the month has loaded).
  - **Printing:**
    - The root has 76 px `HRing` spool cards (danger below 20 %), a Printers list and a "Scan a spool label" button. The old config-gated analytics sections are kept below the design part.
    - The current job comes from the shared `printerJobsProvider` + `currentPrintJob` (`widgets/printing_printer_auto_jobs_section.dart`), which root and printer detail both use. There is one status→tone mapping (disconnected is neutral) and one indeterminate progress bar. Printers have no progress field, so no % is shown.
    - List rows show a status pill plus "Loaded: spool" only, because a per-row job fetch would be N+1.
    - Weigh rejects input below the empty weight and NaN/Infinity; remaining is never negative.
    - Load into printer is built (the printer update accepts an active spool). "Dry it" is omitted (D8).
    - Settings tabs are an `HChip` row at every width (the desktop rail is gone). The locations kanban is a fixed-height strip.
  - **Process:**
    - 10 parallel slices with disjoint ownership (5 opus, 5 sonnet), each with a task review; S3, S7 and S9 needed fix rounds.
    - Then S11 (route tests + 5 integration fixes), a whole-wave review (4 Important: RTL chevron double-flip at 10 sites, a stale Today card after outfit wear, duplicated printing job/status logic, two colour tables), one fix wave, and a clean scoped re-review.
    - 97 new ARB keys in en/ar/de.
- **For later waves:**
  - `test/helpers/shell_route_harness.dart` pumps a route the way the shell does, and uses a **test copy** of the shell's top-bar rule, because the real shell needs sync/DB/WS. Update it if the chrome rule changes.
  - `test/features/wardrobe/wardrobe_screens_smoke_test.dart` and `printing_redesign_test.dart` "all printing routes build" walk every manifest route of their module automatically. List screens are only checked in the error state, and printing routes don't check Back.
  - Material chevron/arrow icons already mirror in RTL (`matchTextDirection`), so never flip them by hand.
  - **Wave 12:**
    - Still Material: the maintenance edit form sheet (items feature), the printing filter/sort/weight-adjust/chart widgets, the printing form dialogs, the lending return/borrow sheets, and the wardrobe trip/wishlist/item/look form fields (themed `TextFormField`, not `HField`).
    - Tap targets: `HChip` / `HButton.small` are 40 px (plan chips, settings tabs, trip finding dismiss), and 320 px calendar day cells are ≈37 px.
    - The desk `GlassTopBar` still adds search, bell and Add on create/inventory forms.
    - The calendar `eventsForDay` is called twice per cell.
    - Calendar rows identify the module only by icon, which is weak for screen readers.
    - The maintenance "{n} this week" count covers loaded pages only.
- **Tests:**
  - New files:

    | File | Tests |
    |------|-------|
    | `maintenance/maintenance_redesign_test` | 17 |
    | `calendar/calendar_redesign_test` | 20 |
    | `wardrobe/wardrobe_redesign_test` | 20 |
    | `wardrobe/wardrobe_details_redesign_test` | 31 |
    | `wardrobe/wardrobe_closet_screens_redesign_test` | 35 |
    | `wardrobe/wardrobe_lending_trips_wishlist_redesign_test` | 20 |
    | `wardrobe/wardrobe_import_share_ai_redesign_test` | 25 |
    | `wardrobe/wardrobe_screens_smoke_test` | 4, table-driven |
    | `printing/printing_redesign_test` | 17 |
    | `printing/printing_catalog_printers_redesign_test` | 47 |
    | `printing/printing_settings_redesign_test` | 22 |

    The counts are `test`/`testWidgets` call sites.
  - Existing tests got finder-only updates. The a11y matrices for maintenance, calendar, printing root and wardrobe home moved from 48 to 44 px (Wave 07/08 precedent). Three maintenance tests now long-press the row instead of tapping the kebab. The wardrobe calendar RTL test had asserted the double-flip bug and was corrected.
  - Final full run (JSON reporter, `-j 2`): **+6501, 28 skipped, 0 failed**. Route guard 3/3. Analyze: 155 info, identical per rule and file. `flutter build linux --debug` ok.
- **Limitations:**
  - No GUI smoke walk (headless); the smoke script is covered only by widget tests.
  - Not device-tested: scanning a spool label, photo upload on the clothing hero, and the calendar plan → main calendar round trip.
  - A usage-limit stop hit all 10 implementers early; they were resumed with no lost work.

### Wave 11 — settings-account-onboarding

- **Decisions:**
  - **More (11.1):** Hub with profile card, groups, and a collapsed "Advanced" group (Server URL + debug-only Force offline). Per-module rows were replaced by one "All apps" row (`showAllApps`), so every module is 2 taps away. Admin rows show for superusers only. "Help & tips" reads the public branding GET; the row hides on error. Support links open only `http`/`https`/`mailto` (others show the `aboutLinkError` toast). "Show welcome again" opens `/onboarding?replay=1`.
  - **Your apps (11.2):** toggles go only through `EnabledModulesController`. The Wave 3 `userToggles` stream removes the module from bar, pins and Home, then a toast says "{name} turned off". Core modules show "Always on". Scanner isn't listed (it is never toggleable). D8: instance-disabled state omitted (skip + companion test).
  - **Look & feel (11.3):** `PresetCards` (`settings/ui/widgets/preset_cards.dart`), the bar shortcuts editor (`bar_shortcuts_editor.dart`), and `HSlider.onChangeEnd` (additive Wave 2 change). Sliders apply live and persist on drag end. "Reset to default" also resets the sidebar. The bottom-bar section hides when the screen isn't compact. `showAllApps(pinMode:)` is additive.
  - **Onboarding (11.4):** 4 steps: Welcome, Language & currency (old currency step merged in), Apps, Look. `dashboard_prompt_step` is deleted; Home blocks supersede it. The config's old `dashboard` id now places the Look step. The language seeds from the saved or device locale and switches the app locale immediately. Look applies appearance live (device-local), so it isn't flushed.
  - **Flush (11.4):** after a successful prefs PATCH only. `applyOnboardingModules` sets enabled = core + picks, and `ShellLayoutController.replaceAll(onboardingLayout(picks))` when the server has no `shell_v1`, so D5 server-wins holds. Replay (`?replay=1`, logged in) shows steps 3–4 only, applies immediately (layout replaced), then goes to `/more`. `auth_redirect.dart` is unchanged (logged-in users already reach it). The final CTA reads "Continue to sign in".
  - **No-collections and splash (11.4):** no-collections has "Name your home" `HField` + Create, a glass invite card + tonal Join, and keeps the `no_home_sheets.dart` API. Splash and currencies bootstrap are glass, with Sign out.
  - **Auth (11.5):** cooldown, passkey, SSO, server row with check pill and HTTP warning are all kept. Auth links are full-height `HButton`s. Pinput cursor animation stays off.
  - **Profile, security, settings (11.6):** profile header = enlarged More card; `ProfileAvatar` is accent-filled. D8: biometrics toggle omitted (no setting). All 16 settings children have their own `shellTopBar` inside `GlassScreen` in every state. Create actions are `HFab` (no in-button spinner) or a top-bar `HButton`. Sheets are glass; deletes use `ConfirmDeleteSheet`. `SettingsChoiceChips` renders `HChip`. Collection Save is clamped to 1.3x text so it fits the 320 px bar.
  - **Admin (11.7):** `AdminShell` = glass `NavRow` sidebar ≥900 px, glass drawer below. On phone `/admin` opens Users (no sections hub page). 11 pages in 3 groups plus 2 aliases; the dirty guard is kept. New form helpers in `admin_form_helpers.dart`: `AdminToggleRow`, `AdminChoiceRow`, `AdminTabSwitch` (48 px `HoomiViewToggle`, icon-only when narrow); `AdminSaveBar` and the confirm dialogs use `HButton`. Admin text fields stay themed `TextFormField` (`HField` has no validator). No admin screen has a wide data table. Three pre-existing `.value`→`.valueOrNull` crash fixes (admin auth, branding, landing page on a failed first load).
  - **Payments and shared viewer (11.7):** paywall plans are `GlassCard`s, Premium gets the primary CTA, and plans sit in a lazy list. `SubscriptionUpgradePrompt` and `SubscriptionLockOverlay` are public `@visibleForTesting`. The shared viewer (no auth, no shell chrome) gained a read-only item Detail page (HeroBox, HeroTitle, HFacts), built from existing `SharedItem` fields.
  - **Process:** 11 slices (S1–S10, with S7 and S8 split into a/b), each task-reviewed. The first session stopped on a usage limit, and the recovery session finished S4, S7a, S7b and S8a and ran S8b, S9 and S10. A whole-wave review found 11 must-fix items: greyscale matrix, 44 px swatches, admin RTL padding, imports Back while busy, link scheme allow-list, replay restart, stuck finish spinner, locale seed, D5 layout overwrite, splash fallbacks, and 2 weak tests. One fix wave followed, with a clean scoped re-review. About 101 new ARB keys in en/ar/de (incl. `onboardingFinishError`).
- **For later waves:**
  - Smoke tables `test/features/settings/settings_screens_smoke_test.dart` (21 ids: settings + children, profile*, apiKeys, syncDiagnostics) and `test/features/admin/admin_screens_smoke_test.dart` (14 admin ids) fail on manifest drift, so add new ids there.
  - Instance settings sits behind `BiometricGate`; tests mock the `local_auth` channel.
  - **Wave 12 polish:**
    - **Tap targets:** `HSeg` is 42 px, and `HChip` / `HButton.small` are 40 px (backup cancel-job, shared viewer "Open Hoomi"). Fix in the primitives with a 44 px hit area.
    - **`HToggle`:** needs an `enabled` state. 4 admin sites fake it with `Opacity` + `IgnorePointer`, and screen readers still announce them as actionable.
    - **Text and inputs:** `HButton` labels are single-line with ellipsis at 2x. `HField` needs `textInputAction` / `inputFormatters` / `enabled` (members search, shared search, create-home 255 limit).
    - **Duplicate filter:** the greyed filter is duplicated in `modules_screen` and `all_apps_sheet._Greyed`.
    - **Still Material:** admin subscriptions select-all/bulk dropdown/dialog fields, the auth-provider fullscreen dialog, the join sheet field, the self-host URL field, and the paywall/self-host/shared-viewer Material `AppBar` (should become `GlassTopBar`).
    - **Unused ARB keys (≈18):** `settingsModules*`, `onboardingWelcomeBody`, `dashboardNoHome*`, …
    - **Feature import cycle admin↔shell:** More imports `admin_repository` for the branding fetch. Move it to `core/` or `_shared/`.
    - **`moreNotificationsNew`:** not an ICU plural.
    - **`security_totp_section`:** global `_locked` notifier.
    - **Weak or missing tests:** the swatch single-announcement assertion is vacuous; no RTL test for the admin sidebar; the replay cold-start branch is untested.
  - **Product questions:**
    - Replay "Show welcome again" replaces a customised Home, bar and sidebar outright. Add a confirm or merge?
    - The draft PATCH's `enabled_modules` overwrites an existing account's server modules on a new device.
    - "Add a passkey" is unreachable with 0 passkeys (pre-existing `hasPasskeys` gate).
- **Tests:**
  - Final full run: `flutter test -j 2` **+6903, 29 skipped, 0 failed**. That is +402 vs wave 10; the 1 new skip is the D8 instance-disabled Your apps test.
  - An earlier full run (before the fix wave) was +6895 ~29, 0 failed.
  - `route_inventory_test` passes.
  - `flutter analyze`: 155 info, per-rule identical to baseline. `dart format`: 0 changed.
  - `flutter build linux --debug`: ok.
- **Limitations:**
  - No GUI smoke walk (headless). The smoke script is covered only by widget tests (onboarding in Arabic, picks → layout, Look & feel, Your apps toggle, replay, login server row, admin desktop sidebar).
  - Not device-tested: keyboard insets in glass form sheets, passkeys, SSO, biometrics.

### Wave 12 — polish-and-hardening

- **Process:** 9 slices (S2–S9, S6 split a/b), each implemented, reviewed and fix-rounded; ledger in `.superpowers/sdd/wave-12-polish-and-hardening/` (gitignored). The first session stopped on a usage limit while S8 (goldens) was running; the recovery session fixed the half-applied S8 lib edit (`items_list_screen.dart` `_ItemsHeader` full-width Wrap, which also fixes the centred count/sort row), regenerated the goldens and ran three final read-only reviews (shortcuts + W11 decisions, deferred Wave 12 items, whole wave vs plan). No Critical/Important findings left.
- **Decisions (rulings):**
  - R1: a11y tests use `kHoomiTapTargetGuideline` (44 px, Global Constraint), not Android's 48. All a11y matrices now use 44.
  - R2: no real-device raster profiling (headless). `GlassBlurBudget` (`kGlassBlurBudget` 24) + `RepaintBoundary` were added proactively; raster times not measured.
  - R3: goldens use Plus Jakarta Sans OFL TTFs shipped as test assets (`test/redesign/goldens/fonts/`, loaded with `FontLoader`); app runtime font loading unchanged.
  - R4: no push/PR; branch finish limited to the wave commit.
  - R5: `extendBody` not flipped; the bottom bar keeps its own space (`adaptive_shell.dart` comment updated).
  - R6: legacy dashboard sections (wardrobe, printing, maintenance, subscriptions) migrate to Wide Home blocks; `upcoming` migrates to Today + a Wide calendar block.
  - R7: Wide blocks show at most 3 events / 1 alert / 1 item / 2 spools; the rest is one tap away via the block's module root.
  - Orchestrator decisions applied: "Add a passkey" reachable with 0 passkeys (`security_screen.dart`, hidden only where the platform can't add one); onboarding flush GETs first and does not overwrite an existing account's `enabled_modules`/locale/currency (`onboarding_flush_service.dart`, `preferences_repository.dart` omits empty `enabled_modules`); "Show welcome again" confirms before replacing a non-default layout (`onboarding_screen.dart`, red `ConfirmDeleteSheet` labelled "Replace" — no neutral glass confirm exists).
  - D4 shortcut audit passed before dead dashboard code was deleted: wardrobe today/lending/item, printing create/spool, maintenance item/task, upcoming event route, subscription root/retry are all one tap from the Wide Home widgets (`lib/features/dashboard/home/widget_bodies.dart`, tests in `test/features/dashboard/home_shortcuts_test.dart`).
- **Files/APIs for later work:**
  - Primitives: `HTapTarget` (`pressable.dart`, 44 px hit area around 40/42 px visuals in `HChip`, `HButton.small`, `HIconButton`, `HSeg`); `HToggle(enabled:)`; `HField(textInputAction:, inputFormatters:, enabled:)`; `HButton` labels wrap to 2 lines and shrink long words; `GlassBlurBudget(itemCount:)`.
  - Shell: `GlassFormTopBar`; close-leading `shellTopBar` drops shell actions (`showShellActions` override); bell skips push on `/notifications`; `HoomiModule.food.rootRoute` = `/pantry`; `glassPageTransitions` in `app_theme.dart` (iOS clips, others fade the covered page).
  - Core: `core/widgets/glass/glass_footer_sheet.dart` (was `ShoppingSheetFrame`), `core/widgets/trash_row.dart`, `_shared/greyed_out.dart`, `_shared/branding/` (breaks admin↔shell cycle), `HoomiColors.lightAccent` (AA contrast for every hue, grey chroma cutoff 0.005), `HoomiGlass.warnHue`/`dangerHue`, `moneyCollectionCurrencyProvider` (Home + money hub hero use `GroupInfo.currency`), `legacy_dashboard_prefs.dart` (clears old `dashboard_*` keys once `shell_layout_v1` exists).
  - Tests: `test/redesign/rtl_layout_test.dart` (31), `test/redesign/a11y_test.dart` (27), `test/core/theme/contrast_test.dart` (all hues × both brightnesses), `test/perf/glass_scroll_perf_test.dart`, `test/redesign/goldens/` (12 goldens; update with `flutter test --update-goldens test/redesign/goldens`).
  - Cleanup: 19 dead lib files (+6 obsolete tests) deleted (old dashboard sections/registry/layout controller, `responsive_scaffold`, `quick_action_card`, `hoomi_shadows`, …); 1151 unused ARB keys removed (en/ar/de); `liquid_glass_easy` and `flutter_reorderable_grid_view` removed from pubspec; `Env.defaultCardStyle` gone; Roboto overrides removed; manifest drawer label `pantryModule` → `moduleShortPantry`. `.claude/CLAUDE.md` updated; `docs/DESIGN_HANDOFF.md` marked superseded.
- **Tests:** `flutter test -j 2` **+7033, 29 skipped, 0 failed** (+130 vs wave 11); goldens 12/12, two consecutive identical runs; `route_inventory_test` passes; `flutter analyze` 155 info, per-rule/file identical to baseline; `dart format` 0 changed; `flutter build linux --debug` ok.
- **Limitations / left as is (documented, not done):**
  - Golden Step 2 (side-by-side with `Hoomi Redesign.html` in a browser) not done; goldens were spot-checked visually.
  - No GUI smoke walk, no device profiling (headless).
  - Still Material by choice (slice reports S4/S6a/S6b): budget form fields and dropdowns, some subscription sheets, wardrobe/printing forms, admin subscriptions select-all/bulk dropdown, self-host URL field, join-sheet field.
  - Quick-add "meter reading" sheet gets no `meters:` list (picker returns only an id), so it can't switch meters; same as before.
  - Shopping list at 320 px / 2x text: first row below the fold, long quantities cut off.
  - Calendar day cells ≈37 px at 320 px (grid geometry can't fit 44); maintenance "this week" count covers loaded pages only; "Spent on" excludes subcategories; expense filter Reset/Apply not pinned; Pantry −/+ reloads 7 requests; room-detail bulk bar has no Delete for delete-only users; shared-viewer search lacks `textInputAction`.
  - Parked minors: `HoomiOneUiViewingHeader` used only by tests; orphan `@utilitiesReadingsReadingsPagination` ARB metadata (pre-existing); `fetchBranding` duplicated (admin keeps its error mapping); nav_rows premium lock paths unreachable while payments are off.

## Final verification

Fresh session, 2026-10-21, on `redesign/hoomi-glass` (start HEAD `32a2a788`). No new features; fixes are separate commits. Nothing pushed, no stash/reset.

### Waves

| Wave | Commit |
|------|--------|
| 00 baseline | `c3c64be3` (+ `d01ad4f3` format-only) |
| 01 theme-engine | `177e4017` |
| 02 glass-primitives | `4565b74d` |
| 03 module-identity-and-layout-model | `83fd8dd8` |
| 04 adaptive-shell | `8cb6738a` |
| 05 home | `379986f3` |
| 06 search-scanner-notifications | `58abd354` |
| 07 inventory-core | `66ae7a57` |
| 08 food-and-shopping | `494778ae` |
| 09 money | `8cfece0e` |
| 10 home-and-hobbies | `dbb1afd0` |
| 11 settings-account-onboarding | `c79b1bb2` |
| 12 polish-and-hardening | `32a2a788` |
| final fixes | `8c68959f`, `e880389b`, `ff25c639`, `3b9504c1` |

### Checks (real outputs)

| Check | At `32a2a788` (before fixes) | Final tree (after fixes) |
|---|---|---|
| `dart format --set-exit-if-changed lib/ test/` | exit 0, 1924 files, 0 changed | exit 0, 1924 files, 0 changed |
| `flutter analyze` | 155 issues, all info; per (rule, file) counts identical to `BASELINE.md` | 155 issues, all info; per (rule, file) identical to `BASELINE.md` |
| `flutter test -j 2` | **+7033, 29 skipped, 0 failed** (18:58 min) | **+7039, 29 skipped, 0 failed** (`--reporter expanded`, 18:12 min) |
| `flutter build linux --release` | — | ok, `build/linux/x64/release/bundle/hoomi_app` (built twice on the final code; 1:42 min last run) |
| `flutter build apk --debug` | — | ok, `build/app/outputs/flutter-apk/app-debug.apk` (Android SDK at `~/Android/Sdk`) |

- Flaky: one full run on the final tree ended `+7038 ~29 -1` with the compact reporter, which printed no test name. It happened while `test/core/notifications/notification_service_test.dart` and `test/core/env_test.dart` were running. `test/core` re-ran clean (+752, 0 failed), those two files passed 3/3, and the next full run passed (row above). Neither file is touched by the redesign. Recorded as flaky, not deleted.
- Two failures in an intermediate run were caused by my own fixes and resolved before commit: the `look_and_feel` golden (an `HSlider` height change, reverted, see limitations) and a German 320 px / 2x overflow in the budget list (fixed in `ff25c639`).
- Route guard: `test/redesign/route_inventory_test.dart` passes in the full run. The manifest only adds `recipesCook` and `maintenanceDetail`; no baseline id, path, screen, parent, chrome flag or redirect changed; all 33 `show_in_drawer` routes stay reachable in the new drawer tree.

### Review

4 read-only reviewer agents (keep-all-features, l10n/RTL/a11y, architecture/decisions, correctness), plus my own verification of each finding before fixing.

Confirmed OK:
- D1 (all 12 axes stored, migrated as specified, read by `HoomiGlass`), D2/D7 (3 slots, hidden on `/scan` and `/notifications`, 600/900 breakpoints, 76 px rail, 264 px sidebar), D9 (no new pub deps; `liquid_glass_easy` and `flutter_reorderable_grid_view` removed; Material icons only; logo asset used), D8 (no prototype data or no-op buttons outside the debug-only `/dev/glass` gallery).
- RTL: no breaks in added code (asymmetric insets none, directional icons mirror via `matchTextDirection`, forced LTR only for URLs/codes).
- a11y: no unlabeled icon-only controls; glass primitives and shell honour `disableAnimations`.
- en/ar ARB key sets equal; generated localizations in sync.

Found and fixed:
- `8c68959f` **D4 keep-all-features:** the wide Food, Shopping and Recipes Home widgets had lost the old pantry cards' one-tap links (expiring food → food detail, active list → list detail, recipe → recipe detail). Restored as `_Shortcuts` links + 3 tests. Wave 12's shortcut audit had not listed the pantry section.
- `e880389b` **D5 layout sync:**
  - Onboarding flush on an existing account (new device/reinstall) called `EnabledModulesController.setAll`, which emitted user toggles; the layout controller then edited the synced layout, stamped it newer and mirrored it over the server copy. `setAll(..., notify: false)` when the server layout is kept. Test added.
  - Logout removed `shell_layout_v1` but not the legacy dashboard keys, so the next user's first launch after the update migrated the previous user's dashboard (and could push it to their account). Logout now removes `kLegacyDashboardPrefKeys`. Test added.
  - `visibleBarSlots` now caps at `kMaxBarSlots` (an oversized stored/server layout rendered more than 3 tabs). Test added.
- `ff25c639` **l10n:**
  - `app_de.arb` lacked 683 keys (pre-existing gap: master lacked 1155; 283 are used by redesigned screens) → translated (existing de terminology and "du"), inserted in place without reordering the file.
  - 9 shopping strings were still English in ar and de, `itemTagsSection` in ar → translated.
  - Duplicate ARB key `printingSpoolLoadError` (Wave 10 added the load-into-printer error under an existing key, so the older "Could not load this spool…" text won) → new key `printingSpoolLoadIntoPrinterError`.
  - Desktop search pill hint `'Ctrl K'` was hard-coded → `shellShortcutCtrlK` (de "Strg K").
  - Budget list percent label overflowed at 320 px / 2x in German → `Flexible` + ellipsis.
- `3b9504c1` **reduce motion / blur budget:** room-detail bulk-bar `AnimatedSwitcher` now honours `disableAnimations`; food list, printing catalog grid and meter reading history wrap their glass cards in `GlassBlurBudget`.

### Remaining limitations (not fixed)

- **No GUI smoke or device testing.** Headless session: no `flutter run` walk on Linux or an Android emulator, no dark/Arabic/Largest visual pass, no raster profiling. Builds and widget/golden tests only. Camera/OCR/scanner, wakelock, haptics, passkeys/SSO/biometrics, keyboard insets, map tiles remain untested on devices (see wave limitations).
- **German copy** for the 683 added keys is machine-translated and only checked for placeholders/ICU validity, not by a native speaker; other long German strings may still overflow where no 320 px / 2x test exists.
- **Printing selection mode** (`printing_dashboard_screen.dart`) still shows a Material `SliverAppBar` under the shell's `GlassTopBar` (`printingRoot` has `show_drawer: true`), i.e. two bars while selecting; deliberate in Wave 10, but it departs from the "selection modes use `GlassFormTopBar` / close-leading `shellTopBar`" rule. Fix = `show_drawer: false` + own `shellTopBar`.
- **`HSlider`** touch area is 28 px tall (< 44 px rule). Raising it changes the Look & feel layout/golden, so it was reverted; needs a design call + golden update.
- **D5 race:** layout edits made after load but before server prefs arrive on a fresh install are stamped `now()` and win over the server copy. Low impact (seconds-long window).
- **Shopping Home widget:** the old inline "add item" field is not restored; adding is one more tap (open list → add).
- **Route guard** checks ids and redirects, not paths/screens (paths verified manually this time).
- **Dead code** left: `lib/core/widgets/settings_card.dart`, `settings_tile.dart`, `lib/features/_shared/module_card.dart`, `food/ui/widgets/food_expiry_alert_row.dart` (only tests import them), `subscription_tracker_calendar_screen.dart` (fully commented out), `printing/data/printing_stats_provider.dart` (unused). `recipesCategories` is a pre-existing "coming soon" placeholder route (route id must stay). Raw `Card`s remain in `utilities_meter_form_screen.dart` and `wardrobe_dedup_settings_sheet.dart`; plus the Material-by-choice list in Wave 12.
- **Blur budget** not individually verified on: printing materials/manufacturers, expenses tags/templates, utilities contracts, shared viewer, subscription budgets.
- Everything listed under the waves' own limitations still applies (e.g. Wave 9/12 deferred minors, shopping list at 320 px / 2x, calendar cells ≈37 px).

### Backend handoff items (from the waves)

- Lending API sends no item name (Home lent row says "An item is still with {name}") — Wave 5.
- TPL-R1: default fields in `ItemTemplateSummary` / `GET /templates` — Wave 7.
- FD-R1: `foodItemId=` filter on `GET /recipes` for "Cook it" recall — Wave 8.
- Food list `q` doesn't match barcode ("You already have N" omitted) — Wave 6.
- No server filter for "Needs attention" / "Lent out" item chips — Wave 7.
- Wardrobe: no re-suggest call, no cover field on lists, summaries without item ids, no worn history, no rules API — Wave 10.

### D8 omissions (design-only, not built)

Transaction Split, "Added by", budget "Past months", subscription reminder toggle, subscription "Paid so far"/payments history, meter reading photo pill and author (Wave 9); "Dry it" spool action, wardrobe "Another idea", tile photos, outfit mini tiles/last worn/collage, clothing "Outfit" action, "In these outfits"/"Worn" history, rule sentence builder (Wave 10); food "You already have N" (Wave 6); "Needs attention"/"Lent out" chips (Wave 7); biometrics toggle, instance-disabled module state (Wave 11).

### Open product questions

- Payments are off (`paymentsEnabled` const false): premium lock paths, upgrade cards in legacy Home blocks (can overflow at large text) and locked-module fetching are untested in a payments-on build.
- Should the printing selection bar, `HSlider` hit area and the remaining Material forms be brought onto glass primitives (design decision)?
- Native-speaker review of German (and Arabic) copy before release.
