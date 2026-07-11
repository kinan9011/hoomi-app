# Phase 100: E2E + ship gate — Plan

**Goal:** Verify v7.3 milestone is shippable, document completion.

## Tasks

### 1. `flutter analyze lib/features/printing/ lib/core/api/`
- Run, count issues.
- If any error-level issue not in generated `.g.dart`, fix.
- If only info-level lints in generated code, accept.

### 2. `flutter test test/features/printing/`
- Run all printing tests.
- Verify count >= 228 passing.
- Document the 1 known pre-existing failure (unrelated dashboard test).

### 3. Build verification
- `flutter build apk --debug` (or analyze for build-block issues if Flutter SDK not available)
- Confirm the printing module compiles cleanly.

### 4. Verify uncommitted state in printing area
- `git status lib/features/printing/ lib/core/api/`
- Should be clean.

### 5. Update project docs
- `.planning/PROJECT.md` — append v7.3 milestone entry
- `.planning/MILESTONES.md` — add v7.3 status

### 6. Final artifacts
- 100-SUMMARY.md — concise milestone summary
- 100-VERIFICATION.md — go/no-go for ship

### 7. Commit

## Atomic commits
Single commit: `chore(100): finalize v7.3 milestone — ship gate green`

## Acceptance for milestone ship

- All 4 conditions above checked
- No blocking issues
- Pre-existing dashboard failure documented as known and outside v7.3 scope

