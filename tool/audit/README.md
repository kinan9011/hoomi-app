# Hoomi Flutter — API Parity Audit Tools

Three Dart scripts that compare the Hoomi backend Swagger v2.0 spec against
Flutter `lib/` coverage, then emit a machine-readable matrix and human-readable
gap reports.

## Quick start

```bash
# Run everything in one go (from project root)
dart run tool/audit/generate_matrix.dart

# Outputs land in tool/audit/out/ (gitignored):
#   audit-matrix.json   — full row-per-op JSON
#   AUDIT-APP.md        — roll-up table grouped by tag
#   REQUIREMENTS-APP.md — GAP-NNN list for MISS ops
```

## Scripts

### `load_spec.dart`

Reads a Swagger v2.0 JSON file and emits a JSON list of `AuditOp` objects.

```bash
dart run tool/audit/load_spec.dart <swagger.json> [--output out.json]
```

Each `AuditOp` has: `path`, `method`, `tag`, `summary`, `requestSchema?`,
`responseSchema?`. Path params are **not** normalised at this stage.

### `walk_flutter.dart`

Walks `lib/` and extracts Flutter API path references.

```bash
dart run tool/audit/walk_flutter.dart [--lib lib] [--output out.json]
```

Two extraction strategies:
1. **Static path constants** — `static const String` / `static String` in
   `lib/core/api/*_api_paths.dart`
2. **Inline Dio calls** — `_dio.get/post/put/patch/delete('/api/v1/...')` in
   `lib/features/**/data/*_repository.dart`

Each `FlutterImpl` has: `normalizedPath`, `method?`, `filePath`, `line`, `raw`.

### `generate_matrix.dart`

Joins spec ops with Flutter impls and classifies each backend op.

```bash
dart run tool/audit/generate_matrix.dart \
  [--spec <swagger.json>] \
  [--lib  <lib-dir>]      \
  [--out  <out-dir>]
```

**Classifier rules:**

| Status | Meaning |
|--------|---------|
| `✓ MATCH` | Flutter has a path constant or inline call matching this op |
| `✗ MISS` | Backend has this op; Flutter has nothing matching |
| `? INVENTED` | Flutter calls a path not found in the swagger spec |

**Path normalisation:** all dynamic segments (`$id`, `${id}`, `{account_id}`,
etc.) are replaced with `{id}` before comparison. Swagger paths start with
`/v1/`; Flutter uses `/api/v1/` — the tool prepends `/api` automatically.

## Output files

| File | Contents |
|------|----------|
| `audit-matrix.json` | All rows (backend ops + invented Flutter paths) |
| `AUDIT-APP.md` | Human roll-up: one table per swagger tag |
| `REQUIREMENTS-APP.md` | `GAP-NNN` list: one entry per `✗ MISS` op |

> **Note:** `tool/audit/out/` is gitignored. Run the generator to regenerate.

## Spec location

Default spec path (hardcoded in `generate_matrix.dart`):

```
/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/static/docs/swagger.json
```

Override with `--spec /path/to/swagger.json`.

## INVENTED paths

Paths in Flutter that don't appear in the main Hoomi swagger belong to
separate module backends (expenses, 3D printing, pantry, utilities,
subscription tracker). These are **not** bugs — they are intentional calls
to independent services. Only INVENTED paths under `Items`, `Admin`,
`Locations`, etc. namespaces need investigation.

## Running tests

```bash
dart test test/audit/
```

Five unit tests covering: spec loading, `$ref` resolution, Flutter walker
coverage, and matrix classifier correctness for MISS and INVENTED cases.
