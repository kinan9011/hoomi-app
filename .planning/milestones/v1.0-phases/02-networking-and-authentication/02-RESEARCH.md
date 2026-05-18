# Phase 02 Research: Networking and Authentication

**Created:** 2026-05-09
**Phase:** 02 - Networking and Authentication
**Status:** complete

## Research Question

What does the executor need to know to plan Phase 2 well: Dio HTTP client, interceptor chain, typed exceptions, base repository pattern, full auth flow, and auth screens?

## Scope Inputs

- Phase goal: Dio client, interceptors, typed exceptions, base repository pattern, auth flow, and auth screens.
- Requirements: AUTH-01 through AUTH-08.
- Locked decisions: D-01 through D-16 in `02-CONTEXT.md`.
- UI contract: `02-UI-SPEC.md`.
- Current app state: Phase 1 completed with `lib/core/`, `lib/features/`, Terracotta theme, foundation widgets, localization, and a minimal `MaterialApp` shell.

## Backend Findings

### Base Routing

The backend mounts API v1 routes under `/api/v1`. The unauthenticated reachability endpoint exists at:

- `GET /api/v1/status`

Auth endpoints needed in this phase:

- `POST /api/v1/users/login`
- `POST /api/v1/users/register`
- `POST /api/v1/users/logout`
- `GET /api/v1/users/self`
- `POST /api/v1/users/self/2fa/verify`

The backend also exposes `POST /api/v1/users/refresh`, but Phase 2 decisions explicitly avoid token refresh. `401` should clear local auth state instead.

### Login Request and Token Response

Backend login accepts JSON when `Content-Type: application/json`:

```json
{
  "username": "user@example.com",
  "password": "password",
  "stayLoggedIn": true
}
```

The Flutter UI may label the field as email, but repository payload must send `username`.

Successful login returns:

```json
{
  "token": "Bearer <raw-token>",
  "expiresAt": "2026-05-09T...",
  "attachmentToken": "...",
  "twoFactorRequired": false
}
```

Phase 2 must store and send `token` exactly as returned, including the `Bearer ` prefix. The Dio auth interceptor should set:

```dart
options.headers['Authorization'] = token;
```

and must not prepend another `Bearer `.

### Registration Request

Registration accepts:

```json
{
  "token": "optional-invitation-token",
  "name": "User Name",
  "email": "user@example.com",
  "password": "password"
}
```

The endpoint returns HTTP 204 on success. The repository should model success as `Future<void>` and the UI should return to login with a localized success message unless executor chooses a tighter state transition inside the auth controller.

### Current User Response

`GET /api/v1/users/self` returns a wrapper:

```json
{
  "item": {
    "id": "...",
    "name": "...",
    "email": "...",
    "isSuperuser": false,
    "isBlocked": false,
    "defaultGroupId": "...",
    "groupIds": [],
    "isOwner": false,
    "oidcIssuer": null,
    "oidcSubject": null,
    "permissions": [],
    "groupRole": ""
  }
}
```

The Flutter model should include only fields needed by Phase 2 plus forward-compatible optional fields. Parsing must unwrap `item` in the repository, not in UI widgets.

### Login-Time 2FA

`POST /api/v1/users/self/2fa/verify` is protected by the pending token returned from login. Request body:

```json
{
  "method": "totp",
  "code": "123456"
}
```

or:

```json
{
  "method": "recovery",
  "code": "ABCD-EFGH"
}
```

The endpoint returns a normal `TokenResponse` with a final token. The controller must then call `/users/self` before marking the app authenticated.

## Flutter Architecture Findings

### Current Phase 1 Foundation

Relevant files available now:

- `lib/core/app.dart` - `ConsumerWidget` using `MaterialApp`, localization delegates, and Phase 1 placeholder.
- `lib/core/env.dart` - `defaultBaseUrl`, `customServerUrlKey`, `authTokenKey`, and timeout constants.
- `lib/core/auth/secure_storage_provider.dart` - Riverpod provider for `FlutterSecureStorage`.
- `lib/core/theme/*` - Terracotta tokens, status colors, spacing, typography, shadows.
- `lib/core/widgets/loading_view.dart`, `error_view.dart`, `empty_state_view.dart`, `hoomi_card.dart`.
- `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb` - seeded auth keys, but Phase 2 UI contract requires many more keys.

### Dependency Gap

The project has Dio, Riverpod codegen, freezed/json_serializable, secure storage, and `pinput`. It does not currently list `shared_preferences`, yet D-08 requires non-secure server URL persistence. Phase 2 should add `shared_preferences: ^2.3.5` or newer compatible 2.x and introduce a `SharedPreferencesAsync`/provider wrapper for the custom server URL.

### Recommended File Layout

Shared network/auth infrastructure:

- `lib/core/api/app_exception.dart`
- `lib/core/api/api_error_mapper.dart`
- `lib/core/api/server_url.dart`
- `lib/core/api/server_config_provider.dart`
- `lib/core/api/auth_token_store.dart`
- `lib/core/api/dio_provider.dart`
- `lib/core/api/interceptors/auth_interceptor.dart`
- `lib/core/api/interceptors/error_interceptor.dart`

Feature auth:

- `lib/features/auth/models/auth_models.dart`
- `lib/features/auth/models/auth_models.freezed.dart`
- `lib/features/auth/models/auth_models.g.dart`
- `lib/features/auth/data/auth_repository.dart`
- `lib/features/auth/auth_controller.dart`
- `lib/features/auth/ui/auth_form_shell.dart`
- `lib/features/auth/ui/login_screen.dart`
- `lib/features/auth/ui/register_screen.dart`
- `lib/features/auth/ui/two_factor_screen.dart`
- `lib/features/auth/ui/authenticated_placeholder_screen.dart`

Tests:

- `test/core/api/app_exception_test.dart`
- `test/core/api/server_url_test.dart`
- `test/core/api/api_error_mapper_test.dart`
- `test/features/auth/auth_repository_test.dart`
- `test/features/auth/auth_controller_test.dart`
- `test/features/auth/auth_screens_test.dart`

## Implementation Guidance

### Typed Exceptions

Use a sealed-ish hierarchy based on normal Dart classes rather than generated unions unless the executor has a strong reason to add generation. Keep this lightweight and reusable:

- `AppException`
- `NetworkException`
- `ServerException`
- `AuthException`
- `SessionExpiredException`
- `ValidationException`
- `ForbiddenException`
- `NotFoundException`

The mapper should convert Dio/HTTP failures deterministically:

- no response / connection / timeout => `NetworkException`
- 400 with field payload => `ValidationException`
- 401 => `SessionExpiredException`
- 403 => `ForbiddenException`
- 404 => `NotFoundException`
- 500+ => `ServerException`

The phase should not surface raw Dio errors to UI.

### Dio Client

Configure one app Dio provider with:

- `baseUrl` from server config provider, defaulting to `Env.defaultBaseUrl`.
- connect/receive/send timeouts from `Env.requestTimeoutSeconds`.
- JSON `Accept` and `Content-Type` headers.
- auth interceptor that injects stored token when present.
- error interceptor that maps errors into typed exceptions.
- debug logging only when `kDebugMode`.

Avoid global mutable Dio; server URL changes should invalidate/recreate the provider.

### Session State

Recommended auth states:

- `checkingSession`
- `unauthenticated`
- `authenticating`
- `twoFactorRequired`
- `authenticated`
- `failure`

The controller should:

- load persisted token on build/session check;
- call `/users/self` before becoming authenticated;
- persist final token only when keep-signed-in is true;
- keep pending 2FA token in memory only;
- clear stored token and memory token on session check failure, logout, or authenticated `401`;
- never persist `attachmentToken` in Phase 2.

### UI Planning Notes

The UI-SPEC is detailed enough to drive implementation without new design decisions. Key constraints:

- all copy must be localized in English and Arabic;
- mobile auth forms are direct form surfaces; desktop may use one `HoomiCard`;
- max form width is 420;
- 2FA must include authenticator and recovery-code modes;
- social/OIDC buttons are out of scope;
- post-login destination is a profile-summary placeholder with logout.

## Validation Architecture

Phase 2 has enough logic to require layered automated validation:

1. Unit tests for URL validation, error mapping, token storage policy, and auth state transitions.
2. Repository tests using a fake Dio adapter or mocked `Dio` behavior, validating exact endpoints and payload keys.
3. Widget tests for login, register, 2FA, and authenticated placeholder copy/states.
4. Full verification commands after all plans:
   - `flutter gen-l10n`
   - `dart run build_runner build --delete-conflicting-outputs`
   - `flutter analyze --no-fatal-infos`
   - `flutter test`
   - Linux smoke run/build when feasible.

Critical acceptance checks should include exact grep-verifiable facts:

- login payload uses `username`;
- token interceptor does not double-prefix `Bearer `;
- 2FA payload supports both `method: "totp"` and `method: "recovery"`;
- `/users/self` parsing unwraps `item`;
- all UI copy keys exist in both ARB files.

## Risks and Mitigations

| Risk | Impact | Mitigation |
|------|--------|------------|
| Double-prefixing bearer token | all authenticated calls fail | store and inject `TokenResponse.token` exactly as returned |
| Treating email as backend key | login fails | UI label can say email, repository sends `username` |
| Persisting pending 2FA token | security regression | keep pending token only in controller memory |
| Building GoRouter shell early | Phase 2 scope creep | app wiring remains `MaterialApp` home switch only |
| Missing `shared_preferences` dependency | server URL persistence impossible | add dependency in networking/client plan |
| Hardcoded auth copy | l10n regression | every screen plan requires ARB keys in both English and Arabic |

## Research Complete

This phase is ready for planning with research, UI contract, and backend endpoint semantics captured.
