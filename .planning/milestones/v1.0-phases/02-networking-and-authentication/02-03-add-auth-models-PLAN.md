---
phase: 2
plan: 02-03-add-auth-models
type: execute
wave: 1
depends_on: []
files_modified:
  - lib/features/auth/models/auth_models.dart
  - lib/features/auth/models/auth_models.freezed.dart
  - lib/features/auth/models/auth_models.g.dart
  - test/features/auth/auth_models_test.dart
autonomous: true
requirements:
  - AUTH-03
---

<objective>
Add generated typed models for backend auth payloads and responses, including login, registration, token response, current-user wrapper, and login-time 2FA verification.
</objective>

<requirements_addressed>
AUTH-03
</requirements_addressed>

<must_haves>
<truths>
- AUTH-03: Auth models cover login request, token response, user output, and user registration.
- Research: backend login payload uses `username`, `password`, and `stayLoggedIn`.
- Research: registration payload uses `token`, `name`, `email`, and `password`.
- Research: `/users/self` returns `{ "item": UserOut }`.
- Research: 2FA verify payload uses `method` and `code`.
- D-04: `attachmentToken` may be parsed but must not be persisted in Phase 2.
</truths>
</must_haves>

<threat_model>
<assets>
- token response payloads
- user identity returned from `/users/self`
- pending 2FA state
</assets>
<threats>
- HIGH: Wrong JSON keys make login or registration fail against the real backend.
- MEDIUM: Modeling `/users/self` as an unwrapped user pushes backend-shape knowledge into UI.
- MEDIUM: Treating `attachmentToken` as session state expands secure storage scope prematurely.
</threats>
<mitigations>
- Lock JSON keys with generated serialization tests.
- Add a wrapper model or repository parse helper for `item`.
- Keep `attachmentToken` nullable and parse-only in this phase.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create auth model definitions</title>
<read_first>
- `.planning/phases/02-networking-and-authentication/02-RESEARCH.md`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_auth.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/core/services/service_user.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_users.go`
- `pubspec.yaml`
</read_first>
<action>
Create `lib/features/auth/models/auth_models.dart` using `freezed_annotation` and `json_annotation` part files.

Define:
- `LoginRequest` with Dart field `email` mapped to JSON key `username`, plus `password` and `stayLoggedIn`.
- `RegisterRequest` with JSON keys `token`, `name`, `email`, `password`; group token is nullable/optional.
- `TokenResponse` with `token`, `expiresAt`, nullable `attachmentToken`, and `twoFactorRequired` defaulting to false.
- `AuthUser` with `id`, `name`, `email`, `isSuperuser`, `isBlocked`, nullable `defaultGroupId`, `groupIds`, `isOwner`, nullable `oidcIssuer`, nullable `oidcSubject`, `permissions`, and nullable/empty `groupRole`.
- `WrappedAuthUser` with `item`.
- `TwoFactorVerifyRequest` with `method` and `code`.

Use `DateTime` for `expiresAt`. Use `List<String>` for UUID arrays to avoid a UUID dependency in Phase 2.
</action>
<acceptance_criteria>
- `test -f lib/features/auth/models/auth_models.dart` exits 0.
- `grep -q "part 'auth_models.freezed.dart';" lib/features/auth/models/auth_models.dart` exits 0.
- `grep -q "part 'auth_models.g.dart';" lib/features/auth/models/auth_models.dart` exits 0.
- `grep -q "@JsonKey(name: 'username')" lib/features/auth/models/auth_models.dart` exits 0.
- `grep -q "class TokenResponse" lib/features/auth/models/auth_models.dart` exits 0.
- `grep -q "class AuthUser" lib/features/auth/models/auth_models.dart` exits 0.
- `grep -q "class WrappedAuthUser" lib/features/auth/models/auth_models.dart` exits 0.
- `grep -q "class TwoFactorVerifyRequest" lib/features/auth/models/auth_models.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Generate model code</title>
<read_first>
- `lib/features/auth/models/auth_models.dart`
- `pubspec.yaml`
- `analysis_options.yaml`
</read_first>
<action>
Run `dart run build_runner build --delete-conflicting-outputs` to generate `auth_models.freezed.dart` and `auth_models.g.dart`. Fix generator or analyzer errors without changing backend JSON keys.
</action>
<acceptance_criteria>
- `dart run build_runner build --delete-conflicting-outputs` exits 0.
- `test -f lib/features/auth/models/auth_models.freezed.dart` exits 0.
- `test -f lib/features/auth/models/auth_models.g.dart` exits 0.
- `grep -q "username" lib/features/auth/models/auth_models.g.dart` exits 0.
- `grep -q "twoFactorRequired" lib/features/auth/models/auth_models.g.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="tdd">
<title>Cover backend JSON shapes</title>
<read_first>
- `lib/features/auth/models/auth_models.dart`
- `.planning/phases/02-networking-and-authentication/02-RESEARCH.md`
- `test/app_smoke_test.dart`
</read_first>
<action>
Add `test/features/auth/auth_models_test.dart` verifying:
- `LoginRequest(email: 'a@b.com', password: 'p', stayLoggedIn: true).toJson()` contains `username: a@b.com`.
- `RegisterRequest` serializes optional group token to JSON key `token`.
- `TokenResponse.fromJson` parses `twoFactorRequired` when true and defaults it to false when missing.
- `WrappedAuthUser.fromJson` unwraps `item`.
- `TwoFactorVerifyRequest` serializes `method: recovery` and `code`.
</action>
<acceptance_criteria>
- `test -f test/features/auth/auth_models_test.dart` exits 0.
- `grep -q "username" test/features/auth/auth_models_test.dart` exits 0.
- `grep -q "WrappedAuthUser" test/features/auth/auth_models_test.dart` exits 0.
- `grep -q "twoFactorRequired" test/features/auth/auth_models_test.dart` exits 0.
- `flutter test test/features/auth/auth_models_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter test test/features/auth/auth_models_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Generated auth models match backend JSON.
- Login uses `username` while UI may still label the field email.
- Current-user wrapper and 2FA payloads are represented.
</success_criteria>
