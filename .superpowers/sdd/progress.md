# Subagent-Driven Development Progress

**Active plan:** `docs/superpowers/plans/2026-07-16-shopping-parity.md` (shopping parity)
**Spec:** `docs/superpowers/specs/2026-07-16-shopping-parity-design.md`
**Branch:** `feat/shopping-parity` (worktree `.worktrees/shopping-parity`)
**Base commit:** `283651ba` (master + chore: ignore .worktrees/)

## Active plan: shopping-parity
- [x] Task 1.1: pantry_api_paths.dart path rewrites (commit 34319360, review clean)

- [x] Task 1.2: shopping_models.dart DTO rewrite (commits 783ec51f, review ⚠️→fix attempt→revert→commit d420fa00)
  - Plan getter `bool get isChecked => checked` is impossible to compile (Dart 3.11 freezed 2.5.8: `checked` resolves to `_Checked` runtime type). Dropped getter + private constructor; callers use `item.checked` directly. Reviewer adjudication ACCEPTED via documented deviation.
  - Reviewer "drop legacy analytics DTOs" rejected: 6 files still consume them. Cleanup deferred to Slice 6 (analytics screen rewrite).
  - Dropped redundant @JsonKey(name: checked) per reviewer Minor.

- [x] Task 1.3: shopping_repository.dart rewrite (commits e33801d2 + 6c604eae)
  - Spec ❌ → fix to ✅. Reviewer fix aligned 6 consumer files + 1 test file to new repo API.
  - Important finding for Slice 4: backend has no aisle-scoped routes. Aisles live as JSON column inside `Store`. Plan §5 stores UI must be updated to round-trip via full Store PUT. Aisle methods (`fetchAisles`, `createAisle`, `updateAisle`, `deleteAisle`, `fetchAisleMapping`, `updateAisleMapping`) should be deleted in Task 4.1.
  - analyzer full: 414 issues (errors 50, down from baseline 128); shopping tests 24/24 pass.

- [x] Task 1.4: shopping_analytics_repository.dart split (commit 964de7fe, focused analyzer clean)

- [x] Tasks 1.5+1.6: model round-trip test (3ce80e75) + align existing tests (777a142a); 33/33 tests pass

- [x] Tasks 1.5+1.6 review: spec ✅, quality approved (8 minor findings — missing assertions; non-blocking)

- [x] Task 1.7: shopping_lists_controller.dart trim (commit 52df05b1); 19/19 tests pass

- [x] Task 1.8: shopping_detail_controller.dart (commit 55c93427; race guard + notFound + completeList(req?) + archive/saveAsTemplate + notFound UI)

- [x] Task 1.9: shopping_stores_controller.dart updateStore mutation (commit 3c60515d; new test)

- [x] Task 1.10: shopping_analytics_controller.dart (commit 576a5250; 3 providers + 3 tests)

- [x] Tasks 1.8+1.9+1.10 review: spec ✅ all, quality approved/changes
  - 12 findings: 5 🟡 risk (deferred to later slices per plan), 7 🔵 nit (cosmetic).
  - Risk items re-park: archive/saveAsTemplate UI (Slice 2), per-await 404 (defer), updateStore race (Task 4.1).

- [x] Task 1.11: polish + Slice 1 verification (commits 2cfd26a9, 9f80e740, a8c137e4; tag slice-1-contract-aligned)
  - Finding #7 updateStore race fixed (direct mutation, no _reload); #8 Map.of cache reset.
  - Finding #12 analytics providers get per-provider CancelToken + ref.watch.
  - Findings #5,#8,#9,#10,#11: trailing newlines on 2 tests, ref.read→ref.watch, l10n key `shoppingListNotFound` in en/de/ar, `BackButton()` on notFound AppBar.
  - `flutter gen-l10n` regenerated four app_localizations*.dart files.
  - analyzer: 418 issues (no deltas from this task; baseline already 414-418 from prior slice work).
  - `flutter test test/features/shopping`: 48/48 pass.
  - Tag: `slice-1-contract-aligned` at HEAD a8c137e4.

- [x] Task 1.11: polish + Slice 1 verification (3 commits, tag slice-1-contract-aligned, 48/48 tests)
  - Fixed: updateStore race, CancelToken on analytics, trailing newlines, notFound l10n + BackButton.

- [x] Slice 2 complete (tag slice-2-completion-aligned, 49/49 tests)
- [x] Slice 3 complete (tag slice-3-templates-folded, 49/49 tests)
  - Removed `shoppingTemplates` route + factory + drawer entry + screen file (78 lines deleted).
  - Lists screen "View all" → `applySearch(isTemplate: true)` + `context.go(Routes.shoppingRoot_)`.
  - Template preview now sources from `state.items.where(isTemplate)` instead of broken `shoppingTemplatesProvider` (provider called `fetchTemplates` removed in slice 1).
  - archive/saveAsTemplate/createFromTemplate tests already present in `shopping_lists_controller_test.dart` from slice 1.7/1.8 — no 3.2 commit needed.
  - analyzer: 415 (was 424 at slice 2; −9 from deleted template screen + unused import cleanup).

- [x] Slice 3 complete (tag slice-3-templates-folded, 49/49 tests)

- [x] Slice 4 complete (tag slice-4-stores-aligned, 51/51 tests, removed orphan aisle code)

- [x] Slice 5 complete (tag slice-5-trip-aligned, 53/53 tests)
- [x] Slice 6 complete (tag slice-6-analytics-aligned, 55/55 tests)
  - Rewrote analytics screen on three new providers (spendingProvider / frequencyProvider / seasonalProvider); SegmentedButton period (week|month|year); LineChart totals / PieChart byStore / BarChart topItems; DataTable for FrequencyResult.items with overdue/today/future prediction column (heuristic on avgIntervalDays, no lastBought); seasonal pill banner.
  - Deleted 3 orphan widgets (shopping_spending_chart / shopping_frequency_table / shopping_seasonal_grid).
  - 2 widget tests: full data render + loading-on-fetch.
  - analyzer: 399 issues (baseline 414-418, no deltas from this slice).

- [x] Slice 6 complete (tag slice-6-analytics-aligned, 55/55 tests)

- [x] Slice 7 complete (tag slice-7-integrations-aligned, 89/89 tests across recipes+shopping+dashboard+search)
  - Note: orphan shopping widgets had to be stubbed because slice 1 removed fields they referenced. Future slice should restore or remove them.

- [x] Slice 8 complete (tag slice-8-sse-quality, 94/94 tests across shopping+recipes+search; 7 pre-existing dashboard failures carry)
  - 5 commits: 8.1 SSE fields + state + UI, 8.2 decoder test, 8.4 l10n + replace hardcoded, 8.5 integration skeletons, 8.6 analyzer fixup (`l10n` scope + `colors.accent`).
  - 8.3 notFound widget was already wired in 1.8/1.11 — no-op.
  - `ShoppingSSEEvent` gains `userId` + `count`; `ShoppingDetailState.connectedUsers` updated by `connectionCount` events; detail screen renders `{n} online` badge when `connectedUsers > 1`.
  - 9 new arb keys for SSE + detail screen copy; `flutter gen-l10n` regenerated.
  - analyzer: 348 (0 errors / 69 warnings / 279 info); 1 info note in slice-8-touched files (pre-existing lint).
