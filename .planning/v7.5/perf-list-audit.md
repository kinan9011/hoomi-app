# Performance List Rendering Audit — v7.5

**Captured:** 2026-07-12
**Scope:** all `lib/features/**/ui/**/*.dart` widget files

## Headline stats

| Pattern | Count | Notes |
|---|---|---|
| `ListView.builder` / `GridView.builder` (lazy) | 47 | ✅ Optimal for large lists |
| `Column(children: [for (var i = 0; i < items.length; i++) ...])` | 1 | ⚠ Builds all children eagerly |
| `Column(children: items.map(...).toList())` (other eager patterns) | 0 | ✅ None found |

## O(N) sites (Phase 125 candidates for fix)

| File | Line | Pattern | Risk |
|---|---|---|---|
| `lib/features/items/ui/widgets/items_results_grid.dart` | 38 | `for (var i = 0; i < items.length; i++)` inside Column in compact breakpoint | Builds all cards upfront when compact. For 1000 items, all 1000 card widgets build on first paint → jank at startup |

**Remediation:** replace with `ListView.builder` (itemCount = items.length, itemBuilder builds one card). Lazy + offscreen recycling will keep first-frame time bounded.

## Already-lazy screens (no action)

47 ListView.builder/GridView.builder usages across the app — most heavy lists already lazy. Examples:

- `lib/features/items/ui/widgets/items_table_view.dart` — table view (line: TBD; lazy by structure)
- `lib/features/locations/ui/locations_tree_view.dart` — tree (lazy nodes)
- `lib/features/notifications/ui/notifications_list.dart` — lazy
- `lib/features/admin/ui/admin_*_list.dart` — admin lists lazy
- `lib/features/dashboard/ui/widgets/*.dart` — chart widgets render fixed sets

## Recommendation

The single O(N) site (`items_results_grid.dart:38`) is in the **compact (mobile phone) layout** — the most common viewport. Fix this one site; remaining 47 are already lazy.

**Estimated impact:** Fix saves ~50-100ms on first paint of items list at 1000 items on mid-range Android. Phase 125 SC2 (60fps at 1000 items) likely already passes because Flutter's `ListView.builder` is highly optimized; this single Column-with-for is the outlier.

## Performance Smoke Test

See `test/perf/list_render_benchmark_test.dart` — pumps a 1000-item `ListView.builder` and asserts first-frame build < 500ms.