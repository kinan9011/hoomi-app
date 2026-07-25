---
phase: 160
slug: sync-engine-items-pilot
# status lifecycle: draft (seeded by plan-phase) → validated (set by validate-phase §6)
# audit-milestone §5.5 distinguishes NOT-VALIDATED (draft) from PARTIAL (validated + nyquist_compliant: false) (#2117)
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-07-25
---

# Phase 160 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | `flutter_test` (bundled) + `mocktail` ^1.0.5 |
| **Config file** | none — standard `flutter test` discovery of `test/**/*_test.dart` |
| **Quick run command** | `flutter test test/core/offline/ test/core/websocket/ test/core/utils/ test/features/items/` |
| **Full suite command** | `flutter test` |
| **Estimated runtime** | ~60 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/core/offline/ test/core/utils/ test/core/websocket/`
- **After every plan wave:** Run `flutter test`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 60 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| TBD | TBD | TBD | SYNCENG-01 | — | Offline→online transition triggers flush+pull with no manual action | unit | `flutter test test/core/offline/sync_engine_reconnect_test.dart` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | SYNCENG-02 | — | Flush processes entries strictly one-at-a-time; no concurrent request overlap during a simulated 401 | unit | `flutter test test/core/offline/sync_engine_flush_serialization_test.dart` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | SYNCENG-03 | — | `computeBackoff()` produces same capped-exponential values (within jitter range) for WS and sync | unit | `flutter test test/core/utils/backoff_test.dart` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | SYNCENG-03 (regression) | — | Existing WS backoff exact-value assertions updated to range-based after jitter introduced | unit | `flutter test test/core/websocket/websocket_service_test.dart` | ✅ exists, needs modification | ⬜ pending |
| TBD | TBD | TBD | SYNCENG-04 | — | WorkManager periodic task registered with correct name/frequency/constraints; dispatcher routes to sync-pull | unit | `flutter test test/background/background_tasks_sync_pull_test.dart` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | SYNCENG-05 | — | Full-refetch pull upserts changed items and removes locally-cached items absent from server list | unit | `flutter test test/core/offline/sync_engine_pull_reconciliation_test.dart` | ❌ W0 | ⬜ pending |
| TBD | TBD | TBD | SYNCENG-05 (mocked paths) | — | Both delta-cursor path (if enabled) and full-refetch path exercised via mocks | unit | same file, parameterized | ❌ W0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/core/utils/backoff_test.dart` — covers SYNCENG-03 (new file, new directory `test/core/utils/`)
- [ ] `test/core/offline/sync_engine_flush_serialization_test.dart` — covers SYNCENG-02 (inject artificial delay per entry, assert strictly sequential Dio call timestamps)
- [ ] `test/core/offline/sync_engine_reconnect_test.dart` — covers SYNCENG-01 (fake `onlineStatusProvider` stream, assert flush-then-pull ordering)
- [ ] `test/core/offline/sync_engine_pull_reconciliation_test.dart` — covers SYNCENG-05 (mock `ItemsRepository.fetchItems` paginated responses, assert cache diff)
- [ ] `test/background/background_tasks_sync_pull_test.dart` — covers SYNCENG-04 (new `test/background/` directory; existing `background_tasks.dart` has no test coverage today)
- [ ] Modify `test/core/websocket/websocket_service_test.dart` — update exact-value backoff assertions to range assertions once jitter lands

---

## Manual-Only Verifications

*All phase behaviors have automated verification.*

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 60s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
