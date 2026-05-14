---
phase: 09-payments-and-subscriptions
plan: "02"
subsystem: payments-repository-and-deeplinks
tags:
  - dio
  - in_app_purchase
  - app_links
  - url_launcher
dependency_graph:
  requires:
    - lib/features/payments/models/subscription_models.dart
    - lib/core/app.dart
  provides:
    - PaymentRepository
    - mobile restore flow
    - desktop checkout launcher
    - hoomi URL scheme plumbing
tech_stack:
  added:
    - app_links
  patterns:
    - guarded Dio repository
    - app lifetime deep-link listener
key_files:
  created:
    - lib/features/payments/data/payment_repository.dart
  modified:
    - lib/core/app.dart
    - android/app/src/main/AndroidManifest.xml
    - ios/Runner/Info.plist
    - macos/Runner/Info.plist
    - linux/runner/my_application.cc
    - linux/flutter/generated_plugin_registrant.cc
    - linux/flutter/generated_plugins.cmake
    - macos/Flutter/GeneratedPluginRegistrant.swift
    - windows/flutter/generated_plugin_registrant.cc
    - windows/flutter/generated_plugins.cmake
decisions:
  - "The concrete codebase uses lib/core/app.dart rather than lib/app.dart, so deep-link wiring landed there."
  - "app_links 7.0.0 does not expose registerProtocolHandler(), so the runtime integration relies on the package's existing platform registration instead of the plan's Windows-specific call."
metrics:
  completed: "2026-05-14"
  tasks_completed: 3
  files_created: 1
  files_modified: 10
---

# Phase 9 Plan 02 Summary

`PaymentRepository` now handles subscription status fetches, mobile IAP purchase calls, desktop Stripe checkout launch, restore purchases, and bare-Dio self-host health checks. The app lifetime deep-link listener was wired into `lib/core/app.dart`, and the native `hoomi://` scheme configuration was added for Android, iOS, macOS, and Linux; generated desktop plugin registrants were updated as part of dependency installation.
