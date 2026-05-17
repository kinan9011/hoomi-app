# Phase 29: Cross-Cutting Auth Enhancements — Research

**Researched:** 2026-05-17
**Domain:** Flutter auth flows — OIDC social login, forgot-password, blocked-user screen
**Confidence:** HIGH (all findings from direct codebase inspection)

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- OIDC buttons placed BELOW the credentials form, separated by "Or continue with" divider row
- Providers fetched on screen mount silently — buttons appear when loaded, no spinner blocking the form
- OutlinedButton with provider name text only (no custom branding icons)
- url_launcher opens OIDC redirect URL in external browser (no flutter_web_auth_2)
- `/forgot-password` uses AuthFormShell, email field only, reuses saved server config
- Forgot-password success state replaces form in-screen; "Send again" button shown below
- `AuthStatus.blocked` new enum value; router state listener handles redirect
- Blocked screen uses AuthFormShell, multi-line reason field, POST to `/api/v1/users/self/unblock-request`
- Blocked screen: in-screen success state, Submit button disabled after success
- New `OidcProvider` freezed model in `auth/models/` (separate from admin `AuthProvider`)
- Public OIDC providers from `GET /api/v1/auth/providers` (no admin token needed)
- Both `/forgot-password` and `/blocked` added to `_authOnlyPaths`

### Claude's Discretion
- Exact ARB key names for new strings
- ForgotPasswordController vs inline state — use inline StateNotifier pattern matching two_factor_screen
- Exact unblock request body shape (assume `{ "reason": "..." }`)

### Deferred Ideas (OUT OF SCOPE)
- None stated
</user_constraints>

---

## Summary

Phase 29 adds three auth sub-flows: OIDC social login buttons on the login screen, a `/forgot-password` route, and a `/blocked` route. All three flow through the existing `AuthFormShell` / `GoRouter` / `AuthController` infrastructure established in earlier phases.

The key discovery: `url_launcher` is **already in pubspec.yaml at `^6.3.1`** — no new dependency needed. `AuthUser.isBlocked` is already modelled. The existing admin-side `AuthProvider` freezed model (in `admin_models.dart`) shows the exact API field shape, but a new lightweight `OidcProvider` model belongs in `auth/models/auth_models.dart` since the public endpoint returns only the fields the login screen needs (id, name, redirect URL).

The `AuthStatus` enum has 6 values; `blocked` is the 7th. The `_completeAuthenticatedSession` private method (lines 229-260 of `auth_controller.dart`) is the single insertion point for blocked detection — after `currentUser()` resolves, check `user.isBlocked` before emitting `authenticated`. The router's `redirect` function (lines 68-118 of `app_router.dart`) needs one new `if` block for `AuthStatus.blocked`. `_authOnlyPaths` is a `const Set<String>` at line 471.

**Primary recommendation:** Implement in 4 sequential plans — (1) data layer (models + repository methods), (2) auth controller blocked detection + router wiring, (3) forgot-password screen, (4) blocked screen + login screen OIDC section.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| OIDC provider list | API / Backend | — | Public endpoint, no auth token; fetched in repository |
| OIDC redirect launch | Browser / Client | — | url_launcher opens OS browser; app does nothing after launch |
| Forgot password request | API / Backend | — | POST to server; no local state persisted |
| Forgot password UI state | Frontend (screen) | — | In-screen success flag; no controller needed per CONTEXT decision |
| Blocked detection | API / Backend → Frontend | AuthController | `isBlocked` flag on `AuthUser` returned by `/api/v1/users/me` |
| Blocked redirect | Frontend Server (router) | AuthController | Router reads `AuthStatus.blocked`, redirects to `/blocked` |
| Unblock request submission | API / Backend | — | POST to server; no local persistence |

---

## Standard Stack

### Already Present — No New Dependencies

| Library | Version in pubspec | Purpose | Status |
|---------|--------------------|---------|--------|
| `url_launcher` | `^6.3.1` | Open OIDC redirect URL in OS browser | **Already a dependency** [VERIFIED: pubspec.yaml line 43] |
| `flutter_riverpod` | `^2.6.1` | State management | Existing |
| `go_router` | `^14.8.1` | Routing | Existing |
| `freezed_annotation` | `^2.4.4` | OidcProvider model | Existing |
| `dio` | `^5.7.0` | HTTP calls in auth repository | Existing |

**No `flutter pub add` needed for this phase.**

---

## Architecture Patterns

### System Architecture Diagram

```
Login Screen mount
  └─► AuthRepository.fetchOidcProviders()
        └─► GET /api/v1/auth/providers
              └─► List<OidcProvider> (id, name, redirectUrl)
                    └─► Render OutlinedButton per provider
                          └─► user tap → url_launcher.launchUrl(redirectUrl)

Login submit → AuthRepository.login()
  └─► TokenResponse (twoFactorRequired?)
        └─► _completeAuthenticatedSession()
              └─► AuthRepository.currentUser()
                    └─► AuthUser.isBlocked?
                          ├─► true  → state = AuthStatus.blocked
                          └─► false → state = AuthStatus.authenticated

AuthStatus.blocked
  └─► GoRouter redirect → /blocked
        └─► BlockedScreen (AuthFormShell)
              └─► reason TextFormField
                    └─► submit → AuthRepository.submitUnblockRequest(reason)
                          └─► POST /api/v1/users/self/unblock-request
                                └─► in-screen success state

/forgot-password (AuthFormShell)
  └─► email TextFormField
        └─► submit → AuthRepository.forgotPassword(email)
              └─► POST /api/v1/users/forgot-password
                    └─► in-screen success state + "Send again" button
```

### Recommended Project Structure — New Files

```
lib/features/auth/
├── models/
│   └── auth_models.dart          # ADD: OidcProvider freezed class here
├── data/
│   └── auth_repository.dart      # ADD: fetchOidcProviders(), forgotPassword(), submitUnblockRequest()
├── auth_controller.dart          # MODIFY: add AuthStatus.blocked, check isBlocked in _completeAuthenticatedSession + checkSession
└── ui/
    ├── login_screen.dart         # MODIFY: add OIDC section below password/keep-signed-in
    ├── forgot_password_screen.dart  # NEW
    └── blocked_screen.dart          # NEW
lib/core/routing/
└── app_router.dart               # MODIFY: new routes, _authOnlyPaths, redirect case
lib/l10n/
├── app_en.arb                    # ADD: ~12 new keys
└── app_ar.arb                    # ADD: same keys in Arabic
```

---

## Detailed Change Points (Exact Lines)

### 1. `lib/features/auth/auth_controller.dart`

**AuthStatus enum** — line 9-16:
```dart
enum AuthStatus {
  checkingSession,
  unauthenticated,
  authenticating,
  twoFactorRequired,
  authenticated,
  failure,
  // ADD:
  blocked,       // ← line 17 (new)
}
```

**`_completeAuthenticatedSession`** — lines 229-260:

After `final user = await _repository.currentUser();` (currently line 241), insert blocked check before emitting `AuthStatus.authenticated`:

```dart
final user = await _repository.currentUser();
// ADD v
if (user.isBlocked) {
  state = AuthState(
    status: AuthStatus.blocked,
    user: user,
    keepSignedIn: keepSignedIn,
  );
  return;
}
// ADD ^
state = AuthState(
  status: AuthStatus.authenticated,
  ...
```

**`checkSession`** — lines 86-101:

Same pattern after `final user = await _repository.currentUser();` (line 88). Add:
```dart
if (user.isBlocked) {
  state = AuthState(status: AuthStatus.blocked, user: user, keepSignedIn: true);
  return;
}
```

`AuthUser.isBlocked` is already in the model (auth_models.dart line 53). No model change needed.

---

### 2. `lib/core/routing/app_router.dart`

**`AppRoutes` class** (line 406) — add two constants:
```dart
static const forgotPassword = '/forgot-password';
static const blocked = '/blocked';
```

**`_authOnlyPaths` set** (line 471-475) — add both new paths:
```dart
const _authOnlyPaths = <String>{
  AppRoutes.login,
  AppRoutes.register,
  AppRoutes.verifyTwoFactor,
  AppRoutes.forgotPassword,  // ADD
  AppRoutes.blocked,         // ADD
};
```

**`redirect` function** (lines 68-118) — add a new guard block. Insert BEFORE the `authenticated` block (before line 87):
```dart
if (auth.status == AuthStatus.blocked &&
    currentLocation != AppRoutes.blocked) {
  return AppRoutes.blocked;
}
```

Also, inside the `authenticated` block (line 87), the existing `_authOnlyPaths.contains(currentLocation)` check at line 92 already handles `/blocked` and `/forgot-password` redirect-away — no additional change needed there since they'll be in `_authOnlyPaths`.

**GoRoute registrations** — add after `verifyTwoFactor` route (after line 145):
```dart
GoRoute(
  path: AppRoutes.forgotPassword,
  builder: (context, state) => const ForgotPasswordScreen(),
),
GoRoute(
  path: AppRoutes.blocked,
  builder: (context, state) => const BlockedScreen(),
),
```

**`LoginScreen` instantiation** (line 134-135) — wire `onResetPassword`:
```dart
builder: (context, state) => LoginScreen(
  onCreateAccount: () => context.go(AppRoutes.register),
  onResetPassword: () => context.push(AppRoutes.forgotPassword),  // ADD
),
```

---

### 3. `lib/features/auth/ui/login_screen.dart`

**OIDC section insertion point** — after line 206 (the `Row` with "New to Hoomi?" / "Create Account"), before the closing `]` of the Column's `children`. The layout order per CONTEXT.md:

```
[existing form fields]
CheckboxListTile (keepSignedIn)        ← line 171
TextButton "Reset Password"            ← line 184
SizedBox(md)                           ← line 191
FilledButton "Sign In"                 ← line 192
SizedBox(md)                           ← line 196
Row "New to Hoomi? / Create Account"   ← line 197
── INSERT OIDC SECTION HERE ──         ← after line 207
```

The OIDC section should render only when the provider list is non-empty:
```dart
// After "New to Hoomi?" row, at line ~207:
if (_oidcProviders.isNotEmpty) ...[
  const SizedBox(height: HoomiSpacing.md),
  _OrContinueWithDivider(),
  const SizedBox(height: HoomiSpacing.sm),
  ..._oidcProviders.map((p) => OutlinedButton(
    onPressed: isSubmitting ? null : () => _launchOidc(p.redirectUrl),
    child: Text(p.name),
  )),
],
```

`onResetPassword` is already a `VoidCallback?` on `LoginScreen` (line 21) — it just needs to be passed in from the router (currently null).

---

### 4. `lib/features/auth/models/auth_models.dart`

Add `OidcProvider` as a new `@freezed` class. Pattern matches existing models in the same file (lines 8-84). Append after line 84:

```dart
@freezed
class OidcProvider with _$OidcProvider {
  const factory OidcProvider({
    required String id,
    required String name,
    required String redirectUrl,
  }) = _OidcProvider;

  factory OidcProvider.fromJson(Map<String, dynamic> json) =>
      _$OidcProviderFromJson(json);
}
```

The existing `part` directives at lines 5-6 (`auth_models.freezed.dart` and `auth_models.g.dart`) already cover this — no new parts needed.

**Distinction from admin `AuthProvider`:** `AuthProvider` (admin_models.dart) has `clientId`, `clientSecret`, `callbackUrl` — admin configuration fields. `OidcProvider` (auth side) is a public response with only `id`, `name`, `redirectUrl` — what the login screen needs to display and launch.

The `redirectUrl` field name is [ASSUMED] based on the OIDC redirect flow pattern — the backend likely returns a pre-built redirect URL. If the backend returns `redirect_url` (snake_case), add `@JsonKey(name: 'redirect_url')`.

---

### 5. `lib/features/auth/data/auth_repository.dart`

Three new methods follow the existing `_guard()` pattern (lines 77+):

```dart
// GET /api/v1/auth/providers — public, no auth token
Future<List<OidcProvider>> fetchOidcProviders() async {
  final r = await _guard(
    () => _dio.get<dynamic>('/api/v1/auth/providers'),
  );
  final data = r.data;
  final items = data is List
      ? data
      : (data as Map<String, dynamic>)['items'] as List? ?? [];
  return items.cast<Map<String, dynamic>>().map(OidcProvider.fromJson).toList();
}

// POST /api/v1/users/forgot-password
Future<void> forgotPassword(String email) async {
  await _guard(
    () => _dio.post<void>('/api/v1/users/forgot-password', data: {'email': email}),
  );
}

// POST /api/v1/users/self/unblock-request
Future<void> submitUnblockRequest(String reason) async {
  await _guard(
    () => _dio.post<void>(
      '/api/v1/users/self/unblock-request',
      data: {'reason': reason},
    ),
  );
}
```

`fetchOidcProviders` does NOT need an auth token — it is called on the login screen before login. The `_dio` instance already has the base URL set from server config. No interceptor changes needed.

---

## API Endpoint Shapes

### `GET /api/v1/auth/providers`

**Consumer endpoint** (public, no token). [ASSUMED based on admin `AuthProvider` model shape and the OIDC redirect flow pattern]

Expected response — list or wrapped list:
```json
[
  {
    "id": "google",
    "name": "Google",
    "redirectUrl": "https://myserver/api/v1/auth/providers/google/redirect"
  }
]
```

Or possibly wrapped: `{ "items": [...] }` — the fetch method should handle both (same dual-shape guard used in `AdminRepository.fetchAuthProviders` at line 264-267).

**Key uncertainty:** Field name `redirectUrl` vs `redirect_url`. The backend may use camelCase (unlikely for Go backends) or snake_case. Add `@JsonKey(name: 'redirect_url')` to `OidcProvider.redirectUrl` as a precaution, or verify against the backend source.

### `POST /api/v1/users/forgot-password`

[ASSUMED — standard pattern]
```json
{ "email": "user@example.com" }
```
Response: 204 No Content (or 200 with empty body). No response body to parse — `_dio.post<void>`.

### `POST /api/v1/users/self/unblock-request`

[ASSUMED — matches `denyUnblockRequest` pattern in AdminRepository which posts `{ "reason": "..." }`]
```json
{ "reason": "I was blocked by mistake..." }
```
Response: 204 No Content. `_dio.post<void>`.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Open URL in browser | Custom platform channel | `url_launcher` (already in pubspec) | Handles iOS Safari, Android intent, desktop |
| OIDC auth code exchange | Custom WebView + redirect interceptor | External browser + server-side callback | Server handles callback; app only needs to launch |
| Freezed JSON models | Manual fromJson | `freezed` + `json_serializable` | Already configured, handles null safety |

**Key insight:** The OIDC flow is server-side redirect — the app launches a URL and the server completes authentication. No deep-link callback needed for the initial phase (server redirects to a web success page). If the app needs to resume after OIDC completes, `app_links` (already in pubspec at `^7.0.0`) can handle the deep-link callback — but that is out of scope for this phase.

---

## Common Pitfalls

### Pitfall 1: `fetchOidcProviders` Called With No Auth Token — Dio Interceptor May Attach Stale Token
**What goes wrong:** If the Dio interceptor always attaches the `Authorization` header, a cold-start user with no token may get a 401 instead of an empty provider list.
**Why it happens:** `activeAuthTokenProvider` is null on first login, but an interceptor might still set the header.
**How to avoid:** `fetchOidcProviders` should silently catch errors and return `[]` — never block the login form. Wrap in try/catch in the screen, not in the repository.
**Warning signs:** Login screen shows blank/broken state when providers fail to load.

### Pitfall 2: `_authOnlyPaths` Is a `const` Set — Must Add Both New Paths
**What goes wrong:** `/blocked` not in `_authOnlyPaths` means an authenticated (non-blocked) user who navigates to `/blocked` manually won't be redirected away.
**How to avoid:** Both `AppRoutes.forgotPassword` and `AppRoutes.blocked` must be added to the set at line 471.

### Pitfall 3: `AuthStatus.blocked` Redirect Fires Before `authenticated` Check
**What goes wrong:** If the `blocked` redirect guard is placed AFTER the `authenticated` guard in `redirect()`, a blocked user who is `AuthStatus.blocked` won't match the authenticated block but could still slip through to a protected path if status ordering is wrong.
**How to avoid:** Place the `blocked` guard BEFORE the `authenticated` guard in the redirect function — same position as `twoFactorRequired` (line 83).

### Pitfall 4: `checkSession` Does Not Detect Blocked Users
**What goes wrong:** On app resume, if a user was blocked server-side while the app was backgrounded, `checkSession()` fetches `currentUser()` and emits `authenticated` because it doesn't check `isBlocked`.
**How to avoid:** Add `isBlocked` check in BOTH `_completeAuthenticatedSession` AND `checkSession` (lines 86-101).

### Pitfall 5: `url_launcher` Requires Platform Configuration on Some Platforms
**What goes wrong:** On Android, launching a URL may require `<queries>` intent in `AndroidManifest.xml` if targeting API 30+. On iOS, LSApplicationQueriesSchemes may be needed for `https`.
**Why it probably doesn't apply here:** `https` scheme is whitelisted by default. The existing app already uses `url_launcher` (it's in the pubspec), so platform config is likely already present from previous usage. Verify `AndroidManifest.xml` has `<uses-permission android:name="android.permission.INTERNET"/>` at minimum.
**Warning signs:** `canLaunchUrl` returns false on Android in release mode.

### Pitfall 6: `build_runner` Must Be Re-Run After Adding `OidcProvider`
**What goes wrong:** `auth_models.freezed.dart` and `auth_models.g.dart` are generated — adding `OidcProvider` to `auth_models.dart` without running `build_runner` causes compile errors.
**How to avoid:** Each plan that modifies `auth_models.dart` must end with `flutter pub run build_runner build --delete-conflicting-outputs`.

### Pitfall 7: `OidcProvider.redirectUrl` Field Name Mismatch
**What goes wrong:** Go backends conventionally use snake_case JSON keys. If the backend sends `redirect_url` and the model declares `redirectUrl` without `@JsonKey(name: 'redirect_url')`, deserialization silently returns null.
**How to avoid:** Use `@JsonKey(name: 'redirect_url')` on the `redirectUrl` field in `OidcProvider` as a defensive default. [ASSUMED — verify against backend]

---

## New l10n Keys Required

The following keys are **missing** from both `app_en.arb` and `app_ar.arb`. Existing keys `forgotPassword` and `resetPassword` are already present and can be reused where appropriate.

| Key | English value | Arabic value |
|-----|--------------|--------------|
| `forgotPasswordHeading` | `Forgot your password?` | `هل نسيت كلمة المرور؟` |
| `forgotPasswordBody` | `Enter your email address and we'll send you a reset link.` | `أدخل بريدك الإلكتروني وسنرسل لك رابط إعادة تعيين.` |
| `forgotPasswordSubmit` | `Send Reset Link` | `إرسال رابط إعادة التعيين` |
| `forgotPasswordSubmitting` | `Sending…` | `جارٍ الإرسال…` |
| `forgotPasswordSuccessTitle` | `Check your email` | `تحقق من بريدك الإلكتروني` |
| `forgotPasswordSuccessBody` | `If an account exists for that address, a reset link has been sent.` | `إذا كان هناك حساب مرتبط بهذا البريد، فقد أُرسل رابط إعادة تعيين.` |
| `forgotPasswordSendAgain` | `Send again` | `إرسال مجددًا` |
| `forgotPasswordError` | `Hoomi could not send the reset link. Check your connection and try again.` | `تعذّر على هومي إرسال رابط إعادة التعيين. تحقق من الاتصال وحاول مرة أخرى.` |
| `blockedHeading` | `Account Blocked` | `الحساب محظور` |
| `blockedBody` | `Your account has been blocked. Submit a request to the administrator to restore access.` | `تم حظر حسابك. أرسل طلبًا إلى المسؤول لاستعادة الوصول.` |
| `blockedReasonLabel` | `Reason for unblock request` | `سبب طلب رفع الحظر` |
| `blockedReasonRequired` | `Enter a reason before submitting.` | `أدخل سببًا قبل الإرسال.` |
| `blockedSubmit` | `Submit Request` | `إرسال الطلب` |
| `blockedSubmitting` | `Submitting…` | `جارٍ الإرسال…` |
| `blockedSuccessTitle` | `Request submitted` | `تم إرسال الطلب` |
| `blockedSuccessBody` | `Your unblock request has been sent. The administrator will review it.` | `تم إرسال طلب رفع الحظر. سيراجعه المسؤول.` |
| `blockedError` | `Hoomi could not submit your request. Check your connection and try again.` | `تعذّر على هومي إرسال طلبك. تحقق من الاتصال وحاول مرة أخرى.` |
| `orContinueWith` | `Or continue with` | `أو تابع بـ` |

**Existing keys that can be reused:**
- `forgotPassword` (`"Forgot Password?"` / `"هل نسيت كلمة المرور؟"`) — use as the TextButton label on login screen
- `resetPassword` — already exists; use if the forgot-password screen title needs a shorter label
- `email` — reuse for the email field label on forgot-password screen
- `cancel` — reuse for any dismiss actions

**Total new keys: 18**

---

## Wave Structure Recommendation

4 plans, strictly sequential (each builds on the previous):

### Plan 29-01: Data Layer
**Files:** `auth_models.dart` + generated files, `auth_repository.dart`
**Work:** Add `OidcProvider` freezed model; add `fetchOidcProviders()`, `forgotPassword()`, `submitUnblockRequest()` to `AuthRepository`; run `build_runner`
**Dependency:** None — foundation for all other plans
**Test:** `flutter analyze` passes; generated files compile

### Plan 29-02: Auth Controller + Router Wiring + l10n
**Files:** `auth_controller.dart`, `app_router.dart`, `app_en.arb`, `app_ar.arb`
**Work:** Add `AuthStatus.blocked`; add blocked detection in `_completeAuthenticatedSession` and `checkSession`; add new routes + `_authOnlyPaths` entries + redirect guard; add all 18 l10n keys; register new screen imports (stub screens acceptable)
**Dependency:** Plan 29-01 (needs `AuthStatus.blocked` in scope for router)
**Test:** `flutter analyze` passes; router redirect logic compiles; `flutter gen-l10n` succeeds

### Plan 29-03: Forgot Password Screen
**Files:** `forgot_password_screen.dart` (new), `login_screen.dart` (wire `onResetPassword`)
**Work:** Implement `ForgotPasswordScreen` using `AuthFormShell`; inline state (no separate controller); call `authRepository.forgotPassword()`; in-screen success state; wire `onResetPassword` callback in router to `context.push(AppRoutes.forgotPassword)`
**Dependency:** Plan 29-02 (route must exist)
**Test:** `flutter analyze` passes; screen renders on `/forgot-password`

### Plan 29-04: Blocked Screen + Login Screen OIDC Section
**Files:** `blocked_screen.dart` (new), `login_screen.dart` (OIDC section)
**Work:** Implement `BlockedScreen`; add OIDC provider fetching + button rendering to login screen with silent error handling
**Dependency:** Plan 29-02 (route + status), Plan 29-01 (repository + model)
**Test:** `flutter analyze` passes; full `flutter test` green

---

## Environment Availability

Step 2.6: Skipped — phase is code/config changes only. `url_launcher` is already installed; `build_runner` is already a dev dependency.

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Flutter test (built-in) + mocktail ^1.0.5 |
| Config file | none — standard Flutter test runner |
| Quick run command | `flutter test --no-pub` |
| Full suite command | `flutter test --no-pub && flutter analyze` |

### Phase Requirements → Test Map
| Req | Behavior | Test Type | Notes |
|-----|----------|-----------|-------|
| OIDC-01 | `fetchOidcProviders()` parses JSON list | unit | Mock Dio response |
| OIDC-02 | Login screen renders OIDC buttons when providers non-empty | widget | — |
| FP-01 | `forgotPassword()` posts `{email}` to correct endpoint | unit | Mock repository |
| FP-02 | ForgotPasswordScreen shows success state after submit | widget | — |
| BLK-01 | `AuthStatus.blocked` emitted when `user.isBlocked == true` | unit | Mock repository |
| BLK-02 | Router redirects to `/blocked` on `AuthStatus.blocked` | unit | GoRouter test |
| BLK-03 | `submitUnblockRequest()` posts `{reason}` | unit | Mock repository |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `GET /api/v1/auth/providers` returns `redirectUrl` (camelCase) or `redirect_url` (snake) field | API Endpoint Shapes | OidcProvider deserialization returns null; buttons show but launch fails |
| A2 | `GET /api/v1/auth/providers` returns list or `{items:[...]}` shape (same as admin endpoint) | API Endpoint Shapes | `fetchOidcProviders()` throws FormatException |
| A3 | `POST /api/v1/users/forgot-password` body is `{ "email": "..." }` | API Endpoint Shapes | Server ignores request; no reset email sent |
| A4 | `POST /api/v1/users/self/unblock-request` body is `{ "reason": "..." }` | API Endpoint Shapes | Server rejects with 400; unblock request not submitted |
| A5 | Forgot-password endpoint returns 2xx (any) on success; 4xx only on server error | API Endpoint Shapes | Error handling logic inverted; success shown on failure |

**All `[ASSUMED]` claims are in API shapes.** All structural/code findings are `[VERIFIED]` from direct file inspection.

---

## Sources

### Primary (HIGH confidence — direct codebase inspection)
- `pubspec.yaml` line 43 — `url_launcher: ^6.3.1` already present
- `lib/features/auth/auth_controller.dart` lines 9-16 — `AuthStatus` enum (6 values, no `blocked`)
- `lib/features/auth/auth_controller.dart` lines 229-260 — `_completeAuthenticatedSession` insertion point
- `lib/features/auth/auth_controller.dart` lines 76-101 — `checkSession` insertion point
- `lib/core/routing/app_router.dart` lines 68-118 — `redirect` function structure
- `lib/core/routing/app_router.dart` lines 406-463 — `AppRoutes` constants
- `lib/core/routing/app_router.dart` lines 471-475 — `_authOnlyPaths` const set
- `lib/features/auth/ui/login_screen.dart` lines 70-210 — full `build()` method, column structure
- `lib/features/auth/models/auth_models.dart` lines 1-84 — existing freezed models, part directives
- `lib/features/auth/models/auth_models.dart` line 53 — `AuthUser.isBlocked` already present
- `lib/features/admin/models/admin_models.dart` lines 185-212 — `AuthProvider` shape reference
- `lib/features/admin/data/admin_repository.dart` lines 259-267 — `fetchAuthProviders` pattern
- `lib/l10n/app_en.arb` — full key inventory; confirmed absence of blocked/forgot/OIDC keys
- `lib/l10n/app_ar.arb` — confirmed `forgotPassword` and `resetPassword` keys exist; no blocked/OIDC keys

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all dependencies verified in pubspec.yaml
- Architecture: HIGH — all change points identified with exact line numbers
- API shapes: LOW — assumed from code patterns; not verified against backend source
- l10n gaps: HIGH — verified by scanning both ARB files
- Pitfalls: HIGH — derived from direct code structure analysis

**Research date:** 2026-05-17
**Valid until:** 2026-06-17 (stable codebase; API shape assumptions remain LOW until backend verified)
