# Wardrobe Contract — AI settings, perception, suggestions (Wave 7 freeze)

Backend source: `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe`
Route file: `backend/app/api/routes_wardrobe.go`
Handlers: `backend/handlers/wardrobe_ai_settings.go`, `wardrobe_perception.go`, `wardrobe_suggestions.go`
Services: `service/aisettingssvc`, `service/perceptionsvc`, `service/generativesvc`

## Route inventory

| Method | Path | Handler func | Auth (actual) | Success | Failure |
|---|---|---|---|---|---|
| GET | /api/v1/wardrobe/ai/settings | `GetAISettings` | any authenticated | 200 | — |
| PUT | /api/v1/wardrobe/ai/settings | `PutAISettings` | owner | 200 | 400, 422, 503 |
| POST | /api/v1/wardrobe/ai/settings/test | `TestAISettings` | owner | 200 (ready) / 422 (not ready) | 400 |
| GET | /api/v1/wardrobe/perception/flag | `GetFeatureFlag` | any authenticated (comment says owner; unenforced) | 200 | — |
| PUT | /api/v1/wardrobe/perception/flag | `SetFeatureFlag` | owner | 200 | 400, 422 |
| POST | /api/v1/wardrobe/perception/proposals | `SubmitProposals` | owner | **always 503** (nil runner) | 400, 409 |
| GET | /api/v1/wardrobe/perception/proposals | `ListProposals` | any authenticated | 200 | — |
| GET | /api/v1/wardrobe/perception/proposals/{id} | `GetProposal` | any authenticated | 200 | 404 |
| POST | /api/v1/wardrobe/perception/proposals/{id}/accept | `AcceptProposal` | owner | 200 | 404, 409 |
| POST | /api/v1/wardrobe/perception/proposals/{id}/reject | `RejectProposal` | owner | 200 | 404, 409 |
| POST | /api/v1/wardrobe/perception/proposals/{id}/undo | `UndoRejection` | owner | 200 | 404, 409 |
| GET | /api/v1/wardrobe/perception/batches | `ListBatches` | any authenticated | 200 | — |
| POST | /api/v1/wardrobe/vision/ocr | `OcrProxy` | owner | 200 (always `unavailable:true`) | 409 (flag off) |
| GET | /api/v1/wardrobe/suggestions/flag | `GetFeatureFlag` | any authenticated | 200 | — |
| PUT | /api/v1/wardrobe/suggestions/flag | `SetFeatureFlag` | owner | 200 | 400, 422 |
| POST | /api/v1/wardrobe/suggestions | `CreateSuggestion` | owner | 202 | 400, **409** (see below), 422 |
| GET | /api/v1/wardrobe/suggestions | `ListSuggestions` | any authenticated | 200 | — |
| GET | /api/v1/wardrobe/suggestions/{id} | `GetSuggestion` | any authenticated | 200 | 404 |
| POST | /api/v1/wardrobe/suggestions/{id}/accept | `AcceptSuggestion` | owner | 200 | 404, 409 |
| POST | /api/v1/wardrobe/suggestions/{id}/reject | `RejectSuggestion` | owner | 200 | 404 (200 if already rejected) |
| GET | /api/v1/wardrobe/suggestions/audit | `ListAudit` | any authenticated (comment says admin; unenforced) | 200 | — |

Not wired into `WardrobeApiPaths`: none — every AI route above is included,
because even the always-unavailable ones (`perception/proposals` POST,
`vision/ocr`) must be callable so the app can show an honest "unavailable"
result rather than hiding the action entirely where the plan calls for it.

## AI settings (`aisettingssvc`)

### GET response

```json
{
  "provider": "codex_chatgpt_web",
  "base_url": "https://chatgpt.example/api",
  "api_key_configured": true,
  "model": "gpt-5-thinking",
  "request_timeout_seconds": 90,
  "provider_enabled": true,
  "generative_enabled": true,
  "perception_enabled": false,
  "last_check": {"status": "ready", "checked_at": "2026-09-28T10:00:00Z"},
  "credential_storage_available": true
}
```

- `api_key_configured` is the only signal about the key — the key value is
  **never** returned by any GET.
- No row yet → defaults with `last_check.status: "never"`.
- `credential_storage_available: false` means `HBOX_AUTH_ENCRYPTION_KEY` is
  not set on the host — the key field must be shown disabled, and PUT with
  an `api_key` will fail 503.

### PUT request — full replace, not a patch

```json
{
  "provider": "codex_chatgpt_web",
  "base_url": "https://chatgpt.example/api",
  "api_key": "sk-....",
  "model": "gpt-5-thinking",
  "request_timeout_seconds": 90,
  "provider_enabled": true,
  "generative_enabled": true,
  "perception_enabled": false
}
```

| field | rules |
|---|---|
| `provider` | `""` or `codex_chatgpt_web`. |
| `base_url` | empty allowed; otherwise http(s), no userinfo/query/fragment. |
| `api_key` | optional — omit to keep the currently stored key. |
| `clear_api_key` | bool; cannot combine with `api_key`; also forces `provider_enabled` and `generative_enabled` to `false`. |
| `model` | required when `provider_enabled: true`. |
| `request_timeout_seconds` | 5–600 validates, but **0 is accepted and stored as 0** (not replaced with the 90s default) — see blockers. |
| `provider_enabled`, `generative_enabled`, `perception_enabled` | booleans. |

**Every field the client omits is reset to its zero value**, except the
stored API key (kept when `api_key` is omitted and `clear_api_key` is not
set). The Flutter repository must always send the full settings object on
every PUT, built from the last GET plus the one field being changed —
never a partial `{field: value}` body.

Changing `base_url`, `api_key`, `model`, or `request_timeout_seconds` resets
`last_check` to `{status: "never"}` server-side.

PUT failures: field errors on `api_key`/`provider`/`base_url`/
`request_timeout_seconds`/`model` (422); **503** when an `api_key` is
supplied but `credential_storage_available` is false; anything else → 422.

### POST `/ai/settings/test`

Request:
```json
{"base_url": "", "api_key": "", "model": "", "run_live_prompt": false}
```
Blank fields fall back to the currently saved settings row. If `api_key` is
blank, the stored (encrypted) key is decrypted and used instead.

Response:
```json
{
  "status": "ready",
  "error_code": "",
  "models": [{"id": "gpt-5-thinking", "display_name": "GPT-5 Thinking"}],
  "selected_model_available": true,
  "live_prompt": "not_run",
  "live_prompt_error_code": "",
  "persisted": true
}
```

- HTTP status is **200 when `status: "ready"`, 422 otherwise** — the client
  must parse the response body on 422, not treat it as a generic failure.
- `error_code` ∈ `policy_denied`, `invalid_api_key`, `model_unavailable`,
  `provider_unavailable`.
- `run_live_prompt: true` with a blank draft `api_key` is rejected as a
  field error even when a key is already saved — see blockers.
- The outcome (`last_check`) is only persisted if a settings row already
  exists (a test before the first PUT does not persist anything).

## Feature flags — two independent surfaces, deliberately not conflated

**GET `/perception/flag`**: `{enabled, last_batch_total?, last_batch_accepted?, last_batch_rejected?, last_batch_suppressed?, last_batch_duration_ms?, last_batch_at?}`.
`enabled` reflects the **per-group** `aisettingssvc.perception_enabled` value.

**GET `/suggestions/flag`**: `{enabled, per_kind: [{kind, accept_rate, total_30d, below_threshold}]}` for the 5 suggestion kinds — currently always zeroed placeholders.
`enabled` reflects the **per-group** `aisettingssvc.generative_enabled` value.

**PUT either flag**: `{enabled: bool}` → `{enabled}`. This writes the
per-group `aisettingssvc` setting (same field the AI settings PUT touches),
so a flag PUT and a settings PUT can race each other — prefer the
single-field flag PUT for a simple on/off toggle rather than round-tripping
the whole settings object.

**The create-side gates do NOT read this per-group flag.** They read a
**global** `AppSetting` key with no route or migration that ever writes it:
- Perception create checks `wardrobe.perception_ai_vision`.
- Suggestion create checks `wardrobe.generative_ai_suggestions`.

Consequence: the flag can show `enabled: true` in the UI while
`POST /perception/proposals` or `POST /suggestions` still returns 409,
because the two checks are backed by different tables. See blockers.

## Perception (`perceptionsvc`)

**Submit** (`POST /perception/proposals`), body:
```json
{"item_id": "00000000-....", "batch_kind": "photo", "proposals": [
  {"Source": "vision_classify", "FieldKey": "category", "Value": "jacket", "Confidence": 0.82}
]}
```
`batch_kind` ∈ `photo`, `label`, `receipt`. `RawProposal` has **no `json:`
tags** — its keys decode as the capitalized Go field names
(`Source`/`FieldKey`/`Value`/`Confidence`/`Rationale`/`Provider`/
`ModelVersion`/`AIShareableUsed`); a client sending `field_key` (snake_case)
would not populate `FieldKey` reliably. Check order on the installed host:
owner → **runner nil, 503 `perception_runner_unavailable`** (always reached
first, before the flag check) → body validation (400) → global flag off
(409, unreachable in practice since 503 always fires first).

If the runner were wired: 202 `{batch_id, item_id, status:"running"}`.

**List** `{proposals: [Proposal]}`, **Get** a single `Proposal`:

| field | type |
|---|---|
| `id`, `item_id` | uuid |
| `source` | `vision_ocr`\|`vision_classify`\|`vision_colour`\|`vision_material`\|`vision_gen` |
| `field_key` | string |
| `value` | any |
| `confidence` | float |
| `rationale` | string, optional |
| `provider`, `model_version` | string |
| `ai_shareable_used` | bool |
| `status` | `pending`\|`accepted`\|`rejected`\|`suppressed`\|`failed` |
| `created_at`, `decided_at`?, `decided_by`? | timestamps |

**Batches**: `{batches: [{id, item_id, kind, status: running|succeeded|failed, started_at, finished_at?, error?, proposals_total, proposals_suppressed, proposals_accepted, proposals_rejected, duration_ms?}]}`.

**Accept**/**Reject**/**Undo**: no request body.
- Accept `{accepted:true}` — requires `pending`, else 409; applies the value
  to the item profile.
- Reject `{rejected:true}` — rejecting an already-rejected proposal is a
  no-op 200 (not an error).
- Undo `{undone:true}` — requires `rejected`, else 409; moves back to
  `pending`.
- All three: 404 on an unknown proposal id.

**OCR proxy** (`POST /vision/ocr`): owner → global flag off (409) →
otherwise **always 200** `{text:"", unavailable:true, reason:"host OCR client not wired in this build"}`.

## Generative suggestions (`generativesvc`)

**Create** (`POST /suggestions`), body:
```json
{"kind": "outfit_idea", "hint": "smart-casual for a client dinner", "apply_target_id": null, "payload_seed": {}}
```
`kind` ∈ `outfit_idea`, `gap_analysis`, `resale_copy`, `packing_list`,
`capsule_wardrobe`. Missing/unknown kind → 400. **Global flag off → 409.**
Success → 202 `{id, kind, correlation_id, status:"pending"}`.

Sending the same `kind` + seed twice hits a unique
`(group_id, kind, payload_hash)` index — the *second* call returns **422**,
not a silent no-op/suppress as an internal comment implies (see blockers).

**Runner behavior when it does get past the flag check**: the LLM client is
`codexweb` only if the encryption key is configured; otherwise an
`UnavailableClient`. Even `codexweb` refuses to prompt unless
`provider_enabled`, `generative_enabled`, an api key, `base_url`, `model`
are all set **and** `last_check.status == "ready"`. When unavailable, the
row stays `status: "pending"` forever with `reasoning: "pending-runner"`
and `provider: "host_unavailable"`, and an `unavailable` audit row is
written. A genuine LLM error sets the row to `failed`.

**List** `{suggestions: [Suggestion]}`, **Get** a single `Suggestion`:

| field | type |
|---|---|
| `id`, `group_id` | uuid |
| `kind` | string |
| `payload` | object, per-kind shape (see `apply_*.go`) |
| `reasoning` | string |
| `apply_kind` | `create_look`\|`add_pack_items`\|`update_resale_listing`\|`add_wishlist_items`\|`create_capsule_look` |
| `apply_target_id`?, `apply_diff`? | uuid, object |
| `status` | `pending`\|`accepted`\|`rejected`\|`failed` |
| `provider`, `model_version`, `manifest_version` | string |
| `prompt_hash`?, `response_hash`? | string |
| `correlation_id` | uuid |
| `created_at`, `decided_at`?, `decided_by`? | timestamps |

**Accept** `{accepted:true}` (needs `pending`, else 409; 404 unknown).
**Reject** `{rejected:true}` (rejecting twice is a no-op 200).

## Audit

`GET /suggestions/audit?kind&limit` →
`{audit: [{id, kind, provider, model_version, prompt_hash, response_hash?, input_bytes, output_bytes?, duration_ms, status, error?, correlation_id, occurred_at}]}`.
There is no equivalent audit endpoint for perception; use `ListBatches` for
that history instead.

## Consent

There is **no dedicated consent endpoint**. The only backend-side consent
signals are `consent_json` on export jobs (unrelated capability) and the
per-photo `ai_shareable` flag that scopes which photos a perception batch
may use. The generative manifest applies a hardcoded default (all item
fields allowed, measurements always redacted) with no per-request override.
The app's consent sheet is therefore purely client-side UX — it must be
shown before every submit, never persisted as a stored preference, since
the backend has nothing to check it against.

## What actually works with the installed host's route mounter

`routes_wardrobe.go:283`: `NewWardrobePerception(db, nil, aiSettings)` — the
run callback is **nil**. The LLM client behind suggestions is real only when
`HBOX_AUTH_ENCRYPTION_KEY` is configured on the host.

| Works today | Always blocked on this host |
|---|---|
| AI settings GET/PUT/test | Perception submit → 503 every time |
| Perception/suggestion flag GET/PUT (per-group) | OCR proxy → `unavailable:true` (or 409 if flag off) |
| Perception list/get/batches (always empty — nothing can create rows) | Suggestion create → 409 unless the global `AppSetting` key is set outside the API (no route does this) |
| Suggestion list/get/audit/accept/reject for rows that already exist | Even a created suggestion stays `pending` forever unless settings are fully configured and `last_check == ready` |

## Mandatory blockers (this capability group)

- Perception submit is unconditionally 503 on the installed host — the run
  callback is nil-wired at the route mounter. Not a client bug.
- `RawProposal` (perception submit's proposal array) has no `json:` tags —
  the wire format is capitalized Go field names, not snake_case. A client
  sending conventional snake_case keys would silently fail to populate them.
- Suggestion/perception create-side gates read a **global** `AppSetting`
  key that no route or migration ever writes, while the flag GET/PUT
  surface reads/writes a **different, per-group** setting — a flag showing
  `enabled: true` does not mean create will succeed. File a ticket to unify
  these, or add a route that writes the global key.
- AI settings PUT accepts `request_timeout_seconds: 0` and stores it
  literally, rather than clamping to a sane default.
- AI settings test endpoint rejects `run_live_prompt: true` with a field
  error when the draft `api_key` is blank, even though a key is already
  saved and would be used for the non-live-prompt path.
- Duplicate suggestion creation (same kind + seed) surfaces as a **422**
  unique-constraint failure, not the graceful "already requested" response
  an internal comment implies.
- The perception/suggestion audit and flag-GET routes' code comments claim
  owner-only/admin-only gating, but the installed handlers enforce no
  role check at all for those specific GETs — any authenticated group
  member can read them today.
