---
phase: 2
plan: 02-04-add-auth-repository
type: execute
wave: 3
depends_on:
  - 02-01-add-typed-exceptions
  - 02-02-add-dio-client-and-interceptors
  - 02-03-add-auth-models
files_modified:
  - lib/features/auth/data/auth_repository.dart
  - test/features/auth/auth_repository_test.dart
autonomous: true
requirements:
  - AUTH-04
---

<objective>
Add the hand-crafted auth repository that calls the real Hoomi backend login, registration, logout, current-user, status, and login-time 2FA endpoints.
</objective>

<requirements_addressed>
AUTH-04
</requirements_addressed>

<must_haves>
<truths>
- AUTH-04: Auth repository supports login, register, logout, and current-user retrieval through backend endpoints.
- D-07: Connected means a real unauthenticated `GET /api/v1/status` check.
- D-11: Successful 2FA verification returns a final token, then `/users/self` must be loaded by the controller.
- Research: login payload key is `username`, not `email`.
- Research: registration returns 204 and should be modeled as `Future<void>`.
- Research: `/users/self` returns `{ "item": UserOut }`.
- Research: 2FA verify path is `POST /api/v1/users/self/2fa/verify`.
</truths>
</must_haves>

<threat_model>
<assets>
- credentials sent to the backend
- bearer tokens returned by login and 2FA
- current-user identity
</assets>
<threats>
- HIGH: Wrong endpoint or payload key prevents auth entirely.
- HIGH: Treating 2FA pending token as final auth token authenticates too early.
- MEDIUM: Repository returning raw maps leaks backend shape into UI/controller.
</threats>
<mitigations>
- Repository tests assert exact paths and JSON payload keys.
- Repository returns `TokenResponse`, `AuthUser`, and `void`, never raw maps.
- Controller plan owns final state transition after profile load.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create auth repository provider and endpoint methods</title>
<read_first>
- `lib/core/api/dio_provider.dart`
- `lib/core/api/app_exception.dart`
- `lib/features/auth/models/auth_models.dart`
- `.planning/phases/02-networking-and-authentication/02-RESEARCH.md`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_auth.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_user.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_2fa.go`
</read_first>
<action>
Create `lib/features/auth/data/auth_repository.dart` with a Riverpod provider and `AuthRepository` class.

Methods:
- `Future<bool> checkServerStatus()` calls `GET /api/v1/status` unauthenticated and returns true for HTTP 200.
- `Future<TokenResponse> login({required String email, required String password, required bool stayLoggedIn})` calls `POST /api/v1/users/login` with `LoginRequest(email: email, password: password, stayLoggedIn: stayLoggedIn).toJson()`.
- `Future<void> register(RegisterRequest request)` calls `POST /api/v1/users/register` and treats HTTP 204 as success.
- `Future<AuthUser> currentUser()` calls `GET /api/v1/users/self` and parses `WrappedAuthUser.fromJson(response.data as Map<String, dynamic>).item`.
- `Future<TokenResponse> verifyTwoFactor({required String pendingToken, required String method, required String code})` calls `POST /api/v1/users/self/2fa/verify` with `Authorization: pendingToken` and `TwoFactorVerifyRequest(method: method, code: code).toJson()`.
- `Future<void> logout()` calls `POST /api/v1/users/logout`; ignore 204 response body.

Do not add token persistence here. Repository performs network calls only.
</action>
<acceptance_criteria>
- `test -f lib/features/auth/data/auth_repository.dart` exits 0.
- `grep -q "class AuthRepository" lib/features/auth/data/auth_repository.dart` exits 0.
- `grep -q "/api/v1/status" lib/features/auth/data/auth_repository.dart` exits 0.
- `grep -q "/api/v1/users/login" lib/features/auth/data/auth_repository.dart` exits 0.
- `grep -q "'username'" lib/features/auth/data/auth_repository.dart` exits 0.
- `grep -q "/api/v1/users/register" lib/features/auth/data/auth_repository.dart` exits 0.
- `grep -q "/api/v1/users/self" lib/features/auth/data/auth_repository.dart` exits 0.
- `grep -q "response.data\\['item'\\]" lib/features/auth/data/auth_repository.dart` exits 0 OR `grep -q "WrappedAuthUser.fromJson" lib/features/auth/data/auth_repository.dart` exits 0.
- `grep -q "/api/v1/users/self/2fa/verify" lib/features/auth/data/auth_repository.dart` exits 0.
- `grep -q "/api/v1/users/logout" lib/features/auth/data/auth_repository.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="tdd">
<title>Cover endpoint paths and payload shapes</title>
<read_first>
- `lib/features/auth/data/auth_repository.dart`
- `lib/features/auth/models/auth_models.dart`
- `test/features/auth/auth_models_test.dart`
</read_first>
<action>
Add `test/features/auth/auth_repository_test.dart` using `mocktail`, a fake Dio adapter, or a small test Dio interceptor to verify:
- `login` sends `POST /api/v1/users/login` with JSON key `username`.
- `register` sends `POST /api/v1/users/register` with JSON key `token` for group token.
- `currentUser` unwraps `item` into `AuthUser`.
- `verifyTwoFactor` sends `Authorization: Bearer pending` exactly and body `method: recovery` when requested.
- `checkServerStatus` calls `/api/v1/status`.
</action>
<acceptance_criteria>
- `test -f test/features/auth/auth_repository_test.dart` exits 0.
- `grep -q "/api/v1/users/login" test/features/auth/auth_repository_test.dart` exits 0.
- `grep -q "username" test/features/auth/auth_repository_test.dart` exits 0.
- `grep -q "/api/v1/users/self/2fa/verify" test/features/auth/auth_repository_test.dart` exits 0.
- `grep -q "Bearer pending" test/features/auth/auth_repository_test.dart` exits 0.
- `flutter test test/features/auth/auth_repository_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/auth/auth_repository_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Auth repository covers all Phase 2 auth endpoints.
- Backend JSON shape is encapsulated below controller/UI.
- 2FA verification uses pending token only for the verify request.
</success_criteria>
