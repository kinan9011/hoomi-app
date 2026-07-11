# Phase 75: Production Features — Discussion Log

**Mode:** --auto (autonomous, no user interaction)
**Date:** 2026-06-14

## Areas Discussed

### 1. Analytics SDK (PROD-02)
- **Q:** "firebase_analytics directly or abstract AnalyticsService?"
- **Selected:** AnalyticsService abstraction + firebase_analytics impl behind ENABLE_ANALYTICS flag (recommended default)
- **Reason:** Env.enableAnalytics already exists as false; pattern matches sentry_flutter initialization approach already in codebase

### 2. Push Notifications (PROD-03)
- **Q:** "Full FCM + local notifications or minimal stub?"
- **Selected:** Full implementation: firebase_messaging + flutter_local_notifications, all 3 states (recommended)
- **Reason:** REQUIREMENTS.md explicitly names firebase_messaging + flutter_local_notifications; all 3 states required

### 3. connectivity_plus re-add (PROD-08 / OPS-03)
- **Q:** "Re-add after CQ-03 removal or use Dio error detection?"
- **Selected:** Re-add connectivity_plus — PROD-08 explicitly requires it; OPS-03 satisfied by active use (recommended)
- **Note:** Removed in phase 74 for CQ-03 (unused at that time); now actively used satisfies OPS-03

### 4. App Store iOS URL (OPS-04)
- **Q:** "Keep placeholder or convert to dart-define?"
- **Selected:** Convert appStoreUrlIos to String.fromEnvironment('APP_STORE_ID_IOS') with id000000000 default (recommended)
- **Reason:** Structurally correct, deploy-time replaceable without code changes

### 5. CancelToken scope (OPS-02)
- **Q:** "All 345 calls or top controllers only?"
- **Selected:** All StateNotifier/AsyncNotifier controllers in lib/features/ get _cancelToken, disposed in ref.onDispose() (recommended)
- **Reason:** REQUIREMENTS.md says "all Dio calls" — mechanical sweep is the correct approach

### 6. Force-update dialog (PROD-06)
- **Q:** "Blocking dialog or dismissable banner?"
- **Selected:** Blocking dialog on launch when server min_version > client version; network failure does NOT block launch (recommended)
- **Reason:** Force-update must actually block stale clients; but network errors should not lock users out

## Deferred Ideas
- workmanager for background alerts — Phase 77 (PROD-07)
- Deep link expansion — Phase 77 (PROD-09)
- Firebase Remote Config — out of scope
