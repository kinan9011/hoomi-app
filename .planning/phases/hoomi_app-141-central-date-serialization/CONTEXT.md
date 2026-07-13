# Phase 141 — Central Date Serialization: Implementation Context

**Self-discuss mode.** One confirmed bug, five gray areas, five decisions. No humans consulted.

---

## What is actually broken (confirmed from code)

### Bug A — `_utcDateOnlyToJson` is misnamed and sends full timestamps

`item_models.dart:740`:

```dart
// ponytail: helper name says "date only" but now emits full RFC3339 — rename when convenient.
String? _utcDateOnlyToJson(DateTime? value) {
  if (value == null) return null;
  return value.toUtc().toIso8601String();  // ← emits "2025-01-15T00:00:00.000Z"
}
```

The comment in the codebase itself says it's wrong. Fields like `warrantyExpires`, `purchaseTime`, `insuranceStartDate`, `insuranceEndDate`, `soldTime`, `lentDate`, `expectedReturnDate` all use this helper via `@JsonKey(toJson: _utcDateOnlyToJson)`. They should receive `YYYY-MM-DD` (OpenAPI `date` format) but instead receive `2025-01-15T00:00:00.000Z` (full timestamp). The backend's OpenAPI schema will confirm the expected format.

### Bug B — Helper is duplicated across features rather than centralised

Every feature that needs date-only serialization copies (or references `item_models`'s) private `_utcDateOnlyToJson`. Expenses, maintenance, dashboard, printing, and others have their own inline `.toIso8601String()` calls. No single authoritative place owns the format decision.

---

## Gray Area 1 — Runtime vs. compile-time OpenAPI schema consumption

**Question:** The phase goal says "per-field format choice driven by fetching the live backend OpenAPI schema." Does that mean the app fetches `/openapi.json` at runtime to decide how to format dates, or does a developer fetch it once during research and hardcode the decisions?

**Analysis:**

Runtime approach: adds a network dependency to serialization, breaks offline usage, introduces latency, complicates error handling for a decision that never changes per release.

Compile-time approach: developer fetches `/openapi.json` once during Phase 141 research, inspects each date field's `format` (`"date"` vs. `"date-time"`), makes format decisions, hardcodes them in `api_date.dart` call sites. The schema is the *source of truth for the decision* — not a runtime dependency.

**Decision: compile-time. Fetch the schema in the RESEARCH.md step, document per-field format decisions, hardcode at call sites.**

The util itself is format-agnostic; callers choose `apiDateOnly` or `apiDateTime` based on the documented per-field decision. The schema URL exists to drive *that decision*, not to be queried at runtime.

---

## Gray Area 2 — Function signature: top-level functions vs. extension methods

**Question:** Should `api_date.dart` export extension methods (`dt.apiDateOnly()`) or top-level functions (`apiDateOnly(dt)`)?

**Analysis:**

`@JsonKey(toJson: fn)` in Freezed/json_serializable requires a **top-level function reference** of type `String Function(T)` or `String? Function(T?)`. Extension methods cannot be passed as bare function references (you'd need a lambda `(dt) => dt.apiDateOnly()`). Since the primary call site is `@JsonKey(toJson: apiDateOnly)`, top-level functions are the only design that avoids boilerplate closures everywhere.

**Decision: top-level functions only.**

```dart
// lib/core/api/api_date.dart
String  apiDateOnly(DateTime dt)       => '${dt.year.toString().padLeft(4,'0')}-...';
String  apiDateTime(DateTime dt)       => dt.toUtc().toIso8601String();
String? apiDateOnlyOrNull(DateTime? dt) => dt == null ? null : apiDateOnly(dt);
String? apiDateTimeOrNull(DateTime? dt) => dt == null ? null : apiDateTime(dt);
```

Four exports. No extension, no class.

---

## Gray Area 3 — What `apiDateOnly` should actually emit

**Question:** How should a `DateTime` be turned into a `YYYY-MM-DD` string? Options: (a) `.toIso8601String().substring(0,10)` from UTC, (b) same from local, (c) manual `'$y-$m-$d'` construction.

**Analysis:**

`toIso8601String().substring(0,10)` from UTC: a `DateTime(2025, 1, 15)` in UTC+2 is `2025-01-14T22:00:00.000Z` in UTC → substring gives `2025-01-14` — **wrong by one day**.

`toIso8601String().substring(0,10)` from local: `DateTime(2025, 1, 15).toIso8601String()` → `2025-01-15T00:00:00.000` → substring gives `2025-01-15` — correct, but fragile: `DateTime` objects stored with UTC flag would still go wrong.

Manual `padLeft` construction using `.year`, `.month`, `.day`: always uses whichever timezone the `DateTime` object was created in. For calendar dates (warranty expiry, purchase date) the app creates `DateTime` objects from user date pickers which are local-timezone objects — so `.year`/`.month`/`.day` gives the right calendar date unconditionally.

**Decision: manual padLeft construction. No UTC conversion for date-only.**

```dart
String apiDateOnly(DateTime dt) =>
    '${dt.year.toString().padLeft(4, '0')}-'
    '${dt.month.toString().padLeft(2, '0')}-'
    '${dt.day.toString().padLeft(2, '0')}';
```

No `intl` dependency needed. For `apiDateTime`, `.toUtc().toIso8601String()` is correct (timestamps should be UTC).

---

## Gray Area 4 — Should `createdAt`/`updatedAt` server timestamps be migrated?

**Question:** The grep shows many `createdAt.toIso8601String()` and `updatedAt.toIso8601String()` calls. These are server-managed audit timestamps. Should they be migrated to `apiDateTime()`?

**Analysis:**

`createdAt`/`updatedAt` are read from the server and reflected back in `toJson`. Their format in `toJson` matters only when the app PATCHes a resource that includes these fields. Most REST APIs ignore these fields on write or treat them as read-only. The existing `toIso8601String()` on a timestamp is correct for `date-time` format — no bug here.

Migrating them to `apiDateTime()` achieves consistency but introduces risk: if any `createdAt` field is stored as a local-timezone `DateTime` (uncommon but possible), `.toUtc()` would change the wire value.

**Decision: migrate `createdAt`/`updatedAt` to `apiDateTime()` only if the OpenAPI schema confirms they are `date-time` type AND the field appears in writable request schemas. Otherwise leave existing `.toIso8601String()` calls in generated `.g.dart` files untouched (they are correct).**

In practice: focus the migration on the clearly-broken date-only fields first. If research confirms `createdAt`/`updatedAt` are write-included, migrate for consistency; otherwise skip.

---

## Gray Area 5 — Codegen sequencing: migrating source files that drive `.g.dart` generation

**Question:** Freezed/json_serializable `.g.dart` files are generated from annotations in source `.dart` files. When we update `@JsonKey(toJson: _utcDateOnlyToJson)` → `@JsonKey(toJson: apiDateOnlyOrNull)` in source files, we must regenerate `.g.dart`. This means:

1. The PR cannot simply edit `.g.dart` files directly — they'll be overwritten.
2. We must edit source `.dart` files, then run `build_runner`.

Is the migration: (A) edit source `.dart` + run build_runner, or (B) edit both source and `.g.dart` directly?

**Analysis:**

Option B is fragile: any future `build_runner` run overwrites `.g.dart` edits. Option A is the only correct approach for a Freezed codebase.

**Decision: always edit source `.dart` files. Delete the local `_utcDateOnlyToJson` helper. Add `import` for `api_date.dart`. Update `@JsonKey(toJson:)` references. Then run `flutter pub run build_runner build --delete-conflicting-outputs` to regenerate `.g.dart`. The `.g.dart` diff in the PR is a codegen artifact, not a hand-edit.**

---

## Confirmed per-field format decisions (draft — RESEARCH.md will verify against schema)

| Field name pattern | Expected format | Rationale |
|---|---|---|
| `warrantyExpires` | `date` (YYYY-MM-DD) | Calendar date; no time component in UI |
| `purchaseTime` / `purchaseDate` | `date` (YYYY-MM-DD) | User-entered purchase date |
| `insuranceStartDate` / `insuranceEndDate` | `date` (YYYY-MM-DD) | Calendar date range |
| `soldTime` | `date` (YYYY-MM-DD) | Calendar date of sale |
| `lentDate` / `expectedReturnDate` / `returnedDate` | `date` (YYYY-MM-DD) | Calendar dates for lending |
| `scheduledDate` / `completedDate` | `date` (YYYY-MM-DD) | Maintenance schedule dates |
| `expiryDate` / `bestBefore` (pantry/food) | `date` (YYYY-MM-DD) | Calendar expiry |
| `billingCycleStart` / `billingCycleEnd` | `date` (YYYY-MM-DD) | Billing period bounds |
| `createdAt` / `updatedAt` | `date-time` (ISO-8601 UTC) | Server audit timestamps |

These are drafts. RESEARCH.md will confirm each against the live OpenAPI schema response's `format` field.

---

## What NOT to change

- `fromJson` deserialization — `DateTime.parse()` handles both `date` and `date-time` strings correctly. No migration needed on the read path.
- `.freezed.dart` files — Freezed's immutable class logic does not touch JSON serialization; only `.g.dart` files do.
- Non-model files that call `.toIso8601String()` as part of UI display (e.g. formatting a date for a label) — those are presentation layer, not API serialization.
- The `maintenance_repository.dart` inline `.toIso8601String()` — check: if it's constructing a query parameter for a GET request (e.g., filtering by date), it may legitimately want a full timestamp or may need `apiDateOnly`. Assess in RESEARCH.md.

---

## File change scope

| File | Change |
|---|---|
| `lib/core/api/api_date.dart` | **New** — four exported top-level functions |
| `lib/features/items/models/item_models.dart` | Replace `_utcDateOnlyToJson` definition + all `@JsonKey(toJson:)` references → `apiDateOnlyOrNull` / `apiDateTimeOrNull` |
| `lib/features/expenses/models/expenses_models.dart` | Same migration |
| `lib/features/dashboard/models/dashboard_models.dart` | Same migration |
| `lib/features/dashboard/models/analytics_models.dart` | Same migration |
| `lib/features/printing/models/printing_models.dart` | Same migration |
| `lib/features/maintenance/data/maintenance_repository.dart` | Assess; migrate if constructing API date strings |
| *(other feature models surfaced by RESEARCH.md)* | Same migration |
| `*.g.dart` (generated) | Regenerated by `build_runner` — not hand-edited |

Codegen required after source edits. No new packages required.

---

## Success check (maps to phase SCs)

| SC | What to verify |
|---|---|
| SC1 | `lib/core/api/api_date.dart` exists, exports four functions, is the only date-to-string logic in `lib/` |
| SC2 | OpenAPI schema consulted; per-field format table documented in RESEARCH.md |
| SC3 | No `.dart` source file in `lib/features/` contains a local date-to-string helper or inline `.toIso8601String()` in a `@JsonKey(toJson:)` or model `toJson` context |
| SC4 | `apiDateOnly` emits `YYYY-MM-DD` (not a timestamp) for warranty, insurance, purchase, expiry, and billing-cycle fields |
