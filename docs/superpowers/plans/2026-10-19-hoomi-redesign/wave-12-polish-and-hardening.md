# Wave 12 — Polish & Hardening Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Make the redesign shippable: RTL and long-German correctness, accessibility (contrast for every accent hue, semantics, large text), reduce-motion, blur performance, golden tests for the key screens, removal of dead code from the old design system, and updated project docs.

**Architecture:** Audit-and-fix wave. Each task ends with an automated check that stays in the suite so regressions fail CI.

**Tech Stack:** flutter_test goldens (`matchesGoldenFile`), `SemanticsTester`/`meetsGuideline`, `flutter run --profile` + DevTools timeline.

**Spec:** `00-overview.md` Global Constraints; `Hoomi Redesign.html:30` (reduced motion); `DESIGN_HANDOFF.md:252-268` (cross-cutting issues the redesign must not repeat).

## Global Constraints

See `00-overview.md`. Wave-specific: fixes only — no new features, no new routes.

## Review Focus

1. Accent hue 50–110 (amber/yellow) in light mode: white `accentInk` on accent fails 4.5:1 → `accentInk` must switch to dark ink.
2. Arabic + Largest text on a 360 px phone: bottom bar labels, chips rows, Home icon labels.
3. Low-end Android (Mali GPU) with blur 40 and Aurora: scrolling the items grid ≥ 55 fps or blur auto-degrades.
4. Screen readers: Home edit mode, bottom bar tabs (selected state), toggles, steppers.
5. Leftover references to removed widgets/keys after deleting old code.

---

### Task 12.1: Contrast guard for every hue

**Files:**
- Modify: `lib/core/theme/hoomi_glass.dart`, `hoomi_colors.dart` (`accentInk` chooses dark ink when contrast with white < 4.5)
- Test: `test/core/theme/contrast_test.dart`

- [ ] **Step 1: Test:** for hue in 0..359 step 1, both brightnesses, assert `contrast(accentInk, accent) >= 4.5`, `contrast(ink, bg) >= 7`, `contrast(inkSoft, bg) >= 4.5`, `contrast(accentText, accentSoft) >= 4.5`, and tone fg vs tone bg ≥ 4.5 for ok/warn/danger/info.
- [ ] **Step 2:** FAIL (expected for some hues) → **Step 3:** adjust lightness in `makeT`-derived formulas minimally (document each deviation from the prototype with a `// ponytail:`-style comment naming the hue range) → **Step 4:** PASS.

### Task 12.2: RTL + long strings + large text

**Files:** any offenders found; Test: `test/redesign/rtl_layout_test.dart`

- [ ] **Step 1: Test:** pump Home, Items list, Item detail, Pantry, Money hub, Look & feel, bottom bar, drawer, desk sidebar under `Locale('ar')` and `Locale('de')` with `textScaler: TextScaler.linear(1.3)` and `HoomiTextSize.xl` at 360×780 and 1440×900; assert no `FlutterError` overflow (`tester.takeException() == null`), drawer opens from the right in Arabic, `chevron_right` icons mirrored (`Directionality` + `matchTextDirection: true`).
- [ ] **Step 2:** FAIL → fix (`EdgeInsetsDirectional`, `Flexible`/ellipsis, `matchTextDirection`) → PASS.

### Task 12.3: Accessibility + reduce motion

**Files:** offenders; Test: `test/redesign/a11y_test.dart`

- [ ] **Step 1: Test:** for the same screens: `expect(tester, meetsGuideline(androidTapTargetGuideline))`, `labeledTapTargetGuideline`, `textContrastGuideline`; bottom bar tab exposes `selected` semantics; Home edit mode exposes "Move earlier/Move later" actions; with `MediaQuery(disableAnimations: true)` no repeating animation controllers are active (blobs, wiggle, scanline, drift).
- [ ] **Step 2:** FAIL → fix → PASS.

### Task 12.4: Blur performance budget

**Files:** `lib/core/widgets/glass/glass_card.dart`, `glass_background.dart`, `GlassScreen`; Test: `test/perf/glass_scroll_perf_test.dart` (follow existing `test/perf/` pattern)

- [ ] **Step 1:** Profile on a real mid-range Android: `flutter run --profile`, scroll Items grid (200 items), Wardrobe grid, Home widgets with Aurora (blur 30). Record raster time.
- [ ] **Step 2:** If p90 raster > 16 ms: ensure one `BackdropGroup` per route, blobs in a `RepaintBoundary` with `isComplex: true`, and add auto-degrade: `GlassCard` drops per-card blur (keeps tinted fill) inside scrollables with > 24 glass children (`// ponytail: heuristic, swap for measured frame-time degrade if users report jank`).
- [ ] **Step 3:** Perf test asserts the grid builds without per-item `BackdropFilter` when the threshold is exceeded.

### Task 12.5: Golden tests for key screens

**Files:** `test/redesign/goldens/*_test.dart`, `test/redesign/goldens/*.png`

- [ ] **Step 1:** Goldens (mock providers, fixed clock 2026-10-19 09:00, Plus Jakarta Sans loaded from test assets): Home (Frost light, Aurora dark), Items list, Item detail, Pantry, Shopping list, Money hub, Calendar, Look & feel, bottom bar floating + docked, desktop shell 1440×900. Phone 402×874 to match prototype artboards.
- [ ] **Step 2:** Compare side-by-side with the prototype (open `docs/design/project/Hoomi Redesign.html` in a browser at the same size); fix visible deviations; then `flutter test --update-goldens test/redesign/goldens`.
- [ ] **Step 3:** `flutter test test/redesign/goldens` → PASS.

### Task 12.6: Dead code + storage cleanup

**Files (delete when unreferenced):** `lib/core/routing/module_drawer.dart` (UI), `lib/features/shell/widgets/hoomi_bottom_bar.dart`, `quick_create_*`, `lib/features/dashboard/data/dashboard_layout_controller.dart`, `customize_dashboard_sheet.dart`, `discover_modules_card.dart`, unused `HoomiOneUi*` helpers and Roboto styles, `liquid_glass_easy` dependency (only if no remaining import), old palette code; SharedPreferences keys `accent_palette`, `dashboard_section_order`, `dashboard_hidden_sections`, `dashboard_discover_dismissed` removed on startup after migration.
**Test:** whole suite.

- [ ] **Step 1:** `graphify query "unused widgets after redesign"` + `grep -rn` each candidate; delete only zero-reference files.
- [ ] **Step 2:** Remove the dependency from `pubspec.yaml` if unused; `flutter pub get`.
- [ ] **Step 3:** `flutter analyze` (0 new issues, incl. unused imports) and `flutter test -j 2` → failures ⊆ baseline (ideally fewer).

### Task 12.7: Docs

**Files:** `.claude/CLAUDE.md` (chrome rule now references `GlassTopBar`/`shellTopBar`, bottom bar visibility rule, customization model, glass primitives location), `docs/DESIGN_HANDOFF.md` header note "superseded by redesign — see plans", `00-overview.md` table ticked.

- [ ] **Step 1:** Update docs. **Step 2:** `graphify update .`

### Task 12.8: Wave exit & branch finish

- [ ] Wave exit checklist. Commit `feat(redesign): wave 12 — polish & hardening`.
- [ ] REQUIRED SUB-SKILL: superpowers:finishing-a-development-branch (PR `redesign/hoomi-glass` → `master`; do not merge without the user).

**Smoke script:** full pass of every wave's smoke script on Android phone (Arabic + Largest), iPhone simulator, Linux desktop 1440×900, and a 700 px window; Aurora + blur 40 scroll check; screen reader pass on Home and bottom bar.
