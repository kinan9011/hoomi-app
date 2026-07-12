# Phase 115 — CONTEXT.md
# Gray Area Decisions (Self-Discuss Mode)

**Phase:** 115 — User + Group + Sharing + Permissions Compliance
**Written:** 2026-07-12
**Consumed by:** Implementing agents executing Plans 00-04

---

## Purpose

This file captures the 5 non-obvious implementation decisions for Phase 115.
The PLAN.md and plan files contain the "what to build"; this file contains the
"how to resolve ambiguity" for each gray area the plans left open.

---

## Gray Area 1: Where does `MemberDetail` live?

**The ambiguity:** Plan-03 Task A says "In `lib/features/settings/models/settings_models.dart`
(or `lib/features/admin/models/admin_models.dart` if an admin-specific models file exists)".

**What I found:** `lib/features/admin/models/admin_models.dart` **exists** (confirmed).

**Decision: `MemberDetail` goes in `lib/features/admin/models/admin_models.dart`.**

Reasoning: `MemberDetail` is an admin-only shape (cross-collection view, includes `isSuperuser`,
`isBlocked`, `has2fa`). The admin models file already exists for this purpose. Placing it in
`settings_models.dart` would pollute the user-facing settings domain with an admin-only type.

**Implementation note:** `GroupRole` is already in `settings_models.dart` and is **reused** for
`fetchCollectionRoles()` return type. That's fine — `GroupRole` is shared between settings and
admin contexts. Do NOT add a `GroupRole` duplicate to `admin_models.dart`.

---

## Gray Area 2: `member_list_tile.dart` will break after `GroupMember.role` becomes optional

**The ambiguity:** Plan-01 Task A changes `GroupMember.role` from `required String` to
`String?`, but doesn't explicitly list every UI file that uses `member.role`.

**What I found:** `lib/features/settings/ui/widgets/member_list_tile.dart:84` calls:
```dart
label: Text(_capitalize(member.role)),
```

The `member.role` is a `String?` after the schema fix. This call will produce a compile error
(cannot call `_capitalize` on `String?`). The existing `PopupMenuButton.onSelected` at line 97
is safe — it uses its own `role` parameter, not `member.role`.

**Decision: Fix `member_list_tile.dart:84` to use `member.role ?? 'Member'` in Plan-01 Task A.**

Exact fix:
```dart
label: Text(_capitalize(member.role ?? 'Member')),
```

This must be done in the **same commit** as the model schema change. If the implementer runs
`flutter analyze` after the model change before fixing the widget, it will report an error on
this line — that's expected and should be fixed before committing.

No other files in `lib/features/settings/ui/` use `member.role` or `member.joinedAt`
(grep confirmed). `members_controller.dart` uses `GroupMember` as a type only, not field access.

---

## Gray Area 3: `updateGroupStorage` — SettingsRepository or AdminRepository?

**The ambiguity:** `RESEARCH.md` says "add `updateGroupStorage(int limitBytes)` to
`admin_repository.dart`". `Plan-01` says add it to `settings_repository.dart`.

**Resolution:**

The endpoint is `PUT /api/v1/groups/storage` — URL namespace is `/groups/`, not `/admin/`.
- The GET (`fetchGroupStorage`) clearly belongs in `SettingsRepository` (own-group data).
- The PUT follows the same URL, so it naturally lives in `SettingsRepository` alongside the GET.
- If the backend requires admin role to call the PUT, that's enforced server-side; the client
  doesn't need to split the method across repositories just because it's admin-only in practice.

**Decision: Both `fetchGroupStorage` and `updateGroupStorage` go in `SettingsRepository`.**

RESEARCH.md's suggestion to put it in `AdminRepository` was a first-pass heuristic.
Plan-01's placement in `SettingsRepository` is correct — follow Plan-01.

The admin UI (if needed in the future) can call `SettingsRepository.updateGroupStorage` directly.
No method duplication across repos.

---

## Gray Area 4: Sessions + Security Events UI — inline sections vs. new screen?

**The ambiguity:** Plan-02 says "add a Sessions section below the existing TOTP/WebAuthn
sections" and "below the Sessions section, add a Security Events collapsible section". But the
security screen already has multiple sections and adding a full session list could make it very
long.

**Decision: Use `ExpansionTile` (collapsible) for both Sessions and Security Events sections.**

Reasoning:
- Sessions and security events are supplementary information — not primary actions on the screen.
- `ExpansionTile` keeps the screen compact by default; power users who care can expand.
- Avoids creating new routes/screens for what are essentially read-heavy list views.
- The TOTP and WebAuthn sections are action-oriented (card layout); the new sections are
  list-oriented — a different visual treatment is appropriate.

**Concrete approach:**
```
Security Screen layout:
  [TOTP section — existing card]
  [WebAuthn section — existing card]
  [ExpansionTile: "Active Sessions" — collapsed by default]
    → list of UserSession tiles with revoke button
  [ExpansionTile: "Recent Security Events" — collapsed by default]
    → list of last 5 SecurityEvent tiles (read-only)
```

Each `ExpansionTile` loads its data lazily (inside the expanded state, not on screen init).
Use a `FutureBuilder` or a `AsyncValue` provider that is only called when the tile expands —
avoid loading both session and security-event lists on every security screen open.

---

## Gray Area 5: API response envelope — `items` wrapper vs. bare array

**The ambiguity:** Some backend endpoints return `{"items": [...]}`, others return a bare `[...]`
list directly. The plan code uses a dual-path fallback in some places, but not all new methods
are consistent.

**What the swagger spec says:** For the endpoints in this phase:
- `GET /api/v1/users/self/sessions` — returns `repo.SessionOut[]` (likely bare array or
  paginated wrapper — spec not 100% definitive)
- `GET /api/v1/users/self/security-events` — same ambiguity
- `GET /api/v1/groups/members` — existing code uses `r.data?['items']` pattern, which means
  the backend wraps in `{"items": [...]}`
- `GET /api/v1/groups/storage` — returns a single object (not a list), no wrapper needed

**Decision: Use the defensive dual-path fallback for ALL new list endpoints.**

Pattern to use in every new list-returning repo method:
```dart
final items = r.data?['items'] as List?
    ?? (r.data is List ? r.data as List : []);
```

For single-object returns (`fetchGroupStorage`), use direct deserialization:
```dart
return GroupStorageInfo.fromJson(r.data ?? const {});
```

This matches the pattern already established in `settings_repository.dart` for `fetchMembers`.

---

## Implementation Order Summary

```
Plan-00 (create group_api_paths.dart + failing tests)
    ↓
Plan-01, 02, 03 in parallel:
    Plan-01: Fix GroupMember schema + member_list_tile.dart:84 + addMember + storage
    Plan-02: UserSession + SecurityEvent models + repo + ExpansionTile UI in security screen
    Plan-03: MemberDetail in admin_models.dart + 4 admin repo methods + admin UI
    ↓
Plan-04: inline path constant replacement + skip removal + analyze + test + STATE.md
```

---

## Invariants (must not be violated)

1. `MemberDetail` is in `admin_models.dart`. `GroupMember` stays in `settings_models.dart`.
2. `GroupRole` (in `settings_models.dart`) is **reused** for `fetchCollectionRoles()` — no duplicate.
3. `updateGroupStorage` is in `SettingsRepository`, not `AdminRepository`.
4. `member_list_tile.dart:84` uses `member.role ?? 'Member'` after the model change.
5. Sessions `ExpansionTile` is collapsed by default; data loads lazily on expand, not on screen init.
6. `GAP-046` (require-2fa PUT) gets a path constant in `GroupApiPaths` but NO repo method or UI.
   Backend returns 501 — there is nothing to call.
7. `GAP-089` (auth-links GET) gets a path constant in `GroupApiPaths`. The method already
   exists in `security_repository.dart`; no code changes needed beyond the constant.
