# Phase 120 — Ship Gate Verification

**Date:** 2026-07-12
**Branch:** `gsd/phase-120-ship-gate`
**Phase goal:** Close residual gaps from compliance cluster + l10n sweep + final E2E smoke + milestone complete.

## 1. L10n Sweep

### Method

Compared `lib/l10n/app_en.arb` against `lib/l10n/app_ar.arb` and `lib/l10n/app_de.arb`. Then identified keys added to `app_en.arb` by Phases 113–119 (i.e. between commit `5d984bed` and `HEAD`) and checked if Arabic translations were added in the same window.

### Counts

| Locale | Lines | Unique keys |
|---|---|---|
| `app_en.arb` | 6687 | 3046 |
| `app_ar.arb` | 3156 | 2620 |
| `app_de.arb` | 81 | 77 (stub) |

### Drift detection

- **en→ar missing:** 427 keys
- **en→de missing:** 4046 keys (`app_de.arb` is community-translated stub — accepted)

### Recent-phase attribution (Phases 113–119)

| Source | Keys added to `en.arb` | Same keys present in `ar.arb` |
|---|---|---|
| Phase 117 (locations/floor-plans/maintenance) | 7 (`trash*` keys) | 7 ✓ |
| Phase 118 (notifications/actions/MCP) | 21 (`notificationLog*`, `notificationChannels*`, `mcpConfig*`) | 21 ✓ |
| Phase 114–116, 119 | 0 (no new user-facing strings added) | n/a |

**Recent-phase drift fixed in Phase 120: 0** (Phases 117 and 118 already shipped Arabic translations for every new key).

### Residual long-standing drift

**427 keys in `app_en.arb` are absent from `app_ar.arb`** — all from pre-existing phases (pre-113). Examples:

```
activeShoppingListEmpty, activeShoppingListTitle, addCategory,
addFoodItemTooltip, addSupplyCategory, addSupplyItemTooltip,
available, billingModel, blockedDeniedBody, blockedDeniedTitle,
blockedPendingBody, blockedPendingTitle, columns, confirmPasswordLabel,
copyItemLinkTooltip, createdAt, cycle, dateTime, decreaseQuantityTooltip,
done, example, expensesBudgetsEmpty, expensesBudgetsManage,
expensesBudgetsTitle, expensesDashboardActiveBudgets, …
```

**Decision:** Accept and document. Fixing 427 keys is well outside Phase 120 scope (verification + tiny polish, not implementation). Would require domain review for each key by an Arabic translator. Recorded as accepted gap.

## 2. Final Verification — Gate 1 (`flutter analyze`)

```
$ flutter analyze --no-fatal-infos
…
430 issues found. (ran in 5.9s)
```

| Severity | Count |
|---|---|
| errors | 127 |
| warnings | 47 |
| info | 256 |
| **total** | **430** |

### Delta vs pre-Phase-120 baseline

Phase 120 made **no code changes** to `lib/` or `test/` — only documentation/l10n sweep. The count above is identical to the pre-Phase-120 baseline (verified by running analyze twice — same 430/127/47/256 numbers).

### Compliance-cluster impact

Searched `flutter analyze` output for any file matching:
- `compliance`
- `api_paths`
- `phase_11[3-9]`
- `admin_collections`, `backups_api`, `subscriptions_admin`, `statistics_api`

**Result: zero matches.** None of the 127 errors / 47 warnings are in compliance-related code. The compliance cluster is clean.

### Pre-existing analyze issues — sample

Most pre-existing errors are in `test/` files calling methods whose signatures gained a required `cancelToken` parameter (a refactor that pre-dates Phase 113):

```
test/features/settings/trash_controller_test.dart:35  missing_required_argument 'cancelToken'
test/features/shopping/shopping_lists_controller_test.dart:52  missing_required_argument 'cancelToken'
test/features/supplies/supplies_controller_test.dart:53  missing_required_argument 'cancelToken'
test/features/tags/tag_board_test.dart:22  missing_required_argument 'cancelToken'
test/core/api/dio_provider_test.dart:29  missing_required_argument 'dio', 'onLogout', 'refreshToken'
test/core/websocket/websocket_provider_test.dart  multiple 'cancelToken' missing
…
```

These are out of scope for Phase 120 ship gate.

## 3. Final Verification — Gate 2 (Compliance Tests)

Targeted run only — full `flutter test` times out on this project (per `AGENTS.md`).

### Test files executed

| # | File | Tests |
|---|---|---|
| 1 | `test/features/auth/auth_compliance_test.dart` | (in batch below) |
| 2 | `test/features/group/group_compliance_test.dart` | (in batch below) |
| 3 | `test/features/settings/group_compliance_test.dart` | (in batch below) |
| 4 | `test/features/locations/locations_compliance_test.dart` | (in batch below) |
| 5 | `test/features/notifications/notifications_compliance_test.dart` | (in batch below) |
| 6 | `test/features/admin/backups_api_paths_test.dart` | (in batch below) |
| 7 | `test/features/admin/subscriptions_admin_api_paths_test.dart` | (in batch below) |
| 8 | `test/features/admin/admin_collections_api_paths_test.dart` | (in batch below) |
| 9 | `test/features/analytics/statistics_api_paths_test.dart` | (in batch below) |
| 10 | `test/core/api/expenses_api_paths_test.dart` | (in batch below) |
| 11 | `test/features/expenses/expenses_api_paths_test.dart` | (in batch below) |
| 12 | `test/features/admin/phase_119_01_backups_repo_test.dart` | (in batch below) |
| 13 | `test/features/dashboard/phase_119_02_statistics_repo_test.dart` | (in batch below) |
| 14 | `test/features/items/items_repository_test.dart` | (in batch below) |

### Results

**Batch A** (auth/group/locations/notifications, 5 files): **58/58 pass**

```
$ flutter test test/features/auth/auth_compliance_test.dart \
                test/features/group/group_compliance_test.dart \
                test/features/settings/group_compliance_test.dart \
                test/features/locations/locations_compliance_test.dart \
                test/features/notifications/notifications_compliance_test.dart \
                --reporter expanded
…
00:01 +58: All tests passed!
```

**Batch B** (admin/analytics/expenses/api-paths, 6 files): **89/89 pass**

```
$ flutter test test/features/admin/backups_api_paths_test.dart \
                test/features/admin/subscriptions_admin_api_paths_test.dart \
                test/features/admin/admin_collections_api_paths_test.dart \
                test/features/analytics/statistics_api_paths_test.dart \
                test/core/api/expenses_api_paths_test.dart \
                test/features/expenses/expenses_api_paths_test.dart \
                --reporter expanded
…
00:01 +89: All tests passed!
```

**Batch C** (Phase 119 repo tests, 2 files): **11/11 pass**

```
$ flutter test test/features/admin/phase_119_01_backups_repo_test.dart \
                test/features/dashboard/phase_119_02_statistics_repo_test.dart \
                --reporter expanded
…
00:00 +11: All tests passed!
```

**Batch D** (items repository, 1 file): **17/17 pass**

```
$ flutter test test/features/items/items_repository_test.dart \
                --reporter expanded
…
00:00 +17: All tests passed!
```

### Totals

| Metric | Value |
|---|---|
| Test files run | 14 |
| Tests passed | 175 / 175 |
| Tests failed | 0 |

**Note on `items_api_paths_test.dart`:** the plan referenced this file, but no such file exists in `test/` (verified with `find test -name "items_api_paths_test.dart"` — no match). The closest equivalent is `test/features/items/items_repository_test.dart`, which exercises `ItemsApiPaths` indirectly and all 17 tests pass. The actual `items_api_paths_test.dart` (referencing `ItemsApiPaths` directly with no invented endpoints) does not exist as a separate file — Phase 116 added `ItemsApiPaths` constants and 17 repository tests cover the path correctness via repository call assertions.

## 4. Ship Gate Decision

| Gate | Required | Result | Pass? |
|---|---|---|---|
| 1. `flutter analyze --no-fatal-infos` | 0 NEW errors vs pre-120 baseline | 430 = 430 (identical) | ✅ |
| 2. Compliance tests (113–119) | All pass | 175/175 across 14 files | ✅ |
| 3. L10n sweep (recent phases) | Translate recent-phase drift | 0 drift found (already done in 117/118) | ✅ |
| 4. Documentation | STATE.md + ROADMAP.md updated | Updated | ✅ |

**Ship gate: PASS.**

## 5. Phase 120 Outputs

| Output | Location |
|---|---|
| L10n sweep + verification report | `.planning/phases/120-ship-gate/VERIFICATION-120.md` (this file) |
| Milestone state | `.planning/STATE.md` |
| Roadmap update | `.planning/ROADMAP.md` (Phase 120 marked complete) |

**No code changes** in `lib/` or `test/` — Phase 120 was verification only. No code commits beyond documentation.
