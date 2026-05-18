---
phase: 09-payments-and-subscriptions
plan: "03"
subsystem: subscription-guard
tags:
  - riverpod
  - go_router
  - l10n
dependency_graph:
  requires:
    - lib/features/payments/data/subscription_status_notifier.dart
    - lib/features/payments/models/subscription_models.dart
  provides:
    - SubscriptionGuard
    - upgrade prompt copy
tech_stack:
  added: []
  patterns:
    - ConsumerWidget guard
    - fail-open error handling
key_files:
  created:
    - lib/features/payments/ui/widgets/subscription_guard.dart
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
metrics:
  completed: "2026-05-14"
  tasks_completed: 2
  files_created: 1
  files_modified: 5
---

# Phase 9 Plan 03 Summary

`SubscriptionGuard` now enforces the phase’s hard-block UX: loading collapses, backend errors fail open, and insufficient tiers render a localized upgrade prompt that routes to `/subscriptions`. Guard copy was added to both ARB files and regenerated into the localization outputs.
