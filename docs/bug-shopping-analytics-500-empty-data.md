# Backend Bug Handoff — Shopping Analytics 500 on Empty Data

## Summary

`GET /api/v1/shopping/analytics/spending` returns HTTP 500 with body
`{error: "Unknown Error"}` when the user has no shopping records. The
endpoint is an aggregation over user purchase history, so an empty
result set must return `200` with empty arrays — not crash.

## Repro

1. Create a fresh user account (no purchases, no shopping lists, no
   purchase history rows).
2. Authenticate and call:

   ```
   GET https://hoomi-backend.kinan.me/api/v1/shopping/analytics/spending?period=year&months=12
   ```

3. Observe: `500 Internal Server Error`, body `{error: "Unknown Error"}`.

The Flutter client triggers this from
`ShoppingAnalyticsScreen` via `spendingProvider`. Endpoints affected
(probably the same root cause): `/analytics/spending`, possibly
`/analytics/frequency` and `/analytics/seasonal` — verify the same
empty-input behavior there.

## Expected

`200 OK` with empty payloads matching the documented schema:

```json
{ "totals": [], "byStore": [], "topItems": [] }
```

Same pattern for `frequency` (`items: []`) and `seasonal`
(`suggestions: []`).

## Likely Cause

The aggregation query (SQL, ORM method, or in-memory reduce) blows up
when there are zero input rows — typical culprits: division by zero
in an average, `.first()` / `[0]` on an empty result set, a `reduce`
without an initial value, or an unguarded `aggregate()` call that
assumes at least one row. The "Unknown Error" body suggests an
unhandled exception in the route handler or service layer, not a
deliberate error response (otherwise the body would carry a typed
code/message).

## Investigation Steps

1. Reproduce locally against the backend with a fresh user token.
2. Capture the full server-side stack trace (likely logged but not
   returned to the client — check `logs/` or whatever the deployment
   emits).
3. Locate the handler for `GET /api/v1/shopping/analytics/spending`
   and walk into the aggregation. Find the call that explodes on
   empty input.
4. Repeat the audit for `frequency` and `seasonal` — same controller
   or service module?

## Fix Direction

- Guard each aggregation with an early return when the input set is
  empty. Return the documented empty shape.
- If the aggregation uses an average/ratio that could divide by zero,
  guard the denominator (`count == 0 ? 0 : sum / count`).
- Add a test case per endpoint: fresh user with no purchases →
  expect `200` and empty arrays.

## Client-Side Note

The Flutter app currently swallows this 500 and shows empty state as
a workaround. That workaround should be removed once the backend is
fixed (see `lib/features/shopping/data/shopping_analytics_repository.dart`,
the `_emptyOnFail` helper — drop it once endpoints return 200/empty).

## Relevant Files (Frontend, for context only)

- `lib/features/shopping/data/shopping_analytics_repository.dart` —
  the workaround. Search for `_emptyOnFail` and the
  `ponytail:` comment above it.
- `lib/features/shopping/data/shopping_analytics_controller.dart` —
  Riverpod providers, no logic change needed on backend fix.
- `lib/features/shopping/ui/shopping_analytics_screen.dart` —
  already renders empty arrays as friendly placeholders.
