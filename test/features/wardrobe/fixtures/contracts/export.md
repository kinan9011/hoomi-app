# Wardrobe Contract — Export (Wave 6 freeze)

Backend source: `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe`
Route file: `backend/app/api/routes_wardrobe.go`
Handler: `backend/handlers/wardrobe_export.go`
Service: `backend/modules/wardrobe/service/exportsvc/`

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| POST | /api/v1/wardrobe/export | `Export.Export` (routes_wardrobe.go:106) | owner-only | no | 200 | 500 (see below) |

Not wired into `WardrobeApiPaths` this wave — async export jobs
(`POST /export/jobs`, `GET /export/jobs`, `GET /export/jobs/{id}`,
`GET /export/jobs/{id}/download`) are skipped; see blockers below.

## Request

JSON body, not query params:
```json
{"format":"csv","filters":{"query":"","filters":{},"sort":null,"limit":0,"cursor":"","selected_ids":[]}}
```
`format` ∈ `csv|json`. `fields` may restrict the exported columns to a
subset of the default 14: `name, brand, category, subcategory, color,
pattern, material, size, size_system, store, price, currency,
purchase_date, description`.

## Response

- csv: `Content-Type: text/csv; charset=utf-8`,
  `Content-Disposition: attachment; filename="wardrobe-export-YYYY-MM-DD.csv"`
  (UTC date), streamed (200-row search pages, flushed every 100 rows), no
  size cap.
- json: `Content-Type: application/x-ndjson` even for a single-page (≤200
  hits) array response. Not used by the app this wave.

## Formula-cell escaping (verified, `csvutil/sanitize.go:29-46`)

```go
func SanitizeCell(s string) string {
    if NeedsSanitization(s) { return "'" + "\t" + s }
    return s
}
// triggers: '=', '+', '-', '@', '\t', '\r'
```
Applied per-cell server-side. A value like `=SUM(A1:A9)` round-trips as
`'\t=SUM(A1:A9)`. The Flutter client streams bytes to disk unmodified —
it must not re-escape or strip this prefix.

## Test fixtures (backend)

- `backend/modules/wardrobe/service/exportsvc/export_db_test.go:25` — full
  export round trip.
- `backend/modules/wardrobe/csvutil/sanitize_test.go` — sanitize triggers.

## Mandatory blockers (this capability group)

- **Bad request body → HTTP 500, not 400.** `newHTTPError`
  (`handlers/wardrobe_bulk.go:39`) returns a private `httpErr` type that the
  host's error middleware doesn't recognize, so it falls through to the
  generic 500 `{"error":"Unknown Error"}` case. The Flutter client must not
  assume 400 on a malformed export request.
- Async export jobs are deliberately not wired this wave: the payload the
  runner produces is manifest JSON served with `Content-Type: application/zip`
  (not an actual zip), item names in the manifest are raw UUIDs
  (`manifest.go:269`, a known placeholder bug), `items_count`/`photos_count`/
  `rules_count` are always 0, and `payload_path` leaks a server filesystem
  path in the job response. Backend ask filed; revisit once fixed.
