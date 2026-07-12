# Phase 115 Research — User + Group + Sharing + Permissions Compliance

**Phase:** 115 — User + Group + Sharing + Permissions compliance
**Tags:** User, Group, Sharing, Permissions
**Researched:** 2026-07-12
**Consumed by:** Planner (gsd-plan-phase 115)

---

## 1. Scope: What the Audit Says

From `tool/audit/out/REQUIREMENTS-APP.md` [VERIFIED: codebase read]:

| GAP | Method | Path | Tag |
|-----|--------|------|-----|
| GAP-012 | GET | `/api/v1/admin/collections/{collection_id}/members` | Admin/Group |
| GAP-013 | DELETE | `/api/v1/admin/collections/{collection_id}/members/{user_id}` | Admin/Group |
| GAP-014 | PUT | `/api/v1/admin/collections/{collection_id}/members/{user_id}/role` | Admin/Group |
| GAP-015 | GET | `/api/v1/admin/collections/{collection_id}/roles` | Admin/Group |
| GAP-044 | GET | `/api/v1/groups/members` | Group |
| GAP-045 | POST | `/api/v1/groups/members` | Group |
| GAP-046 | PUT | `/api/v1/groups/settings/require-2fa` | Group |
| GAP-047 | GET | `/api/v1/groups/storage` | Group |
| GAP-048 | PUT | `/api/v1/groups/storage` | Group |
| GAP-089 | GET | `/api/v1/users/self/auth-links` | User |
| GAP-090 | GET | `/api/v1/users/self/security-events` | User |
| GAP-091 | GET | `/api/v1/users/self/sessions` | User |
| GAP-092 | DELETE | `/api/v1/users/self/sessions/{id}` | User |

**Sharing:** 4/4 MATCH — fully implemented. No gaps.
**Permissions:** 1/1 MATCH — fully implemented. No gaps.

**Total nominal gaps: 13 ops across User + Group + Admin (collection member ops).**

---

## 2. False Positive: GAP-089 (`GET /api/v1/users/self/auth-links`)

**Confidence: HIGH** [VERIFIED: codebase read — `lib/features/profile/data/security_repository.dart:64`]

Same audit regex miss as GAP-001/002 in Phase 114. `fetchAuthLinks()` is **fully implemented**:

```dart
Future<List<AuthLink>> fetchAuthLinks({CancelToken? cancelToken}) async {
  final r = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/users/self/auth-links', cancelToken: cancelToken),
  );
  final items = r.data?['items'] as List? ?? [];
  return items.map((e) => AuthLink.fromJson(e as Map<String, dynamic>)).toList();
}
```

The `<Map<String, dynamic>>` type arg terminates the audit regex before it reaches the path string.

**Action for planner:** Mark GAP-089 as **false positive** (N/A). Add path constant to `auth_api_paths.dart` (already being created in Phase 114 — if Phase 114 has shipped, add it there; if not, note the dependency). The `security_controller.dart` already calls `fetchAuthLinks()` and the UI (`security_webauthn_section.dart` / auth links widget) already displays the list.

---

## 3. Architectural N/A: GAP-046 (`PUT /api/v1/groups/settings/require-2fa`)

**Confidence: HIGH** [VERIFIED: swagger spec read]

The backend endpoint `PUT /api/v1/groups/settings/require-2fa` returns **501 Not Implemented**. The swagger spec explicitly documents this response code with no success path. This endpoint is a stub in the backend — it exists in the spec but has no working implementation server-side.

**Action for planner:** Mark GAP-046 as **architectural N/A** (backend unimplemented, 501). Add path constant for documentation parity but do NOT add UI or repo logic — there is nothing for the client to call.

---

## 4. Path Drift: GAP-044 (`GET /api/v1/groups/members`)

**Confidence: HIGH** [VERIFIED: codebase read — `lib/features/settings/data/settings_repository.dart:101`]

Flutter currently calls `/api/v1/groups/members/details` (an **invented path** not in the swagger spec). The correct endpoint is `GET /api/v1/groups/members`.

**What backend returns:** `UserSummary[]` with fields `{id, name, email, isOwner}`.

**What Flutter's existing model expects:**
```dart
@freezed
class GroupMember with _$GroupMember {
  const factory GroupMember({
    required String id,
    required String name,
    required String email,
    required String role,       // ← NOT in UserSummary schema
    required DateTime joinedAt, // ← NOT in UserSummary schema
  }) = _GroupMember;
}
```

The `role` and `joinedAt` fields on `GroupMember` don't exist in `UserSummary`. This means the deserializer will silently drop them (required fields with no default will likely cause a `fromJson` null error in strict mode).

**Correct approach:**
1. Fix the path from `/api/v1/groups/members/details` to `/api/v1/groups/members`.
2. Update `GroupMember` (or rename/add `GroupMemberSummary`) to add `isOwner: bool` and make `role` and `joinedAt` optional (nullable with defaults).
3. The members UI (`members_screen.dart`) needs to handle the reduced schema (no `role` field from this endpoint — role comes from the roles endpoint).

**Risk:** The `/api/v1/groups/members/details` path is invented and likely 404s in production. The UI currently shows an error or empty state for all members. **This is a live bug** — fixing it restores the member list screen.

---

## 5. Real Gap: GAP-045 (`POST /api/v1/groups/members`) — Add Member

**Confidence: HIGH** [VERIFIED: swagger spec read]

**Request body:** `GroupMemberAdd { userId: string }` — simple one-field body.
**Response:** 204 No Content.

No `addMember()` method exists in `settings_repository.dart`. The members screen likely has no "Add member" action (or it's non-functional).

**Note:** The backend requires `userId` not email/username. The invite flow (already implemented: `POST /api/v1/groups/invitations`) is the user-facing "invite by email" path. This endpoint is the direct-add-by-userId path, likely used after accepting invitations or in admin flows.

**Action:** Add `addMember(String userId)` to `SettingsRepository`.

---

## 6. Real Gap: GAP-047/048 — Group Storage

**Confidence: HIGH** [VERIFIED: swagger spec read]

**GAP-047** `GET /api/v1/groups/storage` — Returns `GroupStorageInfo`:
```
{ usedBytes: integer, limitBytes: integer, percentUsed: number }
```

**GAP-048** `PUT /api/v1/groups/storage` — Updates storage limit (admin action). Request body likely `{ limitBytes: integer }` [ASSUMED — swagger body schema not confirmed for PUT]. This is an admin-facing endpoint for setting collection storage quotas.

Neither endpoint is implemented. The Freezed model `GroupStorageInfo` does not exist.

**Action:** Add `GroupStorageInfo` Freezed model + `fetchGroupStorage()` repo method. Wire a storage info widget into the settings home screen. `PUT /api/v1/groups/storage` is admin-only — add `updateGroupStorage(int limitBytes)` to `admin_repository.dart` and wire into `AdminCollectionsScreen` if storage management is needed there.

---

## 7. Real Gaps: GAP-090..092 — Sessions + Security Events

**Confidence: HIGH** [VERIFIED: swagger spec read]

### Sessions (GAP-091, GAP-092)

Backend schema `repo.SessionOut`:
```
{ id, createdAt, deviceLabel, expiresAt, ipAddress, isCurrent, userAgent }
```

No `UserSession` model exists. No session list/revoke UI exists. The `security_screen.dart` shows TOTP and WebAuthn sections but no active session list.

**What to build:**
- `UserSession` Freezed model (7 fields above)
- `SecurityRepository.fetchSessions()` → `List<UserSession>`
- `SecurityRepository.revokeSession(String sessionId)` → `void`
- Session list card UI in Security screen: shows `deviceLabel`, `ipAddress`, `isCurrent` badge, `expiresAt`, revoke button

### Security Events (GAP-090)

Backend schema `repo.SecurityEventOut`:
```
{ id, createdAt, eventType, ipAddress, metadata: Map<String, dynamic> }
```

No `SecurityEvent` model exists. No security event log screen exists.

**What to build:**
- `SecurityEvent` Freezed model (5 fields above)
- `SecurityRepository.fetchSecurityEvents()` → `List<SecurityEvent>`
- Security events list UI (read-only log): shows `eventType`, `ipAddress`, `createdAt` timestamp

**Scope note:** Security events is a read-only audit log — no write operations. Sessions has one write (revoke). Both are natural additions to the existing Security screen as collapsible sections or a new "Security" sub-screen.

---

## 8. Real Gaps: GAP-012..015 — Admin Collection Member Management

**Confidence: HIGH** [VERIFIED: swagger spec + codebase read]

`AdminRepository` currently only has `fetchCollections()` and `deleteCollection()`. Four member-management endpoints are missing:

| GAP | Method | Path | Schema |
|-----|--------|------|--------|
| GAP-012 | GET | `/api/v1/admin/collections/{id}/members` | `MemberDetail[]` |
| GAP-013 | DELETE | `/api/v1/admin/collections/{id}/members/{user_id}` | 204 |
| GAP-014 | PUT | `/api/v1/admin/collections/{id}/members/{user_id}/role` | 204 |
| GAP-015 | GET | `/api/v1/admin/collections/{id}/roles` | `GroupRole[]` |

**`MemberDetail` schema** [VERIFIED: swagger spec]:
```
{ id, userId, userName, userEmail, groupId, groupName, roleId, roleName,
  joinedAt, has2fa, isSuperuser, isBlocked }
```

`GroupRole` already exists in `settings_models.dart` (used by the settings roles screen). No new model needed for GAP-015.

`AdminCollection` model likely lacks a `members` sub-page. The admin collections screen shows a list of collections but no drill-through to member management.

**Action:** Add `MemberDetail` Freezed model + 4 repo methods to `admin_repository.dart`. Add an `AdminCollectionDetailScreen` (or bottom sheet) that shows member list with revoke/role-change actions.

---

## 9. Existing Code Inventory (User/Group/Sharing Domain)

**Confidence: HIGH** [VERIFIED: codebase read]

| File | Contents |
|------|----------|
| `lib/features/settings/data/settings_repository.dart` | groups CRUD, members (wrong path), invitations, roles, permissions, shares, API keys, notifiers |
| `lib/features/settings/models/settings_models.dart` | `GroupInfo`, `GroupMember` (wrong schema), `GroupInvitation`, `GroupRole`, `RolePermissionCategory` |
| `lib/features/settings/controllers/members_controller.dart` | Member list + remove |
| `lib/features/settings/controllers/roles_controller.dart` | Roles list + CRUD |
| `lib/features/settings/controllers/invites_controller.dart` | Invitations list + create/delete/accept |
| `lib/features/settings/ui/members_screen.dart` | Member list screen (broken — wrong path) |
| `lib/features/profile/data/security_repository.dart` | auth-links (implemented), TOTP, WebAuthn stubs |
| `lib/features/profile/models/security_models.dart` | `TotpSetupResponse`, `TwoFactorStatus`, `AuthLink`, `WebAuthnCredential` |
| `lib/features/shared/data/shared_view_repository.dart` | Public shared viewer (complete) |
| `lib/features/admin/data/admin_repository.dart` | Admin collections list/delete (missing member ops) |
| `lib/features/admin/ui/admin_collections_screen.dart` | Collections list screen (no member drill-down) |

**No `group_api_paths.dart` or `user_api_paths.dart` exists.** Paths are inline strings.

---

## 10. Summary for Planner

| Item | Real Gap? | Effort | Recommendation |
|------|-----------|--------|----------------|
| GAP-089: auth-links GET | ❌ False positive | Trivial | Add path constant only |
| GAP-090: security-events | ✅ Real | Low | Model + repo method + read-only UI |
| GAP-091: sessions list | ✅ Real | Medium | Model + repo method + list UI with revoke |
| GAP-092: session revoke | ✅ Real (with 091) | — | Bundled with 091 |
| GAP-044: groups/members path | ✅ Path drift | Low | Fix path + update model schema |
| GAP-045: add group member | ✅ Real | Low | 1-field POST method |
| GAP-046: require-2fa | ❌ Backend 501 | Trivial | N/A — add constant only |
| GAP-047: group storage GET | ✅ Real | Low | Model + repo + settings widget |
| GAP-048: group storage PUT | ✅ Real (admin) | Low | Admin repo method |
| GAP-012: admin coll members | ✅ Real | Medium | Model + repo + admin screen section |
| GAP-013: admin remove member | ✅ Real (with 012) | — | Bundled with 012 |
| GAP-014: admin update role | ✅ Real (with 012) | — | Bundled with 012 |
| GAP-015: admin coll roles | ✅ Real | Low | Repo method (model exists) |

**Net real work:** 1 live-bug path fix, 5 new repo methods, 2 new Freezed models, 1 model schema fix, sessions+security-events UI, admin collection detail UI.

---

## 11. Recommended Plan Structure (for Planner)

- **Plan-00** (TDD RED): Create `lib/core/api/group_api_paths.dart` with all Group + User + Sharing + Permissions path constants. Write failing tests.
- **Plan-01** (Group fixes): Fix `fetchMembers()` path drift (`/members/details` → `/members`). Update `GroupMember` schema to match `UserSummary` (add `isOwner`, make `role`/`joinedAt` optional). Add `addMember(userId)`. Add `fetchGroupStorage()` + `GroupStorageInfo` model + `updateGroupStorage(limitBytes)`.
- **Plan-02** (Sessions + Security Events): Add `UserSession` + `SecurityEvent` Freezed models + repo methods. Add session list section to Security screen with revoke action. Add security events log section (read-only).
- **Plan-03** (Admin collection members): Add `MemberDetail` Freezed model. Add 4 admin repo methods. Add collection detail/members view to `AdminCollectionsScreen` (tap into member list, remove, update role).
- **Plan-04** (Ship gate): Re-run audit tool. `flutter analyze`. All tests pass. Update requirements file with resolution notes.

---

## 12. Key Pitfalls

1. **`GroupMember` schema mismatch:** The existing model has `role` (required) and `joinedAt` (required) which don't exist in the `UserSummary` spec. Changing these to optional/nullable will affect `members_screen.dart` display logic — verify the UI gracefully handles null role.

2. **`/api/v1/groups/members/details` is an invented path:** Grep confirms no other code calls it. Safe to remove (the path string can be replaced in one location).

3. **Session `isCurrent` field:** When displaying sessions, mark the current session distinctly (no revoke button, "This device" label). The `isCurrent: bool` field handles this.

4. **Admin collection member ops vs settings member ops:** Both domains manage "members" but at different scopes — `/api/v1/admin/collections/{id}/members` is admin-level cross-collection management. `/api/v1/groups/members` is user-level own-group management. Do NOT conflate the two `MemberDetail` and `GroupMember` models — they have different shapes.

5. **`GroupRole` model already exists** in `settings_models.dart` — GAP-015 (`GET /api/v1/admin/collections/{id}/roles`) returns `GroupRole[]`. Re-use the existing model for the admin repo method response type.

6. **Phase 114 dependency:** If Phase 114 has not yet shipped (i.e., `auth_api_paths.dart` doesn't exist), Plan-00 should create `group_api_paths.dart` independently. The auth paths file will be merged when Phase 114 ships. If Phase 114 is already committed, add User + Group path constants directly to `auth_api_paths.dart` or create a separate `group_api_paths.dart`.
