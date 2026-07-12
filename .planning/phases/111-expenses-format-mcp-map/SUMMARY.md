# Phase 111 — Format preferences + MCP + Map view

## Outcome
**Status: PASSED.** All requirements MOD-14 / API-14..16 / UI-14..16 delivered
end-to-end. API-02 / UI-03 (categories reset + reorder) confirmed reused from
Phase 110 — no changes required.

## Verification

```
$ flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/
   info • Use the null-aware marker '?' rather than a null check via an 'if'
         • lib/features/expenses/models/expenses_models.g.dart:1566:3 • use_null_aware_elements
   info • Use the null-aware marker '?' rather than a null check via an 'if'
         • lib/features/expenses/models/expenses_models.g.dart:1568:3 • use_null_aware_elements
2 issues found. (ran in 3.0s)
```
**0 errors / 0 warnings** (both issues are generated-code infos about `?.` vs
`if` in the new Freezed `.g.dart` output — non-blocking, identical pattern
already used elsewhere in the file).

```
$ flutter test test/features/expenses/
00:17 +288: All tests passed!
```
**288/288 tests green** — 258 pre-existing + 30 new.

## Counts

| Layer | Count | Items |
|---|---|---|
| Models (new) | 5 | `FormatPreferences`, `JsonRpcRequest`, `JsonRpcResponse`, `JsonRpcError`, `MapTileProvider` enum (+ reused enums `TimeFormat`, `FirstDayOfWeek`, `CalendarSystem`, `NegativeFormat`) |
| Repository methods (new) | 4 | `fetchFormatPreferences`, `setFormatPreferences`, `callMcp`, `fetchMapTile` |
| Controllers (new) | 3 | `FormatPreferencesController`, `McpInfoController`, `TransactionsMapController` |
| Screens / widgets (new) | 3 | `ExpensesFormatPreferencesScreen`, `ExpensesMcpInfoScreen`, `ExpensesTransactionsMapView` |
| Routes (new) | 3 | `/expenses/format`, `/expenses/mcp`, `/expenses/map` |
| l10n keys (new) | 36 | en + de + ar translations (12 per locale × 3 sets) |
| Tests (new) | 30 | 8 model + 6 repository + 10 controller + 6 widget smoke |

## Map approach
**Placeholder** (no `flutter_map` in pubspec; phase constraints forbid heavy
map deps). The widget renders:

1. A 3×3 tile preview centred on the average lat/lng of the loaded
   `TransactionMapPoint`s, using `fetchMapTile` to pull raw PNG/JPEG bytes and
   `MemoryImage` to display them.
2. A `CustomPaint` overlay that projects each point's lat/lng to pixel
   coordinates relative to the centre tile and draws a coloured marker dot.
3. A scrollable list below the tile preview; each row shows the lat/lng and an
   "Open in OpenStreetMap" action via `url_launcher`.

This exercises the **binary tile proxy end-to-end** (round-trip byte assertion
in `format_mcp_map_repository_test.dart`) while honestly avoiding panning /
zooming gestures that would require `flutter_map`.

## Deviations
1. **`asinh` shim.** `dart:math` on the project's Flutter SDK 3.11.3 doesn't
   expose a top-level `asinh`. Replaced with `math.log(x + math.sqrt(x*x + 1))`
   in `_asinh(double x)` — same identity, no behaviour change.
2. **Map family key.** `transactionsMapControllerProvider.family` originally
   keyed by `Map<String, dynamic>`, but `Map.hashCode` uses identity, which
   made Riverpod create a fresh controller on every widget rebuild (state
   never settled in widget tests). Switched the family key to a stable string
   via `encodeTransactionsMapQuery(...)`. Test now observes 1
   `fetchTransactionsMap` call instead of 10.
3. **Map tile preview** uses `MemoryImage` only when bytes are non-empty
   (returns null tile slot otherwise) to avoid rendering empty-image errors.

## Commits
```
413a30c8 feat(110): budget progress + categories reorder/reset (MOD-13, API-13, API-02, UI-13, UI-03)
82d8f591 docs(109): CONTEXT + SUMMARY — explorers delivered
...
[new commits from Phase 111, in order:]
<feat>    feat(111): format prefs + MCP info + map view (MOD-14, API-14..16, UI-14..16)
<test>    test(111): 30 new tests — FormatPrefs/MCP/Map models, repo, controllers, screens
<docs>    docs(111): CONTEXT + SUMMARY — format prefs + MCP + map view delivered
```

## Files added / modified

**Added:**
- `.planning/phases/111-expenses-format-mcp-map/CONTEXT.md`
- `.planning/phases/111-expenses-format-mcp-map/SUMMARY.md`
- `lib/features/expenses/data/format_preferences_controller.dart`
- `lib/features/expenses/data/mcp_info_controller.dart`
- `lib/features/expenses/data/transactions_map_controller.dart`
- `lib/features/expenses/ui/expenses_format_preferences_screen.dart`
- `lib/features/expenses/ui/expenses_mcp_info_screen.dart`
- `lib/features/expenses/ui/expenses_transactions_map_view.dart`
- `test/features/expenses/format_models_test.dart`
- `test/features/expenses/format_mcp_map_repository_test.dart`
- `test/features/expenses/format_mcp_map_controllers_test.dart`
- `test/features/expenses/expenses_format_preferences_screen_test.dart`
- `test/features/expenses/expenses_mcp_info_screen_test.dart`
- `test/features/expenses/expenses_transactions_map_view_test.dart`

**Modified:**
- `lib/features/expenses/models/expenses_models.dart` (+5 models + 4 enums)
- `lib/features/expenses/models/expenses_models.freezed.dart` (regenerated)
- `lib/features/expenses/models/expenses_models.g.dart` (regenerated)
- `lib/features/expenses/data/expenses_repository.dart` (+4 methods)
- `lib/core/routing/app_router.dart` (+3 routes + 3 `AppRoutes` constants)
- `lib/l10n/app_en.arb`, `app_de.arb`, `app_ar.arb` (+36 keys)
- `lib/l10n/app_localizations*.dart` (regenerated)
- `.planning/STATE.md` (to be updated post-commit)

## Out of scope (deferred to Phase 112)
- TEST-01..07 cross-cutting test audit
- L10N-01 final ~80-key polish across all locales
- Dashboard widget polish
- E2E verification + ship gate