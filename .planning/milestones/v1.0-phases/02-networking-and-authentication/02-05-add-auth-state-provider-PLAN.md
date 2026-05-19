---
phase: 2
plan: 02-05-add-auth-state-provider
type: execute
wave: 4
depends_on:
  - 02-02-add-dio-client-and-interceptors
  - 02-04-add-auth-repository
files_modified:
  - lib/features/auth/auth_controller.dart
  - test/features/auth/auth_controller_test.dart
autonomous: true
requirements:
  - AUTH-05
---

<objective>
Add the Riverpod auth controller and session state machine for session check, login, registration, logout, authenticated, unauthenticated, and 2FA-required states.
</objective>

<requirements_addressed>
AUTH-05
</requirements_addressed>

<must_haves>
<truths>
- AUTH-05: Auth controller supports session check, login, registration, logout, authenticated state, unauthenticated state, and 2FA-required state.
- D-01: Keep-me-signed-in controls secure-storage persistence.
- D-03: On session check or authenticated API `401`, clear local token state and move unauthenticated.
- D-09: Pending 2FA token stays in memory only.
- D-11: Auth state becomes authenticated only after `/users/self` profile loads.
- D-12: Failed 2FA attempts keep the user on the verify screen and retain pending token until backend rejection/expiry.
</truths>
</must_haves>

<threat_model>
<assets>
- persisted final auth token
- in-memory pending 2FA token
- authenticated user profile
</assets>
<threats>
- HIGH: Persisting pending 2FA token allows restart into an incomplete auth state.
- HIGH: Marking authenticated before `/users/self` succeeds can show protected UI without identity confirmation.
- HIGH: Failing to clear token on `401` leaves stale credentials active.
- MEDIUM: Logout failures can strand local token state.
</threats>
<mitigations>
- Persist only final token and only when keep-me-signed-in is true.
- Store pending token in private controller memory, never in `AuthTokenStore`.
- Clear local token on session-expired errors and logout completion/failure.
- Unit-test token persistence matrix and 2FA transition behavior.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create auth state model and controller</title>
<read_first>
- `lib/core/api/auth_token_store.dart`
- `lib/core/api/app_exception.dart`
- `lib/features/auth/data/auth_repository.dart`
- `lib/features/auth/models/auth_models.dart`
- `.planning/phases/02-networking-and-authentication/02-CONTEXT.md`
- `.planning/phases/02-networking-and-authentication/02-RESEARCH.md`
</read_first>
<action>
Create `lib/features/auth/auth_controller.dart` with a Riverpod provider and immutable state class.

State must represent:
- `checkingSession`
- `unauthenticated`
- `authenticating`
- `twoFactorRequired`
- `authenticated`
- `failure`

Include fields for `AuthUser? user`, `String? errorMessage`, `bool keepSignedIn`, and `String? pendingEmail` where useful for UI. Keep pending 2FA token in a private controller field, not state if state can be logged/debugged.

Controller methods:
- `Future<void> checkSession()`
- `Future<void> login({required String email, required String password, required bool keepSignedIn})`
- `Future<void> register(RegisterRequest request)`
- `Future<void> verifyTwoFactor({required String method, required String code})`
- `Future<void> logout()`
- `void clearError()`

On login:
- if `twoFactorRequired` is true, keep `TokenResponse.token` in memory and emit `twoFactorRequired`.
- otherwise persist final token only when `keepSignedIn` is true, then call `currentUser`, then emit authenticated.

On verify 2FA:
- call repository with pending token;
- replace pending token with final token;
- persist final token only if original keep-signed-in was true;
- call `currentUser`;
- emit authenticated only after profile loads.
</action>
<acceptance_criteria>
- `test -f lib/features/auth/auth_controller.dart` exits 0.
- `grep -q "authControllerProvider" lib/features/auth/auth_controller.dart` exits 0.
- `grep -q "checkingSession" lib/features/auth/auth_controller.dart` exits 0.
- `grep -q "twoFactorRequired" lib/features/auth/auth_controller.dart` exits 0.
- `grep -q "checkSession" lib/features/auth/auth_controller.dart` exits 0.
- `grep -q "verifyTwoFactor" lib/features/auth/auth_controller.dart` exits 0.
- `grep -q "clearToken" lib/features/auth/auth_controller.dart` exits 0.
- `! grep -q "writeToken(_pending" lib/features/auth/auth_controller.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Handle session expiry and logout cleanup</title>
<read_first>
- `lib/features/auth/auth_controller.dart`
- `lib/core/api/app_exception.dart`
- `lib/core/api/auth_token_store.dart`
</read_first>
<action>
Ensure `checkSession` reads stored token, calls `currentUser`, and clears token plus emits unauthenticated on missing token or `SessionExpiredException`.

Ensure authenticated calls that hit `SessionExpiredException` clear the stored token and emit unauthenticated. Ensure `logout` calls repository logout when possible, clears local token state regardless of repository outcome, clears pending 2FA token, and emits unauthenticated.
</action>
<acceptance_criteria>
- `grep -q "SessionExpiredException" lib/features/auth/auth_controller.dart` exits 0.
- `grep -q "checkSession" lib/features/auth/auth_controller.dart` exits 0.
- `grep -q "logout" lib/features/auth/auth_controller.dart` exits 0.
- `grep -q "clearToken" lib/features/auth/auth_controller.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="tdd">
<title>Cover auth state transitions and token policy</title>
<read_first>
- `lib/features/auth/auth_controller.dart`
- `lib/features/auth/data/auth_repository.dart`
- `lib/core/api/auth_token_store.dart`
- `test/features/auth/auth_repository_test.dart`
</read_first>
<action>
Add `test/features/auth/auth_controller_test.dart` using fake repository/token-store dependencies.

Tests must verify:
- missing stored token leads to unauthenticated.
- stored final token plus successful `currentUser` leads to authenticated.
- `SessionExpiredException` during session check clears token and leads to unauthenticated.
- login without 2FA and keep-signed-in false does not call token-store write.
- login without 2FA and keep-signed-in true writes final token exactly.
- login with 2FA does not write token and emits `twoFactorRequired`.
- successful 2FA writes final token only when original keep-signed-in was true and authenticates after current user loads.
- logout clears token and emits unauthenticated.
</action>
<acceptance_criteria>
- `test -f test/features/auth/auth_controller_test.dart` exits 0.
- `grep -q "twoFactorRequired" test/features/auth/auth_controller_test.dart` exits 0.
- `grep -q "keep" test/features/auth/auth_controller_test.dart` exits 0.
- `grep -q "SessionExpiredException" test/features/auth/auth_controller_test.dart` exits 0.
- `flutter test test/features/auth/auth_controller_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/auth/auth_controller_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Auth state transitions match locked decisions.
- Pending 2FA token is memory-only.
- Final token persistence is controlled by keep-me-signed-in.
- Session expiry and logout clear local token state.
</success_criteria>
