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
- [x] **v7.5.1 Onboarding & Module Personalization** — Phases 129-138 (shipped 2026-07-13) — [archive](.planning/milestones/v7.5.1-ROADMAP.md)
- [ ] **v7.6 App Correctness & Real Testing** — Phases 140-144 (in progress)

## Phases

<details>
<summary>✅ v7.5 Stability & UX Audit (Phases 121-128) — SHIPPED 2026-07-12</summary>

- [x] Phase 121: Audit Baseline (1/1 plans) — completed 2026-07-12
- [x] Phase 122: Manifest + Shell (1/1 plans) — completed 2026-07-12
- [x] Phase 123: API Call Repair (1/1 plans) — completed 2026-07-12
- [x] Phase 124: Crash Hardening (1/0 plans) — completed 2026-07-12
- [x] Phase 125: Performance (1/1 plans) — completed 2026-07-12
- [x] Phase 126: Accessibility (1/0 plans) — completed 2026-07-12
- [x] Phase 127: Test Coverage (1/0 plans) — completed 2026-07-12
- [x] Phase 128: Ship Gate (1/0 plans) — completed 2026-07-12

Full detail: `.planning/milestones/v7.5-ROADMAP.md`

</details>

<details>
<summary>✅ v7.5.1 Onboarding & Module Personalization (Phases 129-138) — SHIPPED 2026-07-13</summary>

- [x] Phase 129: Backend `user_preferences` (1/1 plans) — completed 2026-07-12
- [x] Phase 130: Flutter prefs layer + module taxonomy (1/1 plans) — completed 2026-07-12
- [x] Phase 131: Module gating (1/1 plans) — completed 2026-07-12
- [x] Phase 132: Onboarding wizard (1/1 plans) — completed 2026-07-13
- [x] Phase 133: Settings re-edit (1/1 plans) — completed 2026-07-13
- [x] Phase 134: Ship Gate (1/1 plans) — completed 2026-07-13
- [x] Phase 135: Onboarding step config driven by env.dart (1/1 plans) — completed 2026-07-13
- [x] Phase 136: Persist onboarding draft locally + Sign-in CTA (1/1 plans) — completed 2026-07-13
- [x] Phase 137: Flush pending onboarding prefs on sign-in (1/1 plans) — completed 2026-07-13
- [x] Phase 138: Ship Gate — onboarding local-first + flush (1/1 plans) — completed 2026-07-13

Full detail: `.planning/milestones/v7.5.1-ROADMAP.md`

</details>

### v7.6 App Correctness & Real Testing (Phases 140-144)

- [x] **Phase 140: Navigation Chrome Fix** - Most-specific route matching + `:id` resolution + reconciled manifest chrome flags — COMPLETE 2026-07-13
- [x] **Phase 141: Central Date Serialization** - `api_date.dart` util driven by the live OpenAPI schema, replacing 14+ ad-hoc per-model serializers — COMPLETE 2026-07-13
- [x] **Phase 142: API Correctness Sweep** - Diff every repository call against OpenAPI; fix subscription-status 404, onboarding pre-auth 401, and anything else surfaced — completed 2026-07-13
- [x] **Phase 143: Real Testing Harness** - Widget tests for nav chrome, unit tests for date serialization, live integration round-trips per module — completed 2026-07-13
- [ ] **Phase 144: Ship Gate** - `flutter analyze` clean, full suite green, manual nav walkthrough, milestone audit — BLOCKED on pre-existing test infrastructure fixes (81 failing tests in 52 files unrelated to v7.6 scope)

---

## Phase Details

### Phase 140: Navigation Chrome Fix

**Goal:** `routeChrome()`/`isFullscreen()` in `lib/core/routing/adaptive_shell.dart` resolve the most-specific matching manifest spec for the current route (not the first string-prefix match encountered while iterating `routeManifest`), correctly match parameterized `:id` segments against resolved URLs, and the `fullscreen`/`show_drawer`/`show_back_button` flags in `lib/core/routing/generated/manifest.yaml` are reconciled so primary/landing routes keep drawer access and detail/child routes get a back button.

**Depends on:** Nothing (first v7.6 phase)

**Requirements:** NAV-01, NAV-02, NAV-03, NAV-04

**Success Criteria** (what must be TRUE):

  1. Navigating to a real tag detail (e.g. `/tags/3fa1-...` resolving the `tagDetail` spec `/tags/:id`) shows a back button in the AppBar, not the drawer button, and tapping it pops back to `/tags`
  2. Navigating to a primary/landing route (items, locations, more, settings, pantry) shows the drawer button even when that route's manifest entry has `fullscreen: true` — the `fullscreen && show_drawer` combination no longer zeroes the drawer
  3. For every route with more than one matching manifest entry by string prefix (e.g. `/tags` and `/tags/:id`), the most-specific entry wins — no detail/child route silently inherits its parent's chrome flags
  4. Across a manual walkthrough of every primary route plus a representative detail-with-real-id and fullscreen route, exactly one of {back button, drawer button} renders per screen — never both, never neither, when the manifest expects one

**Plans:** TBD
**UI hint**: yes

### Phase 141: Central Date Serialization

**Goal:** A new `lib/core/api/api_date.dart` util (`apiDateOnly`/`apiDateTime`, nullable variants) becomes the single source of date-serialization truth for the app, with per-field format choice (date-only vs. full timestamp) driven by fetching the live backend OpenAPI schema at `https://hoomi-backend.kinan.me/openapi.json`; every feature model's ad-hoc date `toJson` helpers (`.toIso8601String()`, `_utcDateOnlyToJson`, and similar) migrate onto it.

**Depends on:** Phase 140

**Requirements:** DATE-01, DATE-02, DATE-03

**Success Criteria** (what must be TRUE):

  1. `lib/core/api/api_date.dart` exists, exporting `apiDateOnly`/`apiDateTime` and their nullable variants, and is the only place in `lib/` that decides how a `DateTime` becomes an API-bound string
  2. Fetching `/openapi.json` and cross-referencing every date-typed field (warranty, insurance, purchase, expiry, billing, and others discovered) produces a documented per-field format decision (date-only vs. timestamp) that the util's call sites follow
  3. Every model currently doing ad-hoc date serialization (items, food, recipes, shopping, supplies, printing, expenses, utilities, maintenance, dashboard/analytics, subscription tracker — 14+ files) routes its date `toJson` fields through the central util; no file constructs an API date string via a local one-off helper or an inline `.toIso8601String()` call
  4. Warranty, insurance, purchase, expiry, and billing-cycle fields are sent as date-only strings (`YYYY-MM-DD`), never as full ISO-8601 timestamps with a time component, matching the OpenAPI schema

**Plans:** TBD

### Phase 142: API Correctness Sweep

**Goal:** Every repository method's path, HTTP verb, and required params across `lib/features/**/data/*_repository.dart` are diffed against the live OpenAPI schema; the confirmed subscription-status 404 (`lib/features/payments/data/subscription_status_notifier.dart`) and onboarding pre-auth PATCH 401 legacy path (`lib/features/onboarding/data/onboarding_flush_service.dart`) are fixed, along with anything else the diff surfaces.

**Depends on:** Phase 141

**Requirements:** API-01, API-02

**Success Criteria** (what must be TRUE):

  1. Every repository method has been diffed against `/openapi.json` for path, HTTP verb, and required params; a diff record exists enumerating confirmed matches and every mismatch found
  2. The subscription-status fetch in `subscription_status_notifier.dart` no longer fails with a silently swallowed 404 against the real backend — either the endpoint resolves correctly or the free-tier fallback is driven by a schema-confirmed, explicitly logged status rather than a generic swallowed error
  3. `onboarding_flush_service.dart`'s preferences PATCH succeeds (2xx) when invoked from an authenticated session — the legacy pre-auth path that 401'd is gone
  4. Every additional wrong, invented, or deprecated path/param surfaced by the Phase 142 diff is fixed, each traceable to a specific diff-record line item

**Plans:** TBD

### Phase 143: Real Testing Harness

**Goal:** Automated tests exist that would have caught the nav-chrome, date-serialization, and API-correctness regressions this milestone fixes — widget tests per route class, unit tests for the date util, and live integration round-trips per module gated behind the existing `EXPENSES_PASSWORD`/`EXPENSES_EMAIL` env vars.

**Depends on:** Phase 142

**Requirements:** TEST-01, TEST-02, TEST-03

**Success Criteria** (what must be TRUE):

  1. A widget test suite asserts the correct `leading` chrome (back button / drawer button / none) for at least one representative route from each class — root/primary, detail-with-real-id, and fullscreen — and passes under `flutter test`
  2. A unit test suite covers `api_date.dart` directly and asserts every migrated model's `toJson` output matches the OpenAPI-derived expected wire format for its date fields (date-only vs. timestamp)
  3. A live integration test suite, extending the pattern in `test/features/utilities/utilities_happy_path_integration_test.dart`, exercises create→read→update round-trips per module against the real backend and asserts 2xx (not 4xx) responses for date payloads
  4. The live integration suite skips cleanly with no failures when `EXPENSES_PASSWORD`/`EXPENSES_EMAIL` are absent, matching the gating convention already established in `scripts/expenses_smoke.sh`

**Plans:** TBD
**UI hint**: yes

### Phase 144: Ship Gate

**Goal:** The milestone is verified end-to-end before archive — `flutter analyze` holds the pre-milestone baseline, the full offline and live test suites are green, a manual nav walkthrough confirms the Phase 140 audit table, and the milestone audit passes.

**Depends on:** Phase 143

**Requirements:** SHIP-01

**Success Criteria** (what must be TRUE):

  1. `flutter analyze --no-fatal-infos` reports no new errors compared to the pre-milestone baseline
  2. `flutter test` (full offline suite) and the live integration suite (run with `EXPENSES_PASSWORD`/`EXPENSES_EMAIL` set) both report 0 failures
  3. A manual walkthrough of the primary, detail, and fullscreen routes enumerated in the Phase 140 audit confirms every screen's back/drawer chrome matches the manifest's declared intent
  4. A verification report records the analyzer delta, test counts, and nav walkthrough result, and the milestone audit is passed before archive

**Plans:** TBD

---

## Progress

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 140. Navigation Chrome Fix | 1/1 | ✅ Complete | 2026-07-13 |
| 141. Central Date Serialization | 1/1 | ✅ Complete | 2026-07-13 |
| 142. API Correctness Sweep | 0/1 | Ready to execute | — |
| 143. Real Testing Harness | 0/TBD | Not started | — |
| 144. Ship Gate | 0/TBD | Not started | — |

## Coverage: v7.6 Requirements

**Total:** 13 requirements mapped to 5 phases — 0 unmapped

| Phase | Requirements | Count |
|-------|---------------|-------|
| 140 | NAV-01, NAV-02, NAV-03, NAV-04 | 4 |
| 141 | DATE-01, DATE-02, DATE-03 | 3 |
| 142 | API-01, API-02 | 2 |
| 143 | TEST-01, TEST-02, TEST-03 | 3 |
| 144 | SHIP-01 | 1 |

---

*Roadmap created: 2026-05-08*
