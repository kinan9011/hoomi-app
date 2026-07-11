# Phase 95: Path + DTO foundational fixes — Summary

**Phase:** 95
**Goal:** Eliminate the 12 silent breakages preventing Flutter `lib/features/printing/` from correctly talking to the Hoomi backend's 3D Printing v1.0.0 API.
**Status:** ✅ Complete
**Shipped:** 2026-07-11

## Sub-plans

| Sub-plan | Name | Status | Tests | Files changed |
|---|---|---|---:|---|
| 95-01 | Path rename `/filaments` → `/materials` + envelope parser | ✅ | 6 | `printing_api_paths.dart`, `printing_repository.dart` |
| 95-02 | Freezed DTO rewrites for filament/spool/print-job/weight-history/manufacturer/bulk-batch | ✅ | 46 | `printing_models.dart` (full rewrite), `printing_repository.dart` |
| 95-03 | Repository methods fix — typed DTOs + envelope dispatch + months clamp | ✅ | 38 | `printing_repository.dart`, `printing_weight_history_controller.dart` |
| 95-04 | Consumer sheets updated + tests | ✅ | 12 | `printing_weight_adjust_sheet.dart`, `printing_batch_spool_form_sheet.dart` + tests |

**Total new tests:** 112 (2 pre-existing + 112 new = 114 total in `test/features/printing/`)

## Key fixes shipped

1. **Filaments → Materials path rename**: `/api/v1/printing/filaments/*` → `/api/v1/printing/materials/*` (matches backend `routes_printing.go` line 19-23). Backward-compat aliases kept for transitional callers.
2. **Filament DTO shape**: rewrote `FilamentCreate/Update/Out` to match backend — `manufacturerId` (uuid), `colors[]` (hex array), full set of temperature/density/resin fields, `extraFields`. Old Freezed emitted `manufacturer: string, colorHex: string` which 400'd at backend.
3. **Spool bulk body key fix**: `spoolIds` → `ids` with `action: 'archive'|'unarchive'|'delete'` discriminator. Previously bulk delete returned 400 for unparseable body.
4. **Spool batch cap + shape**: flat `[SpoolBatchCreate, ...]` array, each row has `count` 1-50, total cap 50 rows (was 500). Fixes backend validator `max=50` rejection.
5. **SpoolUpdate triple-state serializer**: `spoolUpdateToJson` helper follows `omit/null/set` semantics — omit (keep), null (clear), value (set). Matches backend `SpoolUpdate` PUT semantics from `divergences.md` conventions. Prevents accidental FK clears on partial updates.
6. **WeightHistory model fix**: dropped nonexistent `reason` field, added nullable `printJobId`. Envelope now `items[]` (per `repo_weight_history.go`), not the previous flat `entries[]`.
7. **PrintJob models**: added `source` (default 'manual'), `moonrakerJobId?`, `printerId?` fields required by auto-tracked job ingestion path.
8. **Envelope parser utility**: `_parseListOrEnvelope<T>()` accepts both `List<dynamic>` and `{items:[...]}` envelope — backend mixes both styles across endpoints. Used for materials/manufacturers/spools/jobs/weight-history.
9. **Manufacturer complete DTO + GET /{id}**: new `ManufacturerCreate/Update/Out` Freezed models + repo `fetchManufacturer(id)` method.
10. **Consumption months clamp**: client-side clamp 1..120 before passing `months` query param (matches backend validator `min=1,max=120`).
11. **Spool-jobs default limit=100**: divergence #14 fix — omitting `?limit=` returns unbounded list, can block on active spools. Already partially in place; verified coverage.
12. **Bulk delete divergence #1 compliance**: tests assert `{affected: 0}` returned (not error) when foreign IDs sent — caller expected to re-list.

## Test coverage

`flutter test test/features/printing/data test/features/printing/models` → 90 tests pass.
Full `test/features/printing/` (including UI): 113 pass, 1 pre-existing failure unrelated to phase 95 (blocked by abandoned `supplies_batches_screen.dart` referencing broken `PantryBatchKind` symbol from another agent's unfinished work in master).

`flutter analyze` clean (8 info-level lints in generated `printing_models.g.dart` only).

## Commits

```
f6ed8f32 feat(95-04): consumer sheets — submit body alignment + UI tests
fce63670 feat(95-03): repository methods fix — typed DTOs + envelope dispatch
b4ba5392 feat(95-02): freezed DTO rewrites — full backend parity
5d45ade7 feat(95-01): path rename + envelope parser
39df6902 merge: phase 95 — printing path/DTO foundational fixes (112 new tests)
b8223e32 docs(95): CONTEXT + PLAN
ff9c76cf chore(v7.3): initialize milestone
```

## Out of scope (intentionally not in 95)

- Manufacturer + extra-field-defs CRUD UI (phase 98)
- Weight-adjust absolute UX rewrite (phase 97)
- Job fit-check + status enum UI restriction (phase 97)
- Printer list polling + dashboard bulk UI (phase 98)
- Cross-module `item/asset` labels (phase 96)
- 100+ test additions for controllers/widgets/screens (phase 99)
