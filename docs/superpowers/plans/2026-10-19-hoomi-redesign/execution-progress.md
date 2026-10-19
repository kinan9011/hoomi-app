# Hoomi Redesign — Execution Progress (handoff)

Branch `redesign/hoomi-glass`. One fresh Orca worker session per wave, strictly sequential 00 → 12.
Commit format: `feat(hoomi-redesign): complete wave-XX - <wave-name>`. Each wave updates its row + section below and commits this file with the wave.

Baseline: commit `b9fcf449` + format-only `d01ad4f3`, see `BASELINE.md` (analyze 155 info + pass rule; tests 0 failures allowed).

## Status

| Wave | Name | Status | Commit | Tests |
|------|------|--------|--------|-------|
| 00 | baseline | done | `c3c64be3` (+ `d01ad4f3` style) | analyze 155 info = baseline; `flutter test -j 2` +5158 ~27 0 fail; guard 3/3 |
| 01 | theme-engine | done | see git log | analyze 155 info = baseline (per-rule identical); `flutter test -j 2` +5199 ~27 0 fail; guard 3/3; `flutter build linux --debug` ok |
| 02 | glass-primitives | pending | | |
| 03 | module-identity-and-layout-model | pending | | |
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
