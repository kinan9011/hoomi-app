---
quick: 260802-oej
phase: quick-260802-oej
plan: 01
type: tdd
subsystem: items
tags: [items, query, parentIds, f-001, c-001, d-002]
requirements: [F-001]
key-files:
  modified:
    - lib/features/items/models/item_models.dart
    - test/features/items/item_models_test.dart
decisions:
  - "Keep Dart property `parentId` (single selection); emit `parentIds: [parentId!]` to match backend contract and existing multi-value convention (`locations`, `tags`)."
  - "Leave Freezed/JSON generated files and `CachedItemsRepository.raw['parentId']` (cached JSON key, not HTTP query) untouched."
metrics:
  duration: ~3min
  tasks: 1
  files: 2
  commit: 4b0234ba
---

# Quick 260802-oej Plan 01: F-001/C-001/D-002 Item Parent Filter Fix

## Summary

Corrected `ItemsQuery.toQueryParameters` so a single selected parent serializes as the backend's plural `parentIds` query key (`['parent-1']`) instead of the silently-ignored singular `parentId`. A focused regression assertion now locks the contract, and the default empty-parent query path remains unchanged.

## One-liner

`ItemsQuery(parentId: x)` now emits `parentIds=[x]` so the sub-items request reaches the backend's parentIds filter.

## RED Evidence

```bash
flutter test --no-pub test/features/items/item_models_test.dart \
  --plain-name 'ItemsQuery serializes defaults and backend parameter names'
```

```
00:00 +0 -1: item models ItemsQuery serializes defaults and backend parameter names [E]
  Expected: {'page': 1, 'pageSize': 25, 'orderBy': 'createdAt', 'parentIds': ['parent-1']}
    Actual: {'page': 1, 'pageSize': 25, 'orderBy': 'createdAt', 'parentId': 'parent-1'}
     Which: is missing map key 'parentIds'
```

The assertion failed before the fix because the map contained the unsupported singular key and lacked the backend's plural key.

## GREEN Evidence

```bash
flutter test --no-pub test/features/items/item_models_test.dart
```

```
00:00 +13: All tests passed!
```

13/13 tests pass, including the existing default and multi-filter serialization tests.

## Verification Results

| Command | Result |
|---|---|
| `dart format --output=none --set-exit-if-changed lib/features/items/models/item_models.dart test/features/items/item_models_test.dart` | Formatted 2 files (0 changed) |
| `flutter test --no-pub test/features/items/item_models_test.dart` | All tests passed (13/13) |
| `flutter analyze --no-pub lib/features/items/models/item_models.dart test/features/items/item_models_test.dart` | No issues found! |

## Final Diff Scope

```bash
git diff --name-only -- lib/features/items/models/item_models.dart test/features/items/item_models_test.dart
```

- `lib/features/items/models/item_models.dart` (1 line)
- `test/features/items/item_models_test.dart` (11 lines, single test extension)

Generated Freezed/JSON files (`item_models.freezed.dart`, `item_models.g.dart`) were not touched. No planning docs staged.

## Scope Confirmation

- F-001 (item filter contract), C-001 (contract alignment), and D-002 (data-integrity risk from ignored filter) are closed.
- All other audit findings remain at their existing dispositions per the plan's `<scope_boundary>` section; none were modified or represented as resolved.

## Commit

- `4b0234ba` — `fix(260802-oej): serialize ItemsQuery parent filter as backend parentIds`

## Summary Path

`.planning/quick/260802-oej-i-want-you-to-plan-a-fixes-for-the-issue/260802-oej-SUMMARY.md`
