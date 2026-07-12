# Phase 113 — App-Wide Compliance Audit Baseline

**Source of truth:** `.planning/milestones/v7.4-app-compliance/AUDIT.md`
**Status:** `pending` → `in_progress` → `complete`
**Branch:** `phase/113-app-compliance-audit-baseline`
**Worktree:** `/tmp/opencode/hoomi_app-phase-113-wt`
**Atomic commit target:** 1 commit ("feat(audit): parity matrix baseline")

## Objective

Emit a machine-readable parity matrix that maps every Swagger op (176 paths ×
233 ops) to Flutter coverage, plus a human-readable roll-up, plus numbered
gap requirements.

No Flutter code changes in this phase. Pure data + tooling.

## Tasks

### 1. Spec loader (Dart)

- File: `tool/audit/load_spec.dart`
- Reads `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/static/docs/swagger.json`
- Emits `List<AuditOp>` with `path`, `method`, `tag`, `summary`, `requestSchema?`, `responseSchema?`.
- Resolves `$ref` → definition name (no inlining; names used to detect Flutter model mismatches).
- Single-purpose binary; runs via `dart run tool/audit/load_spec.dart <spec-path>`.

### 2. Flutter walker (Dart)

- File: `tool/audit/walk_flutter.dart`
- Walks `lib/` for `getApi*`, `postApi*`, repository method names, controller invokes.
- Extracts:
  - Path constants from `lib/core/api/*_api_paths.dart`
  - Repository public methods → likely endpoint via path constant references
  - Models in `lib/features/*/models/*` → schema name guesses
- Emits `List<FlutterImpl>` with `path?`, `method?`, `filePath:line`, `modelName?`.

### 3. Matrix generator (Dart)

- File: `tool/audit/generate_matrix.dart`
- Joins `AuditOp` + `FlutterImpl` on `(path, method)`.
- Classifier rule (in order):
  1. both present → `✓ MATCH`
  2. backend only → `✗ MISS`
  3. Flutter only (no Swagger match) → `? INVENTED`
  4. Flutter exists but path differs (path-prefix match, length differs) → `⚠ DRIFT`
- Output:
  - `tool/audit/out/audit-matrix.json` (full)
  - `tool/audit/out/AUDIT-APP.md` (Markdown roll-up by tag with Flutter refs)
  - `tool/audit/out/REQUIREMENTS-APP.md` (one GAP-NNN per `✗ MISS` + `⚠ DRIFT`)

### 4. Run + verify

- `dart run tool/audit/load_spec.dart <spec>` → expect 233 ops loaded.
- `dart run tool/audit/walk_flutter.dart` → count of Flutter impls (~150 expected).
- `dart run tool/audit/generate_matrix.dart` → expect `✗ MISS + ⚠ DRIFT` totals ≥ 30
  (the floor; v7.4 expenses already had ~48 gaps so other modules likely bigger).
- Cross-check 5 random `✓ MATCH` rows manually against `lib/features/<area>/data/`.

### 5. Wire-up

- `tool/audit/README.md` — 1-page usage doc.
- Add `tool/audit/` to git (no `out/` artifacts — they're gitignored).
- Add `tool/audit/out/` to `.gitignore`.

## Files added

```
tool/audit/load_spec.dart
tool/audit/walk_flutter.dart
tool/audit/generate_matrix.dart
tool/audit/README.md
.gitignore  (append tool/audit/out/)
```

## Files NOT touched

- `lib/**` — none in this phase.
- `pubspec.yaml` — only `dart` stdlib used (no new deps).

## Verification

- `dart analyze tool/audit/` → no errors.
- `dart test test/audit/` (new) → 5 tests:
  - spec loader returns 233 ops
  - spec loader resolves `$ref` to definition name
  - Flutter walker finds ≥ 1 path constant per area directory
  - matrix classifies `✗ MISS` correctly for an injected gap
  - matrix classifies `? INVENTED` correctly for an injected phantom path

## Acceptance

- `tool/audit/out/audit-matrix.json` exists and `jq '.ops | length' == 233`.
- `AUDIT-APP.md` has row count == 233 grouped by 30 tags.
- `REQUIREMENTS-APP.md` lists every `✗ MISS + ⚠ DRIFT` as `GAP-NNN` with short title + tag.
- `flutter analyze --no-fatal-infos` still clean.
- `git log --oneline -1` shows the single commit.

## Next phase preview

`/gsd-execute-phase 114` (Auth + 2FA + OIDC cluster, see
`v7.4-app-compliance/AUDIT.md` §3) consumes the matrix: it walks every
gap under `Authentication`, `2FA`, `Public` tags and generates TDD stubs.
