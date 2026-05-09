---
phase: 2
plan: 02-01-add-typed-exceptions
type: execute
wave: 1
depends_on: []
files_modified:
  - lib/core/api/app_exception.dart
  - lib/core/api/api_error_mapper.dart
  - test/core/api/app_exception_test.dart
  - test/core/api/api_error_mapper_test.dart
autonomous: true
requirements:
  - AUTH-02
---

<objective>
Add the shared typed exception hierarchy and HTTP/Dio error mapping foundation used by all Phase 2 repositories and UI error banners.
</objective>

<requirements_addressed>
AUTH-02
</requirements_addressed>

<must_haves>
<truths>
- AUTH-02: API errors map to typed app exceptions for network, server, auth, session expiry, validation, forbidden, and not found cases.
- D-03: Authenticated API `401` should be treated as session expiry so higher layers can clear local auth state.
- UI-SPEC: backend/auth errors appear in a localized top-level banner, not as raw Dio exceptions.
</truths>
</must_haves>

<threat_model>
<assets>
- user credentials and session state
- error details returned by the backend
- downstream repository and controller behavior
</assets>
<threats>
- HIGH: Failing to distinguish `401` from other failures can leave expired sessions active.
- MEDIUM: Surfacing raw server messages can expose implementation details or produce unlocalized UI.
- MEDIUM: Mapping all failures to generic errors prevents field-level validation and recovery flows.
</threats>
<mitigations>
- Add explicit `SessionExpiredException`, `AuthException`, `ValidationException`, `ForbiddenException`, and `NotFoundException`.
- Keep user-facing fallback messages generic and localize UI text at widget layer.
- Unit-test status-code mapping and Dio timeout/connection mapping.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Create app exception hierarchy</title>
<read_first>
- `.planning/phases/02-networking-and-authentication/02-CONTEXT.md`
- `.planning/phases/02-networking-and-authentication/02-RESEARCH.md`
- `lib/core/widgets/error_view.dart`
</read_first>
<action>
Create `lib/core/api/app_exception.dart` with these classes:

- `abstract class AppException implements Exception`
- `NetworkException`
- `ServerException`
- `AuthException`
- `SessionExpiredException`
- `ValidationException`
- `ForbiddenException`
- `NotFoundException`

Every exception must expose `message`, optional `code`, and optional `details`. `ValidationException` must additionally expose `Map<String, List<String>> fieldErrors`. `toString()` must return a concise class name plus message and must not include stack traces.
</action>
<acceptance_criteria>
- `test -f lib/core/api/app_exception.dart` exits 0.
- `grep -q "abstract class AppException implements Exception" lib/core/api/app_exception.dart` exits 0.
- `grep -q "class SessionExpiredException" lib/core/api/app_exception.dart` exits 0.
- `grep -q "class ValidationException" lib/core/api/app_exception.dart` exits 0.
- `grep -q "Map<String, List<String>> fieldErrors" lib/core/api/app_exception.dart` exits 0.
- `grep -q "class ForbiddenException" lib/core/api/app_exception.dart` exits 0.
- `grep -q "class NotFoundException" lib/core/api/app_exception.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Add Dio and HTTP error mapper</title>
<read_first>
- `lib/core/api/app_exception.dart`
- `.planning/phases/02-networking-and-authentication/02-RESEARCH.md`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/sys/validate`
</read_first>
<action>
Create `lib/core/api/api_error_mapper.dart` with an `ApiErrorMapper` class or top-level functions that convert:

- `DioExceptionType.connectionTimeout`, `sendTimeout`, `receiveTimeout`, `connectionError`, and missing response into `NetworkException`
- HTTP 400 into `ValidationException`
- HTTP 401 into `SessionExpiredException`
- HTTP 403 into `ForbiddenException`
- HTTP 404 into `NotFoundException`
- HTTP 500 and higher into `ServerException`
- other HTTP failures into `ServerException`

The mapper must inspect `response.data` when it is a `Map<String, dynamic>` and preserve field errors where present. It must not throw raw `DioException` from mapping functions.
</action>
<acceptance_criteria>
- `test -f lib/core/api/api_error_mapper.dart` exits 0.
- `grep -q "DioExceptionType.connectionTimeout" lib/core/api/api_error_mapper.dart` exits 0.
- `grep -q "SessionExpiredException" lib/core/api/api_error_mapper.dart` exits 0.
- `grep -q "ForbiddenException" lib/core/api/api_error_mapper.dart` exits 0.
- `grep -q "NotFoundException" lib/core/api/api_error_mapper.dart` exits 0.
- `! grep -q "throw DioException" lib/core/api/api_error_mapper.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="tdd">
<title>Cover exception and mapping behavior</title>
<read_first>
- `test/app_smoke_test.dart`
- `lib/core/api/app_exception.dart`
- `lib/core/api/api_error_mapper.dart`
</read_first>
<action>
Add `test/core/api/app_exception_test.dart` and `test/core/api/api_error_mapper_test.dart`.

Tests must verify:
- `ValidationException` stores field errors.
- `SessionExpiredException.toString()` includes the class name and message.
- a `DioException` with status 401 maps to `SessionExpiredException`.
- status 403 maps to `ForbiddenException`.
- status 404 maps to `NotFoundException`.
- timeout/connection exceptions map to `NetworkException`.
</action>
<acceptance_criteria>
- `test -f test/core/api/app_exception_test.dart` exits 0.
- `test -f test/core/api/api_error_mapper_test.dart` exits 0.
- `grep -q "SessionExpiredException" test/core/api/api_error_mapper_test.dart` exits 0.
- `grep -q "ForbiddenException" test/core/api/api_error_mapper_test.dart` exits 0.
- `grep -q "NetworkException" test/core/api/api_error_mapper_test.dart` exits 0.
- `flutter test test/core/api/app_exception_test.dart test/core/api/api_error_mapper_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/core/api/app_exception_test.dart test/core/api/api_error_mapper_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Typed exception classes exist for all AUTH-02 categories.
- Dio/HTTP failures map deterministically.
- Session expiry is distinguishable for the auth controller.
</success_criteria>
