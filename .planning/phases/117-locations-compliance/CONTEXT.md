# Phase 117 — Self-Discuss: Implementation Decisions

**Date:** 2026-07-12
**Mode:** Self-Discuss (no human present)

---

## Gray Area 1: Scope of `LocationsApiPaths` — just collection endpoints or also per-marker ops?

**Question:** The swagger has individual-marker ops (`GET /locations/{id}/floor-plan/markers/{markerId}`,
`PATCH /locations/{id}/floor-plan/markers/{markerId}`). Should `LocationsApiPaths` include a
`floorPlanMarker(String locationId, String markerId)` method?

**Discussion:** PLAN.md and 117-00-PLAN.md are explicit: 5 constants only. The audit gap
(GAP-117-01) is about the Strategy-1 regex not finding the 10 location/floor-plan ops — the
marker-per-ID paths are part of that 10 but the plan doesn't list them separately. Looking at
the verification failure: SC-1 just says "constants for all 10 Location/Floor Plan ops." Counting
the swagger paths: `/locations`, `/locations/tree`, `/locations/{id}`, `/locations/{id}/floor-plan`,
`/locations/{id}/floor-plan/markers`. That's 5 unique path templates → 10 ops (CRUD distributed
across them). A `floorPlanMarker` per-marker method isn't listed in PLAN.md.

**Decision:** Follow PLAN.md exactly — 5 path constants/methods. No `floorPlanMarker`. If the
audit tool needs per-marker coverage that's Phase 118+ scope.

---

## Gray Area 2: Test style — constant-only assertions vs. repository-calling tests?

**Question:** `auth_compliance_test.dart` tests both path constants AND repository call paths
via a `_CapturingAdapter`. Should the locations compliance test follow the same pattern?

**Discussion:** PLAN 117-00 says "Assert all 7 path values" — it lists constant checks only.
The locations repository already has passing tests (`locations_repository_test.dart`). Adding
repository-capture tests would duplicate that coverage and require importing LocationsRepository
with its Riverpod providers, which is heavyweight. The compliance test's purpose is audit
verification, not repository behavior.

**Decision:** Constants-only test. Simple `expect(LocationsApiPaths.locations, equals('/api/v1/locations'))`
assertions. No repository adapter pattern. Clean and fast.

---

## Gray Area 3: `maintenanceList` placement — new section header or inline?

**Question:** In `items_api_paths.dart`, the Maintenance section currently has only the
parameterised `maintenance(String id)` method. Should `maintenanceList` get its own comment
or just be inserted before the method?

**Discussion:** Existing pattern in the file: non-parameterised consts come before parameterised
methods within each section. `items`, `tags`, `templates` all follow this pattern. Maintenance
section currently violates it by having only a method. Adding `maintenanceList` restores
consistency and matches the file's established ordering convention.

**Decision:** Insert `static const String maintenanceList = '/api/v1/maintenance';` before
the `maintenance(String id)` method, within the existing `// ── Maintenance` section.
No new section header needed.

---

## Gray Area 4: Should I also check if LocationsRepository actually uses these path constants?

**Question:** The audit says all ops are IMPLEMENTED. Should the implementation be migrated
to use `LocationsApiPaths` constants (DRY)?

**Discussion:** Phase 117's goal is compliance audit infrastructure — making the audit tool
detect the paths. Refactoring LocationsRepository to use the new constants is a separate
concern (Phase 120 polish or a future refactor phase). Doing it here would expand scope,
risk introducing regressions, and require running build_runner for Freezed.

**Decision:** Do NOT migrate LocationsRepository to use path constants in this phase.
The constants are audit infrastructure only. Repository refactoring is out of scope.

---

## Gray Area 5: Does phase 116 uncommitted work need to be committed first?

**Question:** The VERIFICATION.md notes "Phase 116 work is uncommitted in the working tree."
Should I commit phase 116 changes before implementing phase 117?

**Discussion:** The uncommitted phase 116 changes are:
- `items_repository.dart` — new methods
- `item_models.dart` / `.freezed.dart` / `.g.dart` — model additions
- `app_router.dart` — route additions
- `app_en.arb` / `app_ar.arb` — l10n keys

Phase 117's tasks (creating `locations_api_paths.dart`, adding one constant to
`items_api_paths.dart`, creating a test) are additive and don't conflict with these
files. They can be committed together or separately. The uncommitted phase 116 work
doesn't block phase 117 execution — the files don't overlap.

**Decision:** Implement phase 117 tasks now (they don't touch phase 116 files).
The combined working tree state will be clean after both are committed together,
or the user can commit phase 116 separately first — that's their call.

---

## Summary of Decisions

| # | Decision |
|---|----------|
| 1 | `LocationsApiPaths` has exactly 5 path definitions (3 Location + 2 Floor Plan) |
| 2 | Compliance test uses constant assertions only — no repository adapter pattern |
| 3 | `maintenanceList` inserted before `maintenance(id)` in existing section |
| 4 | No migration of LocationsRepository to use new path constants |
| 5 | Phase 117 tasks execute immediately; phase 116 uncommitted work is non-blocking |
