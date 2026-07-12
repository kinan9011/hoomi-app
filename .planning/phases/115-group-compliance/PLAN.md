# Phase 115 — User + Group + Sharing + Permissions Compliance

**Phase:** 115
**Milestone:** v7.4 App-Wide Compliance Cluster
**Branch:** `phase/115-group-compliance`
**Depends on:** Phase 113 (audit baseline); Phase 114 (auth_api_paths.dart — for constant file pattern)
**Tags:** User, Group, Sharing, Permissions

---

## Goal

Bring User, Group, Sharing, and Permissions tags to 100% parity with the backend Swagger spec.
Fix 1 live-bug path drift (members endpoint), update a mismatched GroupMember schema, add 5 missing
repository methods, add `UserSession` + `SecurityEvent` + `GroupStorageInfo` + `MemberDetail`
Freezed models, and surface sessions/security-events/storage in UI.

---

## Gap Summary (from RESEARCH.md)

| GAP | Real? | Item | Action |
|-----|-------|------|--------|
| GAP-089 | ❌ False positive | `GET /api/v1/users/self/auth-links` | Add path constant only |
| GAP-090 | ✅ Real | `GET /api/v1/users/self/security-events` | Model + repo + read-only UI |
| GAP-091 | ✅ Real | `GET /api/v1/users/self/sessions` | Model + repo + list UI + revoke |
| GAP-092 | ✅ Real (bundled) | `DELETE /api/v1/users/self/sessions/{id}` | Bundled with GAP-091 |
| GAP-044 | ✅ Path drift | `GET /api/v1/groups/members` | Fix path + fix GroupMember schema |
| GAP-045 | ✅ Real | `POST /api/v1/groups/members` | addMember(userId) repo method |
| GAP-046 | ❌ Backend 501 | `PUT /api/v1/groups/settings/require-2fa` | Path constant only |
| GAP-047 | ✅ Real | `GET /api/v1/groups/storage` | Model + repo + settings widget |
| GAP-048 | ✅ Real (admin) | `PUT /api/v1/groups/storage` | Admin repo method |
| GAP-012 | ✅ Real | `GET /api/v1/admin/collections/{id}/members` | Model + repo + admin UI |
| GAP-013 | ✅ Real (bundled) | `DELETE /api/v1/admin/collections/{id}/members/{user_id}` | Bundled with GAP-012 |
| GAP-014 | ✅ Real (bundled) | `PUT /api/v1/admin/collections/{id}/members/{user_id}/role` | Bundled with GAP-012 |
| GAP-015 | ✅ Real | `GET /api/v1/admin/collections/{id}/roles` | Repo method (model exists) |
| Sharing | ✅ All MATCH | (4/4 implemented) | No action |
| Permissions | ✅ MATCH | (1/1 implemented) | No action |

---

## Success Criteria

All of the following must be TRUE when this phase ships:

1. `lib/core/api/group_api_paths.dart` exists; all Group, User, Sharing, and Permissions path
   constants are defined; re-running the audit tool shows 0 `✗ MISS` rows for these tag sections
   (OIDC and 501-stub paths are `⊘ N/A`).
2. `SettingsRepository.fetchMembers()` calls `GET /api/v1/groups/members` (not the invented
   `/details` path). `GroupMember` model has `isOwner: bool` and makes `role`/`joinedAt` optional.
3. `SecurityRepository` has `fetchSessions()`, `revokeSession(String id)`,
   `fetchSecurityEvents()`.
4. `UserSession` and `SecurityEvent` Freezed models exist and compile.
5. Security screen (or a reachable sub-screen) shows active sessions list with "Revoke" per
   non-current session, and a read-only security events log.
6. `SettingsRepository` has `addMember(String userId)`, `fetchGroupStorage()`,
   `updateGroupStorage(int limitBytes)` (or updateGroupStorage in admin repo).
7. `GroupStorageInfo` Freezed model exists; a storage widget appears in Settings showing
   `usedBytes / limitBytes`.
8. `AdminRepository` has `fetchCollectionMembers`, `removeCollectionMember`,
   `updateCollectionMemberRole`, `fetchCollectionRoles`; `MemberDetail` Freezed model exists.
9. `flutter analyze --no-fatal-infos` reports 0 errors.
10. All pre-existing tests pass; ≥ 5 new passing tests covering path constants, fixed members
    path, session fetch, and storage fetch.

---

## Files to Create / Modify

| File | Action |
|------|--------|
| `lib/core/api/group_api_paths.dart` | **CREATE** — all Group + User + Sharing + Permissions path constants |
| `lib/features/settings/models/settings_models.dart` | **EDIT** — fix GroupMember schema; add GroupStorageInfo, MemberDetail |
| `lib/features/settings/data/settings_repository.dart` | **EDIT** — fix members path; add addMember, fetchGroupStorage, updateGroupStorage |
| `lib/features/profile/models/security_models.dart` | **EDIT** — add UserSession, SecurityEvent |
| `lib/features/profile/data/security_repository.dart` | **EDIT** — add fetchSessions, revokeSession, fetchSecurityEvents |
| `lib/features/profile/ui/security_screen.dart` (or widget) | **EDIT** — add sessions list section + security events section |
| `lib/features/settings/ui/members_screen.dart` | **EDIT** — handle nullable role/joinedAt after model fix |
| `lib/features/admin/data/admin_repository.dart` | **EDIT** — add 4 collection member management methods |
| `lib/features/admin/ui/admin_collections_screen.dart` | **EDIT** — add collection detail tap → member list |
| `test/features/group/group_compliance_test.dart` | **CREATE** — path assertions + fixed members path + session/storage tests |

---

## Plans

### Plan-00 — Path constants + TDD RED baseline
### Plan-01 — Group fixes (members path, schema, addMember, storage)
### Plan-02 — Sessions + Security Events (models, repo, UI)
### Plan-03 — Admin collection member management
### Plan-04 — Ship gate

---

## Dependency Graph

```
Plan-00 (path constants + RED tests)
    ├── Plan-01 (Group fixes — independent)
    ├── Plan-02 (Sessions + Security Events — independent)
    └── Plan-03 (Admin collection members — independent)
            └── Plan-04 (ship gate — all must complete first)
```

Plans 01, 02, and 03 are parallel after Plan-00 completes.

---

## Pitfalls

1. **GroupMember schema mismatch**: Changing `role` and `joinedAt` to optional will affect `members_screen.dart` rendering — check every widget that reads `member.role` and guard with `?? ''`.
2. **Invented path removal**: `fetchMembers()` calls `/api/v1/groups/members/details` — the wrong path likely 404s, causing a silent empty state. Fixing it restores the live member list.
3. **Session `isCurrent` field**: Current session must not show a "Revoke" button. Show "This device" label instead.
4. **Admin vs Settings member scopes**: Do NOT conflate `MemberDetail` (admin, cross-collection) with `GroupMember` (user, own group). Different shapes, different endpoints.
5. **GroupRole already exists**: GAP-015 response type is `GroupRole[]` — reuse `settings_models.dart:GroupRole`. No new model needed.
6. **Phase 114 may not be shipped**: If `auth_api_paths.dart` doesn't exist yet, create `group_api_paths.dart` independently. If it does exist, create a separate `group_api_paths.dart` (do not edit Phase 114's file).
