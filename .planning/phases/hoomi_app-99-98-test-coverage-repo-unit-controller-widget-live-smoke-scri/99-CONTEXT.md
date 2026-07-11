# Phase 99: Full test coverage — Context

**Gathered:** 2026-07-11
**Status:** Ready for execution

<domain>
## Phase Boundary

Phases 95-98 already added 168 new tests in `data/`, `models/`, `ui/` packages for the printing feature. What's still missing for a complete v1 ship:

1. **Controller tests**: `printing_spools_controller`, `printing_printers_controller`, `printing_printer_detail_controller`, `printing_filaments_controller`, `printing_settings_controller`, `printing_dashboard_config_controller`, `printing_backup_controller`, `printing_weight_history_controller`, `printing_spool_detail_controller`, `printing_analytics_controller`, `printing_manufacturers_controller`, `printing_extra_field_defs_controller` — all currently have **zero** state tests.
2. **Live smoke script** — `scripts/printing_smoke.sh` that hits the live backend `https://hoomi-backend.kinan.me` with provided credentials to validate end-to-end happy paths.
3. **Screen widget tests** for the new screens from 98 (manufacturers, extra-field-defs) — basic wiring smoke tests.

</domain>

<decisions>
## Implementation Decisions

### Locked
- Controller tests use `mocktail` for repository injection (already pattern in utilities tests).
- Tests focus on state transitions, not exhaustive happy paths (which are already covered by repo+model tests).
- Live smoke script is a bash script using curl + the provided JWT.

### Discretion
- Whether to skip test for one-off controllers (e.g. spools_controller is already partly tested via dashboard). Add only where there's no existing coverage.
- Live smoke script structure: print colored PASS/FAIL per endpoint, summary table.

</decisions>

<code_context>
## Files
- All `lib/features/printing/data/*_controller.dart` files (12 controllers)
- Test patterns: look at `test/features/utilities/utilities_meter_form_controller_test.dart` for controller testing style.

</code_context>

<deferred>
## Deferred (phase 100)
- Manual smoke against live APK on device.
- L10n string verification.

</deferred>
