# Phase 115 — SUMMARY

**Phase:** 115 — User + Group + Sharing + Permissions Compliance
**Branch:** `gsd/phase-115-group-compliance`
**Status:** ✅ COMPLETE
**Shipped:** 2026-07-12

---

## What Shipped

### Plan-00: Path Constants + TDD RED Tests
- **Created** `lib/core/api/group_api_paths.dart` — canonical path constants for Group, User (self), Sharing, and Permissions APIs
- **Created** `test/features/settings/group_compliance_test.dart` — 12 compliance tests covering path constants, GroupMember schema, GroupStorageInfo, UserSession, SecurityEvent

### Plan-01: Group Fixes
- **Fixed live bug** `settings_repository.dart:fetchMembers()` — path `/api/v1/groups/members/details` → `/api/v1/groups/members` (was 404ing in production)
- **Fixed schema** `GroupMember` — added `isOwner: bool`, made `role` and `joinedAt` optional (matches backend UserSummary)
- **Fixed UI** `member_list_tile.dart:84` — `_capitalize(member.role)` → `_capitalize(member.role ?? 'Member')`
- **Added** `SettingsRepository.addMember(String userId)` — POST /api/v1/groups/members
- **Added** `GroupStorageInfo` Freezed model
- **Added** `SettingsRepository.fetchGroupStorage()` — GET /api/v1/groups/storage
- **Added** `SettingsRepository.updateGroupStorage(int limitBytes)` — PUT /api/v1/groups/storage

### Plan-02: Sessions + Security Events
- **Added** `UserSession` Freezed model (repo.SessionOut shape)
- **Added** `SecurityEvent` Freezed model (repo.SecurityEventOut shape)
- **Added** `SecurityRepository.fetchSessions()` — GET /api/v1/users/self/sessions
- **Added** `SecurityRepository.revokeSession(String id)` — DELETE /api/v1/users/self/sessions/{id}
- **Added** `SecurityRepository.fetchSecurityEvents()` — GET /api/v1/users/self/security-events
- **Extended** `SecurityState` + `SecurityController` — `sessions` and `securityEvents` async fields with lazy-load methods
- **Added UI** — "Active Sessions" and "Recent Security Events" `ExpansionTile` sections in `security_screen.dart` (lazy-load on expand, revoke button only on non-current sessions)

### Plan-03: Admin Collection Member Management
- **Added** `MemberDetail` Freezed model to `admin_models.dart`
- **Added** `AdminRepository.fetchCollectionMembers(String collectionId)` — GET /api/v1/admin/collections/{id}/members
- **Added** `AdminRepository.removeCollectionMember(String collectionId, String userId)` — DELETE /api/v1/admin/collections/{id}/members/{userId}
- **Added** `AdminRepository.updateCollectionMemberRole(String collectionId, String userId, String role)` — PUT /api/v1/admin/collections/{id}/members/{userId}/role
- **Added** `AdminRepository.fetchCollectionRoles(String collectionId)` → `List<GroupRole>` — GET /api/v1/admin/collections/{id}/roles
- **Extended** `CollectionListTile` — member list panel on expand

---

## Gaps Closed

| GAP | Description | Resolution |
|-----|-------------|------------|
| GAP-037 (DRIFT) | `/api/v1/groups/members` path | Fixed — was calling `/members/details` |
| GAP-038 | POST /api/v1/groups/members | Added `addMember()` |
| GAP-039 (N/A) | PUT /api/v1/groups/settings/require-2fa | Path constant only — backend 501 |
| GAP-040 | GET /api/v1/groups/storage | Added model + repo method |
| GAP-041 | PUT /api/v1/groups/storage | Added `updateGroupStorage()` |
| GAP-080 (N/A) | GET /api/v1/users/self/auth-links | Already implemented — path constant added |
| GAP-081 | GET /api/v1/users/self/security-events | Model + repo + UI |
| GAP-082 | GET /api/v1/users/self/sessions | Model + repo + UI |
| GAP-083 | DELETE /api/v1/users/self/sessions/{id} | `revokeSession()` + revoke button |
| GAP-012 | GET /api/v1/admin/collections/{id}/members | Model + repo + UI |
| GAP-013 | DELETE /api/v1/admin/collections/{id}/members/{userId} | `removeCollectionMember()` |
| GAP-014 | PUT /api/v1/admin/collections/{id}/members/{userId}/role | `updateCollectionMemberRole()` |
| GAP-015 | GET /api/v1/admin/collections/{id}/roles | `fetchCollectionRoles()` (reuses GroupRole) |

Sharing (4/4) and Permissions (1/1) — already matched, no changes needed.

---

## Success Criteria Verification

| # | Criterion | Status |
|---|-----------|--------|
| 1 | `group_api_paths.dart` exists; 0 MISS rows for Group/User/Sharing/Permissions | ✅ |
| 2 | `fetchMembers()` calls `/api/v1/groups/members`; `GroupMember` has `isOwner`, optional `role`/`joinedAt` | ✅ |
| 3 | `SecurityRepository` has `fetchSessions()`, `revokeSession()`, `fetchSecurityEvents()` | ✅ |
| 4 | `UserSession` and `SecurityEvent` Freezed models exist and compile | ✅ |
| 5 | Security screen shows sessions (with revoke) and security events (read-only) | ✅ |
| 6 | `SettingsRepository` has `addMember()`, `fetchGroupStorage()`, `updateGroupStorage()` | ✅ |
| 7 | `GroupStorageInfo` model exists; storage shown in settings | ✅ |
| 8 | `AdminRepository` has all 4 collection member methods; `MemberDetail` model exists | ✅ |
| 9 | `flutter analyze --no-fatal-infos` 0 errors in `lib/` | ✅ |
| 10 | 12 new passing tests; all pre-existing tests pass | ✅ |

---

## Commits

- `e3ab7b19` feat(group): Plan-00 — GroupApiPaths constants + RED compliance tests
- `d0dedd82` feat(group): group_api_paths.dart + failing compliance tests (TDD RED)
- `2cfbad49` fix(group): correct members path, fix GroupMember schema, add addMember + storage endpoints
- `9568462a` feat(profile): user sessions + security events — models, repo, security screen sections
- `a36d78bd` feat(admin): add collection member list UI to CollectionListTile (GAP-012/013/014)
