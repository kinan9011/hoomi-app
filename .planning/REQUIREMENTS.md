# Requirements: v7.6 App Correctness & Real Testing

## Navigation Chrome (NAV)

- [ ] **NAV-01**: Chrome resolution (`routeChrome`/`isFullscreen` in `adaptive_shell.dart`) picks the most-specific matching manifest spec for the current route, not the first string-prefix match
- [ ] **NAV-02**: Parameterized route segments (`:id`) in manifest specs match against resolved URLs (e.g. `/tags/abc-123` matches the `tagDetail` spec, not just the `tags` root)
- [ ] **NAV-03**: Primary/landing routes (items, locations, more, settings, pantry*) keep drawer access even when they render fullscreen content — the `fullscreen && show_drawer` combination no longer zeroes the drawer
- [ ] **NAV-04**: Every screen's `leading` widget matches its manifest-declared chrome exactly — back button on detail/child routes, drawer button on primary routes, never both, never neither when one is expected

## Central Date Serialization (DATE)

- [ ] **DATE-01**: A central `lib/core/api/api_date.dart` util (`apiDateOnly`/`apiDateTime`, nullable variants) exists, with per-field format choice driven by the live backend OpenAPI schema (`/openapi.json`)
- [ ] **DATE-02**: Every feature model's date-serializing `toJson` helpers (and inline repository/query-param `.toIso8601String()` calls) are migrated to the central util
- [ ] **DATE-03**: Fields the backend schema marks `date`-only (warranty, insurance, purchase, expiry, billing) are never sent as full timestamps

## API Correctness Sweep (API)

- [ ] **API-01**: Every repository method's path, HTTP verb, and required params are diffed against the live OpenAPI schema; wrong/invented/deprecated ones are fixed
- [ ] **API-02**: Known breakages are fixed — subscription-status 404 (swallowed silently today) and the onboarding pre-auth PATCH 401 legacy path, plus any newly surfaced by the API-01 diff

## Real Testing Harness (TEST)

- [ ] **TEST-01**: Widget tests assert the correct `leading` chrome (back / drawer / none) for each representative route class (root, detail-with-real-id, fullscreen)
- [ ] **TEST-02**: Unit tests cover the central date util and per-model `toJson` round-trips against the OpenAPI-derived expected wire format
- [ ] **TEST-03**: Live integration tests exercise create→read→update round-trips per module against the real backend, asserting date payloads are accepted (2xx, not 4xx) — gated behind the existing `EXPENSES_PASSWORD`/`EXPENSES_EMAIL` env vars so they skip when creds are absent

## Ship Gate (SHIP)

- [ ] **SHIP-01**: `flutter analyze` clean (no new errors vs. baseline), full offline + live test suites green, manual nav walkthrough matches the Phase 1 audit table, milestone audit passed

## Out of Scope

- Backend implementation changes beyond what's needed to consume the existing OpenAPI schema — no new backend endpoints are introduced by this milestone.
- Performance, accessibility, and crash-hardening work — already covered by v7.5 (separate from the nav-chrome regression this milestone fixes).
- Drag-drop dashboard editing and a Flutter `/api/v1/currencies` client — deferred per v7.5.1's documented gaps, unrelated to this milestone's scope.

## Traceability

| Requirement | Phase | Status |
|---|---|---|
| NAV-01 | Phase 140 | Pending |
| NAV-02 | Phase 140 | Pending |
| NAV-03 | Phase 140 | Pending |
| NAV-04 | Phase 140 | Pending |
| DATE-01 | Phase 141 | Pending |
| DATE-02 | Phase 141 | Pending |
| DATE-03 | Phase 141 | Pending |
| API-01 | Phase 142 | Pending |
| API-02 | Phase 142 | Pending |
| TEST-01 | Phase 143 | Pending |
| TEST-02 | Phase 143 | Pending |
| TEST-03 | Phase 143 | Pending |
| SHIP-01 | Phase 144 | Pending |
