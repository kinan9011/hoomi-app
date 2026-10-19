# Wave 0 — Baseline & Guardrails Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking. Read `00-overview.md` first.

**Goal:** Record the pre-redesign health of the app and add a guard test so no later wave can silently drop a route (= a feature).

**Architecture:** Snapshot `flutter analyze` + `flutter test` results into `BASELINE.md`; snapshot every manifest route id into a text file and assert later manifests are a superset.

**Tech Stack:** Flutter test, generated `routeManifest`.

**Spec:** `00-overview.md` (Global Constraints, "Never delete a route id").

## Global Constraints

See `00-overview.md`. Wave-specific: this wave changes no `lib/` code.

## Review Focus

1. Flaky tests (the auth flow tests had 10-min timeouts before) — record them as flaky, not as failures that later waves may "fix" by deleting.
2. Route ids generated from `redirect_to` entries still count as routes; the snapshot must include them.
3. `test -j 2` vs default concurrency gives different failure sets — always use `-j 2`.

---

### Task 0.1: Record baseline

**Files:**
- Create: `docs/superpowers/plans/2026-10-19-hoomi-redesign/BASELINE.md`

- [x] **Step 1:** `flutter pub get && dart run build_runner build --delete-conflicting-outputs`
- [x] **Step 2:** `flutter analyze > /tmp/analyze.txt; tail -3 /tmp/analyze.txt` — copy the issue count and every issue line into `BASELINE.md` under `## Analyze`.
- [x] **Step 3:** `flutter test -j 2 --reporter expanded 2>&1 | tee /tmp/test.txt | tail -5` — copy the totals and the list of failing test names (`grep -E '\[E\]|FAILED' /tmp/test.txt`) into `BASELINE.md` under `## Tests`. Mark tests that pass on a second run of the same file as `flaky`.

Expected: matches memory notes (≈21 pre-existing printing/tags/templates failures); whatever the real numbers are, they are the baseline.

### Task 0.2: Route inventory guard

**Files:**
- Create: `test/redesign/route_ids_baseline.txt` (one route id per line, sorted)
- Create: `test/redesign/route_inventory_test.dart`

**Interfaces:**
- Consumes: `routeManifest` (`lib/core/routing/generated/manifest.dart`), `RouteSpec.id`.
- Produces: the guard every later wave runs.

- [x] **Step 1: Generate the baseline file** with a throwaway test or `dart` snippet that prints `(routeManifest.map((r) => r.id).toList()..sort()).join('\n')`; save to `test/redesign/route_ids_baseline.txt`.

- [x] **Step 2: Write the guard test**

```dart
test('no route id from the pre-redesign baseline is removed', () {
  final baseline = File('test/redesign/route_ids_baseline.txt')
      .readAsLinesSync().where((l) => l.trim().isNotEmpty).toSet();
  final current = routeManifest.map((r) => r.id).toSet();
  expect(baseline.difference(current), isEmpty);
});
```

- [x] **Step 3:** `flutter test test/redesign/route_inventory_test.dart` → PASS.

### Task 0.3: Wave exit

- [x] **Step 1:** Run the Wave exit checklist from `00-overview.md` (steps 1–3, 5).
- [x] **Step 2:** Commit the design bundle, handoff doc, plans, baseline and guard:

```bash
git add docs/design docs/DESIGN_HANDOFF.md docs/superpowers/plans/2026-10-19-hoomi-redesign test/redesign
git commit -m "feat(hoomi-redesign): complete wave-00 - baseline"
```

**Smoke script:** none (no app change).
