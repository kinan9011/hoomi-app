---
status: diagnosed
phase: 04-dashboard
source:
  - 04-01-SUMMARY.md
  - 04-02-SUMMARY.md
  - 04-03-SUMMARY.md
started: 2026-04-16T17:39:50+00:00
updated: 2026-04-16T17:46:21+00:00
---

## Current Test
<!-- OVERWRITE each test - shows where we are -->

[testing complete]

## Tests

### 1. Dashboard Overview Loads
expected: Opening the dashboard should show the main statistics cards with real values, plus the recent items and maintenance alerts sections. The screen should settle into content or a clear error state, not remain stuck on a loading skeleton.
result: issue
reported: "failed to load dashboard: Apiexception 401: {\"error\":\"authorization header or query is required\"}"
severity: blocker

### 2. Recent Items Strip
expected: The dashboard should show a horizontally scrollable recent items list. Items should render as cards and horizontal scrolling should feel normal without breaking the page layout.
result: blocked
blocked_by: prior-phase
reason: Dashboard screen fails to load due to the authorization error reported in Test 1.

### 3. Maintenance Alerts Rendering
expected: The dashboard should show a maintenance alerts section. Overdue alerts should be visually emphasized, and the section should render consistently even though this phase uses placeholder alert data.
result: blocked
blocked_by: prior-phase
reason: Dashboard screen fails to load due to the authorization error reported in Test 1.

### 4. Pull To Refresh
expected: Pulling down on the dashboard should trigger refresh and return the screen to a usable state, refreshing stats, recent items, and location-based data together without crashing or leaving one section stale forever.
result: blocked
blocked_by: prior-phase
reason: Dashboard screen fails to load due to the authorization error reported in Test 1.

### 5. Responsive Dashboard Layout
expected: On different screen sizes, the dashboard grid should adapt rather than feeling cramped or stretched. Stat cards should rebalance cleanly, and the loading/error views should still look coherent.
result: blocked
blocked_by: prior-phase
reason: Dashboard screen fails to load due to the authorization error reported in Test 1.

## Summary

total: 5
passed: 0
issues: 1
pending: 0
skipped: 0
blocked: 4

## Gaps

- truth: "Opening the dashboard should show the main statistics cards with real values, plus the recent items and maintenance alerts sections. The screen should settle into content or a clear error state, not remain stuck on a loading skeleton."
  status: failed
  reason: "User reported: failed to load dashboard: Apiexception 401: {\"error\":\"authorization header or query is required\"}"
  severity: blocker
  test: 1
  root_cause: "The dashboard renders and starts protected API requests before persisted auth has been hydrated into authControllerProvider, so the Dio auth interceptor sends the initial statistics request without an Authorization header and the backend returns 401."
  artifacts:
    - path: "lib/src/routing/app_router.dart"
      issue: "Keeps /dashboard active while auth status is initial, allowing protected UI to build before auth hydration completes."
    - path: "lib/src/features/authentication/presentation/auth_controller.dart"
      issue: "Loads the persisted token asynchronously after returning AuthState.initial(), creating a startup window with no in-memory token."
    - path: "lib/src/services/dio_provider.dart"
      issue: "Adds Authorization only from the current in-memory auth state, which is null during startup."
    - path: "lib/src/features/dashboard/presentation/dashboard_screen.dart"
      issue: "Starts the dashboard stats provider immediately on build, before auth readiness is guaranteed."
  missing:
    - "Gate protected route rendering or dashboard data fetching until auth initialization completes."
    - "Ensure the initial dashboard request cannot be sent without a hydrated bearer token."
    - "Add verification coverage for cold-start authenticated launch into the dashboard."
  debug_session: ".planning/debug/dashboard-auth-401.md"
