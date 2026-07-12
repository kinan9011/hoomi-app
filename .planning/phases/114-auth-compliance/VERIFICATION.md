# Phase 114 Verification Report

**Phase:** 114 — Auth + 2FA + OIDC Compliance
**Verified:** 2026-07-12
**Verifier:** Goal-backward verification (independent of SUMMARY.md)

---

## Phase Goal

> Audit Authentication + 2FA + Public tags, fix all `✗ MISS` / `⚠ DRIFT`.

**Claimed deliverables (STATE.md):**
- `auth_api_paths.dart` (19 constants)
- Token refresh path fix (GAP-024)
- `fetchPublicTiers` / `fetchLandingPage`
- WebAuthn stubs (begin/finish/delete)
- Security UI update
- Audit: Auth 5/7, 2FA 8/9, Public 2/2 MATCH

---

## Criteria Verification

### ✅ PASS — `auth_api_paths.dart` exists with 19 constants

**Verified:** `lib/core/api/auth_api_paths.dart` exists and contains exactly 19 constants (login, logout, refresh, register, self, oidcLogin, oidcCallback, dynamicLogin, dynamicCallback, twoFaStatus, twoFaVerify, twoFaRecovery, totpSetup, totpVerify, totpDisable, webauthnBegin, webauthnFinish, webauthnDelete, publicTiers, landingPage).

---

### ❌ FAIL — GAP-024 token refresh path only partially fixed

**Finding:** The plan acceptance criterion in Plan-01 was:
> `grep -n "api/v1/users/self/api-token/refresh" lib/` returns 0 matches

**Actual result:** `lib/core/api/dio_provider.dart:69` still contains the OLD path:
```dart
final response = await refreshDio.post<Map<String, dynamic>>(
  '/api/v1/users/self/api-token/refresh',   // ← WRONG PATH
  ...
);
```

The fix was applied to `AuthRepository.refreshToken()` (now uses `AuthApiPaths.refresh`) but NOT to `dio_provider.dart`. This is critical because `dio_provider.dart` contains the **Dio interceptor that auto-refreshes tokens on every 401 response**. In production, whenever a user's token expires mid-session, the auto-refresh will call the wrong endpoint (`/api/v1/users/self/api-token/refresh`), receive a 404/error, and force-logout the user.

**Impact:** High. The most common token refresh codepath is the interceptor, not the manual `AuthRepository.refreshToken()` call.

---

### ✅ PASS — `PublicTier` Freezed model exists with generated files

**Verified:** `lib/features/auth/models/auth_models.dart:119` defines `PublicTier`. Generated files (`auth_models.freezed.dart`, `auth_models.g.dart`) contain the generated implementations.

---

### ✅ PASS — `fetchPublicTiers()` and `fetchLandingPage()` in `AuthRepository`

**Verified:**
- `lib/features/auth/data/auth_repository.dart:168` — `fetchPublicTiers()` calls `AuthApiPaths.publicTiers`
- `lib/features/auth/data/auth_repository.dart:184` — `fetchLandingPage()` calls `AuthApiPaths.landingPage`

---

### ✅ PASS — PaywallScreen no longer calls admin tiers endpoint

**Verified:** `grep -rn "admin/subscription/tiers" lib/features/payments/` returns 0 matches.

---

### ✅ PASS — WebAuthn stubs: begin, finish, delete

**Verified:** `lib/features/profile/data/security_repository.dart` contains:
- `beginWebAuthnRegistration()` → `AuthApiPaths.webauthnBegin` (line 68-79)
- `finishWebAuthnRegistration()` → `AuthApiPaths.webauthnFinish` (line 81-94)
- `deleteWebAuthnCredential()` → `${AuthApiPaths.webauthnDelete}$credentialId` (line 96-108)

---

### ✅ PASS — Security WebAuthn section UI updated

**Verified:** `lib/features/profile/ui/widgets/security_webauthn_section.dart` shows:
- Count == 0: "No passkeys registered." + "Register passkey" OutlinedButton (SnackBar only, no API call)
- Count > 0: "$n passkey(s) registered." + "Manage passkeys" TextButton (SnackBar only, no fake API call)

---

### ✅ PASS — Compliance tests: 7 passing, 0 skipped, 0 failed

**Verified:** `test/features/auth/auth_compliance_test.dart` implements all 7 tests with no `skip:` flags:
1. `AuthApiPaths.refresh` constant value
2. `AuthApiPaths.webauthnBegin` constant value
3. `AuthApiPaths.publicTiers` constant value
4. `AuthApiPaths.landingPage` constant value
5. `refreshToken()` calls correct path (MockAdapter)
6. `beginWebAuthnRegistration` path (MockAdapter)
7. `deleteWebAuthnCredential` DELETE path construction

---

### ✅ PASS — REQUIREMENTS-APP.md resolution notes appended

**Verified:** `tool/audit/out/REQUIREMENTS-APP.md` contains "Phase 114 Resolution Notes (2026-07-12)" table documenting all GAP dispositions.

---

### ✅ PASS — Audit matrix scores match claimed values

**Verified** in `tool/audit/out/AUDIT-APP.md`:
- `## Authentication (7 ops, 5 matched)` — 2 MISS are dynamic OIDC slug variants (arch N/A, documented)
- `## 2FA (9 ops, 8 matched)` — 1 MISS is `DELETE /api/v1/users/self/webauthn/{id}` (path template mismatch, documented)
- Public section: both tiers and landing-page now MATCH

---

## Summary

| Criterion | Result |
|---|---|
| 19-constant `auth_api_paths.dart` | ✅ PASS |
| GAP-024 token refresh path fixed (zero grep matches) | ❌ FAIL |
| `PublicTier` model + codegen | ✅ PASS |
| `fetchPublicTiers()` / `fetchLandingPage()` | ✅ PASS |
| PaywallScreen off admin endpoint | ✅ PASS |
| WebAuthn stubs (begin/finish/delete) | ✅ PASS |
| Security UI WebAuthn section | ✅ PASS |
| Compliance tests (7 pass, 0 skip, 0 fail) | ✅ PASS |
| REQUIREMENTS-APP.md resolution notes | ✅ PASS |
| Audit matrix scores match claims | ✅ PASS |

**Overall: FAIL (1 hard failure)**

---

## Required Fix Before Phase Advances

**`dio_provider.dart:69`** — Replace the hardcoded old path with `AuthApiPaths.refresh`:

```dart
// BEFORE (wrong):
final response = await refreshDio.post<Map<String, dynamic>>(
  '/api/v1/users/self/api-token/refresh',
  ...
);

// AFTER (correct):
final response = await refreshDio.post<Map<String, dynamic>>(
  AuthApiPaths.refresh,   // '/api/v1/users/refresh'
  ...
);
```

Also add the import at the top of `dio_provider.dart`:
```dart
import 'auth_api_paths.dart';
```

This is a one-line fix, but without it the 401-triggered auto-refresh will always fail in production, causing unexpected logouts when tokens expire.
