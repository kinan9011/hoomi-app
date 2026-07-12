# Phase 115 Research — User + Group + Sharing + Permissions Compliance

**Phase:** 115 — User + Group + Sharing + Permissions compliance
**Tags:** User, Group, Sharing, Permissions
**Researched:** 2026-07-12
**Consumed by:** Planner (gsd-plan-phase 115)

---

## 1. Scope: Actual Gaps from Audit

From `tool/audit/out/AUDIT-APP.md` and `tool/audit/out/REQUIREMENTS-APP.md` [VERIFIED: codebase read]:

| GAP | Method | Path | Tag | Audit Status |
|-----|--------|------|-----|--------------|
| GAP-037 | GET | `/api/v1/groups/members` | Group | ✗ MISS (but is really DRIFT) |
| GAP-038 | POST | `/api/v1/groups/members` | Group | ✗ MISS |
| GAP-039 | PUT | `/api/v1/groups/settings/require-2fa` | Group | ✗ MISS |
| GAP-040 | GET | `/api/v1/groups/storage` | Group | ✗ MISS |
| GAP-041 | PUT | `/api/v1/groups/storage` | Group | ✗ MISS |
| GAP-080 | GET | `/api/v1/users/self/auth-links` | User | ✗ MISS |
| GAP-081 | GET | `/api/v1/users/self/security-events` | User | ✗ MISS |
| GAP-082 | GET | `/api/v1/users/self/sessions` | User | ✗ MISS |
| GAP-083 | DELETE | `/api/v1/users/self/sessions/{id}` | User | ✗ MISS |

**Sharing (4/4 MATCH):** Fully implemented — no work needed. [VERIFIED: AUDIT-APP.md]
**Permissions (1/1 MATCH):** Fully implemented — no work needed. [VERIFIED: AUDIT-APP.md]

**Admin collection member gaps (GAP-008..011)** are within the Admin tag — deferred to Phase 119.

---

## 2. False Positive: GAP-080 (`GET /api/v1/users/self/auth-links`)

**Confidence: HIGH** [VERIFIED: codebase read — `lib/features/profile/data/security_repository.dart:112`]

The audit tool marked this as MISS. The method is **already fully implemented**:

```dart
// security_repository.dart:112
Future<List<AuthLink>> fetchAuthLinks({CancelToken? cancelToken}) async {
  return _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/users/self/auth-links', cancelToken: cancelToken),
    ...
  );
}
```

`SecurityController.load()` calls `fetchAuthLinks()` at line 133. `SecurityState.authLinks` stores the result. The auth-links section is rendered in the Security screen.

The audit tool's regex stops at the first `>` inside `Map<String, dynamic>` and never reaches the path string — same false-positive class as Phase 114's GAP-001/002.

**Action:** Mark GAP-080 as false positive (N/A). Add path constant to ensure future audit scans catch it.

---

## 3. Architectural N/A: GAP-039 (`PUT /api/v1/groups/settings/require-2fa`)

**Confidence: HIGH** [VERIFIED: swagger spec — response is `"501": {"description": "Not Implemented"}`]

The backend endpoint is a stub returning 501. No client-side implementation is possible.

**Action:** Mark GAP-039 as N/A (backend 501). Add path constant for documentation parity only.

---

## 4. Live Bug — Path Drift: GAP-037 (`GET /api/v1/groups/members`)

**Confidence: HIGH** [VERIFIED: codebase read — `lib/features/settings/data/settings_repository.dart:104`]

This is the **most critical gap** in Phase 115. The member list screen is broken in production.

**Current Flutter code (wrong):**
```dart
// settings_repository.dart:104
() => _dio.get<dynamic>('/api/v1/groups/members/details', cancelToken: cancelToken)
```

**Correct path:** `GET /api/v1/groups/members` — no `/details` suffix.

The path `/api/v1/groups/members/details` appears in the audit's INVENTED list — it does not exist in the Swagger spec. In production, this call returns 404, causing the members screen to always show an error.

**Schema mismatch:** Current `GroupMember` Freezed model [VERIFIED: `settings_models.dart:37-44`]:
```dart
class GroupMember {
  required String id,
  required String name,
  required String email,
  required String role,       // ← NOT in backend UserSummary
  required DateTime joinedAt, // ← NOT in backend UserSummary
}
```

Backend's `UserSummary` schema [VERIFIED: swagger spec]:
```
{ id: string, name: string, email: string, isOwner: boolean }
```

The `role` (required, no default) field will cause a null deserialisation crash when the response arrives from the real endpoint.

**Fix:**
1. Change path from `/api/v1/groups/members/details` → `/api/v1/groups/members`
2. Update `GroupMember` to add `isOwner: bool` and make `role` + `joinedAt` optional (nullable with `@Default(null)`)
3. Update `MemberListTile` — it reads `member.name` and `member.email` (safe), but verify role-based logic

**Impact:** `member.role` is used in `members_controller.dart` for `updateMemberRole()`. That method calls `PUT /api/v1/groups/members/{id}/role` which **is** a valid MATCH endpoint — keep the method, just remove the expectation that `fetchMembers()` returns roles.

---

## 5. GAP-038 (`POST /api/v1/groups/members`) — Add Member

**Confidence: HIGH** [VERIFIED: swagger spec]

Request: `{ userId: string }` (`GroupMemberAdd` schema).
Response: 204 No Content.

No implementation exists. This is a direct-add-by-userId path (distinct from the invite flow, which accepts by email/token).

**Action:** Add `addMember(String userId)` method to `SettingsRepository`. Low effort — one-field POST body.

---

## 6. GAP-040/041 (`GET/PUT /api/v1/groups/storage`) — Group Storage

**Confidence: HIGH** [VERIFIED: swagger spec]

Backend schemas:
```
repo.GroupStorageInfo: { usedBytes: integer, limitBytes: integer, percentUsed: number }
repo.GroupStorageLimitUpdate: { limitBytes: integer }
```

No `GroupStorageInfo` model exists. No repo methods exist.

**GET** (`/groups/storage`): Read storage quota and current usage.
**PUT** (`/groups/storage`): Update the storage limit — this is an admin/owner-only action.

**Action:**
- New Freezed model: `GroupStorageInfo` (3 fields)
- `SettingsRepository.fetchGroupStorage()` → `GroupStorageInfo`
- `SettingsRepository.updateGroupStorageLimit(int limitBytes)` → `GroupStorageInfo`
- Wire storage info display into the collection settings screen (read-only usage bar for regular members; edit action for owners)

---

## 7. GAP-081/082/083 — Sessions and Security Events

**Confidence: HIGH** [VERIFIED: swagger spec + grep for SessionOut, SecurityEventOut in all lib/ files (zero matches)]

### Sessions (GAP-082, GAP-083)

Backend schema `repo.SessionOut`:
```
{ id, createdAt, deviceLabel, expiresAt, ipAddress, isCurrent, userAgent }
```

Endpoints:
- `GET /api/v1/users/self/sessions` → `Array<SessionOut>`
- `DELETE /api/v1/users/self/sessions/{id}` → 204

No model. No repo methods. No UI.

**What to build:** `UserSession` Freezed model + `fetchSessions()` + `revokeSession(String id)` in `SecurityRepository`. UI: a "Active Sessions" section in `security_screen.dart`. Each row shows `deviceLabel` (or `userAgent` truncated), `ipAddress`, relative time from `createdAt`, and a "Revoke" button disabled on `isCurrent` sessions.

### Security Events (GAP-081)

Backend schema `repo.SecurityEventOut`:
```
{ id, createdAt, eventType, ipAddress, metadata: Map<String, dynamic> }
```

Endpoint: `GET /api/v1/users/self/security-events` → read-only audit log.

**What to build:** `SecurityEvent` Freezed model + `fetchSecurityEvents()` in `SecurityRepository`. UI: a "Recent Activity" read-only section in `security_screen.dart`. Show `eventType` as a label with icon, `ipAddress`, `createdAt` timestamp.

**Controller integration:** Extend `SecurityState` with two new `AsyncValue` fields:
```dart
final AsyncValue<List<UserSession>> sessions;       // new
final AsyncValue<List<SecurityEvent>> securityEvents; // new
```

`SecurityController.load()` already uses `Future.wait()` — add the two new fetches to that parallel batch.

---

## 8. Existing Patterns to Follow

**Confidence: HIGH** [VERIFIED: codebase read]

### Repository `_guard()` pattern
```dart
Future<T> method({CancelToken? cancelToken}) => _guard(
  () => _dio.verb<SomeType>('/api/v1/path', cancelToken: cancelToken),
  mapper: (data) => parseResponse(data),
);
```

### `SecurityController.load()` parallel pattern
```dart
// lib/features/profile/data/security_controller.dart
Future<void> load() async {
  final results = await Future.wait([
    _repository.fetch2FAStatus(cancelToken: _cancelToken),
    _repository.fetchAuthLinks(cancelToken: _cancelToken),
    // Phase 115 adds:
    _repository.fetchSessions(cancelToken: _cancelToken),
    _repository.fetchSecurityEvents(cancelToken: _cancelToken),
  ]);
  // destructure results, update state
}
```

### Path constants file (Phase 114 pattern)
Phase 114 established `lib/core/api/auth_api_paths.dart`. Phase 115 should add Group/User path constants to a new `lib/core/api/group_api_paths.dart` (or extend `auth_api_paths.dart` for user-scoped paths). Using named constants ensures the audit tool can detect them in the next run.

---

## 9. Test Strategy

Phase 114's compliance test at `test/features/auth/auth_compliance_test.dart` uses `DioAdapter` to assert correct paths. Phase 115 adds:

- `test/features/settings/group_compliance_test.dart` — asserts `fetchMembers()` calls `/groups/members` (not `/members/details`), `fetchGroupStorage()` path, `addMember()` body
- Extend `test/features/profile/security_compliance_test.dart` (or create it) — asserts `fetchSessions()` path and `revokeSession()` DELETE path

Pattern:
```dart
test('fetchMembers calls correct path /groups/members', () async {
  adapter.onGet('/api/v1/groups/members').reply(200, []);
  await repo.fetchMembers();
  // If this passes, the path is correct.
});
```

---

## 10. Summary for Planner

**Real work by effort:**

| Gap | Type | Effort |
|-----|------|--------|
| GAP-037: members path drift | Path fix + model fix | Low — 2 files |
| GAP-038: add member | New repo method | Trivial |
| GAP-039: require-2fa | N/A (backend 501) | Trivial — constant only |
| GAP-040/041: group storage | New model + 2 repo methods + settings UI | Low |
| GAP-080: auth-links GET | False positive | Trivial — constant only |
| GAP-081: security events | New model + repo + read-only UI | Low |
| GAP-082/083: sessions | New model + 2 repo methods + interactive UI | Medium |

**Recommended plan structure:**

| Plan | Concern | Key files |
|------|---------|-----------|
| 115-00 | TDD RED baseline: path constants + model stubs + failing tests | `group_api_paths.dart`, test files |
| 115-01 | Members path fix + `GroupMember` schema fix + add-member repo | `settings_models.dart`, `settings_repository.dart`, `members_controller.dart` |
| 115-02 | Group storage model + repo + settings screen widget | `settings_models.dart`, `settings_repository.dart`, `collection_screen.dart` |
| 115-03 | Sessions + security events: models + repo methods + controller extension | `security_models.dart`, `security_repository.dart`, `security_controller.dart` |
| 115-04 | Sessions UI section + security events UI section in SecurityScreen | `security_screen.dart`, new section widgets |
| 115-05 | Ship gate: tests green + `flutter analyze` + requirements update | compliance tests, `REQUIREMENTS-APP.md` |

---

## 11. Key Pitfalls

1. **`role` field on `GroupMember` is required**: Changing it to nullable breaks existing code that uses `member.role` without null checks. Audit all usages before changing the model.

2. **`/groups/members/details` is only called in one place** (`settings_repository.dart:104`) — safe to change without side effects.

3. **Sessions `isCurrent`:** The current session must not have a revoke button (or use a disabled state with "This device" label). Missing this is a UX bug.

4. **Security events `metadata` field is `Map<String, dynamic>`:** Use `@JsonKey(includeIfNull: false)` or `Map<String, dynamic>?` to avoid serialization issues.

5. **Phase 114 ships `auth_api_paths.dart`** — Phase 115 plan must check whether Phase 114 is already merged. If yes, add User-scoped paths there. If not, create `group_api_paths.dart` independently.
