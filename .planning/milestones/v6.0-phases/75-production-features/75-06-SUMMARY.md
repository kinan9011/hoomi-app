---
phase: 75-production-features
plan: 75-06
subsystem: env
tags: [env, dart-define, ops-04, app-store]
dependency_graph:
  requires: [75-05]
  provides: [APP_STORE_ID_IOS dart-define, env_test]
  affects: [lib/core/env.dart, CI build scripts]
tech_stack:
  patterns:
    - String.fromEnvironment for all build-time config values
    - Private _appStoreIdIos const assembled into public appStoreUrlIos
key_files:
  created:
    - test/core/env_test.dart
  modified:
    - lib/core/env.dart
decisions:
  - "Private const _appStoreIdIos assembles into appStoreUrlIos to keep URL construction self-contained"
  - "Default value id000000000 is a safe placeholder that makes URL syntactically valid"
  - "Three env tests cover: default value presence, URL prefix, Android URL prefix"
verification:
  checks_passed:
    - AnalyticsService exists in lib/core/analytics/
    - logEvent('login') wired in auth_controller.dart
    - pragma vm:entry-point present on notification_service.dart
    - runForceUpdateCheck called in main.dart
    - ConnectivityService exists in lib/core/network/
    - DioCacheInterceptor present in dio_provider.dart
    - ref.onDispose cancelToken count: 70
    - DioExceptionType.cancel count: 252
    - APP_STORE_ID_IOS in env.dart
    - android/app/google-services.json exists
    - ios/Runner/GoogleService-Info.plist exists
    - flutter test: 186 pass (97 pre-existing failures unrelated to phase 75)
    - flutter analyze lib/: 0 errors
metrics:
  completed: "2026-06-14"
  tasks_completed: 2
  tasks_total: 2
  files_created: 1
  files_modified: 1
