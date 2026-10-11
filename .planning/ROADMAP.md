# Roadmap: Hoomi Flutter App

**Source contracts:** `Hoomi-Modules/expenses/docs/FLUTTER_HANDOFF_v2.3.md` (v8.1), `.planning/AUDIT-REPORT.md` (v8.1 Phase 170)

## Milestones

- ✅ **v8.0 Offline Mode + Sync** — phases 157–164 (shipped 2026-07-25) — [archive](.planning/milestones/v8.0-ROADMAP.md)
- ✅ **v8.1 Expenses v2.3 Alignment + Audit P0 Fixes** — phases 165–170 (shipped 2026-08-30) — [archive](.planning/milestones/v8.1-ROADMAP.md)
- 🚧 **Next milestone: Module Journey & Wardrobe Completion** — 9 waves, planned 2026-09-27 — [plan](../docs/plans/2026-09-27-module-journey-waves.md)

## Phases

<details>
<summary>✅ v8.1 Expenses v2.3 Alignment + Audit P0 Fixes (Phases 165–170) — SHIPPED 2026-08-30</summary>

- [x] Phase 165 (00): TDD RED Baseline — completed 2026-07-28
- [x] Phase 166 (21): Bug Fixes & Behavior Changes — completed 2026-07-28
- [x] Phase 167 (22): Async File Imports — completed 2026-07-28
- [x] Phase 168 (23): Merchant Clustering — completed 2026-07-28
- [x] Phase 169 (24): Envelope Budgeting — completed 2026-07-28
- [x] Phase 170: Audit P0 Fixes (F-002, F-003, F-004, F-022, S-001) — completed 2026-08-30

</details>

## Deferred follow-ups (carried forward)

- **Route registration** for `/expenses/clusters`, `/expenses/clusters/rules`, `/expenses/envelopes*` — screens exist but unreachable from nav shell. Add to `route_generator.dart` when admin/expenses nav surface updates.
- **v7.7.1 Test Mocks Completion** — 60 pre-existing runtime test failures (mock debt). Carried from v8.0.
- **Analyzer drift** — 77 pre-existing info-level lints (0 errors) on touched trees. Accepted.
- **REQUIREMENTS.md `[x]` markers** — 35 v8.1 requirements implemented/verified but checkboxes not ticked. Docs follow-up.
- **Phase 170 Plan 03 deviation** — `_inFlightEntityIds: Set<String>` is in-memory only; revisit if multi-isolate access becomes a requirement (P2).
- **Phase 170 Plan 04 assumption** — `unregisterFcmToken` assumes `/api/v1/devices/{token}` DELETE shape; verify with backend logs.

---

*Roadmap reorganized 2026-08-30 after v8.1 milestone close. Full phase detail archived to `.planning/milestones/v8.1-ROADMAP.md`.*