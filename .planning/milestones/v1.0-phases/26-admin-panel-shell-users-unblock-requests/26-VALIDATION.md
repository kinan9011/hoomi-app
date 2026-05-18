---
phase: 26
slug: admin-panel-shell-users-unblock-requests
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-16
---

# Phase 26 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | flutter test |
| **Config file** | none — existing infrastructure |
| **Quick run command** | `flutter test test/features/admin/ --no-pub` |
| **Full suite command** | `flutter test --no-pub && flutter analyze --no-fatal-infos` |
| **Estimated runtime** | ~60 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/admin/ --no-pub`
- **After every plan wave:** Run `flutter test --no-pub && flutter analyze --no-fatal-infos`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 60 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Secure Behavior | Test Type | Automated Command | Status |
|---------|------|------|-------------|-----------------|-----------|-------------------|--------|
| 26-01-01 | 01 | 1 | ADM-01 | AdminUser model handles isSuperuser field | unit | `flutter test test/features/admin/ --no-pub` | ⬜ pending |
| 26-01-02 | 01 | 1 | ADM-02 | AdminRepository fetches users with pagination | unit | `flutter test test/features/admin/ --no-pub` | ⬜ pending |
| 26-01-03 | 01 | 1 | ADM-03 | UsersController loads users, handles sectionError | unit | `flutter test test/features/admin/ --no-pub` | ⬜ pending |
| 26-01-04 | 01 | 1 | ADM-04 | UnblockRequestsController loads requests | unit | `flutter test test/features/admin/ --no-pub` | ⬜ pending |
| 26-02-01 | 02 | 2 | ADM-05 | AdminShell renders NavigationRail on wide, Drawer on compact | widget | `flutter test test/features/admin/ --no-pub` | ⬜ pending |
| 26-02-02 | 02 | 2 | ADM-06 | UsersScreen renders ListView + search bar | widget | `flutter test test/features/admin/ --no-pub` | ⬜ pending |
| 26-02-03 | 02 | 2 | ADM-07 | UnblockRequestsScreen renders card list | widget | `flutter test test/features/admin/ --no-pub` | ⬜ pending |
| 26-03-01 | 03 | 3 | ADM-08 | /admin route redirects non-superuser to /dashboard | routing | `flutter test test/core/routing/ --no-pub` | ⬜ pending |
| 26-03-02 | 03 | 3 | ADM-09 | Module drawer shows Admin entry only for isSuperuser=true | widget | `flutter test test/core/routing/ --no-pub` | ⬜ pending |
| 26-03-03 | 03 | 3 | ADM-10 | flutter analyze exits 0, no fatal errors | static | `flutter analyze --no-fatal-infos` | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/admin/admin_repository_test.dart` — stubs for ADM-01, ADM-02
- [ ] `test/features/admin/users_controller_test.dart` — stubs for ADM-03
- [ ] `test/features/admin/unblock_requests_controller_test.dart` — stubs for ADM-04

*Existing `flutter test` infrastructure covers all other phase requirements.*

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Superuser guard redirect in live app | ADM-08 | GoRouter redirect is hard to unit-test without a real router | Log in as non-superuser, navigate to /admin, confirm redirect to /dashboard |
| Admin drawer entry hidden for normal users | ADM-09 | Requires live AuthState with isSuperuser=false | Log in as regular user, open module drawer, confirm no Admin entry visible |
| Block/unblock user action | ADM-06 | Requires live backend | Use admin account, find a test user, block via 3-dot menu, confirm status change |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 60s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
