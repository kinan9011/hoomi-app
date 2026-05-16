---
phase: 23
slug: settings-collection-members-invites
status: draft
nyquist_compliant: true
wave_0_complete: false
created: 2026-05-16
---

# Phase 23 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | flutter test |
| **Config file** | none — existing infrastructure |
| **Quick run command** | `flutter test test/features/settings/ -x` |
| **Full suite command** | `flutter test` |
| **Estimated runtime** | ~45 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/settings/ -x`
- **After every plan wave:** Run `flutter test`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 60 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|-----------|-------------------|-------------|--------|
| COL-01 | 23-02 | 2 | CollectionController loads GroupInfo on init | unit | `flutter test test/features/settings/collection_controller_test.dart` | ❌ Wave 0 | ⬜ pending |
| COL-02 | 23-02 | 2 | CollectionController.save() calls updateGroup and clears error | unit | `flutter test test/features/settings/collection_controller_test.dart` | ❌ Wave 0 | ⬜ pending |
| MEM-01 | 23-02 | 2 | MembersController.load() populates members AsyncData | unit | `flutter test test/features/settings/members_controller_test.dart` | ❌ Wave 0 | ⬜ pending |
| MEM-02 | 23-02 | 2 | MembersController.removeMember() removes item optimistically | unit | `flutter test test/features/settings/members_controller_test.dart` | ❌ Wave 0 | ⬜ pending |
| MEM-03 | 23-02 | 2 | MembersController.updateMemberRole() calls repo and reloads | unit | `flutter test test/features/settings/members_controller_test.dart` | ❌ Wave 0 | ⬜ pending |
| MEM-04 | 23-02 | 2 | Client-side filter returns subset matching query | unit | `flutter test test/features/settings/members_controller_test.dart` | ❌ Wave 0 | ⬜ pending |
| INV-01 | 23-03 | 2 | InvitesController.load() populates invitations AsyncData | unit | `flutter test test/features/settings/invites_controller_test.dart` | ❌ Wave 0 | ⬜ pending |
| INV-02 | 23-03 | 2 | InvitesController.createInvitation() appends to list | unit | `flutter test test/features/settings/invites_controller_test.dart` | ❌ Wave 0 | ⬜ pending |
| INV-03 | 23-03 | 2 | InvitesController.deleteInvitation() removes optimistically | unit | `flutter test test/features/settings/invites_controller_test.dart` | ❌ Wave 0 | ⬜ pending |
| RTE-01 | 23-06 | 4 | /settings/collection resolves to CollectionScreen | widget | `flutter test test/core/routing/settings_collection_route_test.dart` | ❌ Wave 0 | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/settings/collection_controller_test.dart` — covers COL-01, COL-02
- [ ] `test/features/settings/members_controller_test.dart` — covers MEM-01 through MEM-04
- [ ] `test/features/settings/invites_controller_test.dart` — covers INV-01 through INV-03
- [ ] `test/core/routing/settings_collection_route_test.dart` — covers RTE-01 (modeled on reports_route_test.dart)

---

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Currency DropdownButton renders all 10 options and saves selected value | CONTEXT D-01 | Requires device/emulator rendering | Open /settings/collection, tap currency dropdown, verify 10 options appear (USD, EUR, GBP, AED, SAR, EGP, TRY, INR, CNY, JPY), select one, tap Save Collection, reopen screen |
| Member role PopupMenuButton shows owner/editor/viewer and updates chip | CONTEXT D-06 | Requires live API + device | Open /settings/members with at least 2 members, tap role chip on non-owner member, verify 3 options appear, select new role, verify chip updates |
| Own user row: role chip non-interactive, no remove button | CONTEXT D-05 | Requires device session with known user ID | Logged-in user's row must not show remove button or tappable role chip |
| Copy invite link to clipboard | CONTEXT D-09 | Clipboard requires device | Tap copy icon on invite row, verify SnackBar "Link copied to clipboard" appears |
| Create invite via FAB AlertDialog | CONTEXT D-08 | Requires device + API | Tap FAB, verify AlertDialog with role DropdownButton appears, select role, tap Create Invitation, verify new invite appears in list |

---

## Validation Sign-Off

- [x] All tasks have automated verify or Wave 0 dependencies
- [x] Sampling continuity: no 3 consecutive tasks without automated verify
- [x] Wave 0 covers all MISSING references
- [x] No watch-mode flags
- [x] Feedback latency < 60s
- [x] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
