# Roadmap: Hoomi Flutter App

**Created:** 2026-05-08
**Source:** `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`

## Milestones

- [x] **v1.0 MVP** — Phases 1-31 (shipped 2026-05-17)
- [x] **v2.0 UI Redesign** — Phases 33-40 (shipped 2026-05-20)
- [x] **v3.0 Complete Web Frontend Parity** — Phases 41-48 (shipped 2026-05-21) — [archive](.planning/milestones/v3.0-ROADMAP.md)
- [x] **v4.0 Pantry Module** — Phases 49-61 (shipped 2026-05-21)
- [x] **v5.0 Extended Modules** — Phases 62-65 (shipped 2026-05-22)
- [x] **v6.0 Production Hardening** — Phases 66-77 (shipped 2026-06-14) — [archive](.planning/milestones/v6.0-ROADMAP.md)
- [x] **v7.0 Module Expansion** — Phases 78-87 (shipped 2026-07-11)
- [x] **v7.1 Printing Expansion** — Phases 88-92 (shipped 2026-07-06) — [archive](.planning/milestones/v7.1-ROADMAP.md)
- [x] **v7.2 Utilities Parity** — Phase 85 (shipped 2026-07-11) — [archive](.planning/milestones/v7.2-ROADMAP.md)
- [x] **v7.3 Printing Module Compliance** — Phases 95-100 (shipped 2026-07-11)
- [x] **v7.4 App-Wide Compliance Cluster** — Phases 113-120 (shipped 2026-07-12) — [archive](.planning/milestones/v7.4-ROADMAP.md)
- [x] **v7.5 Stability & UX Audit** — Phases 121-128 (shipped 2026-07-12) — [archive](.planning/milestones/v7.5-ROADMAP.md)
- [x] **v7.5.1 Onboarding & Module Personalization** — Phases 129-134 (shipped 2026-07-13) — [verification](.planning/v7.5.1/VERIFICATION.md)

## Phases

- [x] **Phase 121: Audit Baseline** — Inventory manifest routes, broken API calls, Sentry top crashes, pre-milestone flutter analyze (completed 2026-07-12)
- [x] **Phase 122: Manifest + Shell** — Add `show_drawer` / `show_back_button` flags; drawer routing per context; AppBar back button driven by manifest (completed 2026-07-12)
- [x] **Phase 123: API Call Repair** — Fix wrong/invented repo paths, error message handling, defensive null-safety on DTO fields (completed 2026-07-12)
- [x] **Phase 124: Crash Hardening** — Top 10 Sentry fixes, async error boundaries, nullable-field guards (completed 2026-07-12)
- [x] **Phase 125: Performance** — Cold start ≤3s, list 60fps @ 1000 items, heavy screens ≤500ms, image cache no flicker (completed 2026-07-12)
- [x] **Phase 126: Accessibility** — Semantics, 44×44 touch targets, 200% text scale, WCAG AA contrast (completed 2026-07-12)
- [x] **Phase 127: Test Coverage** — Repo unit + controller + widget smoke + flutter analyze + integration script (completed 2026-07-12)
- [x] **Phase 128: Ship Gate** — E2E smoke, l10n sweep, verification report, archive (completed 2026-07-12)
- [x] **Phase 129: Backend `user_preferences`** — GET/PATCH endpoints, migration (sqlite3 + postgres), partial-update upsert (completed 2026-07-12)
- [x] **Phase 130: Flutter prefs layer + module taxonomy** — Module definitions, freezed model, repository, controller (completed 2026-07-12)
- [x] **Phase 131: Module gating** — Drawer, router, settings tile, dashboard widgets filtered by enabled modules (completed 2026-07-12)
- [x] **Phase 132: Onboarding wizard** — 5-step wizard (welcome → language → currency → modules → dashboard prompt) (completed 2026-07-13)
- [x] **Phase 133: Settings re-edit** — `/settings/modules` screen with 400ms debounced `ModulesController` (completed 2026-07-13)
- [x] **Phase 134: Ship Gate** — E2E smoke, analyzer + test capture, verification report (completed 2026-07-13)

## Progress

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 121. Audit Baseline | 1/1 | Complete    | 2026-07-12 |
| 122. Manifest + Shell | 1/1 | Complete    | 2026-07-12 |
| 123. API Call Repair | 1/1 | Complete    | 2026-07-12 |
| 124. Crash Hardening | 1/0 | Complete    | 2026-07-12 |
| 125. Performance | 1/1 | Complete    | 2026-07-12 |
| 126. Accessibility | 1/0 | Complete    | 2026-07-12 |
| 127. Test Coverage | 1/0 | Complete    | 2026-07-12 |
| 128. Ship Gate | 1/0 | Complete    | 2026-07-12 |

### Phase 121: Audit Baseline

**Goal:** Capture the pre-milestone state of every surface v7.5 will touch — every manifest route enumerated, every broken or invented API call identified, top Sentry crashes inventoried, baseline `flutter analyze` and cold-start numbers recorded — so subsequent fix phases have a measurable target.

**Depends on:** Nothing (first v7.5 phase)

**Requirements:** none — tooling/inventory phase; produces the audit report consumed by Phases 122-127.

**Success Criteria** (what must be TRUE):

  1. `manifest.yaml` is fully parsed and every route entry is listed in the audit report with current back/drawer behavior
  2. Every repository method has been diffed against the live backend OpenAPI / route table, and every invented, deprecated, or wrong path is logged with file + line + intended vs actual
  3. The top 10 Sentry crash signatures (by 7-day volume) are exported with stack-trace summary and suspected root cause
  4. Pre-milestone `flutter analyze --no-fatal-infos` baseline output is committed as `.planning/v7.5/baseline-analyze.txt`
  5. Pre-milestone cold-start time on the target reference device is recorded (median of 3 runs) in `.planning/v7.5/baseline-coldstart.txt`

**Plans:** 1/1 plans complete

### Phase 122: Manifest + Shell

**Goal:** The app's navigation contract lives in `manifest.yaml` and every shell renders the correct chrome (drawer OR back button, never both) for the route it is on.

**Depends on:** Phase 121

**Requirements:** NAV-01, NAV-02, NAV-03, NAV-04, NAV-05

**Success Criteria** (what must be TRUE):

  1. Every route entry in `manifest.yaml` declares `show_drawer: bool` and `show_back_button: bool` — schema-validated at build time
  2. Routes with `show_drawer: true` render the side drawer and skip the AppBar back button regardless of stack depth
  3. Sub-page routes (`show_drawer: false`, has declared parent) render the AppBar back button and suppress the drawer
  4. Drawer entries route to the correct screen per context (admin / user / anonymous) — anonymous users see only public-safe links
  5. Tapping the AppBar back button pops to the route's declared parent without triggering duplicate side-effects (no double-fetch, no double-log)

**Plans:** 1/1 plans complete
**UI hint**: yes

### Phase 123: API Call Repair

**Goal:** Every repository call hits a real backend endpoint, every failure shows an actionable user-facing message, and missing DTO fields never crash.

**Depends on:** Phase 121

**Requirements:** API-01, API-02, API-03, API-04

**Success Criteria** (what must be TRUE):

  1. Every repository method's path matches a route in the live backend (no invented / mistyped / deprecated paths)
  2. 401 / 403 / 404 / 5xx responses surface a user-facing SnackBar / dialog with localized, actionable text — never a raw `DioException`
  3. Failed calls show actionable text (e.g. "Couldn't load items — pull to retry", "You don't have access to this") rather than a stack trace
  4. Optional DTO fields are handled defensively at the read site — `null` / missing values default to safe values and the UI never dereferences a null

**Plans:** 1/1 plans complete

### Phase 124: Crash Hardening

**Goal:** The top user-reported crash signatures stop occurring in production, every async UI call is guarded, and nullable model fields defend at the read site.

**Depends on:** Phase 121, Phase 123

**Requirements:** CRASH-01, CRASH-02, CRASH-03

**Success Criteria** (what must be TRUE):

  1. Each of the top 10 Sentry crashes from the Phase 121 inventory has either a merged fix commit or an explicit fallback + retry guard, and the crash signature no longer fires in the post-milestone 7-day window
  2. Every async UI call (`FutureBuilder`, `ref.listen`, `Notifier` actions, post-frame callbacks) is wrapped in `try`/`catch` or an error boundary that surfaces a user-facing message instead of a red screen
  3. Optional / nullable fields on every Freezed DTO are defended at the read site (default safe values), and `?.` chains or null-aware operators are the rule, not the exception, on optional model fields

**Plans:** 1/0 plans complete

### Phase 125: Performance

**Goal:** Cold-start, list scroll, screen render, and image cache all hit the numbers — cold start ≤3s, lists 60fps at 1000+ items, heavy screens ≤500ms, and no image flicker.

**Depends on:** Phase 121, Phase 124

**Requirements:** PERF-01, PERF-02, PERF-03, PERF-04

**Success Criteria** (what must be TRUE):

  1. Median cold-start time on the target reference device is ≤3.0s (post-init splash → first interactive frame, 3-run median)
  2. The items list maintains ≥58fps median (with ≤2 dropped frames per second) when scrolling 1000+ items
  3. Heavy screens (item detail, location tree) paint within ≤500ms after their data Future completes
  4. Scrolling items list → item detail → back shows cached images without a placeholder flash or network refetch

**Plans:** 1/1 plans complete

### Phase 126: Accessibility

**Goal:** Every interactive surface is screen-reader friendly, finger-friendly, scale-friendly, and contrast-compliant.

**Depends on:** Phase 122 (drawer/back-button chrome is in place)

**Requirements:** A11Y-01, A11Y-02, A11Y-03, A11Y-04

**Success Criteria** (what must be TRUE):

  1. Every interactive widget exposes a `Semantics` label so TalkBack / VoiceOver announces a meaningful name and role
  2. All primary-surface touch targets measure ≥44×44 px (verified by automated widget tests on drawer items, list rows, AppBar actions, FABs, primary buttons)
  3. Setting system text scale to 200% does not break layout — no overflow exceptions, no clipped text, no truncated icons on any of the changed screens
  4. AppBar, drawer, and primary button foreground/background pairs meet WCAG AA contrast (≥4.5:1 for text, ≥3:1 for non-text) in both light and dark mode

**Plans:** 1/0 plans complete
**UI hint**: yes

### Phase 127: Test Coverage

**Goal:** Every repository, controller, and v7.5-changed screen has automated coverage, `flutter analyze` reports no new errors, and the integration smoke script exercises the critical flows end-to-end against a live backend.

**Depends on:** Phase 122, Phase 123, Phase 124, Phase 125, Phase 126

**Requirements:** TEST-01, TEST-02, TEST-03, TEST-04, TEST-05

**Success Criteria** (what must be TRUE):

  1. Every repository method has a unit test that mocks HTTP and asserts request path, method, body, and parsed response
  2. Every controller / StateNotifier has state-transition tests covering loading → success → error paths and any user-initiated mutations
  3. Every screen touched by v7.5 has a widget smoke test that pumps the widget with a mocked controller and verifies the primary user-visible behaviors
  4. `flutter analyze` reports 0 NEW errors compared to the Phase 121 baseline
  5. A live-backend integration smoke script (run against staging) covers auth login → items CRUD → search → logout and prints a pass/fail summary

**Plans:** 1/0 plans complete

### Phase 128: Ship Gate

**Goal:** The milestone is verified end-to-end — the app boots, exercises critical flows, passes lint + analyze, and ships only when every check is green.

**Depends on:** Phase 127

**Requirements:** none — milestone close; ensures every previous phase's success criteria are green before archive.

**Success Criteria** (what must be TRUE):

  1. End-to-end smoke (Linux debug build → install → launch → exercise auth, nav, items, search) completes with 0 unhandled exceptions in logs
  2. Localization sweep confirms every changed user-visible string has both `app_en.arb` and `app_ar.arb` entries (no missing keys)
  3. Verification report `.planning/v7.5/VERIFICATION.md` records cold-start delta, top Sentry crash deltas, `flutter analyze` delta, accessibility-audit delta, and test-coverage delta vs the Phase 121 baseline
  4. All Phase 121-127 success criteria are confirmed green (or explicitly waived with reason) before milestone archive

**Plans:** 1/0 plans complete

### Phase 129: Backend `user_preferences`

**Goal:** Persist per-user preferences (locale, currency, enabled modules, dashboard layout) on the backend with lazy default materialization and partial-update semantics.

**Depends on:** v7.4 backend completion

**Requirements:** PREFS-01, PREFS-02, PREFS-03

**Success Criteria** (what must be TRUE):

  1. SQLite + Postgres migrations create `user_preferences` table with TEXT/JSONB columns, FK to users, UUID PK
  2. `GET /api/v1/users/self/preferences` returns sensible defaults when no row exists (no DB write on read)
  3. `PATCH /api/v1/users/self/preferences` validates locale whitelist (`en/ar/de`) and currency registry; preserves untouched fields via `CASE WHEN ? IS NULL`
  4. Repo round-trip test + HTTP test (5 HTTP, 3 repo, all passing)

**Plans:** 1/1 plans complete

### Phase 130: Flutter prefs layer + module taxonomy

**Goal:** Flutter can read and write user preferences against the new backend endpoints and resolve which modules are enabled (core union persisted).

**Depends on:** Phase 129

**Requirements:** PREFS-04, PREFS-05

**Success Criteria** (what must be TRUE):

  1. `HoomiModule` enum exposes `id`, `isCore`, `labelKey`, and `icon` for every module
  2. `UserPreferences` freezed model round-trips JSON correctly (snake_case wire ↔ camelCase Dart)
  3. `PreferencesRepository` GET/PATCH through `Dio` HTTP client
  4. `PreferencesController` is a `StateNotifier`; `load()` fires on first read
  5. `enabledModulesProvider` resolves to `core ∪ persisted` (defensive against unknown ids)
  6. 7 tests pass; 0 new analyzer errors

**Plans:** 1/1 plans complete

### Phase 131: Module gating

**Goal:** Disabling a module removes it from the drawer, settings, dashboard widgets, and route targets; re-enabling restores all surfaces.

**Depends on:** Phase 130

**Requirements:** GATE-01, GATE-02, GATE-03, GATE-04

**Success Criteria** (what must be TRUE):

  1. `ModuleDrawer.drawerEntries({enabled})` filters out disabled-module entries
  2. `auth_redirect.dart:_moduleRedirect` redirects deep links to disabled-module paths to `/dashboard`
  3. `DashboardScreen` filters its widget loops and section headers by `enabledModulesProvider`
  4. The 9 registry-backed widgets declare their module; the registry requires the field at compile time
  5. 26 focused tests pass

**Plans:** 1/1 plans complete

### Phase 132: Onboarding wizard

**Goal:** New users see a 5-step wizard (welcome → language → currency → modules → dashboard prompt) after install, ending with a `PATCH /preferences` + `firstRunProvider.complete()`.

**Depends on:** Phase 130, Phase 131

**Requirements:** ONB-01, ONB-02, ONB-03, ONB-04, ONB-05

**Success Criteria** (what must be TRUE):

  1. Wizard host renders step at `stepIndex` (5 steps)
  2. Module step shows core 4 locked + 4 optional; select-all/clear actions present
  3. Currency step falls back to a hardcoded 12-currency list
  4. Finish wire-up calls `PreferencesController.patch` then `firstRunProvider.complete()`
  5. Wizard l10n keys exist in en/ar/de
  6. 12 focused tests pass; 0 new analyzer errors

**Plans:** 1/1 plans complete

### Phase 133: Settings re-edit

**Goal:** Users can revisit their module selection at `/settings/modules` from Settings → Appearance → Modules, with rapid toggles coalesced via 400ms debounce.

**Depends on:** Phase 131

**Requirements:** SET-01, SET-02, SET-03

**Success Criteria** (what must be TRUE):

  1. `ModulesController` debounces 400ms with trailing edge; coalesces rapid toggles
  2. Lost-update race regression test: second toggle during in-flight PATCH preserves both selections
  3. `/settings/modules` route registered in manifest with back-button, no drawer
  4. Settings → Modules tile visible; 6 l10n keys added in en/ar/de
  5. 10 focused tests pass

**Plans:** 1/1 plans complete

### Phase 134: Ship Gate

**Goal:** v7.5.1 milestone is verified — analyzer baseline held, focused tests pass, all 9 success criteria green.

**Depends on:** Phase 133

**Requirements:** none — milestone close.

**Success Criteria** (what must be TRUE):

  1. `flutter analyze --no-fatal-infos` reports ≤127 errors (baseline held)
  2. Focused suites pass for prefs, gating, onboarding, settings
  3. Verification report `.planning/v7.5.1/VERIFICATION.md` records headline numbers, per-phase results, SC roll-up, gaps, blockers, and recommendation
  4. STATE.md + ROADMAP.md updated to reflect v7.5.1 completion

**Plans:** 1/1 plans complete

### Phase 135: Onboarding step config driven by env.dart (add/remove/reorder intro slides and hide/reorder functional steps)

**Goal:** Onboarding wizard step composition + order driven by `env.dart` (per-step enable flags + order list, intro slides as l10n-keyed entries, default fallback). Done 2026-07-13.
**Depends on:** Phase 134
**Plans:** 1/1 complete

### Phase 136: Persist onboarding draft locally and end wizard with a Sign in CTA to /login (no pre-auth backend PATCH)

**Goal:** `OnboardingDraftStore` persists the draft to SharedPreferences; final step uses a Sign-In CTA and removes the pre-auth backend PATCH. Done 2026-07-13.
**Depends on:** Phase 135
**Plans:** 1/1 complete

### Phase 137: Flush pending onboarding prefs to backend on sign-in success, same session or later session

**Goal:** `OnboardingFlushService` flushes the local draft on any authenticated transition; retry-safe (draft kept on PATCH failure), refreshes in-memory prefs. Done 2026-07-13.
**Depends on:** Phase 136
**Plans:** 1/1 complete

### Phase 138: Ship Gate: tests + e2e verification for onboarding local-first save and post-login flush

**Goal:** Ship gate — local-first + flush integration test, analyzer baseline held (127), onboarding suite green. Done 2026-07-13.
**Depends on:** Phase 137
**Plans:** 1/1 complete

