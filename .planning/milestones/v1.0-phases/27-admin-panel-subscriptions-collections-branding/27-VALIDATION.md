---
phase: 27
slug: admin-panel-subscriptions-collections-branding
status: draft
nyquist_compliant: true
wave_0_complete: false
created: 2026-05-17
---

# Phase 27 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | flutter_test + mocktail ^1.0.5 |
| **Config file** | none — existing infrastructure |
| **Quick run command** | `flutter test test/features/admin/ --no-pub` |
| **Full suite command** | `flutter test --no-pub && flutter analyze --no-fatal-infos` |
| **Estimated runtime** | ~90 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/admin/ --no-pub`
- **After every plan wave:** Run `flutter test --no-pub && flutter analyze --no-fatal-infos`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 90 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Secure Behavior | Test Type | Automated Command | Status |
|---------|------|------|-------------|-----------------|-----------|-------------------|--------|
| 27-00-01 | 00 | 0 | ADM-01..10 | Stub controllers compile; 12+ tests fail (RED baseline) | unit stub | `flutter test test/features/admin/ --no-pub` | ⬜ pending |
| 27-01-01 | 01 | 1 | ADM-01 | AdminSubscriptionTier uses AdminSubscriptionTier (not SubscriptionTier); 7 new models round-trip fromJson/toJson | unit | `flutter test test/features/admin/ --no-pub` | ⬜ pending |
| 27-02-01 | 02 | 1 | ADM-02 | 33 admin* l10n keys present in both ARBs; build_runner clean | build | `dart run build_runner build --delete-conflicting-outputs` | ⬜ pending |
| 27-03-01 | 03 | 2 | ADM-03 | 13 new AdminRepository methods compile; correct HTTP verb+path per method | unit | `flutter test test/features/admin/admin_repository_phase27_test.dart --no-pub` | ⬜ pending |
| 27-04-01 | 04 | 3 | ADM-04 | SUB-TIER-01..04 GREEN: load/create/update/delete tier | unit | `flutter test test/features/admin/subscription_tiers_controller_test.dart --no-pub` | ⬜ pending |
| 27-04-02 | 04 | 3 | ADM-04 | USR-SUB-01..04 GREEN: load, loadMore, assignTier, bulkAssign | unit | `flutter test test/features/admin/user_subscriptions_controller_test.dart --no-pub` | ⬜ pending |
| 27-05-01 | 05 | 3 | ADM-05 | COL-01..03 GREEN: load, deleteCollection (optimistic + error reload) | unit | `flutter test test/features/admin/collections_controller_test.dart --no-pub` | ⬜ pending |
| 27-05-02 | 05 | 3 | ADM-05 | BRD-01..03 GREEN: load, save without logo, save with logo (sequential) | unit | `flutter test test/features/admin/branding_controller_test.dart --no-pub` | ⬜ pending |
| 27-06-01 | 06 | 4 | ADM-06 | AdminSubscriptionsScreen compiles; TierListTile + UserTierListTile compile | static | `flutter analyze lib/features/admin/ui/ --no-fatal-infos` | ⬜ pending |
| 27-07-01 | 07 | 4 | ADM-07 | AdminCollectionsScreen + CollectionListTile compile; AdminBrandingScreen compiles | static | `flutter analyze lib/features/admin/ui/ --no-fatal-infos` | ⬜ pending |
| 27-08-01 | 08 | 5 | ADM-08 | AdminShell selectedIndex chain covers 5 routes; 5 destinations in rail | static | `flutter analyze lib/features/admin/ui/admin_shell.dart --no-fatal-infos` | ⬜ pending |
| 27-08-02 | 08 | 5 | ADM-09 | 3 new GoRoutes inside /admin ShellRoute; 3 AppRoutes constants; 3 _protectedPaths | static | `flutter analyze lib/core/routing/app_router.dart --no-fatal-infos` | ⬜ pending |
| 27-08-03 | 08 | 5 | ADM-10 | Full flutter analyze --no-fatal-infos exits 0; 14/14 tests GREEN | static + unit | `flutter test --no-pub && flutter analyze --no-fatal-infos` | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/admin/subscription_tiers_controller_test.dart` — SUB-TIER-01..04 (RED stubs)
- [ ] `test/features/admin/user_subscriptions_controller_test.dart` — USR-SUB-01..04 (RED stubs)
- [ ] `test/features/admin/collections_controller_test.dart` — COL-01..03 (RED stubs)
- [ ] `test/features/admin/branding_controller_test.dart` — BRD-01..03 (RED stubs)
- [ ] `test/features/admin/admin_repository_phase27_test.dart` — REPO-27-01..13 (RED stubs)

---

## Green Progression (expected)

| After Plan | Tests GREEN | Notes |
|------------|-------------|-------|
| 27-00 | 0 (all RED) | Baseline established |
| 27-01 | 0 (model tests not in test suite — verified by build_runner) | Models compile |
| 27-02 | 0 (l10n verified by build only) | ARB keys present |
| 27-03 | 0 (repo tests RED — methods exist but mocks assert specific calls) | Repo methods present |
| 27-04 | 8 (SUB-TIER-01..04 + USR-SUB-01..04) | Controller tests GREEN |
| 27-05 | 14 (+ COL-01..03 + BRD-01..03) | All controller tests GREEN |
| 27-06 | 14 (no new tests; screens compile) | UI screens compile |
| 27-07 | 14 (no new tests; screens compile) | UI screens compile |
| 27-08 | 14 (routing wired; human checkpoint) | Phase complete |

---

## Manual-Only Verifications (human checkpoint in Plan 27-08)

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| AdminShell shows 5 destinations for superuser | ADM-08 | NavigationRail rendering requires live app | Log in as superuser, navigate to /admin, count rail destinations |
| Subscriptions screen DefaultTabController (Tiers/Users tabs) | ADM-06 | Tab interaction requires live app | Navigate to /admin/subscriptions, switch tabs, verify FAB shows on Tiers only |
| _TierDialog form opens on FAB tap | ADM-06 | AlertDialog requires live app | Tap FAB on Tiers tab, verify 4-field form dialog opens |
| Collections delete confirm dialog | ADM-07 | AlertDialog requires live app | Tap delete icon on any collection row, verify confirm dialog appears |
| Branding logo upload via image picker | ADM-07 | image_picker sandboxed OS dialog | Tap "Upload logo" on Branding screen, verify OS picker opens |
| AdminBrandingScreen Save button disables during submit | ADM-07 | Async UI state requires live app | Tap Save, observe button disability and spinner |

---

## Critical Name Conflict Verification

After Plan 27-01, verify no name collision with payments enum:

```bash
grep -r 'class SubscriptionTier' lib/ --include='*.dart' | grep -v subscription_models.dart
```

Expected: 0 matches (only `enum SubscriptionTier` in subscription_models.dart; new model is `class AdminSubscriptionTier`)

---

## Validation Sign-Off

- [x] All tasks have `<automated>` verify or Wave 0 dependencies
- [x] Sampling continuity: no 3 consecutive tasks without automated verify
- [x] Wave 0 covers all MISSING test file references
- [x] No watch-mode flags in any verify command
- [x] Feedback latency < 90s
- [x] `nyquist_compliant: true` set in frontmatter
- [ ] Name collision check passes (SubscriptionTier not redefined)
- [ ] Human checkpoint approved (Plan 27-08)

**Approval:** pending
