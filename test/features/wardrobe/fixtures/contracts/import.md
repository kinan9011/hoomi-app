# Wardrobe Contract — Import (Wave 6 freeze)

Backend source: `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe`
Route file: `backend/app/api/routes_wardrobe.go` (renamed from `routes_host.go`;
the installed host symlinks this same file)
Handlers: `backend/handlers/wardrobe_import.go`, `backend/handlers/wardrobe_ingest.go`
Service: `backend/modules/wardrobe/service/importsvc/`, `.../ingestsvc/`

Orchestrator wiring on the installed host (`routes_wardrobe.go:58`):
`importsvc.New(db, items.Service(), nil, nil, nil, nil, nil)` — crypto, cache,
pdfText, ocr and docAI are all nil.

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| GET | /api/v1/wardrobe/import/capabilities | `Import.Capabilities` (wardrobe_import.go:205) | any authenticated group member | yes | 200 | — |
| POST | /api/v1/wardrobe/import/paste | `Import.StagePaste` (wardrobe_import.go:29) | owner-only | yes | 201 | 400, 422 |
| POST | /api/v1/wardrobe/import/barcode | `Import.StageBarcode` (wardrobe_import.go:96) | owner-only | yes | 201 | 400, 422 |
| POST | /api/v1/wardrobe/import/url | `Import.StageURL` (wardrobe_import.go:239) | owner-only | yes | 200 | 400, 422 |
| GET | /api/v1/wardrobe/import/preview/{source_id} | `Import.Preview` (wardrobe_import.go:116) | any authenticated group member | yes | 200 | 400, 404 |
| POST | /api/v1/wardrobe/import/apply | `Import.Apply` (wardrobe_import.go:130) | owner-only | yes | 200 | 400, 422 |
| POST | /api/v1/wardrobe/import/reject | `Import.RejectAll` (wardrobe_import.go:155) | owner-only | yes | 204 | 400, 422 |
| POST | /api/v1/wardrobe/import/spreadsheet | `Ingest.Spreadsheet` (wardrobe_ingest.go:109) | owner-only | yes | 201 | 400, 422 |

Not wired into `WardrobeApiPaths` this wave (capability false or handler
broken on the installed host — see CONTRACT.md blockers ledger):
`POST /import/screenshot`, `/invoice`, `/receipt`, `/email` (unavailable or
422), `GET /import/attachments/{source_id}` (always 422), `GET /import/inbox`
(email-only rows, none exist), `POST /import/url/reimport`,
`GET /import/url/history`, `POST /import/batch` (raw-photo ingest, not a
staged-import UI path).

## Capabilities response (installed host)

```json
{"capabilities":{"paste":true,"screenshot":false,"invoice":false,"receipt":false,"email":true,"barcode":true,"url":true}}
```

`email:true` is a lie — `StageEmail` always fails 422 because
`o.crypto == nil`. The Flutter model hardcodes `email` to `false`
regardless of what the server reports (backend ask: fix the capability
report, or wire crypto).

## Preview (wire shape, `service/importsvc/preview.go:19-50`)

```json
{
  "source_id": "5b1c2e2a-....",
  "source_type": "paste",
  "source_ref": "paste",
  "fetched_at": "2026-09-28T10:00:00Z",
  "fields": [
    {"field_key": "brand", "value": "H&M", "kind": "paste", "status": "pending"},
    {"field_key": "name", "value": "T-shirt", "kind": "paste", "status": "pending"}
  ],
  "item_id": null,
  "attachment_available": false
}
```

- `fields` is never `null` (custom `MarshalJSON`); an empty stage sends `[]`.
- A zero `source_id`
  (`00000000-0000-0000-0000-000000000000`) means "nothing staged" — this is
  the shape a failed/blocked URL fetch returns with 200, not an error.
- `url_diagnostics` (URL stage only, `extractor_url.go:108`):
  ```json
  {"contributors":["json-ld"],"fields_filled":5,"fields_supported":14,
   "coverage_pct":35,"sparse":false,"outcome":"ok","final_url":"https://..."}
  ```
  `outcome` ∈ `ok|blocked|unreachable|not_html|too_large|rejected_target`.

## Apply

Request:
```json
{"source_id":"5b1c2e2a-....","decisions":[
  {"field_key":"name","status":"accepted","value":"Wool coat"},
  {"field_key":"ean","status":"accepted","value":"4006381333931"},
  {"field_key":"price","status":"rejected","value":""}
]}
```
Response: `{"item_id":"<uuid>"}`.

**Only `ean`/`sku` are ever written to the item** (`apply.go:142-160`).
Every other accepted field only updates its own decision status — the
staged `name` only names a brand-new draft item if the source has no
existing `item_id` back-link. `value` in a decision is never read by
`Apply`; only `field_key` and `status` matter. `status` must be one of
`pending|accepted|rejected`, else 422. A decision for a `field_key` with
no staged row is silently ignored.

Because of this, the Flutter app applies, then opens the item edit form
prefilled from the *accepted* preview fields (not from the apply response)
so the user can review/save the fields the backend itself drops.

## Reject

`POST /import/reject {"source_id":"..."}` → `204`, no body. Hard-deletes
the source row; a later preview 404s.

## Spreadsheet (`handlers/wardrobe_ingest.go:109-176`)

Multipart: part `file` (CSV/TSV, delimiter auto-detected from the first
line) + part `meta` (JSON string):
```json
{"mapping":{"Brand":"brand","B":"color"},"has_header":true,"source_ref":"my-sheet.csv"}
```
- Headers named `HB.field.<key>` auto-map unless overridden.
- Without a header row, mapping keys are column letters (`A`, `B`, …).
- Max 5000 data rows (`MaxCSVRows`) → 422 if exceeded; 0 data rows → 422.
- Price is an integer in minor units; currency `^[A-Z]{3}$`;
  `purchase_date` is `YYYY-MM-DD`. Category/fit/pattern/size_system/
  item_type/usage_frequency are enum-checked.

Response:
```json
{"import_source_id":"...","items":[{"profile_id":"...","item_id":"...","name":"...","photo_id":null}],
 "errors":[{"row":4,"column":"price","reason":"not an integer"}],
 "skipped_rows":[4]}
```
There is **no preview step** — the spreadsheet route commits immediately.

## Test fixtures (backend)

- `backend/modules/wardrobe/service/importsvc/apply_db_test.go:24-80` — apply
  decisions, draft creation, EAN write, back-link.
- `.../importsvc/apply_test.go:11-200` — decision map, locked field, rejected
  field still records its decision.
- `.../importsvc/orchestrator_test.go:13-67` — paste
  `"Brand: H&M\nName: T-shirt"`; barcode cache miss/hit.
- `.../importsvc/extractors_test.go:8-80,183-196` — paste label parsing,
  EU price format (`89,95 €` → `89.95`/`EUR`).
- `.../importsvc/preview_json_test.go:11` — `fields:[]` never null.
- `.../importsvc/url_stage_test.go:120-460` — URL diagnostics/outcomes.
- `.../ingestsvc/service_test.go:96-233` — CSV happy path, bad enum, missing
  name, formula-cell tagging, no-header mapping.

## Mandatory blockers (this capability group)

- `email` capability reports `true` but always 422s — backend ask.
- `POST /import/apply` only persists `ean`/`sku`; every other accepted field
  is discarded server-side — backend ask, worked around client-side by
  prefilling the edit form.
- Screenshot/invoice/receipt report `unavailable` because their vendor deps
  are nil on the installed host — not a client bug, deferred out of scope.
