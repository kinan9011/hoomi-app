---
phase: 01
plan: 03
subsystem: networking
tags: [dio, riverpod, api, bridge]
requires: [CORE-03, CORE-04]
provides: [NET-01, NET-02]
affects: [ApiClient, AuthClient]
tech-stack: [dio, riverpod, http-bridge]
key-files:
  - lib/src/services/dio_provider.dart
  - lib/src/services/api_client_provider.dart
metrics:
  duration: 45m
  completed_date: "2024-05-23"
---

# Phase 01 Plan 03: Networking Infrastructure Summary

## Objective
Configured the Dio networking layer with interceptors for authentication, logging, and error mapping. Provided a bridge to allow the generated `hoomi_api` package to benefit from these Dio features.

## Key Changes

### Dio Configuration & Interceptors
- Created `lib/src/services/dio_provider.dart`.
- Configured `dioProvider` with `Env.defaultBaseUrl` and `Env.requestTimeoutSeconds`.
- Implemented `AuthInterceptor` to inject JWT tokens from `authTokenProvider`.
- Implemented `LoggingInterceptor` using `developer.log` for lightweight request/response tracking.
- Implemented `ErrorInterceptor` to map `DioException` to domain-specific `AppException` subclasses (`AuthException`, `NetworkException`, `ServerException`, `ValidationException`).

### Dio-to-http Bridge
- Implemented `DioHttpClientAdapter` in `lib/src/services/api_client_provider.dart`.
- This adapter allows the `hoomi_api`'s `ApiClient` (which uses `http.Client`) to route all requests through the configured `Dio` instance.
- Updated `hoomiApiProvider` to use this bridge.
- Removed the legacy `AuthClient` as token injection is now handled by Dio interceptors.

## Deviations from Plan
- **Robust Validation Error Parsing**: Added a helper method `_parseValidationErrors` to handle various formats of validation errors from the backend.
- **Selective Status Validation**: Configured `DioHttpClientAdapter` with `validateStatus: (status) => true` to allow the generated `ApiClient` to perform its own status code checks and body decoding, while still benefiting from Dio's interceptors for headers and logging.

## Verification Results
- `flutter analyze` passed for `dio_provider.dart` and `api_client_provider.dart`.
- T-01-03-02 (Information Disclosure) mitigated by logging only metadata (method, path, status) and avoiding request/response bodies.

## Self-Check: PASSED
- [x] `lib/src/services/dio_provider.dart` exists.
- [x] `lib/src/services/api_client_provider.dart` updated.
- [x] Commits made for each task.
