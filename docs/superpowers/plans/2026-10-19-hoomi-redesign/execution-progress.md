# Hoomi Redesign — Execution Progress (handoff)

Branch `redesign/hoomi-glass`. One fresh Orca worker session per wave, strictly sequential 00 → 12.
Commit format: `feat(hoomi-redesign): complete wave-XX - <wave-name>`. Each wave updates its row + section below and commits this file with the wave.

Baseline: commit `b9fcf449` + format-only `d01ad4f3`, see `BASELINE.md` (analyze 155 info + pass rule; tests 0 failures allowed).

## Status

| Wave | Name | Status | Commit | Tests |
|------|------|--------|--------|-------|
| 00 | baseline | done | `c5f9e3fb` (+ `d01ad4f3` style) | analyze 155 info = baseline; `flutter test -j 2` +5158 ~27 0 fail; guard 3/3 |
| 01 | theme-engine | pending | | |
| 02 | glass-primitives | pending | | |
| 03 | module-identity-and-layout-model | pending | | |
| 04 | adaptive-shell | pending | | |
| 05 | home | pending | | |
| 06 | search-scanner-notifications | pending | | |
| 07 | inventory-core | pending | | |
| 08 | food-and-shopping | pending | | |
| 09 | money | pending | | |
| 10 | home-and-hobbies | pending | | |
| 11 | settings-account-onboarding | pending | | |
| 12 | polish-and-hardening | pending | | |
| final | verification | pending | | |

## Orchestrator notes

- Waves 6–11 could run in parallel per `00-overview.md`, but this run executes them sequentially on the one branch (no worktrees, no merges).
- Manual GUI smoke (overview exit step 4) may be impossible headless; workers record what they actually ran (e.g. `flutter build linux`) instead of claiming a smoke walk.
- Pre-existing unrelated working-tree changes, if any appear, are left unstaged.

## Wave handoffs

<!-- Each wave appends: ### Wave XX — name / decisions / info for later waves / limitations -->

### Wave 00 — baseline

- **Commits:** `d01ad4f3` `style: dart format lib/ test/ (pre-existing drift)` — 51 tracked files (22 lib, 29 test) were not `dart format`-clean at b9fcf449; verified whitespace/trailing-comma only (token stream identical), analyze + full tests identical before/after; committed on its own per orchestrator. Then ``c5f9e3fb`` wave commit (design bundle incl. old-prototype deletions, `docs/DESIGN_HANDOFF.md`, plans, `test/redesign`, graphify-out). No `lib/` semantic change.
- **Baseline (BASELINE.md):** analyze 155 info, 0 warn/err — use the **pass rule** at top of `## Analyze` (per rule × non-generated file count, ignore line/col, `*.g.dart`/`*.freezed.dart` infos always allowed). Tests: +5158 passed, 27 skipped, **0 failures allowed** (no pre-existing failures; the old ≈21 printing/tags/templates failures are gone). `flutter test -j 2` takes 11–13 min.
- **Route guard:** `test/redesign/route_inventory_test.dart` (3 tests): snapshot has 204 ids; every baseline id still in `routeManifest`; no baseline id newly turned into `redirect_to` (6 pre-existing redirect aliases whitelisted). Never edit `route_ids_baseline.txt`.
- **Doc fixes:** overview exit step 6 now = stage explicit paths + `feat(hoomi-redesign): complete wave-XX - <name>` (overrides per-wave `feat(redesign): …` lines); step 2 points to the analyze pass rule. `docs/design/README.md` path fixed (`project/Hoomi Redesign.html`).
- **For later waves:** `expanded` reporter with `-j 2` omits many fast-test name lines — judge by `[E]` lines + final totals. `flutter build linux --debug` failed at install with `/usr/local/hoomi_app: Permission denied` (stale CMakeCache prefix); fixed by `rm -rf build/linux/x64/debug` (gitignored) — now builds `build/linux/x64/debug/bundle/hoomi_app`.
- **Limitations:** no GUI smoke (headless; wave has no smoke script). Design-tool state files (`.design-canvas.state.json`, `.thumbnail`, `screenshots/check.jpg`) committed as part of the bundle; harmless.
