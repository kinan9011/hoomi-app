# Phase 100: E2E + ship gate — Context

**Gathered:** 2026-07-11
**Status:** Ready for execution

<domain>
## Phase Boundary

Final v7.3 ship gate. Confirm all printing features functional, full test suite green, analyze clean, and prepare audit artifacts.

### Tasks
1. Run `flutter analyze lib/features/printing/ lib/core/api/` — must be clean.
2. Run `flutter test test/features/printing/` — must be all green (except 1 pre-existing dashboard failure unrelated to printing).
3. Confirm `./scripts/printing_smoke.sh` exit code path (will return non-zero due to 401 — that's the same status as phase 93).
4. Verify no leftover patches/untracked files in printing area.
5. Update `.planning/PROJECT.md` and `.planning/STATE.md` to mark milestone complete.
6. Write final SUMMARY + VERIFICATION for phase 100.
7. Commit.

</domain>

<decisions>
## Implementation Decisions

### Locked
- Phase 100 is documentation + verification, no code changes beyond possibly fixing any breakage found.
- If analyze reveals real issues (not just generated-code info lints), fix them.

### Discretion
- Whether to run `flutter build apk --debug` to verify build — yes, since it's the ship gate. If build fails, that's a block on milestone.

</deferred>
