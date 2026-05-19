---
phase: 09-payments-and-subscriptions
plan: "05"
subsystem: self-host-wizard-and-profile-badge
tags:
  - flutter
  - riverpod
  - l10n
dependency_graph:
  requires:
    - lib/features/payments/data/payment_repository.dart
    - lib/core/api/server_config_provider.dart
  provides:
    - SelfHostPurchaseScreen
    - SelfHostPurchaseController
    - WizardStepIndicator
    - HealthCheckResultView
    - TierBadge
tech_stack:
  added: []
  patterns:
    - autoDispose StateNotifierProvider
    - step-based wizard UI
key_files:
  created:
    - lib/features/payments/ui/screens/self_host_purchase_screen.dart
    - lib/features/payments/data/self_host_purchase_controller.dart
    - lib/features/payments/ui/widgets/wizard_step_indicator.dart
    - lib/features/payments/ui/widgets/health_check_result_view.dart
    - lib/features/payments/ui/widgets/tier_badge.dart
  modified:
    - lib/features/profile/ui/profile_screen.dart
    - lib/core/routing/app_router.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
metrics:
  completed: "2026-05-14"
  tasks_completed: 2
  files_created: 5
  files_modified: 4
---

# Phase 9 Plan 05 Summary

The self-host purchase wizard and profile tier display are implemented. Users can now launch the dedicated self-host flow, validate and persist a custom server URL after a successful health check, and see the current subscription tier badge in the profile header.
