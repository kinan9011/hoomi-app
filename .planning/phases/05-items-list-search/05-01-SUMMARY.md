---
phase: 05
plan: 01
subsystem: items
tags: ["data-layer", "domain-model", "repository"]
requires: ["04-03"]
provides: ["items-repository"]
tech-stack: ["flutter", "riverpod", "hoomi_api"]
key-files:
  - lib/src/features/items/data/items_repository.dart
  - lib/src/features/items/domain/item_filter.dart
metrics:
  duration: 10m
  completed_date: 2026-04-16
---

# Phase 05 Plan 01: Data Layer for Items Summary

Implemented the domain model and repository for item fetching, supporting paginated access and basic filtering parameters via the `ItemsRepository`.

## Key Changes

### ItemFilter Domain Model
- Created `lib/src/features/items/domain/item_filter.dart`.
- Defined `ItemFilter` class (immutable) with fields: `searchQuery`, `locationIds`, `tagIds`, `status`.
- Included `initial` constructor and `copyWith` method.

### ItemsRepository
- Created `lib/src/features/items/data/items_repository.dart`.
- Injected `ItemsApi` via constructor.
- Implemented `getItems({int page = 1, int pageSize = 20, ItemFilter? filter})`.
- Mapped `ItemFilter` fields to `ItemsApi.v1ItemsGet` parameters:
  - `filter.searchQuery` -> `q`
  - `filter.tagIds` -> `tags`
  - `filter.locationIds` -> `locations`
- Provided `itemsRepositoryProvider` using Riverpod.

## Deviations from Plan

None - plan executed exactly as written.

## Threat Flags

None found.

## Self-Check: PASSED

- [x] ItemFilter domain model exists and is immutable.
- [x] ItemsRepository exists and correctly maps filters to API parameters.
- [x] Both files pass static analysis.
- [x] Commits made for each task.
