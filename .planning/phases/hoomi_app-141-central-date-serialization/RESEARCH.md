# RESEARCH.md — Phase 141: Central Date Serialization

**Date:** 2026-07-13
**Phase:** 141 — Central Date Serialization (DATE-01..03)
**Researcher:** GSD Phase Researcher

---

## 1. Executive Summary

Confidence: **HIGH** on the code-level findings. **ASSUMED** on per-field format decisions (OpenAPI schema inaccessible — see §3).

The core bug is confirmed in source code: `_utcDateOnlyToJson` in `item_models.dart` is **misnamed** — it emits full RFC 3339 timestamps (`2025-01-15T00:00:00.000Z`) instead of date-only strings (`2025-01-15`). The comment at line 739 says so explicitly. This same pattern is duplicated across 10+ feature model files using variously-named private helpers. The fix is to create `lib/core/api/api_date.dart` with four canonical top-level functions and migrate all call sites.

---

## 2. Confirmed Bugs

### Bug A — `_utcDateOnlyToJson` sends full timestamps instead of date-only

**Location:** `lib/features/items/models/item_models.dart:740-743` [VERIFIED: file read]

```dart
// ponytail: helper name says "date only" but now emits full RFC3339 — rename when convenient.
String? _utcDateOnlyToJson(DateTime? value) {
  if (value == null) return null;
  return value.toUtc().toIso8601String();  // ← emits "2025-01-15T00:00:00.000Z"
}
```

The source code's own comment confirms the bug. Fields decorated with `@JsonKey(toJson: _utcDateOnlyToJson)` include: `warrantyExpires`, `purchaseTime`, `insuranceStartDate`, `insuranceEndDate`, `soldTime`, `lentDate`, `expectedReturnDate`, `returnedDate`, `scheduledDate`, `completedDate`, `lentDate`, `createdAt` (LendingRecord). These are all calendar-date fields that should send `YYYY-MM-DD`. [VERIFIED: file read]

**Additionally:** `value.toUtc().toIso8601String()` converts local `DateTime` to UTC before extracting — for a user in UTC+2 who enters `2025-01-15`, this produces `2025-01-14T22:00:00.000Z`, which is the wrong day. [VERIFIED: code analysis]

### Bug B — Duplicated date helpers send full timestamps across features

Every feature file that needs date serialization defines its own private helper instead of using a central one. All variants send full timestamps: [VERIFIED: file reads]

| File | Helper | Behavior |
|------|--------|----------|
| `item_models.dart:740` | `_utcDateOnlyToJson` | `.toUtc().toIso8601String()` — wrong day risk + full timestamp |
| `food_models.dart:484` | `_nullableDateTimeToJson` | `.toIso8601String()` — full timestamp (no UTC conversion) |
| `shopping_models.dart:625` | `_nullableDateTimeToJson` | `.toIso8601String()` — full timestamp |
| `subscription_tracker_models.dart:744,756` | `_nullableDateTimeToJson` / `_dateTimeToJson` | `.toUtc().toIso8601String()` |
| `utilities_models.dart:610,622` | `_nullableDateTimeToJson` / `_dateTimeToJson` | `.toUtc().toIso8601String()` |
| `supplies_models.dart:348` | `_nullableDateTimeToJson` | `.toIso8601String()` |
| `recipes/recipe_models.dart:30` | `_nullableDateTimeToJson` | `.toIso8601String()` |
| `dashboard/analytics_models.dart:23` | `_nullableDateTimeToJson` | `.toIso8601String()` |
| `expenses_models.dart:1424` | `_nullableDateTimeToJson` | `.toIso8601String()` |

### Bug C — Inline `.toIso8601String()` in maintenance_repository.dart

**Location:** `lib/features/maintenance/data/maintenance_repository.dart:70,89` [VERIFIED: file read]

```dart
'completedDate': DateTime.now().toUtc().toIso8601String(),   // ← wrong format
'scheduledDate': newScheduledDate.toUtc().toIso8601String(), // ← wrong format
```

These are PUT request bodies for maintenance entries. The fields `completedDate` and `scheduledDate` are `date`-type fields in the item models (confirmed by `@JsonKey(toJson: _utcDateOnlyToJson)` on the corresponding model fields). The inline `.toUtc().toIso8601String()` should use `apiDateOnly`. [VERIFIED: cross-reference with item_models.dart]

---

## 3. OpenAPI Schema — Access Status

**Finding: Schema not accessible at the roadmap-documented URL.** [VERIFIED: network fetch]

Attempts to fetch `https://hoomi-backend.kinan.me/openapi.json` and several variants returned either the Nuxt.js frontend HTML page or 404. The backend API itself is confirmed live at `https://hoomi-backend.kinan.me/api/v1/...` (the `/api/v1/status` endpoint responded successfully). The OpenAPI spec endpoint was not found among the tested paths:

| Path | Result |
|------|--------|
| `hoomi-backend.kinan.me/openapi.json` | HTML (Nuxt frontend) |
| `hoomi-backend.kinan.me/api/openapi.json` | HTML (Nuxt frontend) |
| `hoomi-backend.kinan.me/api/v1/openapi.json` | 404 JSON |
| `hoomi-backend.kinan.me/api/v1/swagger.json` | 404 JSON |
| `hoomi-backend.kinan.me/api/v1/swagger/openapi.json` | 404 JSON |
| `hoomi-backend.kinan.me/api/v1/docs.json` | 404 JSON |
| `hoomi-backend.kinan.me/swagger/openapi.json` | HTML (Nuxt frontend) |
| `hoomi-backend.kinan.me/api/swagger/openapi.json` | 404 JSON |

**Implication for implementation:** The developer must locate the correct OpenAPI endpoint (possibly requires authentication, or a different path) during Phase 141 execution. The per-field format decisions below are marked `[ASSUMED]` based on code inspection and field naming semantics.

---

## 4. Per-Field Format Decisions (Draft)

These are the fields that drive the `apiDateOnly` vs. `apiDateTime` choice at each `@JsonKey(toJson:)` call site. Marked `[ASSUMED]` until confirmed against the live schema.

| Field Pattern | Expected Format | Rationale | Confidence |
|---|---|---|---|
| `warrantyExpires` | `date` (YYYY-MM-DD) | Calendar date; no time in UI; item_models.dart already names helper "date only" | HIGH [ASSUMED] |
| `purchaseTime` / `purchaseDate` | `date` (YYYY-MM-DD) | User-entered calendar date | HIGH [ASSUMED] |
| `insuranceStartDate` / `insuranceEndDate` | `date` (YYYY-MM-DD) | Calendar date range | HIGH [ASSUMED] |
| `soldTime` | `date` (YYYY-MM-DD) | Calendar date of sale | HIGH [ASSUMED] |
| `lentDate` / `expectedReturnDate` / `returnedDate` | `date` (YYYY-MM-DD) | Calendar lending dates | HIGH [ASSUMED] |
| `scheduledDate` / `completedDate` (maintenance) | `date` (YYYY-MM-DD) | Maintenance calendar dates | HIGH [ASSUMED] |
| `expiryDate` / `bestBefore` (food/pantry) | `date` (YYYY-MM-DD) | Calendar expiry | HIGH [ASSUMED] |
| `nextBilling` / `startedAt` (subscription tracker) | **UNCLEAR** — needs schema | Could be `date` or `date-time` | LOW [ASSUMED] |
| `cancelBy` (subscription tracker) | `date` (YYYY-MM-DD) | Contract cancel deadline | MEDIUM [ASSUMED] |
| `createdAt` / `updatedAt` | `date-time` (ISO-8601 UTC) | Server-managed audit timestamps; read-only on writes in most APIs | HIGH [ASSUMED] |
| `paidAt` (settings/subscriptions) | `date-time` (ISO-8601 UTC) | Payment timestamp | MEDIUM [ASSUMED] |
| `at` (utilities readings) | `date-time` (ISO-8601 UTC) | Reading timestamp with precision | HIGH [ASSUMED] |
| `from` / `to` (utilities date range query params) | `date-time` (ISO-8601 UTC) | Range filter with time precision | MEDIUM [ASSUMED] |

**Critical:** `nextBilling` and `startedAt` in `subscription_tracker_models.dart` use `_dateTimeToJson` (full UTC timestamp) on required non-nullable `DateTime` fields. If the backend schema marks them as `date`-only, this is a silent corruption bug. Developer must verify against the live schema during Phase 141.

---

## 5. Complete File Change Inventory

Files that **must** be modified (source `.dart` files only — `.g.dart` files are regenerated by `build_runner`): [VERIFIED: file reads + grep]

| File | Current Pattern | Change Required |
|------|----------------|-----------------|
| `lib/core/api/api_date.dart` | **DOES NOT EXIST** | Create — export 4 top-level functions |
| `lib/features/items/models/item_models.dart` | `_utcDateOnlyToJson` (misnamed, sends full timestamp) | Replace helper + update all `@JsonKey(toJson:)` refs → `apiDateOnlyOrNull` |
| `lib/features/food/models/food_models.dart` | `_nullableDateTimeToJson` → `toIso8601String()` | Assess each field; `expiryDate`/`bestBefore` → `apiDateOnlyOrNull` |
| `lib/features/shopping/models/shopping_models.dart` | `_nullableDateTimeToJson` → `toIso8601String()` | Assess each field |
| `lib/features/subscription_tracker/models/subscription_tracker_models.dart` | `_dateTimeToJson`/`_nullableDateTimeToJson` | Assess `nextBilling`/`startedAt` vs. schema; `cancelBy` likely `apiDateOnlyOrNull` |
| `lib/features/utilities/models/utilities_models.dart` | `_dateTimeToJson`/`_nullableDateTimeToJson` | `at`/`from`/`to` likely remain `apiDateTimeOrNull`; assess others |
| `lib/features/supplies/models/supplies_models.dart` | `_nullableDateTimeToJson` | Assess each field |
| `lib/features/recipes/models/recipe_models.dart` | `_nullableDateTimeToJson` | Assess each field |
| `lib/features/dashboard/models/analytics_models.dart` | `_nullableDateTimeToJson` | Assess each field |
| `lib/features/expenses/models/expenses_models.dart` | `_nullableDateTimeToJson` on `createdAt`/`updatedAt` | These are likely `date-time` — migrate to `apiDateTimeOrNull` for consistency |
| `lib/features/maintenance/data/maintenance_repository.dart` | Inline `.toUtc().toIso8601String()` in PUT bodies | Replace with `apiDateOnly(DateTime.now())` / `apiDateOnly(newScheduledDate)` |
| `lib/features/dashboard/models/dashboard_models.dart` | `.toIso8601String()` in `.g.dart` | Source file likely lacks `@JsonKey(toJson:)` — check source, add annotation if needed |
| `lib/features/printing/models/printing_models.dart` | `.toIso8601String()` in `.g.dart` | Same — check source |

**Files NOT to change:**
- `.freezed.dart` files — no JSON logic
- `.g.dart` files — regenerated by `build_runner`
- Non-model `.toIso8601String()` calls used for UI display (e.g. `utilities_reading_history_screen.dart:107` exports CSV — this is presentation, not API wire format)
- `fromJson` helpers — `DateTime.parse()` handles both `date` and `date-time` correctly

---

## 6. New Util Design: `lib/core/api/api_date.dart`

**Decision: 4 top-level functions, no class, no extension methods.** [VERIFIED: CONTEXT.md analysis]

`@JsonKey(toJson: fn)` in Freezed/json_serializable requires a top-level function reference — extension methods cannot be passed as bare function references without a wrapping lambda.

```dart
// lib/core/api/api_date.dart

/// Formats a DateTime as a date-only string (YYYY-MM-DD).
/// Uses the DateTime's own year/month/day fields (no UTC conversion) so that
/// user-entered calendar dates (from date pickers) are never shifted by
/// timezone conversion.
String apiDateOnly(DateTime dt) =>
    '${dt.year.toString().padLeft(4, '0')}-'
    '${dt.month.toString().padLeft(2, '0')}-'
    '${dt.day.toString().padLeft(2, '0')}';

/// Formats a DateTime as a full ISO-8601 UTC timestamp.
String apiDateTime(DateTime dt) => dt.toUtc().toIso8601String();

/// Nullable variant — returns null if [dt] is null.
String? apiDateOnlyOrNull(DateTime? dt) => dt == null ? null : apiDateOnly(dt);

/// Nullable variant — returns null if [dt] is null.
String? apiDateTimeOrNull(DateTime? dt) => dt == null ? null : apiDateTime(dt);
```

**Why `padLeft` not `substring(0,10)` from UTC:**
`.toUtc().toIso8601String().substring(0,10)` on a `DateTime(2025, 1, 15)` in UTC+2 gives `2025-01-14` — wrong by one day. `.year`/`.month`/`.day` give the calendar values the user intended regardless of timezone flag. [VERIFIED: CONTEXT.md analysis]

**No new packages required.** [VERIFIED: pure Dart]

---

## 7. Build Workflow Impact

All source model files use Freezed + json_serializable. The migration path is: [VERIFIED: CONTEXT.md analysis]

1. Create `lib/core/api/api_date.dart`
2. Edit each source `.dart` file: add `import`, delete local private helper, update `@JsonKey(toJson:)` references
3. Run `flutter pub run build_runner build --delete-conflicting-outputs` once after all source edits
4. Commit both hand-edited source files + generated `.g.dart` diffs

**Do not hand-edit `.g.dart` files** — they are overwritten by `build_runner`.

---

## 8. Scope Clarifications

### `createdAt` / `updatedAt` in write requests
Most `createdAt`/`updatedAt` fields appear in response models only — they are read-only server timestamps. The existing `.toIso8601String()` calls in `.g.dart` are correct for `date-time` format. Only migrate to `apiDateTimeOrNull` if (a) the field is in a writable request schema AND (b) the OpenAPI schema confirms `date-time` format. Otherwise leave unchanged.

### Utilities `from`/`to` query parameters
`lib/features/utilities/data/utilities_repository.dart:303-304,490-491` uses inline `.toIso8601String()` for date-range query params. These are likely `date-time` parameters (filter by timestamp range), so `apiDateTime` is appropriate — but must be confirmed against schema.

### Subscription tracker `nextBilling` / `startedAt`
These are required non-nullable DateTime fields in both Create and Update requests, currently using `_dateTimeToJson` (full UTC timestamp). If the schema marks them as `date` (billing date), they need migration to `apiDateOnly`. If `date-time`, current behavior is correct. **This is the highest-risk field pair in the migration.** Developer must confirm against schema before deciding.

### `analytics_models.dart` / `dashboard_models.dart`
These models primarily surface read-only reporting data. Verify whether any fields appear in write requests before migrating.

---

## 9. Pitfalls and Risks

| Risk | Likelihood | Impact | Mitigation |
|------|-----------|--------|------------|
| `build_runner` regenerates `.g.dart` before the test suite validates the output | HIGH | Medium — CI could run stale generated files | Always run `build_runner` before `flutter test` in the PR |
| `nextBilling`/`startedAt` format wrong — sends date-only when backend expects timestamp | MEDIUM | High — subscription creation breaks silently | Fetch OpenAPI schema with auth token before deciding; test against real backend in Phase 143 |
| UTC conversion in `_utcDateOnlyToJson` was silently masking a day-shift bug; fix may surface new test failures | MEDIUM | Low — tests will catch it | Expected regression; fix is correct behavior |
| `maintenance_repository.dart` inline `DateTime.now().toUtc()` → date-only strips time → fine for `completedDate` (calendar), but confirm `scheduledDate` also expects date-only | LOW | Low | Cross-check with item_models.dart `@JsonKey(toJson: _utcDateOnlyToJson)` on `scheduledDate` — confirmed date-only [VERIFIED] |
| Freezed `.freezed.dart` files occasionally need manual `build_runner clean` before `build` on conflicts | LOW | Low | Use `--delete-conflicting-outputs` flag |

---

## 10. Recommended Implementation Order

1. **Create** `lib/core/api/api_date.dart` with 4 functions — no deps, pure Dart
2. **Migrate** `lib/features/items/models/item_models.dart` first (most call sites, best-understood field formats)
3. **Migrate** remaining feature models: `food`, `shopping`, `supplies`, `recipes`, `analytics`, `expenses`, `dashboard`
4. **Assess** subscription tracker (`nextBilling`/`startedAt`) after fetching OpenAPI schema with auth
5. **Fix** `maintenance_repository.dart` inline calls
6. **Run** `flutter pub run build_runner build --delete-conflicting-outputs`
7. **Verify** `flutter analyze` clean + `flutter test` green

---

## 11. Adjacent Context (Not In Scope)

- `fromJson` deserialization (`_nullableDateTimeFromJson`) — correct, handles both formats, no change needed [VERIFIED: code read]
- UI display `.toIso8601String()` calls (e.g. CSV export in `utilities_reading_history_screen.dart`) — not API serialization, leave unchanged
- `.g.dart` generated files in `admin_models`, `settings_models`, `auth_models`, `profile/security_models`, `tags/tag_models`, `locations/location_models`, `notifications/notification_models` — all use `.toIso8601String()` on `createdAt`/`updatedAt` which are server-managed audit timestamps; no action needed unless these fields appear in writable request schemas with a `date`-only OpenAPI type
