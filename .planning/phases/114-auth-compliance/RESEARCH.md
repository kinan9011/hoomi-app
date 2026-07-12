# Phase 114 Research — Auth + 2FA + OIDC Compliance

**Phase:** 114 — Auth + 2FA + OIDC compliance
**Tags:** Authentication, 2FA, Public
**Researched:** 2026-07-12
**Consumed by:** Planner (gsd-plan-phase 114)

---

## 1. Scope: What the Audit Says

From `tool/audit/out/REQUIREMENTS-APP.md` [VERIFIED: codebase read]:

| GAP | Method | Path | Tag |
|-----|--------|------|-----|
| GAP-001 | GET | `/api/v1/users/self/2fa/status` | 2FA |
| GAP-002 | POST | `/api/v1/users/self/totp/setup` | 2FA |
| GAP-003 | POST | `/api/v1/users/self/webauthn/register/begin` | 2FA |
| GAP-004 | POST | `/api/v1/users/self/webauthn/register/finish` | 2FA |
| GAP-005 | DELETE | `/api/v1/users/self/webauthn/{id}` | 2FA |
| GAP-020 | GET | `/api/v1/users/login/oidc` | Authentication |
| GAP-021 | GET | `/api/v1/users/login/oidc/callback` | Authentication |
| GAP-022 | GET | `/api/v1/users/login/{slug}` | Authentication |
| GAP-023 | GET | `/api/v1/users/login/{slug}/callback` | Authentication |
| GAP-024 | POST | `/api/v1/users/refresh` | Authentication |
| *(no GAP#)* | GET | `/api/v1/landing-page` | Public |
| *(no GAP#)* | GET | `/api/v1/tiers` | Public |

**Total nominal gaps: 12 ops** — but the real count is lower after false positive analysis below.

---

## 2. Audit False Positives (GAP-001, GAP-002)

**Confidence: HIGH** [VERIFIED: codebase read — `lib/features/profile/data/security_repository.dart`]

The audit tool regex `_dio\.(get|post|put|patch|delete)<[^>]*>\s*\(` **fails to match** Dio calls where the type argument itself contains `>`, e.g. `_dio.get<Map<String, dynamic>>(...)`. The single-line regex stops at the first `>` inside `Map<String, dynamic>` and never reaches the path string. The multi-line fallback only fires when the path is on the next line.

These methods are **already fully implemented** in `security_repository.dart`:

- `fetch2FAStatus()` — calls `GET /api/v1/users/self/2fa/status` (line 21)
- `setupTotp()` — calls `POST /api/v1/users/self/totp/setup` (line 28)

Both have corresponding Freezed models (`TwoFactorStatus`, `TotpSetupResponse`) and the controller (`security_controller.dart`) already calls both via `SecurityController.load()` / `setupTotp()`. The UI (`security_totp_section.dart`) is fully functional.

**Action for planner:** Mark GAP-001 and GAP-002 as **false positives** (N/A). Do NOT re-implement. Do add path constants in an `auth_api_paths.dart` file so the audit tool's Strategy 1 (path constants) can catch them in future runs.

---

## 3. OIDC Initiation Endpoints (GAP-020..023) — Architectural N/A

**Confidence: HIGH** [VERIFIED: codebase read — `lib/features/auth/data/auth_repository.dart:96-127`]

`GET /api/v1/users/login/oidc`, `GET /api/v1/users/login/oidc/callback`, `GET /api/v1/users/login/{slug}`, `GET /api/v1/users/login/{slug}/callback` are **server-side browser redirect flows**. Flutter never calls these endpoints with Dio. The flow is:

1. Flutter calls `GET /api/v1/auth/providers` (INVENTED per audit — actually a real Flutter-to-backend call)
   → returns list of `OidcProvider` each with a `redirect_url`
2. Flutter opens the `redirect_url` in the system browser via `url_launcher`
3. The browser navigates through OIDC provider → backend callback → redirects to the app via deep link / universal link
4. Flutter intercepts the deep link carrying the token

The OIDC callback endpoints (GAP-021, GAP-023) run **entirely in the browser/server** — Flutter has nothing to call.

**Action for planner:** Mark GAP-020..023 as **architectural N/A** (browser-redirect, not Dio calls). Add path constants for documentation parity. The remaining gap is ensuring the deep link handler (for the post-OIDC token delivery) is wired — inspect `app_router.dart` for `/login/callback` or similar.

---

## 4. Token Refresh Path Drift (GAP-024) — REAL FIX NEEDED

**Confidence: HIGH** [VERIFIED: codebase read]

The audit flags `POST /api/v1/users/refresh` as MISS (GAP-024). Flutter currently calls:

```dart
// auth_repository.dart:86
Future<TokenResponse> refreshToken(...) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>('/api/v1/users/self/api-token/refresh', ...),
  );
```

The path `/api/v1/users/self/api-token/refresh` does **not exist** in the swagger spec and appears in the INVENTED list. The backend expects `POST /api/v1/users/refresh`. This is a **path drift** — token refresh calls are currently hitting a non-existent endpoint.

**Risk:** The app may silently fail on token refresh (interceptor likely catching errors and falling back to re-login). **This should be fixed in the foundational plan-00.**

**Action for planner:** Fix `AuthRepository.refreshToken()` path from `/api/v1/users/self/api-token/refresh` to `/api/v1/users/refresh`. Update/add path constant. Add a test asserting the correct path.

---

## 5. Public Endpoints — Simple Data Layer Additions

**Confidence: HIGH** [VERIFIED: audit matrix]

Two Public-tag endpoints have no Flutter implementation:

| Endpoint | Purpose | Likely consumer |
|----------|---------|----------------|
| `GET /api/v1/landing-page` | Returns landing page content | Pre-auth landing / admin edit screen |
| `GET /api/v1/tiers` | Public subscription tiers (no auth) | Paywall screen before login |

`GET /api/v1/landing-page` — the admin write endpoint `PUT /api/v1/admin/landing-page` is already implemented. The read endpoint is the unauthenticated counterpart used to display the landing page to anonymous users. The Flutter app has `LandingPageContent` model (used in admin).

`GET /api/v1/tiers` — distinct from the admin-only `GET /api/v1/admin/subscription/tiers`. This is the public, unauthenticated endpoint returning available tiers. `PaywallScreen` currently calls `GET /api/v1/admin/subscription/tiers` (behind auth) which is wrong for pre-auth tier display.

**Action for planner:** Add repository methods in `auth_repository.dart` (or a new `public_repository.dart`) for both endpoints. Wire `GET /api/v1/tiers` into the paywall screen tier fetch. Wire `GET /api/v1/landing-page` into the pre-auth flow.

---

## 6. WebAuthn Registration (GAP-003..005) — Complex, Requires Platform API

**Confidence: HIGH** [VERIFIED: codebase read]

Current state [VERIFIED]:
- `WebAuthnCredential` Freezed model exists: `lib/features/profile/models/security_models.dart:52`
- `TwoFactorStatus.webauthnCount` field already shows credential count in UI
- `security_webauthn_section.dart` has "Register Passkey" button that shows `SnackBar('Coming soon')`
- No WebAuthn repository methods exist in `security_repository.dart`

WebAuthn registration is a **two-step protocol** [ASSUMED — standard WebAuthn spec]:
1. `POST /api/v1/users/self/webauthn/register/begin` → server returns credential creation options (CBOR/JSON)
2. Platform API creates the credential (OS-level, biometric/hardware key)
3. `POST /api/v1/users/self/webauthn/register/finish` → client sends attestation response

On mobile, step 2 requires platform authenticator APIs:
- Android: Credential Manager API (`androidx.credentials.CreatePublicKeyCredentialRequest`) [ASSUMED]
- iOS: `ASAuthorizationPlatformPublicKeyCredentialProvider` [ASSUMED]

**Flutter package options** [ASSUMED — not verified via official docs]:
- No widely-adopted, well-maintained Flutter WebAuthn package exists as of training cutoff
- Platform channel code would need to be written, or the `corbado_passkeys` / `passage_flutter` packages evaluated

**Delete credential** (`DELETE /api/v1/users/self/webauthn/{id}`) is simple — just needs a list of credentials (which requires a GET endpoint not in the spec) and a delete method. Without a GET-list endpoint, delete can only be triggered if the credential `id` is already known from a previous context.

**Recommendation for planner:** Given implementation complexity, treat WebAuthn as a **deferred** or **partial** deliverable in Phase 114:
- Add repository stubs for begin/finish/delete
- Expand the UI to show a list (even if empty, explaining passkey count) and a "Register" button that shows a toast "Passkey registration requires device biometrics — coming in next release"
- Full passkey flow is a platform-channel engineering effort worth its own phase

---

## 7. Existing Code Inventory (Auth Domain)

**Confidence: HIGH** [VERIFIED: codebase read]

| File | Contents |
|------|----------|
| `lib/features/auth/data/auth_repository.dart` | login, register, logout, verifyTwoFactor, refreshToken (wrong path), forgotPassword, fetchOidcProviders, submitUnblockRequest, fetchUnblockRequest |
| `lib/features/auth/models/auth_models.dart` | LoginRequest, RegisterRequest, TokenResponse, AuthUser, OidcProvider, UnblockRequest |
| `lib/features/profile/data/security_repository.dart` | fetch2FAStatus, setupTotp, verifyTotp, disableTotp, regenerateRecoveryCodes, fetchAuthLinks, deleteAuthLink, initiateAuthLink, deleteSelf |
| `lib/features/profile/models/security_models.dart` | TotpSetupResponse, TwoFactorStatus, AuthLink, WebAuthnCredential |
| `lib/features/profile/data/security_controller.dart` | SecurityController (load, setupTotp, verifyTotp, disableTotp, regenerateRecoveryCodes, deleteAuthLink, initiateAuthLink, deleteAccount) |
| `lib/features/profile/ui/widgets/security_totp_section.dart` | Full TOTP setup/verify/disable UI — COMPLETE |
| `lib/features/profile/ui/widgets/security_webauthn_section.dart` | Shows count, "Coming soon" for registration |

**No `auth_api_paths.dart` file exists** — all auth paths are inline strings in repositories.

---

## 8. Path Constants Gap

**Confidence: HIGH** [VERIFIED: Glob search]

The project has path constant files for:
- `expenses_api_paths.dart`
- `printing_api_paths.dart`
- `utilities_api_paths.dart`
- `subscription_tracker_api_paths.dart`
- `pantry_api_paths.dart`

But **no `auth_api_paths.dart`** exists. Auth and 2FA paths are all inline strings scattered across `auth_repository.dart` and `security_repository.dart`. Creating this file will:
1. Fix audit false positives (Strategy 1 extraction will find them)
2. Make future audits accurate for this domain
3. Consolidate the path drift fix for token refresh

**Action for planner:** Plan-00 should create `lib/core/api/auth_api_paths.dart` with constants for all Auth + 2FA + Public paths.

---

## 9. Summary for Planner

| Item | Real Gap? | Effort | Recommendation |
|------|-----------|--------|----------------|
| GAP-001: 2FA status | ❌ Audit false positive | Trivial | Add path constant only |
| GAP-002: TOTP setup | ❌ Audit false positive | Trivial | Add path constant only |
| GAP-003: WebAuthn begin | ✅ Real | High | Stub + deferred full impl |
| GAP-004: WebAuthn finish | ✅ Real | High | Stub + deferred full impl |
| GAP-005: WebAuthn delete | ✅ Real | Low | Add repo method |
| GAP-020..023: OIDC redirect | ❌ Architectural N/A | Trivial | Add path constants only |
| GAP-024: Token refresh path | ✅ Real (path drift) | Low | Fix path in auth_repository |
| Public: `/tiers` | ✅ Real | Low | Add repo method + wire paywall |
| Public: `/landing-page` | ✅ Real | Low | Add repo method |

**Net real work: 1 critical path fix, 4 simple repo methods, 1 deferred WebAuthn full flow, 1 new path constants file, 1 audit matrix update.**

---

## 10. Recommended Plan Structure (for Planner)

- **Plan-00** (TDD RED): Create `lib/core/api/auth_api_paths.dart` with all path constants for Auth + 2FA + Public tags. Write failing tests for token refresh path correctness and public endpoints.
- **Plan-01** (Path fix + Public): Fix token refresh path in `auth_repository.dart`. Add `fetchLandingPage()` and `fetchPublicTiers()` repository methods. Wire `PaywallScreen` to use `/api/v1/tiers` instead of admin tiers endpoint.
- **Plan-02** (WebAuthn stub): Add `beginWebAuthnRegistration()`, `finishWebAuthnRegistration()`, `deleteWebAuthnCredential()` to `security_repository.dart` with proper request/response Freezed models. Expand `security_webauthn_section.dart` to show credential list (count + timestamps) from `TwoFactorStatus.webauthnCount`.
- **Plan-03** (Ship gate): Update parity matrix to mark GAP-001/002 as false positives, add path constants file, `flutter analyze`, widget smoke tests.

---

## 11. Key Pitfalls

1. **Token refresh path fix is breaking**: Any interceptor or controller that calls `refreshToken()` will change behavior. Verify `auth_interceptor.dart` uses this method and test that 401 → refresh → retry still works.

2. **WebAuthn requires native integration**: Do not promise a working passkey flow in Phase 114 without a Flutter package decision. The backend begin/finish endpoints use standard WebAuthn CBOR payloads that are platform-specific to encode.

3. **`GET /api/v1/tiers` vs `/api/v1/admin/subscription/tiers`**: They return the same tier list but the admin version requires auth. The paywall screen is shown pre-auth so it must call the public version.

4. **Audit matrix update**: The tool needs re-running after adding `auth_api_paths.dart` to confirm false positive resolution. The `walk_flutter.dart` Strategy 1 regex handles simple string constants correctly.
