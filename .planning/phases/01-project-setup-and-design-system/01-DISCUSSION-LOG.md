# Phase 01: Project Setup and Design System - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-08T23:58:04+02:00
**Phase:** 01-Project Setup and Design System
**Areas discussed:** Cleanup boundary, Design-token interpretation, Foundation widget conventions, Localization scope

---

## Cleanup Boundary

| Question | Options Considered | User's Choice |
|----------|--------------------|---------------|
| What should Phase 1 do with existing uncommitted feature code under `lib/src/features/`, `lib/src/routing/`, and tests? | Remove and rebuild from MVP plan; migrate useful pieces; preserve temporarily; review file-by-file | Remove and rebuild from MVP plan |
| What should happen to `packages/hoomi_api/`? | Delete in Phase 1; keep as temporary API reference; move to docs/reference; keep until repositories exist | Delete in Phase 1 as planned |
| Should Phase 1 remove `.planning`, `conductor`, `tools`, and `configs` as the source plan says? | Preserve `.planning` and remove only app-stale support dirs; remove all; keep all; decide per directory | Do not remove current `.planning`; remove only app-stale support dirs |
| For the first runnable app shell after cleanup, what should Phase 1 leave behind? | Minimal placeholder; placeholder plus token demo; preserve current auth/navigation; build only | Minimal placeholder app only |

**Notes:** Current `.planning/` supersedes the source plan's older cleanup instruction and is protected.

---

## Design-Token Interpretation

| Question | Options Considered | User's Choice |
|----------|--------------------|---------------|
| Which accent should Phase 1 make the default brand accent? | Terracotta; current blue; forest; expose all accents now | Terracotta |
| How should card styling default in `HoomiCard`? | Elevated; outlined; flat; required style at each call site | Elevated |
| How should density work in Phase 1? | Define tokens only; add runtime setting; comfortable only; defer density | Define compact/comfortable/cozy tokens only; no runtime setting yet |
| How strictly should token values match `tokens.jsx`? | Approximate OKLCH; exact converted hex; keep current unless missing; planner decides later | Approximate OKLCH into stable Flutter `Color` constants |

**Notes:** The user prefers the design reference defaults without adding runtime customization in Phase 1.

---

## Foundation Widget Conventions

| Question | Options Considered | User's Choice |
|----------|--------------------|---------------|
| What should `LoadingView` be? | Spinner with optional message; shimmer presets; both; spinner only | Simple centered spinner with optional message |
| What should `ErrorView` expose? | Localized message plus optional retry; raw exception mapping; retry plus secondary action; visual only | Required localized message plus optional retry action |
| What should `EmptyStateView` expose? | Icon/title/subtitle/action; illustration plus two actions; title/action only; feature-owned states | Icon, title, optional subtitle, optional action |
| What should `HoomiCard` support in Phase 1? | Child/style/padding/tap; selected/disabled/loading; header/footer slots; per-feature cards | Child, style, padding, optional tap only |

**Notes:** Widgets should be intentionally small primitives, not full feature abstractions.

---

## Localization Scope

| Question | Options Considered | User's Choice |
|----------|--------------------|---------------|
| Which localization keys should Phase 1 add? | Auth/navigation/settings/common/item count/value; only common/placeholder; all MVP keys; existing only | Seed auth, navigation, settings, common actions, item count, total value |
| How should Phase 1 handle Arabic? | Matching Arabic for every key; English with placeholders; common actions only; defer Arabic | Add matching Arabic translations for every new key |
| Should Phase 1 enforce no hardcoded user-facing strings? | New core app/widgets where practical; everywhere including stale code; defer; screens only | Yes for new core app/widgets where practical |
| What should the placeholder app display after cleanup? | Localized title and setup-complete message; hardcoded message; empty scaffold; token demo | Localized app title and localized setup-complete message |

**Notes:** Localization should be ready enough for downstream screens without trying to pre-write every MVP string.

## the agent's Discretion

None. The user made explicit selections for all discussed areas.

## Deferred Ideas

None.
