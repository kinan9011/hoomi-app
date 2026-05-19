# Phase 22: Profile — Security and Account Management - Research

**Researched:** 2026-05-16
**Domain:** Flutter security UX, TOTP 2FA, WebAuthn (placeholder), OIDC auth links, account deletion
**Confidence:** HIGH

## Summary

Phase 22 extends the existing profile feature with a `/profile/security` GoRoute child that houses four sections: TOTP 2FA (setup/disable flow), WebAuthn credentials (list + delete; registration is a placeholder), OIDC linked accounts (list + unlink + add-link), and a Danger Zone (delete account with typed email confirmation).

All seven backend endpoints already exist and return well-typed shapes verified from Go source. There is no GET endpoint for WebAuthn credentials — the `TwoFactorStatus` response includes only `webauthnCount`. A list-credential endpoint is absent; the section will display the count + a placeholder list row for Phase 29. The `Results[T]` wrapper (Go `{"items": [...]}`) is how auth-links are wrapped — Flutter must decode `response.data['items']` or use a small model wrapper.

The TOTP setup flow is a two-step backend interaction: `POST /users/self/totp/setup` returns `{secret, qrCodeURI}` → display QR with `qr_flutter`'s `QrImageView` → user enters 6-digit pin with `pinput` → `POST /users/self/totp/verify` with `{code}` returns `{recoveryCodes: [...]}`. Recovery codes are shown in an `AlertDialog` immediately after, before returning to the screen.

**Primary recommendation:** Model `SecurityController` as a `StateNotifier<SecurityState>` that loads status once on open (like `AnalyticsController`), and implement `SecurityRepository` with the `_guard()` Dio pattern from `SettingsRepository`. The TOTP multi-step lives entirely in local UI state — no additional routes needed.

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- SecurityScreen lives at sub-route `/profile/security` as a GoRoute child of `/profile`
- TOTP setup is multi-step within SecurityScreen: status card → QR display → pin verify → enabled state
- WebAuthn section shown on all platforms; display "not available on this device" message if platform_authenticator fails
- OIDC linked accounts: list current links with unlink button + add-link button (POST /users/self/auth-links/{slug})
- Danger zone section at bottom of SecurityScreen
- User types their email address to confirm deletion (prevents accidental taps)
- Post-delete: clear tokens + navigate to login screen
- Controller calls DELETE /users/self → on 200/204 sign out
- Single `SecurityController` (NotifierProvider) with combined 2FA + WebAuthn + AuthLinks state
- Use `qr_flutter` (already in pubspec) to render TOTP provisioning URI as a scannable QR code
- Recovery codes shown in AlertDialog after regeneration with copy-all + per-code copy; dismiss returns to SecurityScreen
- 2FA status fetched once on screen open; pull-to-refresh for manual refresh
- Error display: reuse banner widget pattern (same as AuthErrorBanner) for section-level errors
- Delete confirmation: AlertDialog with email TextField → loading spinner inside dialog → close on success → sign out
- TOTP pin input: reuse `pinput` widget (consistent with TwoFactorScreen login flow)
- Localization: 30-35 new ARB keys in English and Arabic
- Models structure: TotpSetupResponse, TwoFactorStatus, AuthLink, WebAuthnCredential — use freezed + json_serializable
- SecurityRepository pattern: hand-crafted Dio repository in `lib/features/profile/data/`
- Section ordering in SecurityScreen: Two-Factor Authentication → WebAuthn Keys → Linked Accounts → Danger Zone
- Phase does not implement WebAuthn platform authenticator native calls — show "coming soon" placeholder for the registration flow but fully implement list + delete of existing credentials

### Claude's Discretion
- Models structure: TotpSetupResponse, TwoFactorStatus, AuthLink, WebAuthnCredential — use freezed + json_serializable
- SecurityRepository pattern: hand-crafted Dio repository in `lib/features/profile/data/`
- Section ordering in SecurityScreen: Two-Factor Authentication → WebAuthn Keys → Linked Accounts → Danger Zone
- Phase does not implement WebAuthn platform authenticator native calls — show "coming soon" placeholder for the registration flow but fully implement list + delete of existing credentials

### Deferred Ideas (OUT OF SCOPE)
- Native WebAuthn registration via platform_authenticator — show placeholder in Phase 22, implement in Phase 29
- Group-level 2FA enforcement (PUT /groups/settings/require-2fa) — belongs in Phase 23
</user_constraints>

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| TOTP setup QR display | Frontend (Widget) | — | `qr_flutter` renders `qrCodeURI` locally |
| TOTP multi-step state | Frontend (SecurityController) | — | UI-only step machine, no route changes |
| 2FA enable/disable | API / Backend | Frontend (controller action) | POST/DELETE on backend; controller triggers |
| Recovery code display | Frontend (AlertDialog) | — | Show in-memory codes returned by API |
| WebAuthn credential list | API / Backend | Frontend (SecurityState) | GET credentials list (via status count only — see Pitfall 2) |
| WebAuthn credential delete | API / Backend | Frontend (controller action) | DELETE /users/self/webauthn/{id} |
| OIDC auth links list | API / Backend | Frontend (SecurityState) | GET /users/self/auth-links → Results wrapper |
| OIDC link initiation | API / Backend | — | POST /users/self/auth-links/{slug} → 302 redirect (browser-only pattern) |
| Account deletion | API / Backend | Frontend (AuthController.logout) | DELETE /users/self → controller calls existing logout |
| Route `/profile/security` | Frontend (GoRouter) | — | Child of `/profile` StatefulShellBranch |

---

## Standard Stack

### Core (already in pubspec)

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| qr_flutter | ^4.1.0 | Render TOTP provisioning URI as QR | Already used in scanner + reports |
| pinput | ^6.0.2 | 6-digit TOTP pin input | Already used in TwoFactorScreen login |
| freezed_annotation | (project standard) | Immutable models | All models in project use this |
| json_serializable | (project standard) | JSON deserialization | All models in project use this |
| riverpod / flutter_riverpod | (project standard) | State management | All controllers use StateNotifier |
| go_router | (project standard) | Sub-route `/profile/security` | All routing uses GoRouter |
| dio | (project standard) | HTTP client for SecurityRepository | All repositories use Dio |

### No New Dependencies Required

All packages needed are already in `pubspec.yaml`. [VERIFIED: pubspec.yaml line 40 (qr_flutter ^4.1.0), line 49 (pinput ^6.0.2)]

---

## Architecture Patterns

### Recommended Project Structure (new files only)

```
lib/features/profile/
├── data/
│   ├── profile_controller.dart       # (exists — no change)
│   ├── security_controller.dart      # NEW — SecurityController + SecurityState
│   └── security_repository.dart      # NEW — Dio repository for all security endpoints
├── models/
│   ├── profile_models.dart           # (exists — no change)
│   └── security_models.dart          # NEW — TotpSetupResponse, TwoFactorStatus, AuthLink, WebAuthnCredential
├── ui/
│   ├── profile_screen.dart           # MODIFY — add Security menu ListTile
│   ├── security_screen.dart          # NEW — SecurityScreen ConsumerStatefulWidget
│   └── widgets/
│       ├── security_totp_section.dart    # NEW — TOTP card with multi-step UI
│       ├── security_webauthn_section.dart # NEW — WebAuthn key list/placeholder
│       ├── security_auth_links_section.dart # NEW — OIDC linked accounts
│       └── security_danger_zone.dart     # NEW — delete account danger section
```

### Pattern 1: SecurityState + SecurityController (AnalyticsController-style)

**What:** Plain Dart state class + `StateNotifier` with `copyWith`. Load all data in parallel on init. Per-section error isolation.
**When to use:** When screen has multiple independent data sections that can fail independently.

```dart
// Source: lib/features/analytics/data/analytics_controller.dart (project pattern)
class SecurityState {
  const SecurityState({
    required this.status,          // AsyncValue<TwoFactorStatus>
    required this.authLinks,       // AsyncValue<List<AuthLink>>
    required this.totpStep,        // TotpStep enum
    this.pendingSetup,             // TotpSetupResponse? (in-progress setup)
    this.recoveryCodes,            // List<String>? (shown post-verify)
    this.isDeleting = false,
    this.sectionError,             // String? — section-level banner error
  });

  SecurityState copyWith({...}) => SecurityState(...);
}

enum TotpStep { idle, setup, verify, enabled }

final securityControllerProvider =
    StateNotifierProvider<SecurityController, SecurityState>((ref) {
  return SecurityController(
    repository: ref.read(securityRepositoryProvider),
    authController: ref.read(authControllerProvider.notifier),
  )..load();
});
```

### Pattern 2: SecurityRepository with _guard()

**What:** Hand-crafted Dio repo following SettingsRepository pattern. The `_guard()` method maps `DioException` to typed app exceptions.

```dart
// Source: lib/features/settings/data/settings_repository.dart (project pattern)
class SecurityRepository {
  const SecurityRepository(this._dio);
  final Dio _dio;

  Future<TwoFactorStatus> fetch2FAStatus() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/users/self/2fa/status'),
    );
    return TwoFactorStatus.fromJson(r.data ?? const {});
  }

  Future<TotpSetupResponse> setupTotp() async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>('/api/v1/users/self/totp/setup'),
    );
    return TotpSetupResponse.fromJson(r.data ?? const {});
  }

  Future<List<String>> verifyTotp(String code) async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/users/self/totp/verify',
        data: {'code': code},
      ),
    );
    return (r.data?['recoveryCodes'] as List? ?? []).cast<String>();
  }

  Future<void> disableTotp() async {
    await _guard(() => _dio.delete<void>('/api/v1/users/self/totp'));
  }

  Future<List<String>> regenerateRecoveryCodes() async {
    final r = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        '/api/v1/users/self/2fa/recovery-codes/regenerate',
      ),
    );
    return (r.data?['codes'] as List? ?? []).cast<String>();
  }

  Future<List<AuthLink>> fetchAuthLinks() async {
    final r = await _guard(
      () => _dio.get<Map<String, dynamic>>('/api/v1/users/self/auth-links'),
    );
    // Backend returns Results<AuthLinkOut> = {"items": [...]}
    final items = r.data?['items'] as List? ?? [];
    return items
        .map((e) => AuthLink.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> deleteAuthLink(String id) async {
    await _guard(
      () => _dio.delete<void>('/api/v1/users/self/auth-links/$id'),
    );
  }

  Future<void> deleteSelf() async {
    await _guard(() => _dio.delete<void>('/api/v1/users/self'));
  }

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() fn) async {
    try {
      return await fn();
    } on DioException catch (de) {
      final inner = de.error;
      if (inner is Exception) throw inner;
      throw ApiErrorMapper.map(de);
    }
  }
}
```

### Pattern 3: TOTP Multi-Step in Widget State

**What:** Multi-step TOTP setup (status → QR display → pin entry → done) lives entirely in `SecurityController`'s `TotpStep` field. The section widget switches view based on `state.totpStep` — no route navigation needed.

```dart
// Source: TwoFactorScreen pattern from lib/features/auth/ui/two_factor_screen.dart
// QrImageView usage from lib/features/reports/ui/widgets/label_sheet_card.dart
Pinput(
  controller: _totpCodeController,
  length: 6,
  onCompleted: (code) => _verifyTotp(code),
)

QrImageView(
  data: state.pendingSetup!.qrCodeURI,
  version: QrVersions.auto,
  size: 200.0,
)
```

### Pattern 4: Results Wrapper Decoding

**What:** Auth links endpoint wraps the list in `{"items": [...]}` (Go `Results[T]`). Other endpoints return direct JSON objects or `{"codes": [...]}`, `{"recoveryCodes": [...]}`.

```dart
// Pattern from existing backend contract inspection [VERIFIED: backend/app/api/routes.go]
// Auth links: response.data['items'] as List
// Recovery codes regenerate: response.data['codes'] as List
// TOTP verify: response.data['recoveryCodes'] as List
// 2FA status: direct object → TwoFactorStatus.fromJson(response.data)
// TOTP setup: direct object → TotpSetupResponse.fromJson(response.data)
```

### Pattern 5: Post-Delete Sign-Out

**What:** After `DELETE /users/self` returns 204, call `authController.logout()` which clears tokens and sets state to `unauthenticated`. GoRouter redirect fires automatically, sending user to login screen.

```dart
// Source: lib/features/auth/auth_controller.dart — logout() method
Future<void> deleteAccount() async {
  state = state.copyWith(isDeleting: true);
  try {
    await _repository.deleteSelf();
    // authController.logout() clears token store + sets state = unauthenticated
    // GoRouter redirect handles navigation automatically
    await _authController.logout();
  } catch (e) {
    state = state.copyWith(isDeleting: false, sectionError: e.toString());
  }
}
```

### Pattern 6: GoRoute Child Under `/profile`

**What:** `/profile/security` must be added as a GoRoute child under the existing `/profile` StatefulShellBranch. The `_isProtectedPath` function needs updating and `_protectedPaths` needs the new constant.

```dart
// Source: lib/core/routing/app_router.dart — existing /profile GoRoute (line 277-281)
// Currently: GoRoute(path: AppRoutes.profile, builder: ...)
// Needs: routes: [ GoRoute(path: 'security', builder: ... SecurityScreen()) ]

// AppRoutes additions:
static const profileSecurity = '/profile/security';

// _protectedPaths addition:
AppRoutes.profileSecurity,

// _isProtectedPath update — add:
path.startsWith('${AppRoutes.profile}/');
```

### Anti-Patterns to Avoid

- **Polling for TOTP state:** Do not poll GET /users/self/2fa/status during setup — state is managed locally by `TotpStep` enum. Refresh only on pull-to-refresh or after a mutation completes.
- **Separate routes for TOTP steps:** Multi-step lives in SecurityController state, not GoRouter routes. No `context.push` during TOTP flow.
- **Parsing TOTP verify response as a full status:** `/users/self/totp/verify` returns `{"recoveryCodes": [...]}`, not a `TwoFactorStatus`. Fetch fresh status separately after.
- **Deleting WebAuthn via the not-implemented endpoint:** Backend `HandleWebAuthnCredentialDelete` returns 501. Show placeholder — do not wire a working delete action for Phase 22.
- **Using OIDC initiate link on mobile:** `POST /users/self/auth-links/{slug}` returns a 302 redirect for browser OAuth flow. On mobile, this is not a standard pattern. Phase 22 should display the add-link option but note it requires a browser redirect; use `url_launcher` to open the redirect URL. Mark this as a best-effort feature.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| QR code rendering | Custom canvas QR | `qr_flutter` QrImageView | Already in pubspec; handles all QR versions |
| 6-digit PIN input | Row of TextFields | `pinput` Pinput widget | Already used in TwoFactorScreen; consistent UX |
| Token clearing on delete | Custom token store wipe | `authController.logout()` | Handles token store + state transition in one call |
| Error mapping | Switch on status codes | `ApiErrorMapper.map(de)` | Project-standard; handles all status codes |
| State notification for GoRouter redirect | Manual navigator | GoRouter refresh via `authControllerProvider` | Router already listens to auth state changes |

---

## Common Pitfalls

### Pitfall 1: TOTP Verify Returns `recoveryCodes`, Not a Status Object
**What goes wrong:** Developer calls `TwoFactorStatus.fromJson()` on the verify response body, getting null/zero values.
**Why it happens:** `POST /users/self/totp/verify` returns `{"recoveryCodes": ["...", ...]}`, not a status object. [VERIFIED: backend v1_ctrl_2fa.go — VerifyTOTPSetup returns codes]
**How to avoid:** Parse as `List<String>` via `r.data?['recoveryCodes'] as List`. Refresh 2FA status separately after success.
**Warning signs:** `totpEnabled` is false after successful verify.

### Pitfall 2: No GET Endpoint for WebAuthn Credential List
**What goes wrong:** Plan includes `GET /users/self/webauthn/credentials` which does not exist.
**Why it happens:** Backend only has register/begin, register/finish, and delete (all returning 501). The `GET /users/self/2fa/status` returns `webauthnCount` only — no list of credentials. [VERIFIED: backend/app/api/routes.go lines 87-89]
**How to avoid:** WebAuthn section shows count from `TwoFactorStatus.webauthnCount`. List is empty (placeholder) — do not call a missing GET endpoint. Delete is also 501 — show "coming soon" for delete too.
**Warning signs:** 404 or runtime error when fetching WebAuthn list.

### Pitfall 3: Auth Links Wrapped in `{"items": [...]}`
**What goes wrong:** `AuthLink.fromJson(response.data)` fails because the top-level key is `items`.
**Why it happens:** `HandleAuthLinksGetAll` calls `WrapResults(links)` → returns `Results[AuthLinkOut]` = `{"items": [...]}`. [VERIFIED: backend v1_ctrl_auth_links.go line 33, controller.go Results struct]
**How to avoid:** Parse as `(r.data?['items'] as List).map((e) => AuthLink.fromJson(e))`.
**Warning signs:** AuthLink parsing returns empty list or throws cast exception.

### Pitfall 4: Recovery Codes Regenerate Returns `codes`, Not `recoveryCodes`
**What goes wrong:** Same parsing code used for both verify and regenerate produces empty lists.
**Why it happens:** `HandleRecoveryCodesRegenerate` returns `{"codes": [...]}` (key is `codes`), while `HandleTOTPVerify` returns `{"recoveryCodes": [...]}`. [VERIFIED: backend v1_ctrl_2fa.go]
**How to avoid:** Use `r.data?['codes']` for regenerate, `r.data?['recoveryCodes']` for verify. Different keys.
**Warning signs:** Recovery codes dialog shows empty list after regeneration.

### Pitfall 5: `/profile/security` Not in `_protectedPaths` or `_isProtectedPath`
**What goes wrong:** Unauthenticated users can access `/profile/security` without redirect.
**Why it happens:** The `_protectedPaths` set and `_isProtectedPath` function in `app_router.dart` must be manually updated. GoRouter does not auto-protect child routes.
**How to avoid:** Add `AppRoutes.profileSecurity` to `_protectedPaths`. Also update `_isProtectedPath` to include `path.startsWith('${AppRoutes.profile}/')`.
**Warning signs:** Direct URL navigation to `/profile/security` works without auth.

### Pitfall 6: OIDC Add-Link on Mobile Returns 302 Redirect
**What goes wrong:** `POST /users/self/auth-links/{slug}` causes Dio to follow the redirect, which fails on mobile because it tries to follow an OAuth provider redirect URL in-process.
**Why it happens:** The endpoint is designed for browser-based OAuth flows. [VERIFIED: backend v1_ctrl_auth_links.go — HandleAuthLinkInitiate calls provider.InitiateFlow which issues a 302]
**How to avoid:** Use `followRedirects: false` in Dio options, capture the redirect URL from the response `Location` header, and open it with `url_launcher`. Or show a "link account" button that navigates to the web app URL. This is partially supported — mark as best-effort.
**Warning signs:** Dio throws `RedirectException` or browser opens the OAuth URL unexpectedly.

### Pitfall 7: Delete Account Without Calling `logout()` First
**What goes wrong:** After `DELETE /users/self`, tokens remain in secure storage and GoRouter does not redirect.
**Why it happens:** The router only responds to `authControllerProvider` state changes. If the controller is not updated, the redirect does not fire.
**How to avoid:** After 204 from `deleteSelf()`, call `authController.logout()` — this clears the token store AND sets state to `unauthenticated`, triggering the GoRouter redirect automatically.
**Warning signs:** App stays on `/profile/security` after successful account deletion.

---

## Backend API Contract (Verified)

| Endpoint | Method | Request Body | Response Shape | Status |
|----------|--------|-------------|----------------|--------|
| `/api/v1/users/self/2fa/status` | GET | — | `{totpEnabled, webauthnCount, recoveryCodesRemaining}` | Implemented |
| `/api/v1/users/self/totp/setup` | POST | — | `{secret, qrCodeURI}` | Implemented |
| `/api/v1/users/self/totp/verify` | POST | `{code}` | `{recoveryCodes: [...]}` | Implemented |
| `/api/v1/users/self/totp` | DELETE | — | 204 | Implemented |
| `/api/v1/users/self/2fa/recovery-codes/regenerate` | POST | — | `{codes: [...]}` | Implemented |
| `/api/v1/users/self/auth-links` | GET | — | `{items: [...AuthLinkOut]}` | Implemented |
| `/api/v1/users/self/auth-links/{id}` | DELETE | — | 204 | Implemented |
| `/api/v1/users/self/auth-links/{slug}` | POST | — | 302 redirect | Implemented (browser only) |
| `/api/v1/users/self/webauthn/register/begin` | POST | — | 501 Not Implemented | Stub |
| `/api/v1/users/self/webauthn/register/finish` | POST | — | 501 Not Implemented | Stub |
| `/api/v1/users/self/webauthn/{id}` | DELETE | — | 501 Not Implemented | Stub |
| `/api/v1/users/self` | DELETE | — | 204 | Implemented |

[VERIFIED: backend/app/api/routes.go lines 71-91, 191-193; v1_ctrl_2fa.go; v1_ctrl_auth_links.go; v1_ctrl_user.go]

---

## Models Contract

### `TotpSetupResponse`
```dart
@freezed
class TotpSetupResponse with _$TotpSetupResponse {
  const factory TotpSetupResponse({
    required String secret,
    required String qrCodeURI,
  }) = _TotpSetupResponse;
  factory TotpSetupResponse.fromJson(Map<String, dynamic> json) => ...;
}
```
[VERIFIED: backend services/service_2fa.go TOTPSetupResult struct: `secret`, `qrCodeURI`]

### `TwoFactorStatus`
```dart
@freezed
class TwoFactorStatus with _$TwoFactorStatus {
  const factory TwoFactorStatus({
    required bool totpEnabled,
    required int webauthnCount,
    required int recoveryCodesRemaining,
  }) = _TwoFactorStatus;
  factory TwoFactorStatus.fromJson(Map<String, dynamic> json) => ...;
}
```
[VERIFIED: backend services/service_2fa.go TwoFactorStatus struct: `totpEnabled`, `webauthnCount`, `recoveryCodesRemaining`]

### `AuthLink`
```dart
@freezed
class AuthLink with _$AuthLink {
  const factory AuthLink({
    required String id,
    required String userId,
    required String providerSlug,
    required String providerEmail,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _AuthLink;
  factory AuthLink.fromJson(Map<String, dynamic> json) => ...;
}
```
[VERIFIED: backend data/repo/repo_auth_links.go AuthLinkOut struct — `providerSubject` has `json:"-"` so excluded]

### `WebAuthnCredential`
```dart
@freezed
class WebAuthnCredential with _$WebAuthnCredential {
  const factory WebAuthnCredential({
    required String id,
    required String attestationType,
    required int signCount,
    required String name,
    DateTime? lastUsedAt,
    required DateTime createdAt,
  }) = _WebAuthnCredential;
  factory WebAuthnCredential.fromJson(Map<String, dynamic> json) => ...;
}
```
[VERIFIED: backend data/repo/repo_webauthn.go WebAuthnCredentialOut struct — binary fields (`credentialID`, `publicKey`, `AAGUID`) have `json:"-"` so excluded]

**Note:** `WebAuthnCredential` model can be defined but will not be used in Phase 22 because there is no GET list endpoint. The model is ready for Phase 29.

---

## Code Examples

### QrImageView Usage (existing pattern)
```dart
// Source: lib/features/reports/ui/widgets/label_sheet_card.dart line 304
QrImageView(
  data: state.pendingSetup!.qrCodeURI,
  version: QrVersions.auto,
  size: 200.0,
)
```

### Pinput Usage (existing pattern)
```dart
// Source: lib/features/auth/ui/two_factor_screen.dart lines 74-83
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(l10n.twoFactorCodeLabel, style: Theme.of(context).textTheme.labelLarge),
    const SizedBox(height: HoomiSpacing.sm),
    Pinput(controller: _totpController, length: 6),
  ],
)
```

### Auth Controller Logout (post-delete pattern)
```dart
// Source: lib/features/auth/auth_controller.dart line 207-216
// Call after DELETE /users/self succeeds:
await ref.read(authControllerProvider.notifier).logout();
// Router auto-redirects to /login via GoRouter refresh notifier
```

### AuthErrorBanner (error display pattern)
```dart
// Source: lib/features/auth/ui/auth_error_banner.dart (existing reusable widget)
if (state.sectionError != null)
  AuthErrorBanner(message: state.sectionError!),
```

---

## Localization Plan (30–35 ARB Keys)

### Suggested Key Groups (EN, AR required)

| Group | Count | Examples |
|-------|-------|---------|
| Screen/section headers | 5 | `securityTitle`, `securityTotpSection`, `securityWebAuthnSection`, `securityLinkedAccountsSection`, `securityDangerZone` |
| TOTP flow | 10 | `securityTotpDisabled`, `securityTotpEnabled`, `securityTotpSetup`, `securityTotpScan`, `securityTotpEnterCode`, `securityTotpEnable`, `securityTotpDisable`, `securityTotpVerifying`, `securityTotpRecoveryCodesTitle`, `securityTotpCopyAll` |
| Recovery codes | 4 | `securityRecoveryCodesRemaining`, `securityRecoveryCodesRegenerate`, `securityRecoveryCodesRegenerating`, `securityRecoveryCodesWarning` |
| WebAuthn | 4 | `securityWebAuthnCount`, `securityWebAuthnComingSoon`, `securityWebAuthnNoKeys`, `securityWebAuthnDeleteKey` |
| Auth links | 5 | `securityLinkedAccountsNone`, `securityLinkedAccountsUnlink`, `securityLinkedAccountsUnlinking`, `securityLinkedAccountsAdd`, `securityLinkedAccountsLastMethodError` |
| Danger zone | 7 | `securityDeleteAccount`, `securityDeleteAccountTitle`, `securityDeleteAccountBody`, `securityDeleteAccountConfirmLabel`, `securityDeleteAccountConfirmHint`, `securityDeleteAccountConfirm`, `securityDeleteAccountDeleting` |
| Shared/errors | 3 | `securityLoadError`, `securityLoadRetry`, `securityActionError` |

Total: ~38 keys — within CONTEXT.md target of 30–35 (trim as needed during implementation).

---

## Routing Integration

### What to Change in `app_router.dart`

1. **`AppRoutes` class** — add:
   ```dart
   static const profileSecurity = '/profile/security';
   ```

2. **Profile GoRoute** — convert from leaf to parent with child:
   ```dart
   GoRoute(
     path: AppRoutes.profile,
     builder: (context, state) => const ProfileScreen(),
     routes: [
       GoRoute(
         path: 'security',   // resolves to /profile/security
         builder: (context, state) => const SecurityScreen(),
       ),
     ],
   ),
   ```

3. **`_protectedPaths` set** — add `AppRoutes.profileSecurity`.

4. **`_isProtectedPath` function** — add:
   ```dart
   path.startsWith('${AppRoutes.profile}/') ||
   ```

5. **Import** — add `security_screen.dart` import.

### ProfileScreen Change

Add a `ListTile` or `Card` button linking to `/profile/security`:
```dart
ListTile(
  leading: const Icon(Icons.security_outlined),
  title: Text(l10n.securityTitle),
  trailing: const Icon(Icons.chevron_right),
  onTap: () => context.push(AppRoutes.profileSecurity),
),
```

---

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | flutter_test (built-in) |
| Config file | none — standard `flutter test` |
| Quick run command | `flutter test test/features/profile/ -x` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| SEC-01 | 2FA status loads on screen open | unit | `flutter test test/features/profile/security_controller_test.dart -x` | ❌ Wave 0 |
| SEC-02 | TOTP setup fetches QR + transitions TotpStep to setup | unit | same file | ❌ Wave 0 |
| SEC-03 | TOTP verify stores recovery codes in state | unit | same file | ❌ Wave 0 |
| SEC-04 | TOTP disable resets step to idle | unit | same file | ❌ Wave 0 |
| SEC-05 | Auth links load and decode Results wrapper | unit | same file | ❌ Wave 0 |
| SEC-06 | Auth link delete removes from state | unit | same file | ❌ Wave 0 |
| SEC-07 | Delete account calls logout after 204 | unit | same file | ❌ Wave 0 |
| SEC-08 | Recovery codes regenerate returns `codes` key | unit | same file | ❌ Wave 0 |

### Sampling Rate

- **Per task commit:** `flutter test test/features/profile/ -x`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green before `/gsd-verify-work`

### Wave 0 Gaps

- [ ] `test/features/profile/security_controller_test.dart` — covers SEC-01 through SEC-08
- [ ] Mock `SecurityRepository` stub for tests

---

## Environment Availability

Phase 22 is pure code (new files + edits to existing). No external CLI tools or new services required.

| Dependency | Required By | Available | Version | Fallback |
|------------|------------|-----------|---------|----------|
| qr_flutter | QR code display | ✓ | ^4.1.0 | — |
| pinput | TOTP pin entry | ✓ | ^6.0.2 | — |
| freezed / build_runner | Code generation | ✓ | project standard | — |

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | yes | TOTP flow uses backend-verified codes; no client-side auth decision |
| V3 Session Management | yes | Token cleared via `authController.logout()` after account delete |
| V4 Access Control | yes | Route added to `_protectedPaths`; GoRouter redirect guards |
| V5 Input Validation | yes | Email match for delete confirmation is client-side UX only; backend does not require it |
| V6 Cryptography | no | QR secret is displayed to user but never stored client-side |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Account delete without confirmation | Tampering | Typed email confirmation in AlertDialog before API call |
| TOTP code replay | Spoofing | Backend validates time window; client sends once per tap |
| OIDC link hijack via 302 redirect | Elevation of Privilege | `url_launcher` opens in external browser; do not follow Dio redirects in-process |
| Auth tokens persisting after account delete | Information Disclosure | `authController.logout()` clears `FlutterSecureStorage` token |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | OIDC add-link via `POST /users/self/auth-links/{slug}` requires a browser redirect and cannot be completed in-app without `url_launcher` | Pitfall 6, Backend API Contract | If wrong, there's an alternative mobile endpoint — confirm before wiring add-link button |
| A2 | There is no GET endpoint for listing WebAuthn credentials (only count in 2FA status) | Don't Hand-Roll, Pitfall 2 | If a hidden endpoint exists, Phase 22 could show a real credential list |
| A3 | `ProfileScreen` is the correct place to add the Security navigation entry (via ListTile push to `/profile/security`) | Routing Integration | If ProfileScreen has been restructured in Phase 8 execution, the entry point may differ |

**If this table is empty:** N/A — three assumptions require user confirmation.

---

## Open Questions

1. **OIDC Add-Link on Mobile**
   - What we know: Backend issues a 302 OAuth redirect
   - What's unclear: Should Phase 22 show the add-link button at all, or defer to Phase 29?
   - Recommendation: Show the button, open via `url_launcher` (already used for Stripe in Phase 9), add a note that it opens a browser. Alternatively, defer entirely — mark as Phase 29 scope.

2. **WebAuthn Section Content**
   - What we know: All three WebAuthn endpoints return 501; no GET list endpoint exists
   - What's unclear: Should the section show `webauthnCount` from status, a "coming soon" badge, or be hidden entirely?
   - Recommendation: Show count badge from `TwoFactorStatus.webauthnCount` + "Hardware keys — coming soon" placeholder card. If count > 0, note that existing keys are managed server-side.

---

## Sources

### Primary (HIGH confidence)
- `backend/app/api/routes.go` — all route registrations verified
- `backend/app/api/handlers/v1/v1_ctrl_2fa.go` — TOTP + WebAuthn endpoint implementations
- `backend/app/api/handlers/v1/v1_ctrl_auth_links.go` — auth link endpoints
- `backend/app/api/handlers/v1/v1_ctrl_user.go` — HandleUserSelfDelete implementation
- `backend/internal/core/services/service_2fa.go` — TOTPSetupResult, TwoFactorStatus structs
- `backend/internal/data/repo/repo_auth_links.go` — AuthLinkOut struct (fields + json tags)
- `backend/internal/data/repo/repo_webauthn.go` — WebAuthnCredentialOut struct (fields + json tags)
- `backend/app/api/handlers/v1/controller.go` — Results[T] wrapper struct
- `lib/features/analytics/data/analytics_controller.dart` — SecurityController pattern
- `lib/features/settings/data/settings_repository.dart` — _guard() pattern
- `lib/features/auth/auth_controller.dart` — logout() method for post-delete
- `lib/core/routing/app_router.dart` — GoRoute child pattern, _protectedPaths
- `pubspec.yaml` — qr_flutter ^4.1.0, pinput ^6.0.2 confirmed present

### Secondary (MEDIUM confidence)
- `lib/features/auth/ui/two_factor_screen.dart` — Pinput widget usage pattern
- `lib/features/reports/ui/widgets/label_sheet_card.dart` — QrImageView usage pattern
- `lib/features/profile/ui/profile_screen.dart` — ProfileScreen structure for Security entry point

---

## Metadata

**Confidence breakdown:**
- Backend API contract: HIGH — all endpoints verified from Go source
- Standard stack: HIGH — all packages already in pubspec
- Architecture patterns: HIGH — modeled on existing project patterns (AnalyticsController, SettingsRepository)
- Pitfalls: HIGH — derived from direct backend source inspection (json key names, 501 stubs, Results wrapper)
- OIDC mobile add-link: LOW — marked as assumption A1

**Research date:** 2026-05-16
**Valid until:** 2026-06-16 (stable backend; no fast-moving external dependencies)
