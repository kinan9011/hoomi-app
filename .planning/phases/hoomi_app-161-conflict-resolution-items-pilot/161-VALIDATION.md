---
phase: 161
slug: conflict-resolution-items-pilot
# status lifecycle: draft (seeded by plan-phase) → validated (set by validate-phase §6)
# audit-milestone §5.5 distinguishes NOT-VALIDATED (draft) from PARTIAL (validated + nyquist_compliant: false) (#2117)
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-07-25
---

# Phase 161 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | `flutter_test` (bundled) + `mocktail` ^1.0.5 |
| **Config file** | none — standard `flutter test` discovery of `test/**/*_test.dart` |
| **Quick run command** | `flutter test test/core/offline/ test/features/items/conflict_*` |
| **Full suite command** | `flutter test` |
| **Estimated runtime** | ~90 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/core/offline/ test/features/items/conflict_marker_test.dart test/features/items/conflict_review_sheet_test.dart`
- **After every plan wave:** Run `flutter test`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 90 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| T1 | 161-01 | 1 | CONFLICT-04 | T-161-01/02 | Drift v4 migration adds ConflictRecords; 5-row outbox fixture + 3 conflict rows survive v3→v4 close/reopen | unit | `flutter test test/core/offline/migrations_test.dart` | ❌ W0 | ⬜ pending |
| T2 | 161-01 | 1 | CONFLICT-04 | T-161-01 | ConflictRecordStore round-trips records, scopes by group, supports markReviewed without deletion | unit | `flutter test test/core/offline/conflict_record_store_test.dart` | ❌ W0 | ⬜ pending |
| T3 | 161-02 | 2 | CONFLICT-01 | T-161-03 | LWW: server-newer, local-newer, equal+identical (convergedSync), equal+differing (server fallback), missing baseline (server fallback) | unit | `flutter test test/core/offline/conflict_resolver_test.dart` | ❌ W0 | ⬜ pending |
| T4 | 161-02 | 2 | CONFLICT-02 | T-161-04 | Delete-vs-edit: server 404+local edit (serverDeletedLocalEdited), local delete+server edit (localDeletedServerEdited), both-deleted (convergedSync), transient fetch failure (retryNextCycle) | unit | `flutter test test/core/offline/conflict_resolver_test.dart` | ❌ W0 | ⬜ pending |
| T5 | 161-03 | 2 | CONFLICT-03 | T-161-05 | Additive-merge: merged = currentServerValue + (localValue - baselineValue) for positive/negative/zero deltas; missing baseline → retryNextCycle | unit | `flutter test test/core/offline/conflict_resolver_additive_test.dart` | ❌ W0 | ⬜ pending |
| T6 | 161-04 | 3 | CONFLICT-01..04 | T-161-07/08/09 | OutboxController captures baselineUpdatedAt + baselineDeleted; v3→v4→v5 migration preserves fixture; CachedItemsRepository passes baseline from cache | unit | `flutter test test/core/offline/outbox_controller_test.dart test/core/offline/migrations_test.dart test/features/items/cached_items_repository_outbox_test.dart` | ❌ W0 | ⬜ pending |
| T7 | 161-04 | 3 | CONFLICT-01..04 | T-161-08/09 | SyncEngine._dispatch consults resolver on every update/delete; lwwServerNewer writes trace + syncs outbox; lwwLocalNewer replays + writes trace; convergedSync skips trace; additive-merge applies merged value with idempotency-key dedup | unit | `flutter test test/core/offline/sync_engine_conflict_resolution_test.dart` | ❌ W0 | ⬜ pending |
| T8 | 161-04 | 3 | CONFLICT-01..04 | T-161-08 | Replaying the same spool /use idempotency key short-circuits the second useSpool call; trace still recorded once | unit | same file (parameterized) | ❌ W0 | ⬜ pending |
| T9 | 161-04 | 3 | CONFLICT-02 | T-161-09 | Transient fetch failure leaves outbox row pending and writes no trace | unit | same file | ❌ W0 | ⬜ pending |
| T10 | 161-05 | 4 | CONFLICT-04 | T-161-10 | unreviewedConflictCountProvider + unreviewedConflictsForGroupProvider resolve to the live trace count; markConflictReviewed invalidates both | unit | `flutter test test/features/items/conflict_review_providers_test.dart` | ❌ W0 | ⬜ pending |
| T11 | 161-05 | 4 | CONFLICT-04 | T-161-10 | ConflictResolvedBadge renders when entity has unreviewed conflict; hides when 0 | widget | `flutter test test/features/items/conflict_marker_test.dart` | ❌ W0 | ⬜ pending |
| T12 | 161-05 | 4 | CONFLICT-04 | T-161-10 | UnreviewedConflictBanner shows live count; hiding at 0; tapping opens ConflictReviewSheet | widget | `flutter test test/features/items/conflict_marker_test.dart` | ❌ W0 | ⬜ pending |
| T13 | 161-05 | 4 | CONFLICT-04 | T-161-10/11 | ConflictReviewSheet lists all unreviewed conflicts; per-row Mark reviewed action removes row + invalidates providers + pops if last row | widget | `flutter test test/features/items/conflict_review_sheet_test.dart` | ❌ W0 | ⬜ pending |
| T14 | 161-05 | 4 | CONFLICT-04 | T-161-10 | Delete-winning conflicts (item no longer in cache) remain visible in the review sheet with the local snapshot preserved | widget | same file | ❌ W0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/core/offline/conflict_record_store_test.dart` — covers CONFLICT-04 store CRUD (insertion idempotency, group scoping, mark-reviewed without deletion)
- [ ] `test/core/offline/conflict_resolver_test.dart` — covers CONFLICT-01 LWW + CONFLICT-02 delete-vs-edit + transient fetch failure path (>= 12 tests)
- [ ] `test/core/offline/conflict_resolver_additive_test.dart` — covers CONFLICT-03 additive-merge math (>= 6 tests, both spool and meter contexts)
- [ ] `test/core/offline/sync_engine_conflict_resolution_test.dart` — covers integration of resolver + store + idempotency dedup (>= 10 tests)
- [ ] `test/features/items/conflict_review_providers_test.dart` — covers Riverpod providers + markConflictReviewed invalidation
- [ ] `test/features/items/conflict_marker_test.dart` — covers ConflictResolvedBadge + UnreviewedConflictBanner widget rendering
- [ ] `test/features/items/conflict_review_sheet_test.dart` — covers ConflictReviewSheet list + per-row mark-reviewed action
- [ ] Extend `test/core/offline/migrations_test.dart` — v3→v4→v5 chain with 5-row outbox fixture + 3 conflict rows
- [ ] Extend `test/core/offline/outbox_controller_test.dart` — baselineUpdatedAt + baselineDeleted round-trip
- [ ] Extend `test/features/items/cached_items_repository_outbox_test.dart` — baseline plumbing from cache

---

## Manual-Only Verifications

*All phase behaviors have automated verification.*

- Banner tap opens ConflictReviewSheet — covered by `conflict_marker_test.dart` (banner `onTap` simulates `showModalBottomSheet`; the underlying navigation is exercised via `WidgetTester.tap`).
- L10n keys render correctly in non-English locales — covered by the project's existing `flutter gen-l10n` integration; Phase 161 only adds new keys with English defaults.

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 90s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
