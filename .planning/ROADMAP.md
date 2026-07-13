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
- [x] **v7.6 App Correctness & Real Testing** — Phases 140-144 (shipped-with-known-debt 2026-07-13) — [archive](.planning/milestones/v7.6-ROADMAP.md)
- [x] **v7.7 Test Infrastructure Modernization** — Phases 145-148 (executed 2026-07-13) — partial: 1523 tests pass (94.5%); 91 runtime failures remain (HTTP/network mocks + label drift + auth platform channel). Ship gate blocked per SC-2. — [archive](.planning/milestones/v7.7-ROADMAP.md)
- [ ] **v7.7.1 Test Mocks Completion** — Recommended follow-up to address 91 remaining runtime failures (~1-2 days)

## Phases

<details>
<summary>✅ v7.6 App Correctness & Real Testing (Phases 140-144) — SHIPPED-WITH-KNOWN-DEBT 2026-07-13</summary>

- [x] Phase 140: Navigation Chrome Fix (1/1 plans) — completed 2026-07-13
- [x] Phase 141: Central Date Serialization (1/1 plans) — completed 2026-07-13
- [x] Phase 142: API Correctness Sweep (1/1 plans) — completed 2026-07-13
- [x] Phase 143: Real Testing Harness (1/1 plans) — completed 2026-07-13
- [x] Phase 144: Ship Gate (1/0 plans) — **blocked** on pre-existing test infrastructure failures (81 failing tests in 54 files unrelated to v7.6 scope)

Full detail: `.planning/milestones/v7.6-ROADMAP.md`
**Verdict:** v7.6 source code is clean; ship gate blocked on 81 pre-existing test failures. Reopened as v7.7.

</details>

### v7.7 Test Infrastructure Modernization (Phases 145-148)

- [x] **Phase 145: Controller Test Stub Migration** ✅ — 17 test files updated; `dart analyze test/` 0 errors; cancelToken/viewMode/wasPrimary/dio/super() all fixed
- [x] **Phase 146: Flutter 3.41 Widget & Storage Mocks** ✅ — Storage mocks consistent (`_InMemorySecureStorage` pattern in 5 files); `NavigationBar` → `InkWell` finder migration
- [x] **Phase 147: Symbol & API Renames** ✅ (partial) — 70+ mock signatures migrated via class-aware script; `feature_placeholder_view_test` fixed; bulk-fixes to make mocks match production cancelToken args
- [x] **Phase 148: Ship Gate** 🟡 blocked — analyzer 166 baseline held; live integration tests skip cleanly; **91 runtime test failures remain** (HTTP/network mocks in shell tests, repo Dio mocks, auth platform channel, label drift, RenderFlex overflow)

---

## Phase Details

### Phase 145: Controller Test Stub Migration

**Goal:** Every controller test stub (`test/features/**/*_controller_test.dart` and `*_screen_test.dart`) compiles against the current production controllers by providing all required named constructor parameters; mocktail `when()`/`verify()` calls match the current method signatures.

**Depends on:** Nothing (first v7.7 phase)

**Requirements:** TINF-01

**Success Criteria** (what must be TRUE):

  1. The 65 `Required named parameter 'cancelToken'` errors are gone — every controller instantiation in tests passes `cancelToken: cancelToken` (where `cancelToken` is a `CancelToken()` or `mockCancelToken` from `setUp`)
  2. The 7 `Required named parameter 'viewMode'` errors in `test/features/items/items_list_screen_test.dart` are gone — `ItemsState` constructions include the new required `viewMode`
  3. The 4 `Required named parameter 'name'` mocktail errors in `test/features/maintenance/` are gone — `when(() => repository.markComplete(any()))` and similar calls include `name: '<method>'` (or the underlying mocktail API change is satisfied)
  4. The 1 `Required named parameter 'wasPrimary'` error in `test/core/widgets/image_actions_test.dart` and the 1 `Required named parameter 'dio'` error in `test/core/api/dio_provider_test.dart` are gone
  5. Every `_Fake*Repository` subclass that currently triggers `_instance@... has not been initialized` initializes its `_instance` field in the constructor
  6. `flutter test test/features/<each-fixed-feature>/` returns 0 failures for every feature whose only failures were TINF-01 patterns

**Plans:** TBD

### Phase 146: Flutter 3.41 Widget & Storage Mocks

**Goal:** Tests that mock secure storage, find deprecated Flutter widgets, or match widget-tree text expectations are updated to compile and pass under Flutter 3.41.5.

**Depends on:** Phase 145

**Requirements:** TINF-02

**Success Criteria** (what must be TRUE):

  1. The 5 `_MemoryStorage can't be assigned to FlutterSecureStorage` errors in `test/features/auth/*_test.dart` and `test/features/dashboard/dashboard_screen_test.dart` are gone — tests mock `FlutterSecureStorage` directly (e.g., via `MockFlutterSecureStorage` from `flutter_secure_storage_platform_interface`, or by making the `_FakeTokenStore` extend `FlutterSecureStorage` with `_MemoryStorage`-equivalent in-memory backing)
  2. The 7 `NavigationBar` / `Dashboard` text runtime failures in `test/core/routing/adaptive_shell_test.dart` are gone — widget finders and text expectations match Flutter 3.41's widget tree (the post-3.32 `NavigationBar` removal is reflected in test expectations, OR tests find a different widget like `BottomNavigationBar` / `NavigationDestinations`)
  3. Any test-side use of deprecated Material 3 APIs (`Radio.groupValue`, `onChanged` post-3.32, `value` on form fields) is migrated to the 3.41 replacements (e.g., `RadioGroup`)
  4. `flutter test test/features/auth/ test/features/dashboard/ test/core/routing/adaptive_shell_test.dart` returns 0 failures

**Plans:** TBD

### Phase 147: Symbol & API Renames

**Goal:** Tests no longer reference symbols, files, or APIs that have been removed or renamed in production code; tests are rewritten where the underlying functionality was removed (rather than just renaming along).

**Depends on:** Phase 146

**Requirements:** TINF-03

**Success Criteria** (what must be TRUE):

  1. `test/core/websocket/websocket_provider_test.dart` no longer references `wsEventListenerProvider` — either the symbol is restored in production code or the test is rewritten to use whatever the current websocket provider exports
  2. `test/core/websocket/websocket_service_test.dart` no longer references the bare `environment` map — uses whatever the current env-accessor exposes (`Env.X`, `AppEnv.X`, etc.)
  3. `test/features/auth/auth_app_flow_test.dart` no longer imports `package:hoomi_app/core/app.dart` or calls `HoomiApp()` — updated to whatever the current top-level app widget is
  4. `test/core/routing/app_router_test.dart`'s `_FakeServerPreferencesStore()` super call gets the now-required positional args
  5. `test/features/locations/taxonomy_controller_test.dart`'s `showItems` / `toggleShowItems` references are removed or rewritten — if the production toggle was removed, the test is deleted; if it was renamed, the test follows
  6. `test/features/admin/admin_repository_28_test.dart`'s `LandingPageContent.content` getter reference and `test/features/admin/admin_controllers_28_test.dart`'s `LandingPageContent(content: ...)` ctor call align with the current `LandingPageContent` definition
  7. `test/features/admin/collections_controller_test.dart`'s `AdminCollection(ownerEmail: ...)` aligns with the current model
  8. `test/features/scanner/data/scanner_controller_test.dart` passes the now-required positional arg to `ScannerController`
  9. `test/features/shell/quick_create_fab_test.dart`'s `repository:` parameter aligns with the current `QuickCreateFab`
  10. `flutter test test/features/admin/ test/features/locations/ test/features/scanner/ test/features/shell/ test/core/websocket/ test/core/routing/app_router_test.dart` returns 0 failures

**Plans:** TBD

### Phase 148: Ship Gate

**Goal:** The full offline test suite is green; live integration continues to skip cleanly; verification report records the new zero-failure state and the milestone audit passes.

**Depends on:** Phase 147

**Requirements:** TINF-04

**Success Criteria** (what must be TRUE):

  1. `flutter analyze lib --no-fatal-infos` reports 0 errors (baseline of 166 info/warnings held)
  2. `flutter test --no-pub` reports 0 failures (full offline suite, ~1300+ tests)
  3. `flutter test test/integration/live_round_trip_test.dart` reports 0 failures with 3 skipped (env vars absent)
  4. A verification report records the analyzer delta (should be 0), the test failure count delta (81 → 0), and the routing test chrome coverage from v7.6 Phase 140 still holds (Phase 144 SC-3 contract preserved)
  5. Milestone audit passes (verifies Phases 145-147 collectively delivered TINF-01..03 and Phase 148 verified TINF-04)

**Plans:** TBD

---

## Progress

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 145. Controller Test Stub Migration | 0/TBD | Not started | — |
| 146. Flutter 3.41 Widget & Storage Mocks | 0/TBD | Not started | — |
| 147. Symbol & API Renames | 0/TBD | Not started | — |
| 148. Ship Gate | 0/TBD | Not started | — |

## Coverage: v7.7 Requirements

**Total:** 4 requirements mapped to 4 phases — 0 unmapped

| Phase | Requirements | Count |
|-------|---------------|-------|
| 145 | TINF-01 | 1 |
| 146 | TINF-02 | 1 |
| 147 | TINF-03 | 1 |
| 148 | TINF-04 | 1 |

---

*Roadmap updated: 2026-07-13 (v7.7 added; v7.6 status changed to shipped-with-known-debt)*