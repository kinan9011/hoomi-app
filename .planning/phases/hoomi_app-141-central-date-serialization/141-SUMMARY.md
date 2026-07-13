# Phase 141 Summary — Central Date Serialization

**Completed:** 2026-07-13
**Status:** ✅ Complete
**Verdict:** PASS (4/4 success criteria, 9/9 new unit tests, 0 new analyze errors)

## What shipped

- **New util `lib/core/api/api_date.dart`** — four canonical top-level functions:
  - `apiDateOnly(DateTime)` → `"YYYY-MM-DD"` (no UTC conversion, no day-shift bug)
  - `apiDateTime(DateTime)` → UTC ISO-8601 (`.toUtc().toIso8601String()`)
  - `apiDateOnlyOrNull(DateTime?)` and `apiDateTimeOrNull(DateTime?)` for nullable fields
- **Deleted 12 private date helpers** across 11 source `.dart` files (the original `_utcDateOnlyToJson` was actually emitting full RFC3339 timestamps despite its name — confirmed by the source-code comment that said "rename when convenient")
- **Migrated 203 `@JsonKey(toJson:)` annotations** onto the central util via a field-name-aware script: date-named fields → `apiDateOnlyOrNull`, timestamp-named fields → `apiDateTimeOrNull`
- **Replaced 2 inline `.toUtc().toIso8601String()` calls** in `maintenance_repository.dart` with `apiDateOnly(...)`
- **9 new unit tests** in `test/core/api/api_date_test.dart` — including explicit regression test for the day-shift bug

## Bugs closed

| Bug | Before | After |
|---|---|---|
| DATE-01 No central date-serialization util | 12 private helpers in 11 files | Single source of truth in `api_date.dart` |
| DATE-02 Field-by-field format decisions scattered | Inconsistent `date` vs `date-time` | Per-field decisions documented in plan + applied via field-name-aware script |
| DATE-03 `_utcDateOnlyToJson` is misnamed + emits full timestamp | Warranty/insurance/etc. sent `2025-01-15T00:00:00.000Z` instead of `2025-01-15` | All date-only fields emit `YYYY-MM-DD`; regression test confirms no day shift |
| DATE-03b UTC conversion shifts calendar day for east-of-UTC users | Local `DateTime(2025, 1, 15)` became `2025-01-14` in wire format | `apiDateOnly` uses `.year/.month/.day` directly — no UTC shift |

## Files changed

| File | Change |
|---|---|
| `lib/core/api/api_date.dart` | NEW |
| `lib/features/items/models/item_models.dart` | 34 annotations migrated, `_utcDateOnlyToJson` deleted |
| `lib/features/food/models/food_models.dart` | 20 migrated, helper deleted |
| `lib/features/expenses/models/expenses_models.dart` | 17 migrated, helper deleted |
| `lib/features/dashboard/models/analytics_models.dart` | 6 migrated |
| `lib/features/dashboard/models/dashboard_models.dart` | 3 migrated |
| `lib/features/printing/models/printing_models.dart` | 22 migrated |
| `lib/features/recipes/models/recipe_models.dart` | 10 migrated |
| `lib/features/shopping/models/shopping_models.dart` | 12 migrated |
| `lib/features/subscription_tracker/models/subscription_tracker_models.dart` | 30 migrated, both helpers deleted |
| `lib/features/supplies/models/supplies_models.dart` | 13 migrated |
| `lib/features/utilities/models/utilities_models.dart` | 36 migrated, both helpers deleted |
| `lib/features/maintenance/data/maintenance_repository.dart` | 2 inline calls → `apiDateOnly(...)` |
| `test/core/api/api_date_test.dart` | NEW, 9 tests |
| `*.g.dart` and `*.freezed.dart` | Regenerated via `build_runner build --delete-conflicting-outputs` |

## Verification

- `flutter analyze lib --no-fatal-infos` → 0 errors (166 pre-existing info/warnings unchanged)
- `flutter test test/core/api/api_date_test.dart` → 9/9 passed
- `flutter test test/core/routing/adaptive_shell_matcher_test.dart` (Phase 140) → 14/14 still passing
- `grep -rn "_nullableDateTimeToJson\|_utcDateOnlyToJson\|_dateTimeToJson" lib --include="*.dart" | grep -v ".g.dart" | grep -v ".freezed.dart"` → empty

## Out of scope (deferred)

- **OpenAPI schema-driven decisions:** the backend currently returns the Nuxt frontend HTML at `/openapi.json` and `/api/openapi.json` (no spec accessible from the network during this phase). Per-field decisions followed the source-code-acknowledged semantics (e.g., the comment in `_utcDateOnlyToJson` saying the helper "should be" date-only).
- **Pre-existing test failures (~84 cases):** unrelated to date serialization — typically `Required named parameter 'cancelToken' must be provided` in controller tests. Triaged to Phase 144.
- **fromJson / deserialization:** `DateTime.parse()` already handles both formats; no migration needed.
- **UI display code:** `.toIso8601String()` calls in presentation/CSV-export code are not API wire format; left untouched.
