---
phase: 75-production-features
plan: 75-05
subsystem: cancel_token
tags: [cancel-token, dio, riverpod, ops-02]
dependency_graph:
  requires: []
  provides: [CancelToken lifecycle, cancel_token_test]
  affects: [all HTTP-making controllers, items_controller, login_screen, dashboard_screen]
tech_stack:
  patterns:
    - CancelToken field per controller, created in provider factory with ref.onDispose
    - DioExceptionType.cancel caught and returned early
    - Lazy SharedPreferencesAsync initialization via getter to avoid test platform error
key_files:
  created:
    - test/core/cancel_token_test.dart
  modified:
    - lib/features/items/data/items_controller.dart
    - lib/features/auth/ui/login_screen.dart
    - lib/features/dashboard/ui/dashboard_screen.dart
    - test/app_smoke_test.dart
decisions:
  - "SharedPreferencesAsync lazy getter avoids eager platform init that crashes in tests"
  - "dioProvider overridden in smoke test to prevent Riverpod assertNotOutdated race in interceptors"
  - "Dashboard title corrected to use l10n.dashboardHomePulse (was hardcoded 'Home')"
  - "Login screen inner Row given mainAxisSize.min + Flexible Text to fix 18px overflow"
  - "Smoke test adds CollectionController and NotificationsController stubs to suppress HTTP exceptions"
  - "SharedPreferencesAsyncPlatform.instance set to InMemorySharedPreferencesAsync.empty() in setUp"
  - "findsOneWidget relaxed to findsWidgets for duplicated-title scenarios (SliverAppBar + nav)"
metrics:
  completed: "2026-06-14"
  tasks_completed: 3
  tasks_total: 3
  files_created: 1
  files_modified: 4
