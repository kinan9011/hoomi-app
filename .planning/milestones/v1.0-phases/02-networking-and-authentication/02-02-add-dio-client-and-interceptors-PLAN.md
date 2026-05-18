---
phase: 2
plan: 02-02-add-dio-client-and-interceptors
type: execute
wave: 2
depends_on:
  - 02-01-add-typed-exceptions
files_modified:
  - pubspec.yaml
  - pubspec.lock
  - lib/core/api/server_url.dart
  - lib/core/api/server_config_provider.dart
  - lib/core/api/auth_token_store.dart
  - lib/core/api/dio_provider.dart
  - lib/core/api/interceptors/auth_interceptor.dart
  - lib/core/api/interceptors/error_interceptor.dart
  - test/core/api/server_url_test.dart
  - test/core/api/dio_provider_test.dart
autonomous: true
requirements:
  - AUTH-01
  - AUTH-02
---

<objective>
Create the shared Dio networking layer: server URL validation/persistence, token store, Dio provider, auth interceptor, mapped error interceptor, JSON headers, timeouts, and debug logging.
</objective>

<requirements_addressed>
AUTH-01, AUTH-02
</requirements_addressed>

<must_haves>
<truths>
- AUTH-01: Dio client is configured with base URL, timeouts, JSON headers, auth interception, error mapping, and logging for debug.
- AUTH-02: API errors map to typed app exceptions.
- D-02: Store and send `TokenResponse.token` exactly as returned, including the `Bearer ` prefix.
- D-05: Login screen server URL is editable in Phase 2.
- D-06: Validate server URLs as absolute `http://` or `https://`; allow HTTP with an insecure warning.
- D-08: Persist custom server URL in non-secure preferences via `Env.customServerUrlKey`; credentials/tokens stay in secure storage.
</truths>
</must_haves>

<threat_model>
<assets>
- auth token in secure storage
- custom server URL in preferences
- outgoing authorization headers
- network error classification
</assets>
<threats>
- HIGH: Double-prefixing `Bearer ` breaks all authenticated requests.
- HIGH: Persisting tokens in preferences leaks credentials.
- MEDIUM: Accepting non-HTTP(S) URLs can route credentials to invalid schemes.
- MEDIUM: Static or stale Dio base URLs can keep using the wrong server after a change.
</threats>
<mitigations>
- Auth interceptor injects stored token verbatim.
- Token store reads/writes only `FlutterSecureStorage` with `Env.authTokenKey`.
- Server URL validator accepts only absolute `http` or `https`.
- Dio provider watches server config so changes recreate the client.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add non-secure preferences dependency for server URL</title>
<read_first>
- `pubspec.yaml`
- `pubspec.lock`
- `.planning/phases/02-networking-and-authentication/02-RESEARCH.md`
</read_first>
<action>
Add `shared_preferences: ^2.3.5` to `pubspec.yaml` dependencies because D-08 requires non-secure custom server URL persistence. Run `flutter pub get` to update `pubspec.lock`.
</action>
<acceptance_criteria>
- `grep -q "shared_preferences:" pubspec.yaml` exits 0.
- `flutter pub get` exits 0.
- `grep -q "shared_preferences" pubspec.lock` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add server URL validation and persistence providers</title>
<read_first>
- `lib/core/env.dart`
- `lib/core/auth/secure_storage_provider.dart`
- `.planning/phases/02-networking-and-authentication/02-CONTEXT.md`
- `.planning/phases/02-networking-and-authentication/02-RESEARCH.md`
</read_first>
<action>
Create `lib/core/api/server_url.dart` with:
- `enum ServerUrlStatus { validHttps, validHttpInsecure, invalid }`
- `class ServerUrlValidationResult`
- `ServerUrlValidationResult validateServerUrl(String value)`
- normalization that trims trailing whitespace and removes a trailing slash for storage/client use.

Create `lib/core/api/server_config_provider.dart` with Riverpod providers that:
- default to `Env.defaultBaseUrl`;
- load/save custom URL using `Env.customServerUrlKey`;
- expose current normalized base URL;
- expose validation status so UI can show insecure HTTP warning.

Use non-secure `SharedPreferences`/`SharedPreferencesAsync` only for the server URL. Do not store tokens here.
</action>
<acceptance_criteria>
- `test -f lib/core/api/server_url.dart` exits 0.
- `grep -q "enum ServerUrlStatus" lib/core/api/server_url.dart` exits 0.
- `grep -q "validHttpInsecure" lib/core/api/server_url.dart` exits 0.
- `grep -q "validateServerUrl" lib/core/api/server_url.dart` exits 0.
- `test -f lib/core/api/server_config_provider.dart` exits 0.
- `grep -q "Env.defaultBaseUrl" lib/core/api/server_config_provider.dart` exits 0.
- `grep -q "Env.customServerUrlKey" lib/core/api/server_config_provider.dart` exits 0.
- `! grep -q "Env.authTokenKey" lib/core/api/server_config_provider.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Add secure auth token store</title>
<read_first>
- `lib/core/auth/secure_storage_provider.dart`
- `lib/core/env.dart`
- `.planning/phases/02-networking-and-authentication/02-CONTEXT.md`
</read_first>
<action>
Create `lib/core/api/auth_token_store.dart` with an `AuthTokenStore` class and Riverpod provider. It must use `secureStorageProvider` and `Env.authTokenKey` only.

Methods:
- `Future<String?> readToken()`
- `Future<void> writeToken(String token)`
- `Future<void> clearToken()`

Do not add an attachment token key or persistence API in Phase 2.
</action>
<acceptance_criteria>
- `test -f lib/core/api/auth_token_store.dart` exits 0.
- `grep -q "class AuthTokenStore" lib/core/api/auth_token_store.dart` exits 0.
- `grep -q "Env.authTokenKey" lib/core/api/auth_token_store.dart` exits 0.
- `grep -q "secureStorageProvider" lib/core/api/auth_token_store.dart` exits 0.
- `! grep -q "attachmentToken" lib/core/api/auth_token_store.dart` exits 0.
</acceptance_criteria>
</task>

<task id="04" type="execute">
<title>Add Dio provider and interceptors</title>
<read_first>
- `lib/core/api/app_exception.dart`
- `lib/core/api/api_error_mapper.dart`
- `lib/core/api/server_config_provider.dart`
- `lib/core/api/auth_token_store.dart`
- `lib/core/env.dart`
- `pubspec.yaml`
</read_first>
<action>
Create:
- `lib/core/api/interceptors/auth_interceptor.dart`
- `lib/core/api/interceptors/error_interceptor.dart`
- `lib/core/api/dio_provider.dart`

`AuthInterceptor` must read the token from `AuthTokenStore` and set `options.headers['Authorization'] = token` when token is non-null/non-empty. It must not prefix `Bearer `.

`ErrorInterceptor` must convert Dio errors through `ApiErrorMapper` and reject with the mapped typed exception.

`dioProvider` must configure:
- `BaseOptions(baseUrl: currentBaseUrl)`
- connect, receive, and send timeouts using `Env.requestTimeoutSeconds`
- headers `Accept: application/json` and `Content-Type: application/json`
- `AuthInterceptor`
- `ErrorInterceptor`
- `LogInterceptor` only when `kDebugMode`
</action>
<acceptance_criteria>
- `test -f lib/core/api/dio_provider.dart` exits 0.
- `test -f lib/core/api/interceptors/auth_interceptor.dart` exits 0.
- `test -f lib/core/api/interceptors/error_interceptor.dart` exits 0.
- `grep -q "Authorization" lib/core/api/interceptors/auth_interceptor.dart` exits 0.
- `! grep -q "Bearer \\$token" lib/core/api/interceptors/auth_interceptor.dart` exits 0.
- `grep -q "Env.requestTimeoutSeconds" lib/core/api/dio_provider.dart` exits 0.
- `grep -q "application/json" lib/core/api/dio_provider.dart` exits 0.
- `grep -q "kDebugMode" lib/core/api/dio_provider.dart` exits 0.
- `grep -q "ApiErrorMapper" lib/core/api/interceptors/error_interceptor.dart` exits 0.
</acceptance_criteria>
</task>

<task id="05" type="tdd">
<title>Cover URL validation and core Dio behavior</title>
<read_first>
- `lib/core/api/server_url.dart`
- `lib/core/api/dio_provider.dart`
- `lib/core/api/interceptors/auth_interceptor.dart`
- `test/core/api/api_error_mapper_test.dart`
</read_first>
<action>
Add `test/core/api/server_url_test.dart` and `test/core/api/dio_provider_test.dart`.

Tests must verify:
- `http://localhost:7745` is valid HTTPS.
- `http://localhost:8080` is valid HTTP insecure.
- `ftp://example.com` is invalid.
- whitespace is trimmed and trailing slash is normalized.
- auth interceptor injects a token value exactly, e.g. `Bearer abc`, without double-prefixing.
</action>
<acceptance_criteria>
- `test -f test/core/api/server_url_test.dart` exits 0.
- `test -f test/core/api/dio_provider_test.dart` exits 0.
- `grep -q "validHttpInsecure" test/core/api/server_url_test.dart` exits 0.
- `grep -q "Bearer abc" test/core/api/dio_provider_test.dart` exits 0.
- `! grep -q "Bearer Bearer" test/core/api/dio_provider_test.dart` exits 0.
- `flutter test test/core/api/server_url_test.dart test/core/api/dio_provider_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter pub get`
- `flutter test test/core/api/server_url_test.dart test/core/api/dio_provider_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Dio is configured once through Riverpod and follows server URL changes.
- Auth token persistence uses secure storage only.
- Custom server URL persistence uses non-secure preferences only.
- Error mapping and auth header injection are wired into Dio.
</success_criteria>
