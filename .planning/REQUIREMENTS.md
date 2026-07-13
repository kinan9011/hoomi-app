# Requirements: v7.7 Test Infrastructure Modernization

**Created:** 2026-07-13
**Status:** Active
**Source:** Phase 144 ship gate verdict (commit 0a131289, retry c14d94b3) — v7.6 source clean but **81 pre-existing test failures across 54 files** block ship.

## Context

The v7.6 milestone code itself is clean: `flutter analyze lib --no-fatal-infos` → 0 errors (166 baseline info/warnings held). The 81 failures all stem from test infrastructure that has drifted out of sync with the production code it tests, plus a Flutter SDK bump from the v7.5-era (3.32) to v7.7-era (3.41) that removed/changed several widgets and APIs.

Failures are NOT v7.6 regressions. Verified by reading the failing test files: they reference APIs (`cancelToken`, `dio`, `wasPrimary`, `repository`, `_MemoryStorage`, `wsEventListenerProvider`, `environment`, `HoomiApp`, `showItems`, `LandingPageContent.content`, `NavigationBar`) that predate Phases 140-143.

## Test Infrastructure (TINF)

- [ ] **TINF-01**: Every controller test stub (`*_controller_test.dart`, `*_screen_test.dart`) provides all current required constructor parameters to the controller under test — `cancelToken`, `dio`, `wasPrimary`, `repository`, etc. — so the file compiles. `_Fake*Repository` mocks initialize their inner `_instance` fields. Mocktail `when()`/`verify()` calls include the now-required `name:` parameter for stubbed methods that have one.

- [ ] **TINF-02**: Test mocks and widget finders use Flutter 3.41-compatible APIs. `FlutterSecureStorage` is mocked at the type boundary (not by passing `_MemoryStorage`). Widget finders like `find.byType(NavigationBar)` are updated to the Flutter 3.41 widget name. `Dashboard` and other text expectations match the current widget tree. Deprecated `Radio.groupValue`/`onChanged` (post-3.32) calls in tests are migrated.

- [ ] **TINF-03**: Every test file's symbols and imports resolve against the current production code. No dangling references to removed symbols (`wsEventListenerProvider`, the old `environment` map accessor, `lib/core/app.dart`'s `HoomiApp` constructor), no renamed-method/getter mismatches (`TaxonomyState.showItems` / `TaxonomyController.toggleShowItems` renamed or removed; `AdminCollection.ownerEmail` field removed; `LandingPageContent.content` getter renamed; `ScannerController` constructor positional args), no `super(...)` calls that miss required positional args.

- [ ] **TINF-04**: After TINF-01..03 fixes, `flutter analyze lib --no-fatal-infos` still reports 0 errors (baseline held) and `flutter test --no-pub` reports **0 failures** across the full offline suite (~1300+ tests). Live integration (`test/integration/live_round_trip_test.dart`) continues to skip cleanly when `EXPENSES_EMAIL`/`EXPENSES_PASSWORD` are absent.

## Out of Scope

- Production code changes (the v7.6 production code is verified clean — this milestone only fixes tests).
- New tests (this milestone makes the existing test suite green; adding new test coverage is separate).
- Backend changes (no backend work is needed; the production app already builds and runs against the backend).
- Flutter SDK rollback (the v7.5-era SDK is gone; we adapt tests to 3.41).

## Traceability

| Requirement | Phase | Status |
|---|---|---|
| TINF-01 | Phase 145 | Pending |
| TINF-02 | Phase 146 | Pending |
| TINF-03 | Phase 147 | Pending |
| TINF-04 | Phase 148 | Pending |

## Failure inventory (for TINF-01..03 reference)

54 files fail to load; ~27 additional tests fail at runtime. Error counts:

| Error pattern | Count | Bucket |
|---|---|---|
| `Required named parameter 'cancelToken' must be provided` | 65 | TINF-01 |
| `_instance@... has not been initialized` (cascading from missing ctor args) | 11+ | TINF-01 |
| `Required named parameter 'viewMode' must be provided` | 7 | TINF-01 |
| `Required named parameter 'name' must be provided` (mocktail) | 4 | TINF-01 |
| `Required named parameter 'wasPrimary' must be provided` | 1 | TINF-01 |
| `Required named parameter 'dio' must be provided` | 1 | TINF-01 |
| `Undefined name 'wsEventListenerProvider'` | 9 | TINF-03 |
| `Undefined name 'environment'` | 6 | TINF-03 |
| `Couldn't find constructor 'HoomiApp'` | 4 | TINF-03 |
| `The argument type '_MemoryStorage' can't be assigned to FlutterSecureStorage` | 5 | TINF-02 |
| `Too few positional arguments: 2 required, 1 given` | 4 | TINF-03 |
| `The super constructor has no corresponding named parameter` | 5 | TINF-03 |
| `No named parameter with the name 'repository'` | 3 | TINF-03 |
| `showItems`/`toggleShowItems` not defined on TaxonomyState/Controller | 4 | TINF-03 |
| `LandingPageContent.content` getter not defined | 1 | TINF-03 |
| Flutter 3.41 NavigationBar finder / Dashboard text runtime failures | ~7 | TINF-02 |

Per-file list: `/tmp/failed_files.txt` (54 entries), `/tmp/test_run.txt` (full test output).