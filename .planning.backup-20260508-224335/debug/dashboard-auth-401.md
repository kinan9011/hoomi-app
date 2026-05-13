---
status: investigating
trigger: "Phase 04 dashboard UAT blocker: dashboard fails to load with ApiException 401 authorization header or query is required"
created: 2026-04-16T00:00:00+02:00
updated: 2026-04-16T00:00:00+02:00
---

## Current Focus

hypothesis: the first dashboard request is sent before persisted auth state is hydrated, so the interceptor sees a null token and omits the Authorization header, producing the 401
test: compare router/dashboard startup timing against how the Dio interceptor sources the bearer token
expecting: if true, protected dashboard fetches can start while auth state is `initial`, and those requests will go out without a header even though a token may exist in secure storage
next_action: finalize diagnosis with file-level evidence and return root cause

## Symptoms

expected: Opening the dashboard should show the main statistics cards with real values, plus the recent items and maintenance alerts sections. The screen should settle into content or a clear error state, not remain stuck on a loading skeleton.
actual: failed to load dashboard: ApiException 401: {"error":"authorization header or query is required"}
errors: ApiException 401: authorization header or query is required
reproduction: Test 1 in UAT
started: Discovered during UAT

## Eliminated

- hypothesis: the dashboard uses a separate unauthenticated API client
  evidence: dashboardRepositoryProvider builds StatisticsApi and ItemsApi from the shared hoomiApiProvider, which wraps the shared dioProvider with AuthInterceptor
  timestamp: 2026-04-16T00:00:00+02:00

## Evidence

- timestamp: 2026-04-16T00:00:00+02:00
  checked: lib/src/features/dashboard/presentation/dashboard_controller.dart
  found: dashboardRepositoryProvider constructs StatisticsApi and ItemsApi from hoomiApiProvider, and dashboardStatsProvider fetches immediately when DashboardScreen watches it
  implication: dashboard data loading begins as soon as the dashboard screen builds

- timestamp: 2026-04-16T00:00:00+02:00
  checked: lib/src/services/api_client_provider.dart and lib/src/services/dio_provider.dart
  found: hoomiApiProvider routes generated API calls through dioProvider, and AuthInterceptor only adds `Authorization` when `ref.read(authControllerProvider).token` is non-null
  implication: bearer auth depends entirely on in-memory auth state being populated before the request starts

- timestamp: 2026-04-16T00:00:00+02:00
  checked: lib/src/features/authentication/presentation/auth_controller.dart
  found: AuthController.build() always returns `AuthState.initial()` first and only later schedules `loadInitialState()` via `Future.microtask`, which reads the persisted token asynchronously
  implication: there is a startup window where a valid stored token exists but auth state still has `token == null`

- timestamp: 2026-04-16T00:00:00+02:00
  checked: lib/src/routing/app_router.dart and lib/src/features/dashboard/presentation/dashboard_screen.dart
  found: the router allows navigation to remain on `/dashboard` while auth status is `initial` (`return null`), and DashboardScreen immediately watches dashboardStatsProvider
  implication: the protected dashboard request can fire during the auth initialization window before the token is attached

- timestamp: 2026-04-16T00:00:00+02:00
  checked: UAT failure message
  found: backend responds `401` with `authorization header or query is required`
  implication: the server is rejecting the request specifically because the auth credential is missing, matching the startup timing gap above

## Resolution

root_cause: Dashboard startup races ahead of auth hydration. The router renders `/dashboard` while AuthController is still in `initial`, but AuthInterceptor only reads the in-memory token from authControllerProvider. Because that token is loaded asynchronously from secure storage after build, the first statistics request can be sent with no Authorization header, and the backend returns 401.
fix:
verification:
files_changed: []
