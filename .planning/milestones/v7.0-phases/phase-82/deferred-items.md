# Phase 82 Deferred Items

Discovered during plan 05 integration sweep. Out of scope per scope boundary rule.

## Pre-existing Analyze Errors (154 errors, 29 warnings)

All in test files from prior phases. Zero errors in phase 82 production code.

| File | Issue | Count |
|------|-------|-------|
| test/core/websocket/websocket_provider_test.dart | `missing_required_argument` (cancelToken) + `undefined_identifier` (wsEventListenerProvider) | 13 |
| test/core/websocket/websocket_service_test.dart | `undefined_identifier` (environment) | several |
| test/features/scanner/data/scanner_controller_test.dart | not_enough_positional_arguments (ScannerController.new) | 1 |
| test/core/routing/adaptive_shell_shortcuts_test.dart | not_enough_positional_arguments (ServerConfigController.new) | 1 |
| test/core/routing/adaptive_shell_test.dart | not_enough_positional_arguments (ServerConfigController.new) | 1 |
| test/core/routing/app_router_test.dart | not_enough_positional_arguments (ServerConfigController.new) | 1 |
| test/features/auth/auth_app_flow_test.dart | not_enough_positional_arguments (ServerConfigController.new) | 1 |
| test/features/auth/login_screen_test.dart | not_enough_positional_arguments + invalid_override | 2 |
| test/features/locations/floor_plan_controller_test.dart | invalid_override (missing cancelToken) | 2 |
| test/features/analytics/analytics_controller_test.dart | missing_required_argument (cancelToken) | 2 |
| test/features/items/item_form_controller_test.dart | missing_required_argument (cancelToken) | 1 |
| Various .g.dart generated files | use_null_aware_elements (generated code) | many |

**Root cause pattern:** API signatures added `{CancelToken? cancelToken}` in phase 75 (OPS-02) but test mocks were not updated. Also provider renames (wsEventListenerProvider) not reflected in test.

**Recommended fix:** Update all test mock classes to include `{CancelToken? cancelToken}` in overridden method signatures.
