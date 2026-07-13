# Phase 141 Plan: Central Date Serialization

**Phase goal:** Create `lib/core/api/api_date.dart` with four canonical top-level functions, then migrate every feature model's private date-to-string helper (and the two inline calls in `maintenance_repository.dart`) onto it so that `date`-only fields send `YYYY-MM-DD` and timestamp fields send UTC ISO-8601 — the confirmed-broken `_utcDateOnlyToJson` is eliminated.

**Requirements:** DATE-01, DATE-02, DATE-03
**Files changed:** `lib/core/api/api_date.dart` (new) + 10 source `.dart` files + regenerated `.g.dart` diffs.
**Depends on:** Phase 140 (must be merged first).
**Codegen required:** Yes — `flutter pub run build_runner build --delete-conflicting-outputs` after all source edits.

---

## Execution waves

```
Wave 1: Task A — Create api_date.dart (no deps, pure Dart)
Wave 2: Task B — Migrate all source model files + fix maintenance_repository.dart
Wave 3: Task C — Run build_runner, verify flutter analyze + flutter test
```

Wave 2 requires the file from Wave 1. Wave 3 requires all source edits from Wave 2.

---

## Task A — Create `lib/core/api/api_date.dart`

**Wave:** 1
**Requirements:** DATE-01

### Context

No central date-serialization util exists. Every feature file defines its own private helper (`_utcDateOnlyToJson`, `_nullableDateTimeToJson`, `_dateTimeToJson`). All variants emit full ISO-8601 timestamps even for `date`-only fields, and the primary one (`item_models.dart:740`) performs a UTC conversion that shifts the calendar day for users east of UTC.

### What to do

**Step 1 — Create the file.**

Create `lib/core/api/api_date.dart` with exactly this content:

```dart
/// Central date-serialization helpers for API wire format.
///
/// Use these as [JsonKey.toJson] targets in Freezed models.
/// - [apiDateOnly] / [apiDateOnlyOrNull]: for OpenAPI `format: date` fields
///   (warranty, purchase, expiry, insurance, billing, maintenance dates).
///   Emits YYYY-MM-DD using the DateTime's own year/month/day — no UTC
///   conversion — so user-entered calendar dates are never shifted by timezone.
/// - [apiDateTime] / [apiDateTimeOrNull]: for OpenAPI `format: date-time`
///   fields (server timestamps, reading timestamps). Emits UTC ISO-8601.

/// Formats a DateTime as a date-only string (YYYY-MM-DD).
String apiDateOnly(DateTime dt) =>
    '${dt.year.toString().padLeft(4, '0')}-'
    '${dt.month.toString().padLeft(2, '0')}-'
    '${dt.day.toString().padLeft(2, '0')}';

/// Formats a DateTime as a full ISO-8601 UTC timestamp.
String apiDateTime(DateTime dt) => dt.toUtc().toIso8601String();

/// Nullable variant of [apiDateOnly] — returns null if [dt] is null.
String? apiDateOnlyOrNull(DateTime? dt) => dt == null ? null : apiDateOnly(dt);

/// Nullable variant of [apiDateTime] — returns null if [dt] is null.
String? apiDateTimeOrNull(DateTime? dt) => dt == null ? null : apiDateTime(dt);
```

No new packages. No imports required. No class or extension.

**Step 2 — Quick sanity check.**

Run `flutter analyze lib/core/api/api_date.dart` to confirm the file is clean before proceeding.

### Done when

- `lib/core/api/api_date.dart` exists and exports exactly four top-level functions: `apiDateOnly`, `apiDateTime`, `apiDateOnlyOrNull`, `apiDateTimeOrNull`.
- `flutter analyze lib/core/api/api_date.dart` reports no errors.
- No other file in `lib/` defines date-to-string logic (this is the only source of truth — migration happens in Task B).

---

## Task B — Migrate all source model files + fix `maintenance_repository.dart`

**Wave:** 2
**Requirements:** DATE-02, DATE-03
**Depends on:** Task A

### Context

Nine source `.dart` files define private date helpers. The migration pattern is the same for all:

1. Add `import 'package:hoomi_app/core/api/api_date.dart';` at the top.
2. Delete the private helper function(s).
3. Update every `@JsonKey(toJson: <old_helper>)` annotation to use the correct canonical function.
4. Do **not** edit `.g.dart` or `.freezed.dart` files — those are regenerated in Task C.

For `maintenance_repository.dart` (not a Freezed model): replace two inline `DateTime.toUtc().toIso8601String()` calls directly in the PUT request body maps.

**Per-field format reference** (derived from code inspection and field semantics — confirmed by comparing field names against `@JsonKey(toJson: _utcDateOnlyToJson)` usage in `item_models.dart` which the source code's own comment acknowledges should be date-only):

| Field pattern | Canonical function | Rationale |
|---|---|---|
| `warrantyExpires`, `purchaseTime`, `insuranceStartDate`, `insuranceEndDate`, `soldTime` | `apiDateOnlyOrNull` | Calendar dates, no time component |
| `lentDate`, `expectedReturnDate`, `returnedDate` | `apiDateOnlyOrNull` | Calendar lending dates |
| `scheduledDate`, `completedDate` (maintenance) | `apiDateOnlyOrNull` | Confirmed: same `@JsonKey(toJson: _utcDateOnlyToJson)` annotation in items |
| `expiryDate`, `bestBefore` (food/pantry) | `apiDateOnlyOrNull` | Calendar expiry |
| `cancelBy` (subscription tracker) | `apiDateOnlyOrNull` | Contract cancel deadline |
| `at`, `from`, `to` (utilities readings / range params) | `apiDateTimeOrNull` | Timestamp with time precision |
| `nextBilling`, `startedAt` (subscription tracker) | **See note below** | Verify against OpenAPI schema |
| `createdAt`, `updatedAt` | `apiDateTimeOrNull` | Server-managed audit timestamps; date-time format |

**`nextBilling` / `startedAt` note (HIGH RISK):** These are required non-nullable `DateTime` fields in subscription tracker Create/Update requests, currently using `_dateTimeToJson` (full UTC timestamp). Before deciding, fetch the OpenAPI schema with an auth token to confirm their `format`. The backend URL is `https://hoomi-backend.kinan.me` — try authenticated paths or ask the backend team for the spec URL. If you cannot access the schema: use `apiDateOnly` (date-only wins — a billing date is a calendar date, not a timestamp). If the schema confirms `date-time`, use `apiDateTime`.

### Step-by-step file migrations

---

**File 1: `lib/features/items/models/item_models.dart`**

Lines ~739-743 have:
```dart
// ponytail: helper name says "date only" but now emits full RFC3339 — rename when convenient.
String? _utcDateOnlyToJson(DateTime? value) {
  if (value == null) return null;
  return value.toUtc().toIso8601String();  // ← BUG: sends full timestamp
}
```

Actions:
1. Add import at file top: `import 'package:hoomi_app/core/api/api_date.dart';`
2. Delete the entire `_utcDateOnlyToJson` function (including the ponytail comment).
3. Replace every `@JsonKey(toJson: _utcDateOnlyToJson)` annotation with `@JsonKey(toJson: apiDateOnlyOrNull)`.
4. Fields covered: `warrantyExpires`, `purchaseTime`, `insuranceStartDate`, `insuranceEndDate`, `soldTime`, `lentDate`, `expectedReturnDate`, `returnedDate`, `scheduledDate`, `completedDate`, and any other field in this file using `_utcDateOnlyToJson`.
5. If any `createdAt`/`updatedAt` fields in this file use `_utcDateOnlyToJson`, change them to `apiDateTimeOrNull` instead.

---

**File 2: `lib/features/food/models/food_models.dart`**

Line ~484 has `_nullableDateTimeToJson` → `.toIso8601String()`.

Actions:
1. Add import.
2. Delete `_nullableDateTimeToJson`.
3. Replace `@JsonKey(toJson: _nullableDateTimeToJson)` on `expiryDate` and `bestBefore` fields → `apiDateOnlyOrNull`.
4. For any non-expiry date fields (e.g., `purchasedAt` if present and is a timestamp): use `apiDateTimeOrNull`.

---

**File 3: `lib/features/shopping/models/shopping_models.dart`**

Line ~625 has `_nullableDateTimeToJson` → `.toIso8601String()`.

Actions:
1. Add import.
2. Delete `_nullableDateTimeToJson`.
3. Replace all `@JsonKey(toJson: _nullableDateTimeToJson)` annotations:
   - Fields with "date", "expiry", "purchase", "by", "deadline" in their name → `apiDateOnlyOrNull`.
   - Fields with "at", "time", "timestamp", "created", "updated" in their name → `apiDateTimeOrNull`.
4. If unsure for any field: read the field name, apply date-only for calendar-semantic fields.

---

**File 4: `lib/features/subscription_tracker/models/subscription_tracker_models.dart`**

Lines ~744 and ~756 have both `_nullableDateTimeToJson` (nullable) and `_dateTimeToJson` (non-nullable).

Actions:
1. Add import.
2. Delete both private helpers.
3. Replace annotations:
   - `cancelBy` → `apiDateOnlyOrNull`
   - `nextBilling`, `startedAt` → **fetch OpenAPI schema first** (see note above). Default to `apiDateOnly` / `apiDateOnly` (non-nullable) if schema is unavailable.
   - `createdAt`, `updatedAt` → `apiDateTimeOrNull`
   - Any `paidAt` style fields → `apiDateTimeOrNull` (payment timestamp)

---

**File 5: `lib/features/utilities/models/utilities_models.dart`**

Lines ~610 and ~622 have both variants.

Actions:
1. Add import.
2. Delete private helpers.
3. Replace annotations:
   - `at` (reading timestamp) → `apiDateTimeOrNull`
   - `from`, `to` (date-range query params) → `apiDateTimeOrNull`
   - Any calendar date fields → `apiDateOnlyOrNull`

---

**File 6: `lib/features/supplies/models/supplies_models.dart`**

Line ~348 has `_nullableDateTimeToJson`.

Actions:
1. Add import.
2. Delete helper.
3. Replace annotations:
   - `expiryDate` (or similar) → `apiDateOnlyOrNull`
   - Timestamp fields → `apiDateTimeOrNull`

---

**File 7: `lib/features/recipes/models/recipe_models.dart`**

Line ~30 has `_nullableDateTimeToJson`.

Actions:
1. Add import.
2. Delete helper.
3. Replace annotations:
   - Read the field name on the annotated field. Calendar dates → `apiDateOnlyOrNull`. Timestamps → `apiDateTimeOrNull`.

---

**File 8: `lib/features/dashboard/models/analytics_models.dart`**

Line ~23 has `_nullableDateTimeToJson`.

Actions:
1. Read the source file to determine which field is annotated.
2. If the annotated field is a report-range date (`from`, `to`, `date`) → `apiDateOnlyOrNull` for calendar, `apiDateTimeOrNull` for timestamp.
3. If the source file has no `@JsonKey(toJson:)` at all (just `.g.dart` using `.toIso8601String()` inline), check whether this field is sent in a write request. If it's read-only from server: leave the source untouched (`.g.dart` already correct for `date-time`). Only add `@JsonKey(toJson:)` if the field is in a writable request model and needs a different format.

---

**File 9: `lib/features/expenses/models/expenses_models.dart`**

Line ~1424 has `_nullableDateTimeToJson`.

Actions:
1. Add import.
2. Delete helper.
3. Replace annotations:
   - `createdAt`, `updatedAt` → `apiDateTimeOrNull`
   - Any calendar date fields (purchase, due, billing) → `apiDateOnlyOrNull`

---

**File 10: `lib/features/maintenance/data/maintenance_repository.dart`** (NOT a Freezed model)

Lines ~70 and ~89 have inline:
```dart
'completedDate': DateTime.now().toUtc().toIso8601String(),
'scheduledDate': newScheduledDate.toUtc().toIso8601String(),
```

Actions:
1. Add `import 'package:hoomi_app/core/api/api_date.dart';` at file top.
2. Replace:
   ```dart
   'completedDate': apiDateOnly(DateTime.now()),
   'scheduledDate': apiDateOnly(newScheduledDate),
   ```
   No nullable wrapper needed — both are non-null at these call sites.

---

### Dashboard / Printing models (check, do not assume)

**`lib/features/dashboard/models/dashboard_models.dart`** and **`lib/features/printing/models/printing_models.dart`**: RESEARCH.md flags these as "`.toIso8601String()` in `.g.dart`". Before editing:

1. Read the source `.dart` file (not the `.g.dart`).
2. If the source already uses `@JsonKey(toJson:)` with a private helper → migrate as above.
3. If the source has no `@JsonKey(toJson:)` but the `.g.dart` calls `.toIso8601String()`: this means Freezed/json_serializable is auto-detecting the `DateTime` type and emitting ISO-8601. No migration needed — those fields are timestamps or the generated behavior is correct. Do NOT add `@JsonKey(toJson:)` annotations speculatively.

---

### Done when

- Every source `.dart` file in `lib/features/` that previously defined a private `_*DateTimeToJson` or `_*DateToJson` helper no longer defines it.
- Every `@JsonKey(toJson:)` that previously referenced a private date helper now references one of the four `api_date.dart` functions.
- `maintenance_repository.dart` contains no `toIso8601String()` calls for `completedDate` or `scheduledDate`.
- The only remaining `.toIso8601String()` calls in `lib/features/` are:
  - In `.g.dart` generated files (not hand-edited).
  - In UI/presentation code formatting dates for display (e.g. CSV export, screen labels).
  - Legitimately correct timestamp usages in repositories for query-param filters that should be full timestamps.
- No `.g.dart` or `.freezed.dart` files were hand-edited.

---

## Task C — Run build_runner, verify analyzer + tests

**Wave:** 3
**Requirements:** DATE-01, DATE-02, DATE-03 (verification)
**Depends on:** Task B

### What to do

**Step 1 — Regenerate all `.g.dart` files.**

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Wait for it to complete. If it errors: read the error, fix the source file it points to, re-run. Do not hand-edit `.g.dart` files.

**Step 2 — Run static analysis.**

```bash
flutter analyze --no-fatal-infos 2>&1 | tail -30
```

The error count must not exceed the pre-phase baseline (128 errors, per STATE.md v7.5 conclusion). If new errors appear: read each one, fix the source `.dart` file that caused it, re-run analysis. Common causes:
- Removed a private helper but left a reference to it → ensure all `@JsonKey(toJson: _oldHelper)` were updated.
- Import missing → add `import 'package:hoomi_app/core/api/api_date.dart';`.
- Argument type mismatch (e.g. `apiDateOnly` expects non-null but field is nullable) → use `apiDateOnlyOrNull` instead.

**Step 3 — Run the test suite.**

```bash
flutter test 2>&1 | tail -30
```

All existing tests must pass. If a test fails because a date field now emits `2025-01-15` instead of `2025-01-15T00:00:00.000Z`: the test was asserting the wrong (buggy) output — update the test to assert the correct `YYYY-MM-DD` string. If a test fails for an unexpected reason: investigate before changing the production code.

**Step 4 — Verify SC3: no remaining private date helpers.**

```bash
grep -rn "_nullableDateTimeToJson\|_utcDateOnlyToJson\|_dateTimeToJson" lib/features/ --include="*.dart" | grep -v ".g.dart"
```

Expected output: empty. If any match appears in a source file: it was missed in Task B — migrate it.

**Step 5 — Verify SC4: `apiDateOnly` output.**

Open `lib/core/api/api_date.dart` and confirm `apiDateOnly(DateTime(2025, 1, 15))` would produce `2025-01-15` (not `2025-01-14` from UTC shift, not `2025-01-15T00:00:00.000` with time). The implementation uses `.year`/`.month`/`.day` with `padLeft` — correct by inspection.

**Step 6 — Commit.**

Stage all changed files:
- `lib/core/api/api_date.dart` (new)
- All modified source `.dart` files in `lib/features/`
- All regenerated `.g.dart` files (codegen artifact — include in commit)

Commit message:
```
feat(api): central date serialization util (DATE-01..03)

Replace 9 private _*DateTimeToJson helpers with four canonical
top-level functions in lib/core/api/api_date.dart. Date-only
fields (warranty, purchase, expiry, maintenance, billing) now emit
YYYY-MM-DD; timestamp fields emit UTC ISO-8601. Fixes the day-shift
bug in _utcDateOnlyToJson's UTC conversion and the naming
contradiction documented in the source comment.

Regenerate all affected .g.dart files via build_runner.
```

### Done when

- `flutter pub run build_runner build --delete-conflicting-outputs` exits 0.
- `flutter analyze --no-fatal-infos` error count ≤ baseline.
- `flutter test` passes with 0 failures.
- `grep -rn "_nullableDateTimeToJson\|_utcDateOnlyToJson\|_dateTimeToJson" lib/features/ --include="*.dart" | grep -v ".g.dart"` returns empty.
- All source edits and regenerated `.g.dart` diffs are committed together.

---

## Acceptance criteria (phase level)

| SC | Criterion |
|---|---|
| SC1 | `lib/core/api/api_date.dart` exists, exports `apiDateOnly`/`apiDateTime`/`apiDateOnlyOrNull`/`apiDateTimeOrNull`, and is the only place in `lib/` that converts a `DateTime` to an API-bound string |
| SC2 | Per-field format decisions are documented (in this plan and/or RESEARCH.md) and each `@JsonKey(toJson:)` call site is traceable to a specific decision |
| SC3 | No source `.dart` file in `lib/features/` contains a private date-to-string helper or a `@JsonKey(toJson:)` that references one |
| SC4 | `apiDateOnly` emits `YYYY-MM-DD` — not a full timestamp — for warranty, insurance, purchase, expiry, maintenance, and billing-cycle fields; confirmed by grep and analyzer |

---

## Out of scope

- `fromJson` deserialization helpers (`_nullableDateTimeFromJson`) — `DateTime.parse()` handles both formats correctly; no change needed.
- `.freezed.dart` files — Freezed immutable class logic; no JSON serialization; do not touch.
- UI presentation code calling `.toIso8601String()` for display/export (e.g., CSV export in `utilities_reading_history_screen.dart`) — not API wire format; leave unchanged.
- Backend changes — no new endpoints; this is a client-side fix only.
- New packages — the util is pure Dart; no dependencies added.
