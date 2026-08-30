# Wardrobe Contract — Media / Photos / Cutout (Phase 0 freeze)

Backend HEAD: `9a049aadcacc69ae38f07a3c51f476b934990ae4`
hoomi_app HEAD: `e8e27df8ef91c9d72b6843e8ca1244dd2f0b252f`
Contract authority order: live `routes_host.go` > handler request/response code > service/DTO + tests > `module.json` > `docs/plan.md` (never `docs/api/openapi.yaml`).

Source files read: `backend/handlers/wardrobe_media.go` (full), `backend/handlers/wardrobe_media_test.go`, `backend/service/mediasvc/service.go` (types/errors extracted; 528 lines), `backend/schema/wardrobe_photo_meta.go`, `backend/schema/wardrobe_photo_cutout.go`, `backend/handlers/auth.go`.

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| GET | /api/v1/wardrobe/items/{id}/photos | `WardrobeMedia.ListPhotos` (wardrobe_media.go:185) | any authenticated group member | **no** | 200 | 400, 404, 422 |
| POST | /api/v1/wardrobe/items/{id}/photos | `WardrobeMedia.UploadPhoto` (wardrobe_media.go:122) | owner-only | **no** | 201 | 400, 401, 403, 404, 413, 422 |
| PATCH | /api/v1/wardrobe/items/{id}/photos/{photoID} | `WardrobeMedia.PatchPhoto` (wardrobe_media.go:228) | owner-only | **no** | 200 | 400, 401, 403, 404, 409, 422 |
| DELETE | /api/v1/wardrobe/items/{id}/photos/{photoID} | `WardrobeMedia.DeletePhoto` (wardrobe_media.go:294) | owner-only | **no** | 204 | 400, 401, 403, 404, 409, 422 |
| POST | /api/v1/wardrobe/items/{id}/photos/{photoID}/cutout | `WardrobeMedia.SaveCutout` (wardrobe_media.go:330) | owner-only | **no** | 204 | 400, 401, 403, 404, 413, 422 |
| DELETE | /api/v1/wardrobe/items/{id}/photos/{photoID}/cutout | `WardrobeMedia.DiscardCutout` (wardrobe_media.go:374) | owner-only | **no** | 204 | 400, 401, 403, 404, 422 |

All 6 routes are live-not-declared in `module.json`.

## ⚠️ Headline blocker — read before implementing any Media UI

**Uploaded photo bytes are currently discarded, not stored.** Both `UploadPhoto` (wardrobe_media.go:162, `_ = bytes.NewReader(upload.Body)`) and `SaveCutout` (wardrobe_media.go:356, same pattern) read the full multipart file body into memory, then explicitly throw it away with a no-op discard assignment. The handler's own comment confirms this is intentional-for-now: *"Body bytes are accepted; future PR wires the host's kernel.AttachmentService.Upload with a real storage backend."* The `Photo` DTO returned to the client (`mediasvc.Photo`, service.go:48-58) has **no URL field at all** — only `id`, `attachment_id` (a bare UUID with nothing behind it), and boolean/string metadata flags. **A photo upload will return 201 with a plausible-looking response, but there is no way to retrieve or display the actual image** at this snapshot. Do not build the Phase 3 photo view/gallery UI against this assumption without first re-verifying against a newer backend snapshot — this is a hard blocker for that specific slice, tagged **blocked** below.

## Route: GET /api/v1/wardrobe/items/{id}/photos

### Request
Path param `id` (item UUID). No pagination.
### Response (success)
```json
{
  "photos": [
    {
      "id": "44444444-0000-4000-8000-000000000001",
      "attachment_id": "55555555-0000-4000-8000-000000000002",
      "photo_type": "front",
      "ai_shareable": false,
      "private": false,
      "exportable": true,
      "is_cover": true,
      "sort_order": 0,
      "has_cutout": false,
      "cutout_discarded": false
    }
  ]
}
```
- Status: 200
### Failure modes
- 400: bad `id`.
- 404: item has no `wardrobe_profile` in this group (`notFoundError`, wardrobe_media.go:61-65).
- 422: other service error.
### Owner/member/public behavior
Read-only, any authenticated group member.
### Notes
See enum/field notes consolidated under POST below.

## Route: POST /api/v1/wardrobe/items/{id}/photos

### Request
- **Multipart form** (`multipart/form-data`), not JSON. Cap: 10 MiB per file (`maxPhotoSize`, wardrobe_media.go:31, enforced both by `ParseMultipartForm` limit and a hard re-check after read, wardrobe_media.go:91-93 → 413 if exceeded).
  - Form field `file`: the image binary (**required** — 400 if missing, `r.FormFile("file")` error).
  - Form field `dhash64`: optional 16-hex-char (8-byte) perceptual hash string; 400 if present but malformed (wrong length or non-hex).
  - Form field `photo_type`: optional string, defaults to `"front"` if empty.
  - Form field `is_cover`, `ai_shareable`, `private`: optional `"true"`/`"false"` strings, default `false` if absent/unparseable (parse errors are silently swallowed — `strconv.ParseBool` errors are discarded, wardrobe_media.go:152,154-155).
  - Form field `exportable`: optional, defaults to `true` if absent/unparseable (note the inverted default vs. the other three booleans, wardrobe_media.go:156-159).
  - Form field `sort_order`: optional int string, defaults to `0` on parse failure (silently, wardrobe_media.go:153).
  - The `Content-Type` header on the file part becomes the stored MIME type; falls back to `application/octet-stream` if absent — **no server-side MIME allowlist/validation observed** (see blockers).
### Response (success)
```json
{
  "id": "44444444-0000-4000-8000-000000000001",
  "attachment_id": "55555555-0000-4000-8000-000000000002",
  "photo_type": "front",
  "ai_shareable": false,
  "private": false,
  "exportable": true,
  "is_cover": false,
  "sort_order": 0,
  "has_cutout": false,
  "cutout_discarded": false
}
```
- Status: 201
### Failure modes
```json
{ "error": "invalid photo type \"selfie\"" }
```
- 400: bad `id`, missing/malformed multipart body, missing `file` field, malformed `dhash64`.
- 401/403: not owner.
- 404: item has no wardrobe profile in this group.
- 413: file exceeds 10 MiB (`validate.NewRequestError(..., http.StatusRequestEntityTooLarge)`, wardrobe_media.go:92).
- 422: invalid `photo_type` (not one of the 4 enum values), non-positive size, empty mime type, negative `sort_order`, or other service error.
### Owner/member/public behavior
Owner-only.
### Notes
- **`photo_type` enum**: `front`, `back`, `side`, `detail` (mediasvc/service.go:23-24) — the handler's `"front"` default only applies when the form field is entirely absent/empty; an explicit invalid value is rejected 422.
- No response field carries a displayable image URL — see headline blocker above.
- `attachment_id` is generated even though nothing is stored against it — treat as an opaque placeholder identifier only, not a resolvable resource, until the storage backend is wired.

## Route: PATCH /api/v1/wardrobe/items/{id}/photos/{photoID}

### Request
- Decoder: `patchPhotoBody` (wardrobe_media.go:208-214), strict decode (`DisallowUnknownFields`). All fields are nullable pointers — **only fields present in the JSON are applied**, this route is genuinely partial-patch (unlike Items' PUT):
  - `cover`: nullable bool — only acts when `true` (setting `false` explicitly is a no-op; there is no "unset cover" action, only "set another photo as cover" implicitly demotes the previous one — see `SetCover` semantics below).
  - `photo_type`: nullable string enum.
  - `private`, `exportable`, `ai_shareable`: if **any** of these three keys is present, **all three** are recomputed together with defaults (`private=false, exportable=true, ai_shareable=false`) for any of the three that were left `null` (wardrobe_media.go:264-280) — i.e. these three flags are patched as one atomic trio, not independently.
### Response (success)
Full updated `Photo` object (same shape as POST response).
- Status: 200
### Failure modes
```json
{ "error": "invalid photo type \"selfie\"" }
```
- 400: bad `id`/`photoID`, malformed JSON/unknown field.
- 401/403: not owner.
- 404: item has no profile in group, **or** the photo itself is gone after the patch attempt (final `GetPhoto` re-fetch, wardrobe_media.go:281-287 — `ent.IsNotFound` → 404).
- 409: `SetCover` conflict (`h.service.SetCover` error → `validate.NewRequestError(err, http.StatusConflict)`, wardrobe_media.go:255-257) — the only 409 in this capability; occurs if the target photo cannot become cover (e.g. concurrent modification/mismatched profile).
- 422: invalid `photo_type`, or other service error from `SetType`/`SetFlags`.
### Owner/member/public behavior
Owner-only.
### Notes
This is a compound handler: up to three independent service calls (`SetCover`, `SetType`, `SetFlags`) can each run per request depending on which fields are present, each with its own failure mode — a single PATCH could partially apply (e.g. `SetCover` succeeds, then `SetType` 422s) since there is no wrapping transaction visible across these three calls in the handler. **Flag as a possible partial-write risk** — not confirmed to cause actual data corruption, but the handler code does not `Rollback` anything if the second or third call fails after the first succeeded.

## Route: DELETE /api/v1/wardrobe/items/{id}/photos/{photoID}

### Request
Path params `id`, `photoID`. No body.
### Response (success)
Empty body.
- Status: 204
### Failure modes
```json
{ "error": "this photo is referenced by a purchase record" }
```
- 400: bad `id`/`photoID`.
- 401/403: not owner.
- 404: item has no profile in group.
- 409: photo is referenced by a purchase record's `receipt_attachment_id` — the handler string-matches the error message (`strings.Contains(msg, "referenced by a purchase record")`, wardrobe_media.go:317-320) to decide 409 vs 422. **Fragile pattern** (string-matching an error message rather than a typed sentinel) but the current behavior is deterministic and testable.
- 422: any other delete failure.
### Owner/member/public behavior
Owner-only.

## Route: POST /api/v1/wardrobe/items/{id}/photos/{photoID}/cutout

### Request
- Multipart form, same 10 MiB cap and parsing as photo upload.
  - Form field `file`: required (the cutout image).
  - Form field `method`: optional string describing how the cutout was produced (no enum validation observed in the handler).
### Response (success)
Empty body.
- Status: 204 (not 201 — note this differs from the primary photo upload, which returns 201).
### Failure modes
- 400: bad `id`/`photoID`, malformed multipart, missing `file`.
- 401/403: not owner.
- 404: item has no profile in group.
- 413: file exceeds 10 MiB.
- 422: service error (e.g. original photo not found by `SaveCutout`).
### Owner/member/public behavior
Owner-only.
### Notes
Same storage-not-wired caveat as the primary photo upload — the cutout body bytes are also discarded (`_ = bytes.NewReader(upload.Body)`, wardrobe_media.go:356). `has_cutout`/`cutout_discarded` flags on the parent `Photo` DTO presumably flip after this call, but there is no cutout image content to actually view.

## Route: DELETE /api/v1/wardrobe/items/{id}/photos/{photoID}/cutout

### Request
Path params `id`, `photoID`. No body.
### Response (success)
Empty body.
- Status: 204
### Failure modes
- 400: bad `id`/`photoID`.
- 401/403: not owner.
- 404: item has no profile in group.
- 422: service error (e.g. no active cutout to discard).
### Owner/member/public behavior
Owner-only.

## Capability blockers

- **blocked (severity: high)**: uploaded photo and cutout bytes are discarded, not persisted to any storage backend — see headline blocker above. This blocks any real Phase 3 photo-viewing UI until fixed backend-side; file a backend follow-up before scheduling that slice.
- **blocked**: no server-side MIME-type allowlist observed on photo/cutout upload — any `Content-Type` the client sends is stored as-is. Recommend a backend follow-up to add validation; the Flutter client should still restrict its own file picker to image types as defense-in-depth, but should not assume the backend enforces this.
- **blocked (needs verification)**: `PatchPhoto` runs up to three independent service mutations per request with no visible shared transaction — a partial failure (e.g. cover set succeeds, type update 422s) could leave the photo in a partially-updated state with no rollback. Not confirmed as an actual observed bug, but worth a backend follow-up to verify/wrap in a transaction.
- **resolved**: owner enforcement is active-group-role-based and current for all 5 write routes.
- **deferred-out-of-scope**: `DELETE .../photos/{photoID}` 409-vs-422 branching relies on matching a substring of the error message rather than a typed sentinel error — fragile for backend maintenance but not a client-facing risk today (the message content and 409 status are both currently deterministic).
