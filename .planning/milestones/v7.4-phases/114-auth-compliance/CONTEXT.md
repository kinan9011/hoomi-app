# Phase 114 — CONTEXT.md
# Implementation Decisions (Self-Discuss)

**Author:** Claude (autonomous pre-implementation reasoning)
**Date:** 2026-07-12
**Consumed by:** Plan-00 → Plan-03 executors

---

## Gray Area 1 — `LandingPageContent` model: where does `fetchLandingPage()` live?

**The tension:** PLAN.md says add `fetchLandingPage()` to `auth_repository.dart`, which would need to
import `LandingPageContent` from `lib/features/admin/models/admin_models.dart`. That is a
cross-feature import — auth importing admin — which violates the clean feature isolation principle
(features depend on core, not each other).

**What I found:** `admin_repository.dart:257` already has `fetchLandingPage()` calling
`GET /api/v1/landing-page` — the exact same public endpoint. No duplication needed.

**Decision:** Do NOT add a second `fetchLandingPage()` to `auth_repository.dart`.
- Add `AuthApiPaths.landingPage = '/api/v1/landing-page'` to the new path constants file.
- Update `admin_repository.dart` to use `AuthApiPaths.landingPage` (swap inline string for
  constant). This gives audit Strategy-1 a constant to match.
- The existing admin_repository method satisfies the compliance requirement.
- **No cross-feature import introduced. No model duplication. One path constant added.**

The test in `auth_compliance_test.dart` tests the constant value only (not a repository method call),
so no mock infrastructure is needed for landing page.

---

## Gray Area 2 — WebAuthn delete button: don't call the API with a fake credential ID

**The tension:** PLAN.md Plan-02 Task C says add a "Remove all passkeys" `TextButton` that calls
`deleteWebAuthnCredential("")` as a placeholder and shows a SnackBar. Calling the delete endpoint
with an empty string sends `DELETE /api/v1/users/self/webauthn/` — a malformed URL that will either
404 or delete nothing (undefined backend behavior). This is worse than no-op; it creates a false
impression of implementation.

**The root problem:** The swagger spec has `DELETE /api/v1/users/self/webauthn/{id}` but **no list
endpoint** (`GET /api/v1/users/self/webauthn`). Without a list, the Flutter app can never know
credential IDs to delete. The credential `id` is not returned by any other reachable endpoint.

**Decision:** The "Manage Passkeys" / "Remove all passkeys" button in Phase 114 shows a SnackBar
only — it does NOT call `deleteWebAuthnCredential()`. The message is:
`"Individual passkey management requires listing credentials — full support coming in a future release."`

`deleteWebAuthnCredential(String id)` is still added to `security_repository.dart` (for audit
parity — the audit tool will count the DELETE path constant as a MATCH). The method is just not
wired to any button. This is the right pattern: implement the data layer, defer UI wiring until
prerequisites (list endpoint) exist.

---

## Gray Area 3 — Token refresh path fix: how bold to be with the interceptor?

**The tension:** Changing the refresh path from the invented
`/api/v1/users/self/api-token/refresh` to the correct `/api/v1/users/refresh` is breaking.
The current wrong path likely 404s silently, causing the interceptor to fall through to re-login.
After fixing, real token refresh will succeed — which changes observable behavior.

**Risk assessment:** This is a GOOD change. Users currently get unexpectedly logged out when
tokens expire. After the fix, the session will silently refresh. The 401→refresh→retry interceptor
in `auth_interceptor.dart` already has the correct structure; it was just calling the wrong path.

**Decision:** Fix the path unconditionally in Plan-01 Task A. Do NOT add a feature flag or guard.
The test suite must assert the new path via a MockAdapter. The pre-existing interceptor tests
(if any) must continue to pass. The smoke test in `test/app_smoke_test.dart` must still pass
(it doesn't exercise refresh, so no breakage expected).

One implementation detail: `AuthApiPaths.refresh` must be the **single authoritative definition**
of this path. Both `auth_repository.dart` (refreshToken method) and `auth_interceptor.dart`
(if it contains inline path strings) must use the constant. Grep for
`api/v1/users` after Plan-01 to confirm no stale path strings remain.

---

## Gray Area 4 — `fetchPublicTiers()` and PaywallScreen wiring: same phase or separate?

**The tension:** Adding `fetchPublicTiers()` to `auth_repository.dart` is trivial. Wiring it into
`PaywallScreen` touches UI code that may have other issues (subscription state, tier selection
logic). Should we wire the paywall in Phase 114 or just add the method?

**The research finding:** PaywallScreen currently calls the admin tiers endpoint
(`/api/v1/admin/subscription/tiers`) which requires auth. The paywall is shown pre-auth, so
unauthenticated users would get a 401 on the tier fetch — tiers don't load. This is a live bug,
not just an audit gap.

**Decision:** Wire `fetchPublicTiers()` into PaywallScreen in Phase 114, but **only** the fetch-path
swap. Specifically: find where `PaywallScreen` or its controller fetches tiers, replace the
admin endpoint call with `authRepository.fetchPublicTiers()`. Do not change PaywallScreen layout,
tier card display, or subscription purchase flow. Scope is minimal: one call site, one model type
change (if `PublicTier` shape differs from admin tier shape — verify fields match before swapping).

If `PublicTier` fields differ materially from the admin tier DTO, note the discrepancy and wire
to the new method anyway — UI may show partial data, but that is better than 401 on pre-auth view.

---

## Gray Area 5 — `WebAuthnRegisterOptions` model: opaque map or typed fields?

**The tension:** The WebAuthn `PublicKeyCredentialCreationOptions` response contains nested
structures (rp, user, challenge, pubKeyCredParams, authenticatorSelection, etc.). Modeling it
as `Map<String, dynamic>` is a cop-out but may be correct given no Flutter plugin exists to
consume it.

**Decision:** Use the opaque `Map<String, dynamic> options` Freezed field as specified in PLAN.md.

Rationale:
1. The Flutter app cannot consume these options in Phase 114 — no platform channel, no WebAuthn
   plugin decision made. Typing the model would just create dead types with no consumers.
2. The backend may extend the options object; an opaque map is forward-compatible.
3. When a platform-channel implementation is added in a future phase, the options can be parsed
   there from the raw map.

The `fromJson` for `WebAuthnRegisterOptions` should store the entire response body under `options`,
not just a nested key. The backend likely returns the options object directly (not wrapped):
```dart
factory WebAuthnRegisterOptions.fromJson(Map<String, dynamic> json) =>
    WebAuthnRegisterOptions(options: json);
```
Not:
```dart
WebAuthnRegisterOptions(options: json['options'] as Map<String, dynamic>);
```
Verify by checking the swagger schema for `POST /api/v1/users/self/webauthn/register/begin`
response body before implementing.

---

## Summary of Decisions

| # | Decision |
|---|----------|
| 1 | `fetchLandingPage()` stays in `admin_repository.dart`. Add `AuthApiPaths.landingPage` constant only. No cross-feature import. |
| 2 | WebAuthn delete button shows SnackBar only. `deleteWebAuthnCredential()` method added to repo but NOT wired to UI. |
| 3 | Refresh path fix is unconditional and bold. `AuthApiPaths.refresh` is the single source of truth. |
| 4 | Wire `fetchPublicTiers()` into PaywallScreen in Plan-01. Scope: call-site swap only, no UI changes. |
| 5 | `WebAuthnRegisterOptions` uses opaque `Map<String, dynamic> options`. `fromJson` stores entire response body. |
