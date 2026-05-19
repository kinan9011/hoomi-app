---
phase: 09-payments-and-subscriptions
plan: "04"
subsystem: paywall-ui
tags:
  - flutter
  - go_router
  - responsive
  - l10n
dependency_graph:
  requires:
    - lib/features/payments/data/payment_repository.dart
    - lib/features/payments/data/subscription_status_notifier.dart
  provides:
    - PaywallScreen
    - TierCard
    - FeatureRow
    - PurchaseLoadingButton
    - /subscriptions route
tech_stack:
  added: []
  patterns:
    - responsive card layout via HoomiBreakpoints
    - ConsumerStatefulWidget async purchase actions
key_files:
  created:
    - lib/features/payments/ui/screens/paywall_screen.dart
    - lib/features/payments/ui/widgets/tier_card.dart
    - lib/features/payments/ui/widgets/feature_row.dart
    - lib/features/payments/ui/widgets/purchase_loading_button.dart
  modified:
    - lib/core/routing/app_router.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
metrics:
  completed: "2026-05-14"
  tasks_completed: 2
  files_created: 4
  files_modified: 3
---

# Phase 9 Plan 04 Summary

The paywall flow is live: `/subscriptions` now renders `PaywallScreen` instead of a placeholder, with responsive tier cards for Free, Premium, and Self-Host, desktop/mobile purchase branching, and restore-purchases actions. Supporting paywall copy and semantics were localized in English and Arabic.
