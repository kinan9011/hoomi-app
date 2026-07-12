# Requirements: Hoomi Flutter App

**Defined:** 2026-07-12
**Core Value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

## v7.5 Requirements — Stability & UX Audit

Bring the existing app to ship quality: reliable navigation, working API calls, broad test coverage, acceptable perf, accessible UI, crash-resilient code paths.

### Navigation (NAV)

Manifest-driven; drawer-or-back-button per route, never both.

- [ ] **NAV-01**: Every route in `manifest.yaml` declares `show_drawer` and `show_back_button` flags
- [ ] **NAV-02**: Routes with `show_drawer: true` render the side drawer and skip AppBar back button
- [ ] **NAV-03**: Sub-page routes (`show_drawer: false`, has parent) render AppBar back button
- [ ] **NAV-04**: Drawer entries route to correct screen per context (admin / user / anonymous)
- [ ] **NAV-05**: AppBar back button pops to the route's declared parent without side-effects

### API Repair (API)

- [ ] **API-01**: All repository endpoints align with live backend paths (no invented/wrong routes)
- [ ] **API-02**: 401 / 403 / 404 / 5xx responses surface a user-facing message
- [ ] **API-03**: Failed calls show actionable error text (not raw stack trace)
- [ ] **API-04**: Missing or malformed fields handled defensively (no null-deref on optional DTO fields)

### Test Coverage (TEST)

- [ ] **TEST-01**: Every repository method has a unit test (mocked HTTP)
- [ ] **TEST-02**: Every controller / StateNotifier has state-transition tests
- [ ] **TEST-03**: Every screen changed by v7.5 has a widget smoke test
- [ ] **TEST-04**: `flutter analyze` produces 0 NEW errors introduced by v7.5
- [ ] **TEST-05**: Live-backend integration smoke script covers critical flows (auth, items CRUD, search)

### Performance (PERF)

- [ ] **PERF-01**: Cold start ≤ 3s on mid-tier Android device
- [ ] **PERF-02**: Item list scrolls at 60fps with 1000+ items loaded
- [ ] **PERF-03**: Heavy screens (item detail, location tree) render ≤ 500ms after data load
- [ ] **PERF-04**: Image cache prevents flicker on list/detail scroll

### Accessibility (A11Y)

- [ ] **A11Y-01**: All interactive widgets have Semantics labels (screen reader announces correctly)
- [ ] **A11Y-02**: Touch targets ≥ 44×44 px on primary surfaces
- [ ] **A11Y-03**: Text scaling supported up to 200% without layout breakage
- [ ] **A11Y-04**: Color contrast ≥ WCAG AA on AppBar / Drawer / primary buttons

### Crash Hardening (CRASH)

- [ ] **CRASH-01**: Top 10 Sentry crashes (by volume) fixed or guarded with retry / fallback
- [ ] **CRASH-02**: Every async UI call wrapped in error boundary / try-catch with user message
- [ ] **CRASH-03**: Optional / nullable model fields defended at the read site (default safe values)

## Out of Scope

| Feature | Reason |
|---------|--------|
| New product features | Milestone is stability + UX, not capability expansion |
| Backend API changes | Only client-side fixes; backend owned by separate team |
| Visual redesign | Existing design system untouched (only contrast / semantics fixes) |
| Migration to new router | GoRouter + manifest stays; no wholesale rewrite |

## Traceability

Filled by roadmap creation. Each requirement maps to exactly one phase. 25/25 v7.5 requirements mapped.

| Requirement | Phase | Status |
|-------------|-------|--------|
| NAV-01 | Phase 122 | Pending |
| NAV-02 | Phase 122 | Pending |
| NAV-03 | Phase 122 | Pending |
| NAV-04 | Phase 122 | Pending |
| NAV-05 | Phase 122 | Pending |
| API-01 | Phase 123 | Pending |
| API-02 | Phase 123 | Pending |
| API-03 | Phase 123 | Pending |
| API-04 | Phase 123 | Pending |
| CRASH-01 | Phase 124 | Pending |
| CRASH-02 | Phase 124 | Pending |
| CRASH-03 | Phase 124 | Pending |
| PERF-01 | Phase 125 | Pending |
| PERF-02 | Phase 125 | Pending |
| PERF-03 | Phase 125 | Pending |
| PERF-04 | Phase 125 | Pending |
| A11Y-01 | Phase 126 | Pending |
| A11Y-02 | Phase 126 | Pending |
| A11Y-03 | Phase 126 | Pending |
| A11Y-04 | Phase 126 | Pending |
| TEST-01 | Phase 127 | Pending |
| TEST-02 | Phase 127 | Pending |
| TEST-03 | Phase 127 | Pending |
| TEST-04 | Phase 127 | Pending |
| TEST-05 | Phase 127 | Pending |
