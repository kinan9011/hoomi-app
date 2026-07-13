---
gsd_state_version: 1.0
milestone: v7.7
milestone_name: Test Infrastructure Modernization
current_phase: 145
status: Planning
last_updated: "2026-07-13T18:00:00.000Z"
last_activity: 2026-07-13
last_activity_desc: v7.7 Test Infrastructure Modernization created (4 phases, TINF-01..04); 81 pre-existing failures categorized across 54 files
progress:
  total_phases: 4
  completed_phases: 0
  total_plans: 0
  completed_plans: 0
  percent: 0
---

# Project State: Hoomi Flutter App

## Project Reference

See: `.planning/PROJECT.md` (updated 2026-07-11)

**Core value:** Users can reliably find, manage, and update their home inventory across devices while connected to the existing Hoomi backend.

**Current focus:** v7.7 Test Infrastructure Modernization — fix the 81 pre-existing test failures (54 files) that blocked v7.6's ship gate, restoring a green `flutter test` baseline.

## Current Position

Phase: 145 - Controller Test Stub Migration
Plan: TBD
Status: Not started
Last activity: 2026-07-13 — v7.7 milestone created; Phase 145-148 roadmapped; 81 failures categorized

## Current focus

v7.7 Test Infrastructure Modernization — 4 phases, 4 requirements:

- ○ Phase 145: Controller Test Stub Migration (TINF-01) — ~40 controller test files missing required ctor params (cancelToken/viewMode/wasPrimary/dio); _instance mock init; mocktail `name:` arg
- ○ Phase 146: Flutter 3.41 Widget & Storage Mocks (TINF-02) — `_MemoryStorage` → proper `FlutterSecureStorage` mock; `NavigationBar` / `Dashboard` finder migration; deprecated Material 3 API fixes
- ○ Phase 147: Symbol & API Renames (TINF-03) — wsEventListenerProvider, environment map, HoomiApp, showItems, LandingPageContent, AdminCollection.ownerEmail, ScannerController positional args, super() arg lists
- ○ Phase 148: Ship Gate (TINF-04) — `flutter analyze` baseline held; `flutter test` 0 failures; verification report

## v7.6 verdict (predecessor)

**Source clean, ship gate blocked.** v7.6 source code (Phases 140-143) is verified clean by `flutter analyze lib --no-fatal-infos` (0 errors, 166 baseline info/warnings held). All 4 SCs of Phases 140-143 are satisfied with passing tests. The 81 pre-existing test failures in 54 files are unrelated to v7.6 scope — they're test infrastructure drift that predates Phases 140-143.

**Verdict:** Shipped-with-known-debt. v7.7 reopened as the proper fix.

## Failure inventory (current state)

Total: **81 failing tests across 54 files** (Phase 144 retry, commit c14d94b3, run 2026-07-13).

| Bucket | Error pattern | Count | Files | v7.7 phase |
|---|---|---|---|---|
| Controller stubs | `Required named parameter 'cancelToken'` | 65 | ~37 | 145 |
| Controller stubs | `Required named parameter 'viewMode'` | 7 | 1 | 145 |
| Controller stubs | `Required named parameter 'name'` (mocktail) | 4 | 2 | 145 |
| Controller stubs | `Required named parameter 'wasPrimary'` | 1 | 1 | 145 |
| Controller stubs | `Required named parameter 'dio'` | 1 | 1 | 145 |
| Mock init | `_instance@... has not been initialized` | 11+ | 4 | 145 |
| Symbol rot | `Undefined name 'wsEventListenerProvider'` | 9 | 1 | 147 |
| Symbol rot | `Undefined name 'environment'` | 6 | 1 | 147 |
| Symbol rot | `Couldn't find constructor 'HoomiApp'` | 4 | 1 | 147 |
| Storage mock | `_MemoryStorage can't be assigned to FlutterSecureStorage` | 5 | 5 | 146 |
| API renames | `super constructor no corresponding named parameter` | 5 | 5 | 147 |
| API renames | `Too few positional arguments: 2 required, 1 given` | 4 | 4 | 147 |
| API renames | `No named parameter with the name 'repository'` | 3 | 3 | 147 |
| API renames | `showItems` / `toggleShowItems` not defined | 4 | 1 | 147 |
| API renames | `LandingPageContent.content` not defined | 1 | 1 | 147 |
| Flutter 3.41 | `NavigationBar` finder / `Dashboard` text (runtime) | 7 | 1 | 146 |

Raw data: `/tmp/failed_files.txt` (54 files), `/tmp/test_run.txt` (full test output).

## Milestone v7.6 App Correctness & Real Testing — SHIPPED-WITH-KNOWN-DEBT (2026-07-13)

| Phase | Name | Status |
|---|---|---|
| 140 | Navigation Chrome Fix | ✅ Complete |
| 141 | Central Date Serialization | ✅ Complete |
| 142 | API Correctness Sweep | ✅ Complete |
| 143 | Real Testing Harness | ✅ Complete |
| 144 | Ship Gate | ✅ Complete (BLOCKED verdict — reopened as v7.7) |

## Next Action

Execute Phase 145: `.planning/phases/hoomi_app-145-controller-test-stub-migration/145-PLAN.md` (TBD via `gsd-plan-phase`).

## Operator Next Steps

- Plan Phase 145: `/gsd-plan-phase 145`
- Or run autonomously: `/gsd-autonomous --from 145`