# Phase 148: Ship Gate - Plan

**Goal:** Verify Phases 145-147 collectively delivered TINF-01..03. Run analyzer, full test suite, integration harness. Record final state in 148-VERIFICATION.md.

## Tasks

### Task 1: Analyzer baseline check

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze lib --no-fatal-infos 2>&1 | tail -5
```

Target: 0 errors. Baseline info/warning count held.

### Task 2: Full offline test suite

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test --no-pub --reporter compact 2>&1 | tail -10
```

Target: 0 failures. Record final pass/skip/fail count.

### Task 3: Live integration harness

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/integration/live_round_trip_test.dart --no-pub --reporter compact 2>&1 | tail -10
```

Target: 0 failures with 3 skipped (env vars absent in offline CI).

### Task 4: Chrome coverage preservation check (v7.6 Phase 144 SC-3)

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter test test/core/routing/adaptive_shell_test.dart test/core/routing/app_router_test.dart 2>&1 | tail -5
```

Target: routing chrome coverage still intact.

### Task 5: Write VERIFICATION.md

Write `.planning/phases/hoomi_app-148-ship-gate/148-VERIFICATION.md` with:
- All task results
- Final verdict (passed / gaps_found / human_needed)
- v7.6 verdict comparison (continuation vs fresh)

### Task 6: Update STATE.md and ROADMAP.md

Mark v7.7 milestone complete (or with debt).

## Verification Criteria Mapping

| SC | Verification |
|----|--------------|
| SC-1: `flutter analyze lib --no-fatal-infos` → 0 errors | Task 1 |
| SC-2: `flutter test --no-pub` → 0 failures (~1300+ tests) | Task 2 |
| SC-3: `flutter test test/integration/live_round_trip_test.dart` → 0 failures, 3 skipped | Task 3 |
| SC-4: Verification report records deltas and chrome coverage | Task 4 + 5 |
| SC-5: Milestone audit passes | (post — separate step) |