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
| 03 | module-identity-and-layout-model | done | see git log | analyze 155 info = baseline (per-rule/file identical); `flutter test -j 2` +5294 ~27 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 04 | adaptive-shell | pending | | |
| 05 | home | pending | | |
| 06 | search-scanner-notifications | pending | | |
| 07 | inventory-core | pending | | |
| 08 | food-and-shopping | pending | | |
| 09 | money | pending | | |
| 10 | home-and-hobbies | pending | | |
| 11 | settings-account-onboarding | pending | | |
| 12 | polish-and-hardening | pending | | |
| final | verification | pending | | |

## Orchestrator notes

- Waves 6–11 could run in parallel per `00-overview.md`, but this run executes them sequentially on the one branch (no worktrees, no merges).
- Manual GUI smoke (overview exit step 4) may be impossible headless; workers record what they actually ran (e.g. `flutter build linux`) instead of claiming a smoke walk.
- Pre-existing unrelated working-tree changes, if any appear, are left unstaged.
- Commit hashes: workers do NOT amend. A wave leaves its own hash as "see git log"; the orchestrator writes it in and the next wave commits that edit.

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
