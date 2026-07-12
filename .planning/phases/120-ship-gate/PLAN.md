# Phase 120 — Ship Gate + E2E + Remaining Polish

**Branch:** `gsd/phase-120-ship-gate`
**Goal:** Close residual gaps from compliance cluster + l10n sweep + final E2E smoke + milestone complete.

## Audit Summary

Phases 113–119 closed major compliance gaps (path constants, drift fixes, missing repo methods). Phase 120 is the ship gate:
1. Re-verify the cluster is stable (analyze + targeted tests).
2. L10n completeness — make sure `app_en.arb` and `app_ar.arb` are aligned (app_de.arb only 81 lines — partial, accepted; de already deferred to community translation).
3. Ship gate = the milestone can close after this phase.

## Gaps / Tasks

| ID | Severity | Description |
|----|----------|-------------|
| GAP-120-01 | LOW | L10n drift — en has 6687 lines, ar has 3156 (≈47%). Find keys present in en but missing in ar. |
| GAP-120-02 | LOW | L10n drift — same for de (only 81 lines, mostly stub). Skip — community translation; record limitation. |
| GAP-120-03 | INFO | Pre-existing analyze infos/warnings unrelated to compliance cluster. Out of scope. |
| GAP-120-04 | LOW | Confirm compliance tests for phases 113–119 still pass (no regression). |

## Plans

| Plan | Name | Wave |
|------|------|------|
| 120-00 | L10n sweep + final verification + STATE/ROADMAP update + commit | 1 |

(Single plan — Phase 120 is verification + tiny polish, not implementation.)

## Success Criteria

1. Run `flutter analyze --no-fatal-infos` — confirm no NEW errors introduced by Phases 113–119.
2. Run targeted compliance tests for phases 113–119 (`flutter test test/features/auth/auth_compliance_test.dart test/features/group/group_compliance_test.dart test/features/locations/locations_compliance_test.dart test/features/notifications/notifications_compliance_test.dart test/features/api_keys/api_keys_compliance_test.dart test/features/admin/backups_api_paths_test.dart test/features/admin/subscriptions_admin_api_paths_test.dart test/features/analytics/statistics_api_paths_test.dart test/api/items_api_paths_test.dart`) — must pass.
3. L10n sweep: count keys in app_en.arb, find keys in en not in ar — fix any that are non-trivial AND added by recent phases (114–119). Document leftover gap as accepted.
4. Final commit on the cluster branch.
5. STATE.md + ROADMAP.md updated.
