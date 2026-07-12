# Phase 121: Audit Baseline - Context

**Gathered:** 2026-07-12
**Status:** Ready for planning
**Mode:** Auto-generated (autonomous workflow)

<domain>
## Phase Boundary

Capture the pre-milestone state of every surface v7.5 will touch — every manifest route enumerated, every broken or invented API call identified, top Sentry crashes inventoried, baseline `flutter analyze` and cold-start numbers recorded — so subsequent fix phases have a measurable target.

This phase produces the audit report consumed by Phases 122-127. No code changes — pure inventory + baseline measurement.

</domain>

<decisions>
## Implementation Decisions

### Audit Report Format

A single `AUDIT-REPORT-v7.5.md` at `.planning/v7.5/AUDIT-REPORT.md` with five sections matching the success criteria:

1. **Manifest Routes** — table: route_id, path, show_drawer (current), show_back_button (current), parent, module
2. **API Path Drift** — table: file, line, intended_path, actual_path, status (match / invented / wrong / deprecated)
3. **Sentry Top Crashes** — table: signature, count, stack_summary, suspected_root_cause, fix_owner
4. **flutter analyze baseline** — full output in `.planning/v7.5/baseline-analyze.txt`
5. **Cold-start baseline** — `.planning/v7.5/baseline-coldstart.txt`

### Sentry Access Strategy

`--auto` mode without live Sentry credentials. Document the top-10 inventory as `BLOCKED: requires Sentry DSN access — run `gsd-sentry-export --days 7 --limit 10` against production org after milestone kickoff` and proceed. The audit report ships with a "Sentry: BLOCKED — manual export required" placeholder; subsequent phases can re-run if data becomes available.

### Cold-start Baseline Strategy

`--auto` mode without reference device. Run `flutter build linux --debug` and `flutter run -d linux --release` against the test target; capture the `first interactive frame` event via Flutter DevTools timeline export to `.planning/v7.5/baseline-coldstart.txt`. If neither physical device nor Linux desktop build succeeds, document as BLOCKED and ship the placeholder.

### Agent's Discretion

- Exact ordering of the five sections within the report
- Whether to include repository-method coverage stats vs backend OpenAPI (depends on whether the OpenAPI spec is checked into the repo)
- Whether to compute a `route complexity score` from manifest entries (optional enrichment)
</decisions>

<specifics>
## Specific Ideas

- **Manifest-driven routing is already in place** — Phase 121 only needs to *enumerate* routes and capture current chrome behavior, not change anything. The manifest lives at `lib/core/routing/generated/manifest.yaml`.
- **Backend OpenAPI** — check `docs/backend/` or `tool/audit/` for an existing OpenAPI snapshot; reuse if present, otherwise document as "manual sync required".
- **flutter analyze baseline** — capture from current HEAD; this becomes the reference for Phase 127's "0 new errors" check.
- **No code changes in this phase.** Only data gathering + reporting.

</specifics>

<deferred>
## Deferred Ideas

- Routing graph diff (manifest vs GoRouter declared routes) → captured in Phase 122 audit, not here
- Per-screen accessibility scoring → Phase 126
- Cold-start per-platform (Android, iOS, Linux, web) → Phase 125, not here (baseline captures whichever platform runs)
</deferred>

<blockers>
## Known Blockers

1. **Sentry access** — Top-10 crash export requires Sentry DSN + auth token. Mark `BLOCKED` in report; document the exact command to run once credentials are available.
2. **Cold-start reference device** — 3-run median requires a target device. Mark `BLOCKED` if no reference device is connected; document the build + DevTools command for manual replay.

</blockers>

<verification>
## Verification

After CONTEXT.md is committed:
- `gsd-plan-phase 121` should produce 1-2 plans covering: (a) manifest + API path audit scripts, (b) flutter analyze baseline capture + cold-start attempt + Sentry placeholder, (c) report assembly.
- Each plan ends with a `verify` step that checks the five artifact files exist and are non-empty where data is available.
</verification>