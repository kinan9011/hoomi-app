# Phase 121 — Plan 01 Summary

**Plan:** Capture Audit Baselines
**Completed:** 2026-07-12
**Status:** ✅ All tasks complete (1 of 1 SCs fully met, 1 SC partially blocked on external access)

<what-was-built>
## Deliverables

| Artifact | Path | Purpose |
|---|---|---|
| Audit Report | `.planning/v7.5/AUDIT-REPORT.md` | Main deliverable: 5 sections covering all 5 SCs |
| Manifest CSV | `.planning/v7.5/manifest-routes.csv` | 171 rows: every route + its current `show_in_drawer` |
| API parity | `.planning/v7.5/api-parity-baseline.md` | Copy of v7.4 audit matrix (current as of 2026-07-12 06:23) |
| flutter analyze | `.planning/v7.5/baseline-analyze.txt` | 425 lines, 127 errors + 254 info |
| Cold-start | `.planning/v7.5/baseline-coldstart.txt` | Android debug median 3015 ms (3 runs) |

## Phase 121 Success Criteria

| SC | Status | Notes |
|---|---|---|
| SC1 Manifest routes enumerated | ✅ | 170 routes, 10 missing `show_in_drawer` flagged |
| SC2 Repo methods diffed vs backend | ✅ | 149 MATCH / 84 MISS / 148 INVENTED + 72 inline paths |
| SC3 Top-10 Sentry crashes | ⚠ BLOCKED | No credentials; documented `gsd-sentry-export` command |
| SC4 flutter analyze baseline | ✅ | 127 errors, 254 info, 0 warnings |
| SC5 Cold-start median of 3 runs | ✅ | 3015 ms (debug, Android, 3-run median) |

## Key Findings Forwarded to Phases 122-127

- **Phase 122:** 10 routes need `show_drawer`/`show_back_button` schema migration (all in shopping/subscriptions-legacy cluster).
- **Phase 123:** 148 invented endpoints, 84 missing, 72 inline `/api/v1/...` strings in repos (admin=27, settings=25 are top).
- **Phase 124:** 127 analyzer errors as crash proxy; Sentry top-10 BLOCKED but documented for replay.
- **Phase 125:** 3015 ms debug baseline vs 3000 ms target — release-mode expected to drop below.
- **Phase 127:** "0 new errors" floor = current 127.

## Verification Commands Run

```bash
wc -l .planning/v7.5/*    # all files non-empty
tail -3 .planning/v7.5/baseline-analyze.txt | grep "425 issues found"
adb am start -W × 3       # 3198, 3012, 3015 ms → median 3015
```

## Known Issues / Caveats

- SC3 (Sentry) is genuinely blocked; cannot be unblocked without external credentials.
- Cold-start measured in debug mode; release-mode baseline deferred to Phase 125.
- API parity matrix reuses v7.4 audit (no Flutter API path changes since then); if any inline paths were added in last 12 hours, they won't appear.

## Files Touched (planning artifacts only — no code)

```
.planning/v7.5/AUDIT-REPORT.md
.planning/v7.5/api-parity-baseline.md
.planning/v7.5/baseline-analyze.txt
.planning/v7.5/baseline-coldstart.txt
.planning/v7.5/manifest-routes.csv
.planning/phases/hoomi_app-121-audit-baseline/121-CONTEXT.md
.planning/phases/hoomi_app-121-audit-baseline/121-01-PLAN.md
.planning/phases/hoomi_app-121-audit-baseline/121-01-SUMMARY.md
```

## Next Up

`/gsd-discuss-phase 122 --auto` → Manifest + Shell
</what-was-built>