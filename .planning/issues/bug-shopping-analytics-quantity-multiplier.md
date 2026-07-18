# Backend Bug Handoff — Shopping Analytics Aggregates Drop Quantity Multiplier

## Summary

`GET /api/v1/shopping/analytics/spending` returns `byStore[].total` and
`topItems[].total` that are lower than the actual spend whenever any
`ShoppingPriceHistory` row has `quantity > 1`. The SQL aggregate sums `price`
alone instead of `price * quantity`. The in-memory reduce that the SQL
refactor replaced did multiply by quantity.

## Repro

1. Authenticate as any user.
2. Create a shopping list + at least one store.
3. Record a single price history row:
   - name: `"Milk"`
   - price: `300`
   - quantity: `4`
   - store: any
4. Call:
   ```
   GET /api/v1/shopping/analytics/spending?period=month&months=6
   ```
5. Observe response:
   ```json
   {
     "topItems": [{ "name": "Milk", "total": 300, "count": 1 }],
     "byStore":  [{ "storeName": "...", "total": 300 }]
   }
   ```
   Expected `total: 1200` (price × quantity). Actual `total: 300`.

Same effect on `frequency` — predicted intervals are correct (date-based, not
price-based), so frequency is unaffected. Seasonal is unaffected (no price
totals).

## Expected

`topItems[].total` and `byStore[].total` reflect `sum(price * quantity)`
across the filtered set. The period `Totals` aggregation in
`GetSpendingOverview` (in-memory reduce) already does this correctly — only
the SQL-driven store and item aggregations are wrong.

## Likely Cause

In `modules/pantry/backend/repo/repo_shopping_analytics.go`, the SQL
aggregations were introduced in the refactor commit `1bef5606` to replace the
in-memory reduce. The replacement dropped the quantity factor:

```go
// Current (buggy):
.Aggregate(ent.As(ent.Sum(shoppingpricehistory.FieldPrice), "total"))

// Original (correct):
periodMap[key].total += e.Price * int64(e.Quantity)
```

`ShoppingPriceHistory.Price` is unit price; `ShoppingPriceHistory.Quantity`
is the count purchased. Spend for a row is `price * quantity`. The SQL only
sums `price`.

## Investigation Steps

1. Open `modules/pantry/backend/repo/repo_shopping_analytics.go`.
2. Locate the two SQL aggregates inside `GetSpendingOverview`:
   - store aggregation (`GroupBy(StoreColumn).Aggregate(...)`)
   - item aggregation (`GroupBy(FieldName).Aggregate(...)`)
3. Note the per-period `Totals` aggregation (in-memory reduce) for
   comparison — it still uses `e.Price * int64(e.Quantity)` and is
   unaffected.
4. Confirm the SQLite/PostgreSQL dialect supports `SUM(price * quantity)`
   inside an aggregate — both do, no aliasing tricks required.

## Fix Direction

Change both SQL aggregates from `Sum(price)` to `Sum(price * quantity)`.
Two options:

**Option A — let Ent/SQL compute the product inside the aggregate** (preferred,
single round-trip, no extra queries):

```go
// Store aggregation:
Aggregate(
    ent.As(
        sql.Sum(sql.Mul(
            shoppingpricehistory.FieldPrice,
            shoppingpricehistory.FieldQuantity,
        )),
        "total",
    ),
).
```

Or, since `ent.Sum` accepts a `sql.Blueprint`, the equivalent
`Aggregate(sql.As(sql.Sum("price * quantity"), "total"))` also works.
Confirm the exact API by checking other analytics repos that already do
this (e.g. `backend/internal/data/repo/repo_group.go::StatsPurchasePrice`
uses raw SQL with `SUM(...)` and a `r.db.Dialect()` branch).

**Option B — fetch `(price, quantity, store_id, name)` and aggregate in Go**
(simpler, matches the original pre-refactor shape; trades the SQL
optimization for clarity). Acceptable if the dataset per group is small
(typical pantry usage).

Choose A unless performance profiling of `GetSpendingOverview` shows the
SQL aggregation is load-bearing; the current implementation was
optimized for very large datasets, but a single user's pantry is unlikely
to hit that.

## Tests to Add

In `modules/pantry/backend/repo/repo_shopping_analytics_test.go`, append:

- `TestShoppingAnalyticsRepository_GetSpendingOverview_QuantityMultiplier`:
  seed one row with `price=300, quantity=4`, assert
  `TopItems[0].Total == 1200` and `ByStore[0].Total == 1200`. Fails on the
  current code (returns 300), passes after the fix.
- Extend `TestShoppingAnalyticsRepository_GetSpendingOverview_Seeded`
  (added in plan `20-03`) to seed at least one row with `quantity > 1`
  and assert totals reflect the multiplier — turns the existing test into
  a regression guard.

## Related Context

- Fix `20-03-PLAN.md` (Shopping Analytics 500 on Empty Data) shipped the
  `ent.As(...)` alias fix that unblocks SQL aggregate scanning. That fix
  is a prerequisite for this one — without it, the SQL aggregation
  silently returned zero totals instead of crashing, and this bug would
  still be hidden behind the scan mismatch.
- File this as `fix:` (not `feat:`) — the in-memory reduce version
  computed the correct value, so this is a regression introduced by
  `1bef5606`.
- Out-of-scope for plan `20-03` per its success criteria; the user
  explicitly excluded this from the empty-input fix.

## Relevant Files

- `modules/pantry/backend/repo/repo_shopping_analytics.go` — `GetSpendingOverview`,
  lines ~152-228 (two `.Aggregate(...)` sites).
- `modules/pantry/backend/repo/repo_shopping_analytics_test.go` — add tests.
- `modules/pantry/backend/repo/repo_shopping_price_history.go` — `Create(...)`
  is the seeding path used by the new test (already verified to work in
  `TestShoppingAnalyticsRepository_GetSpendingOverview_Seeded`).
- `backend/internal/data/repo/repo_group.go::StatsPurchasePrice` —
  reference for dialect-aware SQL aggregation with `SUM(...)` and
  `COALESCE(...)`; useful template if Option A needs dialect branching.
