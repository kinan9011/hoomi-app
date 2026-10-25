# Backend handoff: real-time events + mobile social login

**For:** backend agents working in `~/Other/Develope/Hoomi-Test/hoomi` (one task per module/core section below).
**From:** Flutter app (`hoomi_app`) core audit, 2026-10-11; shopping module audit, 2026-10-12 (tasks S1–S6).
**Backend status (2026-10-12):** every task below (C1–C3, P1–P4, M1, A1, S1–S6, R1–R13, D1–D12, SH1–SH5, SS1–SS3, SN1–SN17) is reported done by the backend agent and marked ✅. Backend changes are **uncommitted** in `Hoomi-Test/hoomi`, Postgres migrations not yet run live. See "Backend developer" report and "Decisions — answers" at the end.
**Backend status (2026-10-13):** F, IT, L, PF, PR, ST, MT, PAY, PRT, RPT, SUP, TG, TPL, WR, CAL, SET tasks are done, except where a heading says ⚠️ PARTIAL or ⏭ SKIPPED. Changes are **uncommitted** in `Hoomi-Modules/{hoomi,pantry,printing,subscriptions,wardrobe}`. See "Backend developer — 2026-10-13" at the end.
**Backend status (2026-10-19):** ST8 and WR57 done; every "App follow-up findings (2026-10-13)" item fixed except quiet hours (no backend change needed). L2, RPT2, CAL4, TPL7, WR39 also done (second pass, same day); every task in this file is now ✅. All Go tests, the web typecheck and the web API test suite pass. Changes are **uncommitted** in `Hoomi-Modules/{hoomi,pantry,printing,subscriptions,utilities,wardrobe,expenses}`. See "Backend developer — 2026-10-19" at the end.
**Status of the app side:** done and tested. The app already understands every topic name and payload below, so each backend task goes live in the app with no further app release.

---

## Why

The app subscribes to `GET /api/v1/ws/events` and refreshes lists when events arrive. Today the backend forwards only three core events, so most screens never update live.

| Where | What exists today |
|---|---|
| Core WS (`backend/app/api/handlers/v1/controller.go`, `HandleCacheWS`) | Subscribes to the **legacy** `eventbus` only (`backend/internal/core/services/reporting/eventbus/eventbus.go`): `item.mutation`, `tag.mutation`, `location.mutation`, plus a `ping` every 10s. Message shape `{"event": "<topic>"}`; group-filtered by session `gid`. |
| Module events | Modules publish to the **kernel** bus (`backend/internal/core/kernel/eventbus.go`, `kernel.Event{Topic, GroupID, Payload}`). The only subscribers are the notifications module and shopping's stock-low auto-add. **Nothing forwards kernel events to the websocket.** |
| Plain CRUD in pantry (food, supplies, shopping, recipes), core maintenance | Publish nothing at all on create/update/delete. |

## Wire contract the app expects (already implemented app-side)

All messages go out on the existing socket, filtered to sessions whose `gid` equals the event's group:

```json
{"event": "<topic>"}                     // refresh-only topics
{"event": "<topic>", "data": { ... }}    // payload topics (kernel Payload as-is)
```

- **Refresh-only topics:** the app maps the exact names in the table below; no `data` is needed.
- **Payload topics:** the app derives the event from the topic name (`printing.label_preset.created` → `printingLabelPresetCreated`) and reads fields from `data`. The field names must match the JSON tags listed below.
- **Unknown topics** are ignored by the app, so forwarding extra kernel topics is safe.
- **Keep the 10s `ping`.** The app now treats 35s of silence as a dead socket and reconnects.
- **Reconnect catch-up:** after any reconnect the app refetches every refresh-only list itself. Missed events need no replay.

---

## Task C1 — Core: forward kernel events to the websocket (blocks P1–P4, M1) — ✅ DONE (backend)

**File:** `backend/app/api/handlers/v1/controller.go` (`HandleCacheWS`); wire the kernel bus into `V1Controller` wherever the legacy `ctrl.bus` is injected.

1. Subscribe to the kernel bus with pattern `"*"`, **non-durable**: `Subscribe("ws", "ws.forward", "*", false, handler)`. Plain funcs must not be durable; durable subscriptions panic.
2. In the handler, marshal `{"event": e.Topic, "data": e.Payload}`. Omit `data` when `Payload` is empty. Then `m.BroadcastFilter(..., gid == e.GroupID)`, using the same filter as the existing factory.
3. Leave the legacy `item/tag/location.mutation` path and the ping ticker unchanged.

**Acceptance:**
- A test publishes `kernel.Event{Topic: "food.mutation", GroupID: g}` and a session with `gid == g` receives `{"event":"food.mutation"}`.
- A session in another group receives nothing.

## Task C2 — Core: maintenance mutations — ✅ DONE (backend)

**Files:** `backend/app/api/handlers/v1/v1_ctrl_maintenance.go`, `v1_ctrl_maint_entry.go`.

- After each successful create, update or delete of a maintenance entry, publish kernel topic **`maintenance.mutation`** for `auth.GID`, with no payload.
- The app refreshes the maintenance list and calendar on it.

## Task C3 — Core: in-app notification created — ✅ DONE (backend)

**File:** `backend/internal/core/modules/notifications/module.go` (`handleEvent`, after `UserNotifications.Create` succeeds).

- Publish **`notification.created`** for `event.GroupID`, with no payload.
- **Do not** publish from inside a handler subscribed to `"*"` in a way that loops: C1's forwarder is the only `"*"` subscriber and it only broadcasts.
- The app refetches the unread badge count on it.

## Task P1 — Pantry/food: CRUD mutations — ✅ DONE (backend)

**Files:** `modules/pantry/backend/handlers/v1_ctrl_food.go`, `v1_ctrl_food_batches.go`.

- Publish **`food.mutation`** (no payload) after create, update or delete of a food item or batch.
- The app refreshes the food list and the recipe list on it.

## Task P2 — Pantry/supplies: CRUD mutations — ✅ DONE (backend)

**Files:** `modules/pantry/backend/handlers/v1_ctrl_supplies.go`, `v1_ctrl_supplies_batches.go`.

- Publish **`supplies.mutation`** (no payload) after create, update or delete of a supplies item or batch.

## Task P3 — Pantry/shopping: list mutations — ✅ DONE (backend)

**File:** `modules/pantry/backend/handlers/v1_ctrl_shopping.go`.

- Publish **`shopping.mutation`** (no payload) after create, update, delete or complete of a list or list item.
- The per-list SSE (`SSEHub`) stays as is; this event is for the lists overview.

## Task P4 — Pantry/recipes: mutations — ✅ DONE (backend)

**Files:** `modules/pantry/backend/handlers/v1_ctrl_recipes.go`, `v1_ctrl_recipe_tags.go`, `v1_ctrl_meal_plans.go`.

- Publish **`recipe.mutation`** (no payload) after create, update or delete of a recipe, ingredient, step, recipe tag or meal-plan entry.

## Task M1 — Printing: enrich `printing.spool.updated` — ✅ DONE (backend)

**Files:** `modules/printing/backend/modules/printing/events.go`, plus the publishers in `handlers/v1_ctrl_printing.go:391,466` and `modules/printing/moonraker.go:411`.

- All other printing topics already match the app once C1 ships: `spool.low`, `spool.empty`, filament, manufacturer, spool create/delete/batch, printer, settings and label_preset.
- `SpoolUpdatedPayload` is `{id}` today. The app's auto-archive notice needs these fields:

```go
type SpoolUpdatedPayload struct {
    SpoolID             uuid.UUID `json:"spoolId"`
    FilamentName        string    `json:"filamentName"`
    PreviousAutoArchived bool     `json:"previousAutoArchived"`
    AutoArchived        bool      `json:"autoArchived"`
    AutoArchiveEmpty    bool      `json:"autoArchiveEmpty"` // group setting
}
```

- If `id` must stay for other consumers, send both `id` and `spoolId`.
- Without this change the app ignores `printing.spool.updated` events. Nothing breaks, but the "auto-archived" notice never shows.

## Not needed / out of scope

- **No-op for the app:** expenses, subscriptions, utilities and wardrobe kernel topics (`expenses.budget_exceeded`, `subscriptions.renewing`, `utilities.allowance_warning`, `wardrobe.location_moved`, …) are not used by the app's lists today. Forwarding them via C1 is harmless; no module work is required.
- **Item ids:** item, tag and location events stay payload-less; the app refetches.

---

## Task A1 — Core auth: social (OIDC/provider) login for the mobile app — ✅ DONE (backend)

**Current state:** `GET /api/v1/users/login/{slug}/callback` (`backend/app/api/handlers/v1/v1_ctrl_auth.go:~356–375`) sets browser cookies and redirects to the web UI. A native app opening the flow in an external browser never receives a token. **The app has social login disabled** (`_socialLoginEnabled = false` in `lib/features/auth/ui/login_screen.dart`).

**Needed:**
1. **Accept a mobile return URI.**
   - The login start (`/users/login/{slug}`) takes `?redirect_uri=hoomi://auth/callback`.
   - Allow-list the `hoomi://` scheme only, so the endpoint can't be used as an open redirect.
   - Carry the URI through the OAuth `state`.
2. **Hand back a one-time code, never the token.**
   - On callback, when a mobile redirect URI is present, issue a **one-time, short-lived (≤60s) code** and redirect to `hoomi://auth/callback?code=<code>`.
3. **Add a code exchange endpoint.**
   - `POST /api/v1/users/login/exchange {"code": "..."}` returns the same body as `POST /users/login`: `{"token": "Bearer …", "expiresAt", "attachmentToken"}`.
   - The code is single-use and bound to the provider session.
4. **App follow-up (separate app task, once A1 ships):**
   - Add the `hoomi://auth/callback` deep-link route.
   - Call the exchange endpoint and store the token.
   - Flip `_socialLoginEnabled`.
   - The providers list already comes from `GET /status` → `authProviders` (`slug`, `displayName`, `buttonText`); the app currently reads a non-existent `/auth/providers`, so switch it to `/status`.

---

## Shopping module gaps (from the app's shopping audit, 2026-10-12)

All paths are under `modules/pantry/backend/` (source of truth: `~/Other/Develope/Hoomi-Modules/pantry/backend`). The app already works around each gap; the notes say what changes app-side once the gap is fixed.

### Task S1 — Shopping: mount the per-list SSE broadcasts — ✅ DONE (backend)

- `handlers/v1_ctrl_shopping.go:66–127` defines `WithListBroadcast`, `WithItemCreateBroadcast` and `WithItemBroadcast`. **No route uses them.** `app/api/routes_pantry.go:135–159` mounts every list/item handler bare.
- Result: `GET /shopping/lists/{id}/sse` (`routes_pantry.go:161`) only sends `connection_count` on connect. Other household members' edits never arrive live.
- **Needed:** wrap the list mutations (PUT/DELETE list, complete, archive, sync-items) with `WithListBroadcast`; wrap item create with `WithItemCreateBroadcast`; wrap item update, delete, toggle, move and photo upload/delete with `WithItemBroadcast`. For a move, broadcast to both the source and the target list.
- **App side:** already decodes `list_updated` and reloads the list (`lib/features/shopping/data/shopping_sse_service.dart`). Today the live indicator shows only "N online". Once S1 ships, it can say "Live" again.
- Independent of P3, which feeds the lists overview over the core websocket.

### Task S2 — Shopping: `sync-items` always fails silently — ✅ DONE (backend)

- `HandleShoppingListSyncItems` (`handlers/v1_ctrl_shopping.go:626`) creates items with `Origin: "template"` (line ~669). The `origin` enum is `manual|auto` (`schema/shopping_item.go:33`), so every create fails.
- The loop only logs `createErr` and still returns **200**.
- **Needed:**
  - Use a valid origin: `manual`, or add `template` to the enum with a migration.
  - Return an error, or a body with created/failed counts, when creates fail.
- **App side:** "Sync to template" is hidden behind `shoppingTemplateSyncEnabled = false` (list detail). Flip it once S2 ships.

### Task S3 — Shopping: spending analytics (fix written, needs test + deploy) — ✅ DONE (backend)

`repo/repo_shopping_analytics.go`, `GetSpendingOverview`. The fix below is already patched in `Hoomi-Modules/pantry`, but it is **untested**: the module isn't linked into a host with generated ent code there.

- **Store and top-item queries:** `ent.Sum(FieldPrice)` produces column `SUM(...)`. `sql.ScanSlice` maps it to `sum`, which doesn't match the struct field tagged `total`. Every call should fail with `missing struct field for column: sum`, which the app shows as a section error.
  - Patched to `ent.As(ent.Sum(...), "total")`.
- **Period totals:** computed as `SUM(price) * SUM(quantity)`. Price is the line total (list totals sum `EstimatedPrice`/`ActualPrice` without quantity).
  - Patched to `SUM(price)`.
- **Needed:**
  - Run `repo_shopping_analytics_test.go`. `TestShoppingAnalyticsRepository_GetSpendingOverview_Empty` should fail without the patch: `sql.ScanSlice` checks column names before reading rows. If it passed before the patch, re-check the diagnosis.
  - Add a non-empty test, for example two lists completed with prices across two months and two stores. It is the only test that covers the period-total fix, because the hand-written period query scans no rows when the data is empty.
  - Port the patch to the host copy if it diverged, then deploy.

### Task S4 — Shopping: unarchive — ✅ DONE (backend)

- There is `PATCH /shopping/lists/{id}/archive`, but no way back: `ShoppingListUpdate` (`repo/repo_shopping_lists.go:33`) has no `status` field.
- **Needed:** `PATCH /shopping/lists/{id}/unarchive`, which sets status back to `active` (or `completed` if `completed_at` is set).
- **App side:** Archive is deferred until the Undo snackbar closes, and is committed early when the app goes to the background or the screen closes. With S4, the app can archive immediately and use unarchive for Undo, and archived lists could get a "Restore" action.

### Task S5 — Shopping: store/color on lists (feature) — ✅ DONE (backend)

- `ShoppingList` has no store or color field; only items carry `storeIds`. So the app's create-list sheet has no store or color picker, and store detail can't show "lists for this store".
- **Needed (if wanted):** optional `storeId` (FK) and `color` (hex string) on the list schema, create/update/out DTOs, and a `?storeId=` filter on `GET /shopping/lists`.

### Task S6 — Shopping: store aisle ids generated server-side — ✅ DONE (backend)

- `repo/repo_stores.go` stores `aisles[].id` exactly as the client sends it. Empty or duplicate ids break the aisle → category map, which is keyed by aisle id.
- The app now repairs this itself (`normalizeStoreAisles`).
- **Needed:**
  - Assign a UUID to any aisle with an empty id.
  - Reject duplicate ids with 422.

## Recipes / meal-plan module gaps (from the app's recipes audit, 2026-10-12)

All paths are under `modules/pantry/backend/`. The app already works around each gap; the notes say what changes app-side once the gap is fixed. R1 and R2 are security issues: fix them first.

### Task R1 — Security: meal-plan create accepts another group's recipe — ✅ DONE (backend)

- `repo/repo_meal_plans.go:60` (`Create`) calls `SetRecipeID(data.RecipeID)` without checking that the recipe belongs to `gid`. The follow-up query returns that recipe's name and cover, so any user can read another household's recipe name and cover image by guessing or reusing an id.
- **Needed:** check `recipe.ID(id) AND HasGroupWith(group.ID(gid))` before the insert. Return 404 if it doesn't match.

### Task R2 — Security: recipe-tag update returns another group's tag — ✅ DONE (backend)

- `repo/repo_tags.go:98` (`Update`): the update is group-scoped, but its row count is ignored. The tag is then re-read with `PantryTag.Get(ctx, id)`, which has **no group check**. A PUT with another group's tag id changes nothing, but returns that tag's name and recipe count with 200.
- **Needed:** return 404 when 0 rows were updated, and re-read with the group predicate.

### Task R3 — Recipes: photo URLs lack the API prefix — ✅ DONE (backend)

- `repo/repo_recipe_photos.go:44` (`mapRecipePhotoOut`) returns `fileUrl: /recipes/photos/{id}/file`. Related-recipe covers (`repo_recipes.go`) and meal-plan covers (`repo_meal_plans.go`) use the same form. None include `/api/v1`, so a client can't load them as given.
- **Needed:** return `/api/v1/recipes/photos/{id}/file`, or a full URL.
- **App side:** `RecipesRepository.absoluteMediaUrl` rewrites both forms and also handles step `imagePath`. Keep it tolerant of both forms after the change.

### Task R4 — Recipes: deleting the cover photo leaves no cover — ✅ DONE (backend)

- `repo/repo_recipe_photos.go:129` (`Delete`): deleting the cover photo doesn't promote another photo, and positions aren't compacted.
- **Needed:** in the same transaction, set `is_cover` on the lowest-position photo that remains, and renumber positions.
- **App side:** the app promotes the next photo itself with a second call. Remove that once R4 ships.

### Task R5 — Recipes: `servings: 0` accepted — ✅ DONE (backend)

- `Create` and `Import` (`repo/repo_recipes.go`) accept `servings: 0`. Add-to-shopping-list then fails with 422, because the backend divides by recipe servings.
- **Needed:** validate `servings >= 1` (400), or default to 4.
- **App side:** new recipes default to 4. An edit with empty servings keeps the current value.

### Task R6 — Recipe tags: duplicates give a 500, and lookup case doesn't match — ✅ DONE (backend)

- `repo/repo_tags.go:87`: a duplicate name hits the `(name, group)` unique index and surfaces as a 500. The index is case-sensitive, but the tag filter on `GET /v1/recipes?tag=` matches names exactly.
- **Needed:** return 409 on a duplicate. Pick one case rule for both the index and the filter (case-insensitive is what users expect). Sort `GET /v1/recipes/tags` by name.
- **App side:** the app rejects duplicates (any case) before sending, and sorts tags itself.

### Task R7 — Recipe list: no pagination, sort or summary — ✅ DONE (backend)

- `GET /v1/recipes` loads every recipe with its ingredients, batches, steps, photos, tags and related recipes, always sorted by name. It reads `tag` only as repeated params (`?tag=a&tag=b`), and the summary has no `updatedAt`.
- **Needed:**
  - `page`/`pageSize` (or cursor).
  - A lighter summary payload.
  - A `sort` param (`name`, `updated`, `cookTime`).
  - `updatedAt` on `RecipeOutSummary`.
- **App side:** the app sends repeated `tag` params with tag names. It sorts client-side and dropped "Most recent" until `updatedAt` exists.

### Task R8 — Meal plans: input validation — ✅ DONE (backend)

- `handlers/v1_ctrl_meal_plans.go` and `schema/meal_plan.go`:
  - `plannedDate` is only checked for length ≤ 10. Range queries compare it as a string, so `2026-3-1` is stored but never listed. Parse with `time.Parse("2006-01-02", …)` and return 400 if it fails.
  - `mealSlot` isn't validated in the handler. An invalid value fails in ent and becomes a 500. Validate the four allowed values and return 400.
  - `GET /v1/meal-plans` doesn't reject `from > to`, and has no limit on range size.
  - `DELETE /v1/meal-plans/{id}` returns 204 for a missing id or another group's id. Return 404.
- **App side:** dates are zero-padded with `MealPlanRepository.normalizeDate`, and slots come from a fixed enum.

### Task R9 — Meal plans: update endpoint and servings (feature) — ✅ DONE (backend)

- There is no `PUT /v1/meal-plans/{id}`. The app moves or edits an entry by creating a new one and then deleting the old one, which isn't atomic and changes the id.
- Entries have no `servings`, so "add range to shopping list" can only use the recipe's default servings.
- **Needed:**
  - `PUT /v1/meal-plans/{id}` (date, slot, notes).
  - Optional `servings` on the entry.
- **App side:** switch edit/move to the PUT. Use the entry's servings in the bulk add.

### Task R10 — Web frontend: meal-plan bulk add under-scales servings — ✅ DONE (backend)

- `frontend/.../MealDateRangePicker.vue` sends `servings: count`. The backend scales by `servings / recipe.servings`, so a 4-serving recipe planned once adds only ¼ of its ingredients. The app now sends `recipe.servings × times planned`.

### Task R11 — Missing route `GET /v1/recipes/{id}/ingredients` — ✅ DONE (backend)

- The app called it, but it doesn't exist. The app now reads ingredients from the recipe detail. Either add the route or ignore this task; nothing else depends on it.

### Task R12 — Recipes: `POST /v1/recipes/{id}/add-to-list` semantics — ✅ DONE (backend)

- **Include flags ignored:** in `all` and `missing-only` modes, the per-ingredient `include` flag is ignored, so unticked ingredients are still added. Honour `include` in every mode.
- **One bad ingredient fails the batch:** an ingredient with a unit the shopping-item enum rejects, or quantity 0 ("to taste"), returns 422 for the whole request. Skip it and report it in a `skipped` array instead.
- **"Available" means any stock:** an ingredient counts as available when its stock is above 0, not when the stock covers the amount needed. `missing-only` therefore skips partly stocked ingredients. Compare against the scaled required quantity.
- **App side:** the app always sends `selected` mode with explicit flags. It excludes enum-incompatible units with an explanation, and sends quantity 1 for "to taste" rows.

### Task R13 — Recipes: duplicate (feature) — ✅ DONE (backend)

- There is no duplicate/copy endpoint, so the app has no "Duplicate recipe" action. If wanted: `POST /v1/recipes/{id}/duplicate` that copies ingredients, steps, tags and (optionally) photos.

Live updates for recipes, tags and meal plans remain **P4** above. Until then the app refreshes after its own edits only. Other household members see changes on their next pull-to-refresh or reopen.

## Dashboard gaps (from the app's dashboard audit, 2026-10-12)

The dashboard reads from several modules' endpoints. The app already works around each gap below. D3 and D5 make dashboard totals wrong, so fix them first.

### Task D1 — Maintenance list: no limit, and undated entries sort first — ✅ DONE (backend)

- `backend/internal/data/repo/repo_maintenance.go:47-75`: `GET /api/v1/maintenance` reads only `status` and always returns the full list. The scheduled-date sort puts entries with no date **first**.
- Lines 17-20 emit both `itemID` and `itemId` (the second comes from `repo_maintenance_entry.go:59`).
- **Needed:**
  - An optional `limit` param.
  - Sort undated entries last.
  - Drop the duplicate `itemID` key.
- **App side:** the app sends only `status=scheduled`, moves undated entries last and applies the limit itself (`sortAndLimitMaintenanceAlerts`).

### Task D2 — Statistics purchase-price: `end` is exclusive, `name` empty — ✅ DONE (backend)

- `backend/app/api/handlers/v1/v1_ctrl_statistics.go:77-105` and `repo_group.go:194-262`: `end` is parsed as midnight and filtered `created_at <= end`, so items created on the end day are excluded although the UI presents the range as inclusive. `entries[].name` is never filled.
- **Needed:** filter `< end + 1 day`, and fill `name` or remove it from the schema.
- **App side:** `analyticsDateRange` sends tomorrow as `end`. Once fixed, send today again.

### Task D3 — Location and tag stats disagree with group totals — ✅ DONE (backend)

- `repo_group.go:146-191`: these sum `purchase_price` without multiplying by `quantity` and without excluding archived items, while `StatsGroup` does both. The dashboard's per-location and per-tag totals therefore don't add up to the headline total.
- They return `null` instead of `[]` when there are no rows.
- **Needed:** apply the same rules as `StatsGroup`, and return `[]`.

### Task D4 — Maintenance cost stats: SQLite placeholders and wrong date — ✅ DONE (backend)

- `repo_group.go:358-394`: the SQLite branch uses `$1/$2` placeholders, despite the comment saying SQLite uses `?`. It also groups by the scheduled date instead of the completion date.
- **Needed:** use the correct placeholders for SQLite, and group completed entries by `date` (completion).

### Task D5 — Expenses summary adds amounts across currencies — ✅ DONE (backend)

- `modules/expenses/backend/repo/repo_expenses.go:1283-1301`: `totalIncome`, `totalExpense` and `totalNet` sum amounts in different currencies as if they were one.
- **Needed:** return totals per currency, e.g. `totals: [{currency, income, expense, net}]`.
- **App side:** "Net this month" uses a separate query filtered to the current month. It is still wrong for households with accounts in more than one currency.

### Task D6 — Upcoming subscriptions include overdue ones — ✅ DONE (backend)

- `modules/subscriptions/backend/repo/repo_subscription.go:1207-1238`: the "upcoming" query has no lower bound, so overdue subscriptions come back as upcoming.
- **Needed:** add `next_billing >= today`, or a `from` param.
- **App side:** the upcoming strip drops entries dated before today.

### Task D7 — Shopping item toggle flips blindly — ✅ DONE (backend)

- The item toggle endpoint flips the current state. A client acting on stale data (a second device, or the dashboard preview) flips the item the wrong way.
- **Needed:** accept an explicit `checked: true|false` and set that value (idempotent).

### Task D8 — Food list: no expiry-window filter or creation sort — ✅ DONE (backend)

- The dashboard needs "expiring within N days" and "recently added", but the food list supports neither, so the app fetches up to 1,000 items and filters on the client.
- **Needed:** `expiresWithinDays` filter and `sort=createdAt desc` (with a limit).

### Task D9 — Utility meter stats carry no currency — ✅ DONE (backend)

- Meter cost stats return bare amounts. A contract can be billed in a currency other than the household's, but the app can only assume the household currency.
- **Needed:** include `currency` on cost/stat responses.

### Task D10 — Create/join a home is blocked for users with no valid home — ✅ DONE (backend)

- `POST /api/v1/groups` and `POST /api/v1/groups/invitations/{token}` run behind the user middleware, which checks membership of the `X-Tenant` group or the user's default group. Removing a member doesn't change their default group, so a user removed from their only home gets 403 on both. That is exactly the user the app's no-home screen (create/join) is for.
- **Needed:** skip the group-membership check for these two routes (they only need an authenticated user), and when a user's default group is deleted or they are removed from it, move the default to another membership or clear it.
- **App side:** the no-home screen sends both calls without `X-Tenant`, so it works whenever the default group is still valid.

### Task D11 — Invitation and limit errors come back as 500 — ✅ DONE (backend)

- `v1_ctrl_group.go` accept handler: `errors.Is(err, errors.New(...))` never matches (a new error value each time), so expired, used-up and "already a member" all become 500.
- Instance-wide limits (collections per user on create, members per group on join) also return 500; only the paid-plan limit is a 403.
- **Needed:** sentinel errors with 410/409/403, and a machine-readable error code in the body. The app currently detects limit errors by searching the 403 text for "limit".

### Task D12 — Invite links — ✅ DONE (backend)

- The app shares `<server>/invite/<token>`, but no route (backend or web) handles that path; the web app shares `<origin>?token=<token>`.
- **Needed:** pick one link format and serve it (ideally an App Link/Universal Link that opens the app's join sheet).
- **App side:** the join sheet accepts a bare code, `/invite/<token>` and `?token=`.

---

## Public item shares gaps (from the app's shared-viewer audit, 2026-10-12)

Endpoint: `GET /api/v1/shared/{token}` (`v1_ctrl_shares.go` `HandleSharedInventoryGet`), viewer `lib/features/shared/`.

### Task SH1 — Security: public share leaks private item fields — ✅ DONE (backend)

- The public, unauthenticated endpoint returns the full `repo.ItemSummary`: `insuranceProvider`, `insurancePolicyNumber`, `insuranceValue`, `purchasePrice`, `soldTime`, `warrantyExpires`, internal ids. Anyone holding the link sees them.
- **Needed:** a redacted public DTO, e.g. `{id, name, description, quantity, assetId, location: {name}, tags: [{name}], thumbnailUrl}`, plus share metadata (`expiresAt`, an optional label/owner name) so the viewer can say who shared it and until when. The wardrobe share already does this (redacted DTO).
- **App side:** the viewer reads only `id, name, description, quantity, assetId, location.name, tags[].name`, so a redacted DTO with those names needs no app change.

### Task SH2 — Security: a share with no scope exposes the whole inventory — ✅ DONE (backend)

- `POST /api/v1/shares` accepts an empty body. With no `locationId`, `tagIds` or `itemIds`, the public query has no filter and returns every non-archived item in the group.
- **Needed:** reject a share with no scope (400), or require an explicit `scope: "all"` flag so it's a deliberate choice.

### Task SH3 — Shared items have no viewable photos — ✅ DONE (backend)

- `ItemSummary` carries `imageId`/`thumbnailId`, but attachment downloads need auth, so a public viewer can't show any photo. (The old app model read a `primaryPhotoUrl` field that the backend never sends; removed.)
- **Needed:** a token-scoped public thumbnail route (e.g. `GET /api/v1/shared/{token}/items/{id}/thumbnail`) and its URL in the DTO.

### Task SH4 — Hard 1,000-item cap, no paging — ✅ DONE (backend)

- The handler fixes `Page: 1, PageSize: 1000` and ignores query params; items past 1,000 are silently dropped while `total` is the real count.
- **Needed:** honour `page`/`pageSize` (and maybe `q`). The app currently loads one page and searches on the client.

### Task SH5 — Share links don't open the app — ✅ DONE (backend)

- The web viewer lives at `<origin>/shared/<token>` (the app's copy-link used `/share/<token>`, which 404s; fixed in the app). Android only registers the custom scheme `hoomi://shared/<token>`; there is no `https` App Link / Universal Link, so a pasted web link always opens the browser.
- **Needed:** serve `/.well-known/assetlinks.json` and `apple-app-site-association` covering `/shared/*`; then the app adds the verified `https` intent filter.

---

## App shell and shared widgets gaps (from the app's shell/_shared audit, 2026-10-12)

Covers the collection switcher, the More tab and the currency bootstrap (`lib/features/shell/`, `lib/features/_shared/`).

### Task SS1 — `GET /v1/groups/all` has no order — ✅ DONE (backend)

- `GroupRepository.GetAllGroups` runs `Group.Query()` with no `Order(...)`, so the collection switcher's list can come back in any order between calls.
- **Needed:** order by name (case-insensitive), or by creation date.
- **App side:** the switcher sorts by name on the client for now. A server order needs no app change.

### Task SS2 — The active collection can't be saved on the server — ✅ DONE (backend)

- Switching collections in the app only changes the `X-Tenant` header and a device-local id. The user's `DefaultGroupID` stays the same, so a new device or a fresh login opens the old default collection. The repo already has `Users.UpdateDefaultGroup`, but no route calls it except group delete.
- **Needed:** `PUT /v1/users/self/default-group` with `{ "groupId": "<uuid>" }`. It should check membership and return 204, or 403 when the user isn't a member.
- **App side:** once the route exists, `ActiveGroupNotifier.setGroup` calls it (fire-and-forget).

### Task SS3 — Storage `limitBytes` is nullable, but the docs say integer — ✅ DONE (backend)

- `repo.GroupStorageInfo.LimitBytes` is `*int64`, so `GET /v1/groups/storage` sends `"limitBytes": null` for a collection with no quota. Swagger declares it `integer`. The app used to throw on `null`, so the More tab hid the storage row.
- **Needed:** mark it `x-nullable` in Swagger, or send `0` for "no limit".
- **App side:** fixed. A missing or null value now means "no limit", and the More tab then shows "Storage used: N MB".

## Search, scanner and notifications gaps (from the app's search/scanner/notifications audit, 2026-10-12)

Covers the global search overlay (`lib/features/search/`), the QR/barcode scanner (`lib/features/scanner/`) and the notification inbox, preferences and push (`lib/features/notifications/`, `lib/core/notifications/`).

### Search

There is no search endpoint. The overlay calls up to 12 module list endpoints for each query.

#### Task SN1 — The food list ignores `q` — ✅ DONE (backend)

- `repo_food_items.go:116` binds only `name` (the filter is at `:259`). The query decoder drops unknown keys without an error (`internal/web/adapters/decoders.go:17-18`).
- **Needed:** a `q` alias that also matches brand and notes, or document `name` as the search parameter.
- **App side:** worked around. The overlay now sends `name` as well as `q`.

#### Task SN2 — The supplies list ignores `search` — ✅ DONE (backend)

- `repo_supplies_items.go:110,242` reads only `name`.
- **Needed:** a `search` alias, ideally matching description and category too.
- **App side:** worked around. `SupplyItemQuery.toQueryParameters` also sends `name`. This also fixes the supplies list screen, the recipe ingredient picker and the shopping link sheet.

#### Task SN3 — Expense keyword search only matches the comment — ✅ DONE (backend)

- `repo_expenses.go:1262-1263` uses `CommentContains`, which is a case-sensitive `LIKE` on Postgres.
- **Needed:** a case-insensitive match on comment, merchant and notes.
- **App side:** no change is possible. Transactions that only have a merchant can't be found.

#### Task SN4 — Wardrobe search is name-only and case-sensitive on Postgres — ✅ DONE (backend)

- `internal/core/modules/wardrobe/service/searchsvc/service.go:232-238`.
- **Needed:** `NameContainsFold`, and also match brand and notes.
- **App side:** no change needed.

#### Task SN5 — The maintenance list ignores paging and has no search — ✅ DONE (backend)

- `repo_maintenance.go:42-77` ignores `page`/`pageSize` and returns a bare array.
- **Needed:** honour `page`/`pageSize`, and add a `q` that matches the entry name and the item name.
- **App side:** the overlay fetches the list once per session and filters it locally. It only searches `status=scheduled`, so completed entries can't be found.

#### Task SN6 — Heavy list endpoints with no filter — ✅ DONE (backend)

- Tags load every tag with all its items (`repo_labels.go:105-112`).
- Recipes return full records with no limit (`repo_recipes.go:293-315`).
- Spools are unbounded when `limit=0` (`repo_spool.go:207-214`).
- Locations and shopping lists have no `q` and no limit.
- **Needed:** `q` and `limit` on tags, locations, shopping lists and spools; `limit` on recipes; and a lightweight tag list without items.
- **App side:** mitigated. These lists are fetched once per overlay session and filtered locally, and recipes are capped at 5.

#### Task SN7 (optional) — One search endpoint — ✅ DONE (backend)

- **Needed:** `GET /api/v1/search?q=&limit=` that returns typed hits (`kind`, `id`, `title`, `subtitle`), filtered to the modules the user can use.
- **App side:** it would replace the whole fan-out in `global_search_overlay.dart`.

### Scanner

#### Task SN8 — Items have no barcode field — ✅ DONE (backend)

- `ent/schema/item.go` and `repo_items.go` have no barcode at all. `HandleItemsGetAll` (`v1_ctrl_items.go:46-90`) searches only name, description, serial, model, manufacturer and notes (`repo_items.go:472-491`).
- **Needed:** a `barcode` column on items, returned in `ItemSummary` and `ItemOut`, and an exact lookup scoped to the collection (`GET /items?barcode=` or `GET /items/by-barcode/{code}`).
- **App side:** ready. The scanner matches `item.barcode` exactly and sends `barcode` when creating an item. Today the backend drops that field, so a product barcode never matches and the app always offers "Add item".

#### Task SN9 — `GET /assets/{id}` returns 500 for a non-numeric id — ✅ DONE (backend)

- `v1_ctrl_assets.go:33-36` returns the raw `strconv` error.
- **Needed:** return 400.
- **App side:** not affected; the app only sends digits.

#### Task SN10 (optional) — No way to find an item that is in another collection — ✅ DONE (backend)

- `HandleItemGet` (`v1_ctrl_items.go:246-253`) uses `GetOneByGroup` scoped by `X-Tenant`, so scanning a label from another collection gets a plain 404.
- **Needed:** an endpoint that says which of the user's collections holds a given item or asset ID, so the app can offer "Switch to collection X".
- **App side:** the scanner shows "Item not available — switch collections and scan again".

### Notifications

#### Task SN11 — The notifications module never receives events — ✅ DONE (backend)

- `internal/core/modules/notifications/events.go:18` defines `RegisterTopics`, but nothing in the repo calls it. The topic list at `module.go:98` is therefore empty and `handleEvent` never runs. No module publishes kernel topics; `inventory.item.created` appears only in a comment (`eventbus_inmemory.go:231`).
- **Needed:** modules register their topics and formatters, and publish events (`low_stock`, `warranty_expiration`, `maintenance_due`, food expiry …) with id keys in the payload (`item_id`, `food_id`, …).
- **App side:** ready. `notification_route.dart` maps those id keys and topic prefixes to screens. **Until this is done, the inbox is always empty.**

#### Task SN12 — No endpoint to mark one notification read — ✅ DONE (backend)

- `routes.go:392-395` has only list, unread-count, mark-all-read and delete.
- **Needed:** `POST /notifications/{id}/read` (or `PATCH {"read": true}`), and ideally `?read=false` on the list.
- **App side:** tapping a notification can't mark it read. The Unread filter only works on pages already loaded.

#### Task SN13 — No device registration and no push sender — ✅ DONE (backend)

- The app calls `POST /api/v1/devices/register` and `DELETE /api/v1/devices/{token}`. The backend has neither route and no FCM or APNs code.
- **Needed:** store device tokens, add an FCM sender, and include a `data.route` field (an in-app path such as `/items/<id>`) in each push.
- **App side:** registration fails without breaking anything. Tapping a push opens `data.route` once the backend sends it; only in-app paths are accepted.

#### Task SN14 — No `notification.created` WebSocket event — ✅ DONE (backend)

- The WebSocket in `routes.go` sends only item, tag and location changes, and `module.go:174` creates the notification without publishing anything. This is the same as Task C3 above.
- **App side:** ready. `_serverTopics` maps the event to a list and badge refresh. Until then, the badge refreshes when the app resumes, when the inbox opens and when the WebSocket reconnects.

#### Task SN15 — The channel settings PUT can't clear quiet hours — ✅ DONE (backend)

- `repo_notification_channel_settings.go:31-32,98-102` treats every field as optional and skips `null`.
- **Needed:** accept an explicit `null` to clear (or document that `""` clears), and validate `HH:MM`.
- **App side:** works around it by sending `""`.

#### Task SN16 — Quiet hours use the server clock and only mute webhooks — ✅ DONE (backend)

- `service_notifier.go:75` uses `time.Now()` with no user time zone. `shouldSuppress` is used only for notifier (webhook) sends.
- **Needed:** a time zone per user, and a decision on whether quiet hours also apply to push.
- **App side:** the hint text says quiet hours pause webhook alerts.

#### Task SN17 — Mark-all-read and delete need `notifications:manage` — ✅ DONE (backend)

- `routes.go:394-395`.
- **Needed:** let a viewer manage their own inbox with `notifications:view`.
- **App side:** a viewer sees an error snackbar and the change is undone.

---

## Food module gaps (from the app's food audit, 2026-10-12)

Covers `lib/features/food/` (list, dashboard, by-location, detail, create/edit, batches, categories, audit log, barcode). Backend: `modules/pantry/backend` (`handlers/v1_ctrl_food*.go`, `repo/repo_food_*.go`, `schema/food_*.go`); error mapping in host `backend/internal/web/mid/errors.go`. App-side workarounds are in place for every item; none blocks a release.

#### Task F1 — Food business errors come back as 500 "Unknown Error" — ✅ DONE (backend)

- `repo.ValidationError` / `repo.ConflictError` (`repo/repo_food_items.go` ~L134-150) are never mapped by `mid/errors.go`. Over-consume ("cannot consume X, only Y available"), `mark-consumed` with every batch already consumed, and `Consume` on another group's item (`fmt.Errorf("food item not found in group")`) all return 500.
- **Needed:** in `HandleFoodItemConsume` / `HandleFoodItemMarkConsumed`, `errors.As` → 422 / 409; return `ent.NotFoundError` for a missing item.
- **App side:** consume quantity is validated against stock on the client; users still see a generic error for the rest.

#### Task F2 — Ent validation and unique-constraint errors are 500 — ✅ DONE (backend)

- Empty `name`, invalid `unit` enum and MaxLen violations (barcode 128, notes 1000, imageURL 500, batch fields) surface as raw ent errors → 500.
- Unique category name per group (`schema/food_category.go`) has no `ent.IsConstraintError` check in `HandleFoodCategoryCreate`/`Update` → duplicate name is a 500 (items correctly return 409). Same for the unique `(food_item, batch_number)` index (`schema/food_item_batch.go:54`).
- **Needed:** map `ent.IsValidationError` → 422 (with field), `ent.IsConstraintError` → 409, centrally or in the handlers.
- **App side:** empty/duplicate category names are rejected locally; duplicate batch numbers and length overflows still show a generic error.

#### Task F3 — Quantities are integers only — ✅ DONE (backend)

- `FoodItemBatch.quantity` and `ConsumeRequest.quantity` are Go `int`; `1.5` (and `2.0`) fail strict decoding with 400 "body decoding error".
- **Impact:** kg / l / cups can't hold fractions.
- **Needed:** `float64` quantities + migration, or document integers and return a clear 422.
- **App side:** whole values are sent as ints; all food quantity fields (create, detail stepper, batch sheet, consume) accept whole numbers only.

#### Task F4 — Batch PUT can't clear optional fields — ✅ DONE (backend)

- `FoodItemBatchRepository.Update` uses `SetNillable*(nullableString(x))`, so `""` means "unchanged". `expiryDate`, `purchaseDate`, `batchNumber`, `lotNumber`, `manufacturer`, `notes` can never be cleared once set (item PUT replaces all fields — inconsistent).
- **Needed:** on PUT set when non-empty, `Clear*()` when empty (or pointer fields with explicit null).
- **App side:** the date "clear" button is only offered when adding a batch.

#### Task F5 — Batch writes are incomplete — ✅ DONE (backend)

`handlers/v1_ctrl_food_batches.go`:
- Update/delete ignore the `{id}` item path param — a batch of item A can be edited via `/items/B/batches/...` (same group only, but wrong).
- Update doesn't re-run `FoodWarnings.MatchSingleItem` (create does).
- Batch create/update/delete write no audit entry; `restocked` is never produced (`FoodItemRepository.Restock` has no route).
- PUT with `quantity: 0` leaves `consumed_at` null, so the batch still counts as active (and in `expiringSoon`).
- `stock.low` fires only on `/consume`, not on mark-consumed or batch edits → low-stock auto-add to shopping is unreliable.
- **Needed:** guard with `HasFoodItemWith(fooditem.ID(itemID))`, log restocked/consumed audit entries, set `consumed_at` at 0, publish `stock.low` on every path.

#### Task F6 — `GET /food/price-history` always returns 400 — ✅ DONE (backend)

- `app/api/routes_pantry.go:47` mounts it without `{id}` but `HandleFoodPriceHistory` reads `CommandID("id")`. `LogPriceChange` is never called, so the table is empty anyway.
- **Needed:** `/food/items/{id}/price-history` + log price on batch create/update, or delete the endpoint.
- **App side:** not used; price history is derived from batches.

#### Task F7 — Category writes emit no `food.mutation` event — ✅ DONE (backend)

- Category routes (`routes_pantry.go:20-24`) aren't wrapped with `food(...)`. Item lists embed the category name, and deleting a category un-categorises its items silently (FK SET NULL, `repo_food_categories.go:136`).
- **Needed:** wrap category POST/PUT/DELETE with `WithMutationEvent(..., TopicFoodMutation)`; optionally return the affected item count on delete.
- **App side:** this device resyncs through a local revision signal; the delete dialog warns "N items will become uncategorised" from `itemCount`. Other devices stay stale until their next reload.

#### Task F8 — Expiry windows disagree between endpoints — ✅ DONE (backend)

- List `expiringSoon=true` = active batch expiring ≤ tomorrow (expired included); `/items/stats` `expiringSoon` = (today, today+days]; `/expiry-stats` `expiringSoonCount` = (today, today+7]; `expired` = ≤ today. `expiresWithinDays` (list) = [today, today+N] — includes today, which stats count as expired.
- **Needed:** one definition everywhere, e.g. `(today, today+7]`, or an exclusive-today option on `expiresWithinDays`.
- **App side:** the "Expiring soon" chip/filter uses `expiresWithinDays=7`; counts can still differ by the items expiring today.

#### Task F9 — "Today" is server-local, not the group's timezone — ✅ DONE (backend)

- GetAll / GetStats / GetExpiryStats use `time.Now().Format("2006-01-02")`; reminders use the group timezone (`GetExpiringItems`).
- **Needed:** compute "today" in the group timezone everywhere.

#### Task F10 — List: no "active only" filter, sort only name/createdAt — ✅ DONE (backend)

- GetAll returns fully consumed items (quantity 0, `consumedAt` set) with no way to exclude them. `sort` accepts only `name` and `createdAt`.
- **Impact:** consumed items clutter the list; sorting by expiry/quantity/price/category/location only reorders the loaded pages (25 items each).
- **Needed:** `includeConsumed` (default false); `sort=expiryDate|quantity|price|category|location` + `order=asc|desc` (or `-` prefix). The app's `FoodController.setSort` is ready for the new keys.

#### Task F11 — List: no "items without a location" filter — ✅ DONE (backend)

- GetAll accepts only `locationId=<uuid>`; `/items/by-location` returns a no-location bucket (`locationId: ""`) that can't be listed.
- **Needed:** `locationId=none` (or `noLocation=true`) → `location IS NULL`.
- **App side:** opening the "No location" bucket filters the loaded pages only; more appear after "Load more".

#### Task F12 — Audit log: no filters, no max page size — ✅ DONE (backend)

- `FoodAuditLogQuery` (`repo/repo_food_audit_log.go:88`, `handlers/v1_ctrl_food.go:350`) reads only `limit` (default 5, uncapped) and `offset`.
- **Needed:** `foodItemId`, `action`, `from`/`to` (counted with the same filter); cap `limit` at 200.
- **App side:** an item's "View history" filters client-side and auto-pages up to 5 pages, so a rarely-touched item in a busy household can look empty until "Load more".

#### Task F13 — By-location hardcodes English "No Location" — ✅ DONE (backend)

- `GetByLocation` sets `locName := "No Location"`; also an O(n²) bubble sort.
- **Needed:** empty name for that row; `sort.Slice`.
- **App side:** shows its own localized label when `locationId == ''`.

#### Task F14 — Consume response omits `warnings` — ✅ DONE (backend)

- `Consume` reloads `WithCategory().WithLocation().WithBatches()` without `WithWarnings`, unlike every other write response.
- **Needed:** add `.WithWarnings(active)` (and in `MarkConsumed`'s reload).
- **App side:** the detail screen keeps the previous warnings after a consume.

## Items module gaps (from the app's items audit, 2026-10-12)

Covers `lib/features/items/` (list/search/filter/bulk, trash, conflict review, detail + tabs, lending, maintenance, activity, form, attachments). Backend: `backend/app/api/handlers/v1/v1_ctrl_items*.go`, `v1_ctrl_lending.go`, `v1_ctrl_maint*.go`, `v1_ctrl_trash.go`, `v1_ctrl_activity_log.go`, `v1_ctrl_item_templates.go`, `v1_ctrl_ocr.go`; repos in `backend/internal/data/repo/`. IT1 is a security bug; everything else has an app-side workaround.

#### Task IT1 — SECURITY: item activity log readable across groups — ✅ DONE (backend)

- `HandleItemActivityLog` (`v1_ctrl_activity_log.go`) discards the auth context (`_ = auth`), and `ActivityLogRepository.GetByItemID` (`repo_activity_log.go` ~L59) filters only by `item.ID`. Any authenticated user with `items:view` in their own group can read another household's item history by UUID.
- **Needed:** scope the query to the caller's group (`activitylog.HasItemWith(item.ID(id), item.HasGroupWith(group.ID(auth.GID)))`), as the condition-entries handler does (`v1_ctrl_items.go` ~L271). Return 404 otherwise.

#### Task IT2 — Trash list response doesn't match its docs — ✅ DONE (backend)

- `HandleTrashItemsGetAll` (`v1_ctrl_trash.go:25-31`) returns a bare JSON array; Swagger says `PaginationResult`. The app's trash screen failed on every load.
- **Needed:** return `{items, page, pageSize, total}` like other lists (or fix the docs).
- **App side:** accepts a bare array, `{items}` or `{results}`.

#### Task IT3 — No purge-all / bulk delete / bulk archive — ✅ DONE (backend)

- No `DELETE /trash/items` (routes.go ~L339-342), so "Empty trash" is one request per item.
- `ItemBulkEditRequest` (`v1_ctrl_items.go:474`) supports only `set_location`, `add_tags`, `remove_tags`, `set_field`; `ItemPatch` (`repo_items.go:195`) has no `archived`. Bulk delete is N requests; bulk archive is impossible.
- **Needed:** `DELETE /trash/items`; bulk actions `delete` and `set_archived`.

#### Task IT4 — Catalog filter that matches nothing returns everything — ✅ DONE (backend)

- `v1_ctrl_items.go:99-118`: when `itemTypes` / `assignedModules` match no locations, `q.LocationIDs` stays empty, which `QueryByGroup` treats as "no location filter" (`len(q.LocationIDs) > 0`).
- **Needed:** short-circuit to an empty page.

#### Task IT5 — Sorting: no value sort, unstable paging, case-sensitive names — ✅ DONE (backend)

- `repo_items.go:614-623` orders only by createdAt/updatedAt/assetId/name, with no id tie-breaker. Items sharing a timestamp (CSV import) can repeat or be skipped between pages; name order is case-sensitive.
- **Needed:** `orderBy=purchasePrice|insuranceValue` (asc/desc), case-insensitive name order, `id` as a secondary order.
- **App side:** value sort is client-side over loaded pages only; duplicate rows across pages are dropped.

#### Task IT6 — Export ignores the selection — ✅ DONE (backend)

- `HandleItemsExport` (`v1_ctrl_items.go` ~L596) reads no query params, so `itemIds` is ignored and the whole inventory is exported.
- **Needed:** support `itemIds` (comma-separated) and the list filters.
- **App side:** "Export selected" removed.

#### Task IT7 — Import returns no count — ✅ DONE (backend)

- `v1_ctrl_items.go:454-466` drops the `CsvImport` count and answers 204. The form field is `csv` (app was sending `file` — fixed).
- **Needed:** return `{"count": n}` (and per-row errors).
- **App side:** generic "Import complete" message.

#### Task IT8 — Duplicate check runs on every PUT — ✅ DONE (backend)

- `service_items.go:179` runs the fuzzy (Levenshtein ≤ 3) name/serial check on every update, even when neither changed, so saving "Box 1" while "Box 2" exists returns 409.
- The match is also too broad: any name of 3+ characters within 3 edits, plus substring (`service_items.go:211-250`), so "Mug" matches "Cup" and creates often hit the warning.
- **Needed:** check only when name/serial change; scale the threshold with name length.
- **App side:** updates send `skipDuplicateCheck: true`; creates show the matches and offer "Save anyway".

#### Task IT9 — Duplicate endpoint options — ✅ DONE (backend)

- `ItemDuplicateRequest` (`repo_items.go:98-103`) only has `copyMaintenance`, `copyAttachments`, `copyCustomFields`, `copyPrefix`; default prefix is hardcoded English "Copy of " (~L1645). `nameSuffix`, `copyChildren`, `quantityBehavior` are silently dropped.
- **Needed:** decide which options the product wants (children, quantity reset); don't hardcode English.
- **App side:** sends a translated `copyPrefix`; unsupported options removed (item detail + location bulk duplicate).

#### Task IT10 — Lending validation and date types — ✅ DONE (backend)

- `LendingRecordCreate` (`repo_lending.go` L19-25) has no `validate` tags: empty borrower, missing lend date (stored as year 1), return date before lend date, and a second active loan are all accepted. Dates are `time.Time` (full timestamp), so "YYYY-MM-DD" is rejected — unlike maintenance (`types.Date`).
- `MarkReturned` (L82-100) overwrites the return date when called twice.
- **Needed:** required/ordering validation, 409 for a second active loan, `types.Date` fields defaulting lent date to today, idempotent return.
- **App side:** validates borrower/dates; sends midnight-UTC timestamps.

#### Task IT11 — Bulk "set quantity" parses leniently — ✅ DONE (backend)

- `BulkSetField` (`repo_items.go:1960`) uses `Sscanf("%d")`: "2.5" → 2, negatives accepted.
- **Needed:** strict non-negative integer, else 400.
- **App side:** whole numbers ≥ 0 only.

#### Task IT12 — Attachment thumbnail exposes a raw ent row — ✅ DONE (backend)

- `ItemAttachment.Thumbnail` is `*ent.Attachment` (`repo_item_attachments.go:73`): snake_case keys, optional `path`, and it leaks `group_id`.
- **Needed:** map to the same DTO as other attachments.

#### Task IT13 — Template-from-item and OCR need client round trips — ✅ DONE (backend)

- `POST /templates` requires a full `ItemTemplateCreate` (`repo_item_templates.go:43`); there is no "from item". OCR (`v1_ctrl_ocr.go:33`) only accepts a multipart `receipt`, so the app downloads the attachment and re-uploads it.
- **Needed (nice to have):** `POST /templates/from-item/{id}`; OCR accepting `{itemId, attachmentId}`.

#### Task IT14 — No parent cycle check — ✅ DONE (backend)

- `UpdateByGroup` sets `ParentID` without rejecting self or descendants (`repo_items.go:1215-1219`); `/items/{id}/path` returns one level (`v1_ctrl_items.go:188`), so the client walks ancestors with one request each.
- **Needed:** 422 when the new parent is the item or one of its descendants.
- **App side:** parent picker walks the chain and refuses descendants.

#### Task IT15 — Prices can't be unset; upload limit not exposed — ✅ DONE (backend, 2026-10-13 follow-up)

- Prices in `ItemUpdate` are `float64` where 0 means "none" — no way to distinguish "free" from "unknown".
- The 10 MB upload default (`conf.go:72`) isn't discoverable; the app hardcodes it.
- **Needed:** nullable prices; expose the upload limit (or 413 with the limit in the body).

## Locations module gaps (from the app's locations audit, 2026-10-12)

Covers `lib/features/locations/` (tree, detail + bulk actions, form, parent picker, taxonomy pickers, catalog chips, floor plans, labels). Backend: `backend/app/api/handlers/v1/v1_ctrl_locations.go`, `v1_ctrl_floor_plans.go`, `backend/internal/data/repo/repo_locations.go`, `repo_floor_plans.go`, routes `app/api/routes.go` ~L289-L303. L30 is data loss and L32 is a cross-tenant bug; the rest have app-side workarounds.

#### Task L30 — DATA LOSS: deleting a location deletes its items — ✅ DONE (backend)

- `items_locations_items … ON DELETE CASCADE` (`internal/data/migrations/postgres/20241027025146_init.sql:9`) and `entsql.Cascade` on the `items` edge (`internal/data/ent/schema/location.go:38-41`). One delete permanently removes every item stored directly in the location (no trash). Sub-locations survive and move to the top level.
- **Needed:** 409 when the location still holds items unless `?force=true`, or `?moveItemsTo=<locationId|parent>`. Ideally items go to trash instead of being hard-deleted.
- **App side:** the delete dialog now states the real consequence with counts ("N items will be permanently deleted; sub-locations move to the top level").

#### Task L32 — SECURITY: location parent is never validated — ✅ DONE (backend)

- `Create` (`repo_locations.go:358-360`) and `update` (`:378-382`) call `SetParentID(data.ParentID)` with no checks. A user can set a parent from another group (links data across tenants), make a location its own parent, or create a cycle (parent = a descendant), which breaks tree queries.
- **Needed:** 422 unless the parent exists in the caller's group and is neither the location itself nor one of its descendants.
- **App side:** the parent picker blocks self and descendants; it can't stop other clients.

#### Task L1 — Tree ignores catalog filters — ✅ DONE (backend)

- `TreeQuery` tags the filter `schema:"-"` (`repo_locations.go`) and `HandleLocationTreeQuery` (`v1_ctrl_locations.go:~76`) never parses `itemTypes`/`assignedModules`, so `/locations/tree?itemTypes=…` returns everything.
- **Needed:** parse them like `HandleLocationGetAll` and filter at every depth, not only roots.
- **App side:** filters the tree on the device (printing kanban, location filters).

#### Task L2 — Floor plan markers have no schema — ✅ DONE (backend, 2026-10-19)

- **2026-10-19:** markers are typed `{id, itemId, x, y, label}` with x/y as 0..1 fractions of the image. Existing pixel markers are converted once at server start (image size read from the stored file; unreadable → left as is, retried next start). GET adds `markerList` (typed array) and `markersVersion` (1 = fractions, 0 = legacy pixels). PUT `{markers, units?: "fraction"|"pixel"}`: `pixel` is converted through the 800×600 fit; without `units`, any value >1 means pixels. **The app should send `units` explicitly.** PUT now answers **200 with the floor plan** (was 204); markers without `id` get a server UUID; unknown marker keys are dropped; bad values → 422. Web editor writes fractions.

- Markers are an opaque JSON string (`repo_floor_plans.go:27`, `v1_ctrl_floor_plans.go:~205`). The web stores `{itemId, x, y, label}` in pixels of its stage, which is the image fitted inside 800×600 without upscaling (`frontend/components/FloorPlan/FloorPlanEditor.vue:71-76,131`) — so a pixel value means nothing without the image size.
- **Needed:** a typed marker (`id`, `itemId`, `x`, `y` as 0..1 fractions of the image, optional `label`), validated on PUT, plus a one-off migration of existing pixel values (divide by the fitted stage size).
- **App side:** reads both formats, writes the web's pixel format and maps through the same fit, so both clients agree today.

#### Task L3 — Replacing a floor plan deletes all its markers — ✅ DONE (backend)

- `HandleCreateFloorPlan` deletes the existing plan record before creating the new one (`v1_ctrl_floor_plans.go:~140`).
- **Needed:** keep markers on replace (or `?keepMarkers=true`).
- **App side:** "Replace image" warns how many markers will be lost.

#### Task L4 — Deleting a location orphans the floor plan image — ✅ DONE (backend)

- The `floor_plans` row cascades away (migration `20260330000007`), but `DeleteByGroup` never calls `FloorPlans.DeleteImage`; the file stays in storage forever.
- **Needed:** delete the stored image with the location (and on plan replace).

#### Task L5 — Floor plan route permissions are off — ✅ DONE (backend)

- Upload needs `locations:create`, delete needs `locations:delete` (`routes.go:300-302`). The image route (`:303`) uses only `assetMW`, so it skips the `locations:view` check (it is group-scoped via `auth.GID`, `v1_ctrl_floor_plans.go:244`).
- **Needed:** upload/markers/delete under `locations:edit`; image under `locations:view`.
- **App side:** shows floor plan actions per the current backend rules.

#### Task L6 — HEIC floor plans are rejected — ✅ DONE (backend)

- Extension allowlist is jpg/jpeg/png/gif/webp (`v1_ctrl_floor_plans.go:109`); iPhone photos are HEIC.
- **Needed:** accept `.heic/.heif` (convert server side), or document the allowlist.
- **App side:** converts to JPEG before upload and checks type and the 10 MB limit.

#### Task L7 — `itemCount` is a quantity sum — ✅ DONE (backend)

- `GET /locations` computes `itemCount` as `SUM(items.quantity)` (`repo_locations.go:~233`): one box of 50 screws counts as 50 items.
- **Needed:** rename to `totalQuantity` and add a real `itemCount` (direct and recursive).

#### Task L31 — Location detail has no item count — ✅ DONE (backend)

- `LocationOut` (`repo_locations.go:72-77`) has no `itemCount`; only the list response does.
- **Needed:** direct and recursive `itemCount` on `GET /locations/{id}`.
- **App side:** falls back to the item list total.

#### Task L33 — Editing a location forces an extra fetch — ✅ DONE (backend)

- The tree (`TreeItem`, `repo_locations.go:425-432`) has no `description`, but `update` always overwrites it (`SetDescription`, `:376`). Saving from the tree wiped descriptions.
- **Needed:** `description` in `TreeItem`, or make `LocationUpdate.Description` a pointer (only change when sent).
- **App side:** the edit sheet fetches the location first and warns if that fails.

## User preferences gaps (from the app's preferences audit, 2026-10-12)

Covers `lib/features/preferences/` (data-only: `GET`/`PATCH /api/v1/users/self/preferences`). Backend: `app/api/handlers/v1/user_preferences/handler.go`, `internal/data/repo/repo_user_preferences.go`. Contract matches; the app now sends only set fields on PATCH (blank locale/currency and empty `dashboard_layout` are omitted). None of these block the app.

#### Task PF1 — `enabled_modules` / `dashboard_layout` can come back as `null` — ✅ DONE (backend)

- `GetOrDefault` and `Upsert` `json.Unmarshal` the stored text into a nil slice/map. A stored `"null"` unmarshals without error, so the response has `"enabled_modules": null`. The app now defaults it to `[]`, but other clients may crash.
- **Needed:** after unmarshal, `if out.EnabledModules == nil { out.EnabledModules = []string{} }` (same for `DashboardLayout`), and reject `null` items on PATCH.

#### Task PF2 — no validation on `enabled_modules` / `dashboard_layout` — ✅ DONE (backend)

- PATCH accepts any strings in `enabled_modules` and an unbounded `dashboard_layout` object.
- **Needed:** reject unknown module ids (422 `unknown_module`) and cap the layout size (e.g. 16 KB → 413).

#### Task PF3 — PATCH marshal errors are silently ignored — ✅ DONE (backend)

- In `Upsert`, `if b, err := json.Marshal(...); err == nil { … }` leaves the patch sentinel NULL on error, so the field silently keeps its old value and the API returns 200.
- **Needed:** return the marshal error (500) like the insert path already does.

Note for product: the app keeps locale and enabled modules on the device (`LocaleNotifier`, `EnabledModulesStore`). Server prefs are written by onboarding and only read once to backfill modules on a fresh install; the server locale/currency are never applied on a new device. Decide whether that is intended.

## Profile and account security gaps (from the app's profile audit, 2026-10-12)

Covers `lib/features/profile/` (profile, edit profile, security: TOTP, passkeys, linked accounts, sessions, security events, delete account). Backend: `app/api/handlers/v1/v1_ctrl_user.go`, `v1_ctrl_2fa.go`, `v1_ctrl_auth_links.go`, `v1_ctrl_sessions.go`, `v1_ctrl_security_events.go`, `internal/data/repo/repo_auth_links.go`, `repo_tokens.go`, `repo_users.go`. PR1 is a security bug. The app works around the rest.

#### Task PR1 — SECURITY: any user can delete another user's linked account — ✅ DONE (backend)

- `HandleAuthLinkDelete` parses `{id}` and calls `AuthLinks.Delete(ctx, id)`, which is `DeleteOneID(id)` with no `user_id` filter (`repo_auth_links.go:95`). `user_auth_link` has no privacy policy, so the delete runs for any id. The "last sign-in method" check also counts the *caller's* links, not the owner's.
- **Needed:** delete with `Where(userauthlink.ID(id), userauthlink.HasUserWith(user.ID(caller)))` (like `TokenRepository.RevokeByID`). Return 404 when nothing matched, and only record the `linked_account_removed` event after a real delete.

#### Task PR2 — Sensitive actions need no re-authentication — ✅ DONE (backend)

- `DELETE /v1/users/self/totp`, `DELETE /v1/users/self`, `POST /v1/users/self/2fa/recovery-codes/regenerate` and an email change via `PUT /v1/users/self` work with only the bearer token. A stolen or unattended session can turn off 2FA, swap the email (then reset the password) or delete the account.
- **Needed:** require `{ "password": "…" }` or `{ "code": "<totp|recovery>" }` in the body (403 `reauth_required` when missing or wrong). The app will then add a confirm-password step. Today it only asks for confirmation, and for delete it asks the user to type their email.

#### Task PR3 — `PUT /v1/users/self`: every error is 500, no validation — ✅ DONE (backend)

- `HandleUserSelfUpdate` wraps every service error in 500. A duplicate email (unique constraint) and an invalid email both come back as 500. Empty `name`/`email` are written as-is (`UserRepository.Update` always calls `SetName`/`SetEmail`).
- **Needed:** 422 `{ "fields": { "email": "invalid" | "taken" }, "name": "required" }`, and 409 for a taken email. The app validates format and required fields on the device and shows a generic "could not update" message for any server error. It can show field errors once these codes exist. Ideally an email change also sends a confirmation link before it takes effect.

#### Task PR4 — Sessions: `deviceLabel` is never set — ✅ DONE (backend)

- `SessionOut.deviceLabel` is read in `ListActiveForUser` (`repo_tokens.go:232`), but no token-creation path sets `device_label`. Every session falls back to the raw `userAgent` (the mobile app sends `Dart/3.x (dart:io)`). The app now turns user agents into labels like "Chrome · Android" / "Hoomi app", but a real device name would be better.
- **Needed:** accept an optional `deviceLabel` on login (`POST /v1/users/login`, `/2fa/verify`, OIDC callback), or set one from the parsed UA on the server. A "sign out all other sessions" endpoint (`DELETE /v1/users/self/sessions?except=current`) is also missing. The app can only revoke sessions one by one.

#### Task PR5 — Passkeys (WebAuthn) are stubs — ✅ DONE (backend, 2026-10-13 follow-up)

- `register/begin`, `register/finish` and `DELETE /webauthn/{id}` all return 501, and there's no `GET /v1/users/self/webauthn` list. `TwoFactorStatus.webauthnCount` is the only real data.
- App behaviour: the passkey card only appears when `webauthnCount > 0`, with a read-only count. **Needed:** a list endpoint plus working register/delete before the app can manage passkeys.

#### Task PR6 — Linked accounts: no way to add one from the app — ✅ DONE (backend, 2026-10-13 follow-up)

- `POST /v1/users/self/auth-links/{slug}` answers with a 302 to the provider. There's no endpoint that lists the providers a user *could* link (with display names and icons), and no mobile-safe callback (deep link) after consent. `AuthLinkOut` only carries `providerSlug`, so the app shows `microsoft-entra` as "Microsoft Entra".
- **Needed:** `GET /v1/users/self/auth-links/available` → `[{ slug, displayName, iconUrl }]`, a `displayName` on each link, and a `redirect_uri` that accepts the app scheme (`hoomi://auth/linked`). The app only lists and unlinks today.

#### Task PR7 — Security events: gaps in the audit trail — ✅ DONE (backend)

- The enum (`ent/schema/security_event.go`) has `login, password_changed, two_factor_enabled, two_factor_disabled, recovery_codes_regenerated, linked_account_added, linked_account_removed`. There is no event for email/name change, session revoke, failed login or account deletion. The list takes `?limit=` (default 20) but has no cursor.
- Note: the app used to map only `login_success`, so every event showed as "Security activity". It now maps all seven values and still falls back safely for new ones. **Needed:** `email_changed`, `session_revoked` and `login_failed` events, plus `?before=<createdAt>` paging.

## Subscription tracker gaps (from the app's subscription_tracker audit, 2026-10-12)

Covers `lib/features/subscription_tracker/` (dashboard, list, create/edit, detail, budgets, expenses, import). Backend: `modules/subscriptions/backend/` — `app/api/routes_subscriptions.go`, `handlers/v1_ctrl_subscriptions_tracker.go`, `repo/repo_subscription.go`, `modules/subscriptions/events.go`. ST1 is a security bug. The app works around the rest.

#### Task ST1 — SECURITY: deleting a subscription wipes child rows across groups — ✅ DONE (backend)

- `SubscriptionRepository.Delete` (`repo_subscription.go:862-880`) deletes `SubscriptionActivityEvent`, `SubscriptionPriceEvent` and `SubscriptionDocument` rows by `SubscriptionIDEQ(id)` **before** checking that the subscription belongs to `groupID`. Only the final parent delete filters by group. A user with delete rights in their own group who knows another group's subscription id can wipe that group's history and documents. The call also returns 204 when nothing matched.
- **Needed:** load/verify `subscription.ID(id), subscription.GroupIDEQ(groupID)` first (404 if missing), then cascade, all in one transaction.

#### Task ST2 — Action endpoints fail on an empty body — ✅ DONE (backend)

- `POST /v1/subscriptions/{id}/cancel`, `/reactivate`, `/resume` and `/pause` (no date) go through `adapters.ActionID`, which always decodes the body (`backend/internal/web/adapters/actions.go:63`). An empty body fails with EOF. The web client sends none.
- **Needed:** treat an empty body as `{}`. The app now always sends `{}`.

#### Task ST3 — State conflicts return 500 — ✅ DONE (backend)

- "already cancelled", "not cancelled", "already paused", "not paused" and pause-on-cancelled are plain `fmt.Errorf` (`repo_subscription.go:897,920,933,955,979,1005,1030,1048`) → 500.
- **Needed:** 409 with a request error code (e.g. `subscription_already_cancelled`). The app hides invalid actions per status and shows a generic failure meanwhile.

#### Task ST4 — `GET /v1/subscriptions/stats`: missing and mixed-currency totals — ✅ DONE (backend)

- `SubscriptionStats` (`repo_subscription.go:131-138`) has no `monthlyTotal`/`yearlyTotal`. `lastMonthTotal` (`:1152-1173`) and `byCategory` (`:1114-1126`) add amounts in different currencies. `byCurrency`/`byCategory` are built from maps, so order is random (`:1196-1201`).
- **Needed:** per-currency totals (`byCurrency[].monthlyTotal/yearlyTotal/lastMonthTotal`), `byCategory[].currency` (or per-currency grouping), sorted output. Meanwhile the app derives monthly/yearly from the largest currency, sorts lists itself, shows a "+N more currencies" breakdown, and hides the month-over-month trend when there are several currencies.

#### Task ST5 — Insights `renewalForecast` has no currency — ✅ DONE (backend)

- `GET /v1/subscriptions/{id}/insights` → `renewalForecast` amounts carry no currency. **Needed:** add `currency`. The app passes the subscription's own currency meanwhile.

#### Task ST6 — No realtime event for subscription writes — ✅ DONE (backend)

- `events.go` only publishes renewal notifications. Create/update/delete/cancel/pause and the renewal job advancing `nextBilling` push nothing, so other devices stay stale until pull-to-refresh.
- **Needed:** publish `subscriptions.mutation` (`{ id, action }`) on every write, same shape as the pantry mutations (Task P1). The app already bumps a local data revision on its own writes and can subscribe once the event exists.

#### Task ST7 — `GET /v1/subscriptions`: no server-side filter/sort — ✅ DONE (backend)

- Accepts only basic params; `status`, `paused`, `due`, `risk`, `sortKey`, `sortAsc` are silently dropped. Search only covers name/provider/category (`repo_subscription.go:582-621`).
- **Needed (optional, scale):** support those filters + sort, and search notes/tags/payment method. Meanwhile the app loads every page and filters/sorts/searches locally — fine up to a few hundred rows per group.

#### Task ST8 — `GET /v1/subscriptions/monthly-history` ignores filters — ✅ DONE (backend, 2026-10-19)

- **2026-10-19:** monthly-history now runs the list endpoint's query parsing and filters (`category`, `active`, `search`, `tag`, `status`, `due`, `risk`, `visibility`); bad values fail exactly like `GET /v1/subscriptions`. Filters pick subscriptions by their state today, then sum every past month. Paging/sort params are accepted and ignored.

- The handler reads only `months` (`v1_ctrl_subscriptions_tracker.go:791-810`). Totals may also mix currencies (not verified). The app removed its history filters and sends only `months`.

#### Task ST9 — CSV import preview never maps a next-billing column — ✅ DONE (backend)

- `POST /v1/subscriptions/import/preview` column mapping (`repo_subscription.go:2349-2375`) has no case for next billing. Rows then fail commit validation.
- **Needed:** map `next billing`, `next_billing`, `nextbilling`, `renewal`, `due date`. Meanwhile the app maps these itself, lets the user remap columns, computes next billing from start date + cycle, and imports only valid rows.

#### Task ST10 — Contract notes (docs only) — ✅ DONE (backend)

- `PUT /v1/subscriptions/{id}` is a **partial** update (`repo_subscription.go:731-776`); the app relies on this and sends only changed fields plus `clear*` flags. Please document it and keep it.
- Date fields only accept RFC3339 (`time.Time` decode). The app sends date-only fields as midnight UTC (`2026-11-01T00:00:00Z`). Accepting `YYYY-MM-DD` too would make the API harder to misuse.

## Maintenance module gaps (from the app's maintenance audit, 2026-10-12)

Covers `lib/features/maintenance/` (cross-item Scheduled/Completed list, mark complete, snooze, edit, delete, add-for-item). Backend: `backend/app/api/handlers/v1/v1_ctrl_maintenance.go`, `v1_ctrl_maint_entry.go`, `backend/internal/data/repo/repo_maintenance.go`, `repo_maintenance_entry.go`. MT1 creates duplicate data today; the rest have app-side workarounds.

### Task MT1 — Re-saving a completed recurring entry creates another follow-up entry — ✅ DONE (backend)
- `v1_ctrl_maintenance.go` `HandleMaintenanceEntryUpdate`: the follow-up is created whenever `updated.RecurringIntervalDays > 0 && body.CompletedDate` is set. The comment says this prevents duplicates on later saves, but it doesn't: editing an already-completed recurring entry (fixing its cost or notes) sends its `completedDate` again — PUT replaces all fields, so it must — and every such save creates one more "next" entry. An offline outbox replay of the same completion does the same.
- **Needed:** create the follow-up only when the entry goes from not-completed to completed (read `existing.Date` before the update; `Update` already loads `existing`). Better still, make it idempotent: skip when an entry for the same item + name + next date already exists.
- The `_, _ = ctrl.repo.MaintEntry.Create(...)` error is swallowed. Log it at least, so a failed follow-up is visible.

### Task MT2 — PUT replaces every field; no partial update for "complete" / "snooze" — ✅ DONE (backend)
- `repo_maintenance_entry.go` `Update` sets name/description/cost/interval unconditionally and clears either date when it's omitted. The app's old "mark complete" sent `{name, completedDate}` and wiped cost, notes, scheduled date and the recurring interval (so completing a recurring task never scheduled the next one). Snooze wiped them the same way.
- **App side (done):** every PUT now echoes the whole entry (`MaintenanceEntryRequests` in `maintenance_repository.dart`; outbox rows carry the full body as `request`).
- **Needed:** a partial route so two devices don't overwrite each other's edits — `PATCH /v1/maintenance/{id}` (only the sent fields), or `POST /v1/maintenance/{id}/complete {"completedDate"}` and `POST /v1/maintenance/{id}/snooze {"scheduledDate"}`.

### Task MT3 — Completed list is ordered by scheduled date, oldest first — ✅ DONE (backend)
- `GetAllMaintenance` / `GetAllMaintenancePaginated` order every status by `scheduled_date ASC` (undated last). For `status=completed` that puts the oldest jobs first and log-only entries (no scheduled date) at the very end. The per-item endpoint already sorts completed by `date DESC`.
- **Needed:** for `status=completed`, order by completion date (`date`) DESC, then id. The app can't re-sort client-side without pages jumping around as more load.

### Task MT4 — No date-range or overdue filter on `GET /v1/maintenance` — ✅ DONE (backend)
- The screen offers Overdue / This week / This month chips. The list only filters by `status` and `q`, so the app filters the pages it has loaded; past page 1 (25 entries) a match can be missing until the user taps "Load more".
- **Needed:** `scheduledFrom` / `scheduledTo` (date-only, inclusive/exclusive) and `completedFrom` / `completedTo`, or at least `dueBefore` for overdue. The app will pass them through once they exist.

### Task MT5 — No single-entry GET — ✅ DONE (backend)
- There's `GET /items/{id}/maintenance` and the group list, but no `GET /v1/maintenance/{id}`. The app can't refresh one entry after a conflict or a live event, and the offline conflict resolver has no server row to compare against for maintenance.
- **Needed:** `GET /v1/maintenance/{id}` returning `MaintenanceEntryWithDetails` (incl. `itemName`), group-scoped like `Update`.

### Task MT6 — Deleting a missing entry answers 500 — ✅ DONE (backend)
- `repo_maintenance_entry.go` `Delete` returns `errors.New("ent: maintenance entry not found")`, which isn't an ent `NotFoundError`, so the error middleware (`mid/errors.go`) doesn't map it to 404. Deleting an entry another device already removed shows a generic server error.
- **Needed:** return a real not-found error (e.g. `&ent.NotFoundError{}` or the repo's not-found sentinel) so it maps to 404. The app would then treat it as already deleted.

### Task MT7 — `cost` is a JSON string both ways (docs) — ✅ DONE (backend)
- `MaintenanceEntry*.Cost` is `float64` with `json:"cost,string"`: requests must send `"12.5"` (a bare number is rejected with "invalid use of ,string struct tag") and responses return a string. The OpenAPI spec types it as a number.
- **App side:** sends a string, parses either. **Needed:** accept both, or at least document it as a string.

## Payments module gaps (from the app's payments audit, 2026-10-12)

Covers `lib/features/payments/` (paywall, self-host purchase wizard, `SubscriptionGuard`, tier badge). Backend: `backend/app/api/handlers/v1/v1_ctrl_user_subscription.go`, `backend/app/api/routes.go`, `backend/app/api/subscription_paths.go`, `backend/internal/core/services/contexts.go`. **None of this is live yet:** the app ships with `Env.paymentsEnabled = false` (every user is treated as fully unlocked and these endpoints are never called). PAY1–PAY3 block turning payments on.

### Task PAY1 — `GET /v1/subscription/status` does not exist — ✅ DONE (backend)
- The app reads its tier from `GET /api/v1/subscription/status` and expects `{"tier": "free"|"premium"|"selfHost", "isActive": bool, "expiresAt": string|null}`. That route doesn't exist. The app treats the 404 as "free tier", so every paying user would be shown as Free.
- The closest route is `GET /v1/users/self/subscription` → `services.SubscriptionContext` (`tierId`, `tierSlug`, `status`, `allowedModules`, `expiresAt`, …). It returns **404 when the user has no subscription**, and it uses admin-defined tiers that the app has no fixed names for.
- **Needed (pick one):** (a) add `GET /v1/subscription/status` with the shape above, mapping admin tiers to `free` / `premium` / `selfHost` (for example by a `tierSlug` convention or an `appTier` field on the tier); or (b) agree on fixed `tierSlug` values (`free`, `premium`, `selfhost`) so the app can read `users/self/subscription`, and return a Free context instead of a 404 when there's no subscription.

### Task PAY2 — Checkout request shape mismatch — ✅ DONE (backend)
- The app sends `POST /v1/subscription/checkout {"tier": "premium"|"selfhost"}`. The handler decodes `{"tierId": uuid, "successUrl", "cancelUrl"}`, so `tierId` is the zero UUID, and the tier lookup returns **404**. Desktop checkout can never open.
- **Needed:** accept a tier slug (`{"tier": "premium"}`) and resolve it server-side, or publish the tier IDs the app should send (`GET /v1/subscription/tiers` works, but the app has no way to tell which tier is "premium"; same mapping question as PAY1). The app would send `successUrl = cancelUrl = hoomi://subscription/confirm`, a deep link it already handles.

### Task PAY3 — No store-receipt verification (App Store / Play) — ✅ DONE (backend, 2026-10-13 follow-up)
- On Android/iOS the app buys `com.swovo.hoomi.premium` and `com.swovo.hoomi.selfhost.onetime` with `in_app_purchase`. Afterwards it only re-reads the subscription status. No backend route accepts the store receipt (`PurchaseDetails.verificationData.serverVerificationData`). The server therefore never learns about a store purchase, so the status re-read can't show the new tier.
- **Needed:** `POST /v1/subscription/store-receipt {"platform": "ios"|"android", "productId", "receipt"}`. It should verify the receipt with Apple or Google, assign the tier, be idempotent per transaction ID, and return the new status (the PAY1 shape). Ideally also add server notifications (App Store Server Notifications v2 / Play RTDN) for renewals and refunds. Add the route to `subscriptionExemptSuffixes` and `isSuspensionWriteAllowed`, like `/subscription/checkout`.

### Task PAY4 — Self-host wizard health probe (info, no change required) — ✅ ALREADY DONE (backend)
- The app now checks a self-host server with `GET {url}/api/v1/status` (unauthenticated, must return 2xx) instead of `GET {url}`. A plain website at that address no longer passes. Please keep `/api/v1/status` unauthenticated and outside the subscription gate.

## 3D printing module gaps (from the app's printing audit, 2026-10-13)

Covers `lib/features/printing/`. Backend: `modules/printing/backend/repo/*.go`, `modules/printing/backend/handlers/v1_ctrl_printing.go`, `modules/printing/frontend/pages/printing/scan.vue`. App-side workarounds are already in place for PRT3, PRT5, PRT6 and PRT7; PRT1 and PRT2 block real user flows.

### Task PRT1 — `PATCH /spools/{id}/adjust-weight` rejects `weightUsed: 0` — ✅ DONE (backend)
- `repo/repo_spool.go:155` `WeightAdjustment.WeightUsed` is `validate:"required,gte=0"`. `required` fails on the zero value, so restoring a spool to full (used = 0 g) returns 422.
- **Needed:** drop `required` (keep `gte=0`), or make the field a pointer.

### Task PRT2 — Print jobs can't be logged with 0 g, and can't be corrected later — ✅ DONE (backend)
- `repo/repo_print_job.go:30` `PrintJobCreate.WeightUsed` has the same `required,gte=0` problem, so a failed/cancelled 0 g job can't be recorded.
- `PrintJobUpdate` has no `weightUsed` or `printerId`, so a job's weight or printer can't be fixed after creation. The app now shows both as read-only when editing a job.
- **Needed:** drop `required` on create; accept `weightUsed`/`printerId` on update and adjust the spool's used weight by the difference when the job is completed.

### Task PRT3 — Spool update clears the location when `locationId` is omitted — ✅ DONE (backend)
- `repo/repo_spool.go:560-565`: `if data.LocationID != nil { Set } else { ClearLocationID() }`. Every other field in the same update leaves omitted keys alone, so a partial update (archive toggle) silently removed the spool's location.
- **App now:** always resends the current `locationId` unless the user cleared it.
- **Needed:** only touch the location when the key is present (e.g. a `clearLocation` flag or `json.RawMessage` presence check).

### Task PRT4 — Label QR URL doesn't match the web scanner — ✅ DONE (backend)
- Labels encode `{base}/printing/{id}` (`handlers/v1_ctrl_printing.go:1758`), but the web scanner (`frontend/pages/printing/scan.vue:27-33`) only accepts `/printing/spools/{uuid}`, so the web app can't scan its own labels. The mobile app's parser accepts both forms; app-generated labels use `/printing/spools/{id}`.
- **Needed:** pick one form; easiest is to accept `/printing/{uuid}` in `scan.vue` too.

### Task PRT5 — Catalog import name clash returns 422, not 409 — ✅ DONE (backend)
- `handlers/v1_ctrl_printing.go:1619` returns `StatusUnprocessableEntity` for `FilamentNameConflictError`; the docs and bulk endpoints treat it as a conflict. The app now maps both 409 and a 422 carrying the conflict body.
- **Needed:** return 409 consistently.

### Task PRT6 — Filament / manufacturer PUT wipes omitted optional fields — ✅ DONE (backend)
- `repo/repo_filament.go` (~663-790) and `repo/repo_manufacturer.go` (~185-201) clear `extraFields`, empty-spool weight, external ID and other optional columns when the key is omitted. The app now resends stored values, but any other client wipes them.
- `repo/repo_spool.go:569-576`: clearing spool extra fields needs a "pointer to nil map", which JSON can't produce (`null` → nil pointer → untouched). The app sends `{}`.
- **Needed:** document full-replace semantics, or treat omitted keys as "don't touch" like spools do.

### Task PRT7 — Bulk item `set_location` silently succeeds for unknown IDs — ✅ DONE (backend)
- `backend/app/api/handlers/v1/v1_ctrl_items.go:513`: `set_location` returns success with `updated: 0` when none of the IDs exist. The printing kanban used to send spool IDs there, so moves "succeeded" and snapped back on reload (fixed app-side: kanban now updates the spool).
- **Needed:** return 404/422, or a requested-vs-updated mismatch, when IDs don't match.

### Task PRT8 — Validation gaps (extra fields, printers) — ✅ DONE (backend)
- `repo/repo_extra_field_defs.go:44,54`: `fieldType` only checked for presence (needs `oneof=text number select multiselect date boolean`); select/multiselect allowed with empty `choices`; `defaultValue` not checked against the type. The app validates all three client-side.
- `repo/repo_printer.go:29` `PrinterCreate` has no `enabled`, so a printer can't be created unmonitored. The app hides the toggle on create. Optional.

### Task PRT9 — Error texts leak raw internals (low) — ✅ DONE (backend)
- Manufacturer delete conflict is detected by `strings.Contains(err.Error(), "cannot delete manufacturer")` (`v1_ctrl_printing.go` ~1897); bulk catalog import puts raw validator text in `errors[].error` (~1347).
- **Needed:** stable error codes (e.g. `manufacturer_has_filaments`) so the app can show localized messages.

## Reports module gaps (from the app's reports audit, 2026-10-13)

Covers `lib/features/reports/`. Backend: `backend/app/api/handlers/v1/v1_ctrl_reporting.go`, `backend/internal/core/services/service_insurance.go`, `backend/internal/core/services/reporting/bill_of_materials.go`, `backend/internal/data/repo/repo_items.go`. The app works around nothing here; these are output-quality gaps users will see in the exported files.

### Task RPT1 — Insurance PDF hard-codes `$` and ignores the group currency — ✅ DONE (backend)
- `service_insurance.go:123,190,249,274` format every amount as `$%.2f`. A EUR/SAR household gets dollar signs on the report it sends to its insurer.
- **Needed:** use the group's currency (the same one the app shows) and a locale-aware number format.

### Task RPT2 — Insurance PDF is English-only, with a server-local date — ✅ DONE (backend, 2026-10-19)

- **2026-10-19:** `?lang=ar` (or `Accept-Language: ar…`) renders an Arabic, right-to-left PDF (embedded DejaVu Sans subset, Arabic shaping + bidi in-house, Arabic month names, group time zone). EN/DE now use the same embedded font, so non-Latin item names render in every language.
- Title, headings and "Generated: " + `time.Now().Format("January 2, 2006")` (`service_insurance.go:100-107`) are fixed English in the server's time zone. The app's UI is EN/DE/AR.
- **Needed:** accept a `lang` query param (or `Accept-Language`; the app does not send it yet) for headings and the date. Arabic needs an Arabic-capable font in maroto.

### Task RPT3 — Filtered report shows unfiltered tag/location totals — ✅ DONE (backend)
- `service_insurance.go:75,81` call `StatsTagsByPurchasePrice` / `StatsLocationsByPurchasePrice` for the whole group, so a report filtered to "Kitchen" lists every location's value in its summary tables while the item list and total are filtered.
- **Needed:** compute the per-tag/per-location totals from the filtered `items` slice.

### Task RPT4 — Location filter skips child locations — ✅ DONE (backend)
- `repo_items.go:574-579` matches `item.HasLocationWith(location.ID(l))` only. Filtering by "House" excludes items stored in "House / Kitchen". Users expect a location filter to include sub-locations.
- **Needed:** expand the given IDs to their descendants before querying (an `includeChildren` flag is fine). Locations and tags are each OR'd, then AND'd together; the app copy doesn't promise anything more.

### Task RPT5 — Insurance totals use purchase price, not insured value — ✅ DONE (backend)
- `service_insurance.go:72` sums `PurchasePrice * Quantity`. Items have `insuranceValue`; for an insurance report that's the more relevant figure when set.
- **Needed (product decision):** prefer `insuranceValue` when present (or add a column for it).

### Task RPT6 — Bill of Materials CSV lacks location, asset ID and currency (low) — ✅ DONE (backend)
- `reporting/bill_of_materials.go` exports date, name, description, manufacturer, serial, model, quantity, price, total. No location, asset ID or currency column, so the CSV can't be matched back to physical items. (The app's card text used to promise "locations"; it now describes the real columns.)
- **Needed:** add `Asset ID`, `Location` and `Currency` columns.

## Supplies module gaps (from the app's supplies audit, 2026-10-13)

Covers `lib/features/supplies/`. Backend: `modules/pantry/backend/handlers/v1_ctrl_supplies*.go`, `modules/pantry/backend/repo/repo_supplies_*.go`, `modules/pantry/backend/app/api/routes_pantry.go`. App-side fixes already shipped for contract drift: prices are now converted cents ⇄ currency units, quantities go out as ints, restock/consume send `{"quantity"}` only (the strict decoder rejects the old `notes` key, so **every restock from the app was refused**), item PUT sends the stored `barcode` back, batches carry `expiryDate`, search uses `search` (not `name`+`search`, which were ANDed).

### Task SUP1 — Category writes do not publish `supplies.mutation` — ✅ DONE (backend)
- `routes_pantry.go:56-60` mount POST/PUT/DELETE `/supplies/categories*` without the `supplies(...)` wrapper. Renaming or deleting a category changes every item's category label, but other devices never hear about it.
- **App workaround:** the app reloads its own supplies screens after its own category writes (`suppliesDataRevisionProvider`). **Needed:** wrap the three category mutation routes with `WithMutationEvent(..., TopicSuppliesMutation)`.

### Task SUP2 — Duplicate category name returns 500 — ✅ DONE (backend)
- `supplies_categories` has a unique index on `(name, group)` (`schema/supplies_category.go:36`), but `HandleSuppliesCategoryCreate/Update` do not map `ent.IsConstraintError` (items do, → 409).
- **App workaround:** the category form rejects an existing name (case-insensitive) before sending. **Needed:** return 409 with a clear message, same as items. The app already shows a specific message for 409 on items.

### Task SUP3 — Duplicate batch number per item returns 500 — ✅ DONE (backend)
- `schema/supplies_item_batch.go:54` makes `(supplies_item, batch_number)` unique; batch create/update surface the constraint error as a generic 500, so the user only sees "something went wrong".
- **Needed:** map it to 409 ("a batch with this number already exists for this item").

### Task SUP4 — Batch PUT cannot clear fields; omitted price becomes 0 — ✅ DONE (backend)
- `SuppliesItemBatchUpdate` uses `SetNillable*(nullableString(...))`: an empty `expiryDate`, `purchaseDate`, `batchNumber`, `lotNumber`, `manufacturer` or `notes` means "unchanged", so a value can never be removed. `Price int64` is not a pointer, so a client that omits it sets the price to 0.
- **App workaround:** the batch sheet hides "clear date" while editing; the app always sends the price it shows. **Needed:** pointer fields (nil = unchanged, "" = clear), same as `SuppliesItemUpdate.Quantity/ExpiryDate/Price`.

### Task SUP5 — No server-side sort for `GET /supplies/items` — ✅ DONE (backend)
- `repo_supplies_items.go` always orders by name. The app offers sort by quantity, expiry, price, category and location, which can only reorder the pages already loaded, so with more than one page (25 rows) the order is wrong.
- **Needed:** `sort` (`name|quantity|expiry|price|category|location`) and `order` (`asc|desc`) query params. Quantity/expiry/price are aggregates of active batches; a SQL subquery or sorted view is needed.

### Task SUP6 — Item `price` depends on edge order — ✅ DONE (backend)
- `mapSuppliesItemOut` takes `item.Edges.Batches[len-1].Price` and the `ConsumedAt` of the last batch, documented as "most recently created batch", but `WithBatches()` is loaded without an order. On Postgres the "last" batch is arbitrary, so the item price can jump between reloads. `Restock` explicitly orders by `created_at` and inherits that price, so the two can disagree.
- **Needed:** `WithBatches(func(q) { q.Order(ent.Asc(suppliesitembatch.FieldCreatedAt)) })` everywhere items are loaded.

### Task SUP7 — Stats and the low-stock filter disagree on empty items (low) — ✅ DONE (backend)
- `GetStats` counts only items with an active batch (`HasBatchesWith(ConsumedAtIsNil)`) for both `totalItems` and `lowStockCount`. The list filter `lowStock=true` sums active batches with `COALESCE(..., 0)`, so an item that is completely used up (or created without stock) appears in the low-stock list but is missing from both stat counters.
- The app no longer shows `/supplies/stats` (its strip was never mounted and was removed), so nothing is visible today. **Needed before using stats:** count out-of-stock items as low stock when `lowStockThreshold > 0`, and include them in `totalItems`.

### Task SUP8 — Item PUT can create a batch without a group (low) — ✅ DONE (backend)
- `applyOptionalFieldsToActiveBatch` (`repo_supplies_items.go`) creates a batch when the item has no active batch, but without `SetGroupID(gid)` (Restock and Create both set it). Only reachable when a client sends `quantity`/`expiryDate`/`price` on the item PUT; the app does not.
- **Needed:** set the group on that batch.

### Task SUP9 — `supplies.stock.low` only fires on consume (low) — ✅ DONE (backend)
- The notification is published by the consume handler only. Editing a batch down, deleting a batch, or lowering stock through the item PUT never notifies, even when stock drops below the threshold.
- **Needed:** evaluate the threshold after every stock-reducing write (batch update/delete, item PUT with quantity).

## Tags module gaps (from the app's tags audit, 2026-10-13)

Covers `lib/features/tags/`. Backend: `backend/app/api/handlers/v1/v1_ctrl_tags.go`, `backend/internal/data/repo/repo_labels.go` (`TagRepository`), routes `backend/app/api/routes.go:306-310` (`tags:view|create|edit|delete`). App-side fixes already shipped: the Drift tag cache is now network-first (the cache-first list never refreshed, so new, renamed and deleted tags did not show up), the editor validates name 1–255 / description ≤ 1000 like `repo.TagCreate`, and create/edit/delete controls are hidden without the matching permission.

### Task TG1 — `PUT /tags/{id}` returns another collection's tag (cross-tenant read) — ✅ DONE (backend)
- `UpdateByGroup` runs `Update().Where(tag.ID(id), tag.HasGroupWith(gid))`, ignores the affected-row count, then returns `r.GetOne(ctx, data.ID)`, which is **not** group-scoped. A user with `tags:edit` in collection A who sends `PUT /tags/<id of a tag in collection B>` gets 200 with B's tag name, description, colour and item count (nothing is written, but the data leaks). It also publishes a `tag.mutation` for A.
- **Needed:** return 404 when the update matched 0 rows, and read back with `GetOneByGroup(ctx, gid, id)`. Add a test for the cross-group case.

### Task TG2 — `DELETE /tags/{id}` answers 204 for unknown or foreign ids (low) — ✅ DONE (backend)
- `DeleteByGroup` ignores the deleted-row count, so a stale or foreign id returns 204 and still publishes `tag.mutation`. The app then reports "Tag deleted" although nothing happened (for example, the tag was already deleted on another device).
- **Needed:** 404 when 0 rows were deleted; publish only when something was deleted.

### Task TG3 — Tag `itemCount` counts trashed and archived items — ✅ DONE (backend)
- `TagRepository.Query` counts rows in the `tag_items` join table, and `GetOne` uses `len(tag.Edges.Items)`. Neither excludes items with `deleted_at` set (trash) or `archived = true`. `GET /items?tags=<id>` excludes both, so the Tags list can say "3 items" while the tag's page lists two.
- **App workaround:** the tag detail header shows the paged total from `GET /items?tags=`; the list still shows `itemCount`. **Needed:** count only `deleted_at IS NULL AND archived = false` items (or return both counts) in the list and detail responses.

### Task TG4 — Duplicate tag names are allowed — ✅ DONE (backend)
- There is no unique index on `(group, lower(name))`. Two "Kitchen" tags can exist in one collection, and the item filter can't tell them apart.
- **Needed:** a case-insensitive unique constraint per group, returned as 409 with a clear message (the app shows its generic "Couldn't save the tag" for any other status today; a 409 message would be shown once the contract exists).

### Task TG5 — `color` is not validated (low) — ✅ DONE (backend)
- `TagCreate/TagUpdate.Color` accept any string up to 255 characters. The app writes `#RRGGBB` and draws a neutral outlined dot for anything else, but the web client and other API users can store values that no client renders.
- **Needed:** `validate:"omitempty,hexcolor"` (or a `^#[0-9A-Fa-f]{6}$` check) on create and update.

### Task TG6 — Tag list has no paging (low) — ✅ DONE (backend)
- `GET /tags` supports `q` and `limit` but no `page`/offset, so a client can only load everything or the first N. The app loads everything and filters on the device, which is fine for hundreds of tags.
- **Needed only if collections grow to thousands of tags:** `page`/`pageSize` with a `total`.

## Item templates module gaps (from the app's templates audit, 2026-10-13)

Covers `lib/features/templates/`. Backend: `backend/app/api/handlers/v1/v1_ctrl_item_templates.go`, `backend/internal/data/repo/repo_item_templates.go`, `ItemsRepository.CreateFromTemplate` in `repo_items.go`, routes `backend/app/api/routes.go:368-374` (gated by `items:view|create|edit|delete`). App-side fixes already shipped: create-item now sends the required `name` + `locationId` (before, every call failed body validation), edit sends the whole template because `PUT` replaces every column (editing the name used to wipe defaults, location, tags and custom fields), the Drift cache is network-first, and controls are hidden without the matching item permission.

### Task TPL1 — `PUT /templates/{id}` accepts another collection's location (cross-tenant) — ✅ DONE (backend)
- `Create` checks that `defaultLocationId` belongs to the caller's group; `Update` calls `SetLocationID(data.DefaultLocationID)` without that check. A user with `items:edit` can point a template at a location in another collection; `GetOne` (`WithLocation()`) then returns that location's id **and name**, and `create-item` later files the new item under it (see TPL2).
- **Needed:** the same group check as `Create` in `Update` (404/422 when it fails). Add a cross-group test.

### Task TPL2 — `POST /templates/{id}/create-item` does not scope `locationId` / `tagIds` (cross-tenant) — ✅ DONE (backend)
- `CreateFromTemplate` calls `SetLocationID(data.LocationID)` and `AddTagIDs(data.TagIDs...)` with ids straight from the body. Nothing checks they belong to `gid`, so an item can be created inside a foreign location or linked to foreign tags (and then shows up when that collection lists the location's items).
- **Needed:** verify location and every tag id against `gid` inside the transaction; 422 on mismatch. Also `quantity` is not validated (negative values are stored) — add `min=0`/`min=1`.

### Task TPL3 — `defaultTagIds` are stored unchecked (low) — ✅ DONE (backend)
- `Create`/`Update` store `defaultTagIds` as JSON without checking the group. Reads filter by group (so nothing leaks), but foreign or deleted ids silently disappear from `defaultTags`, and the app's PUT then drops them.
- **Needed:** validate on write, or document that stale ids are dropped.

### Task TPL4 — Wrong status codes for bad input (low) — ✅ DONE (backend)
- `Create` with a location outside the group returns `errors.New("location not found in this group")` → 500. An unknown field `type` fails the ent enum validator → 500. The app can only show "Could not create template".
- **Needed:** 422 with a field error for both.

### Task TPL5 — No duplicate endpoint; copy is two calls (low) — ✅ DONE (backend)
- The app (like the web client) duplicates with `GET /templates/{id}` + `POST /templates`. Not atomic, and the copy does not keep `defaultTagIds` that the GET dropped (TPL3).
- **Optional:** `POST /templates/{id}/duplicate` with an optional `name`.

### Task TPL6 — Template changes are announced as `item.mutation` (low) — ✅ DONE (backend)
- `publishMutationEvent` sends `EventItemMutation`, so there is no template-specific WebSocket topic. The app refetches the template list (and an open template) on every `item.mutation`, which also fires for every item edit.
- **Optional:** a `template.mutation` topic so clients refetch only when templates change.

### Task TPL7 — No usage count on templates (feature) — ✅ DONE (backend, 2026-10-19)

- **2026-10-19:** items created via `POST /templates/{id}/create-item` store `templateId` (on `ItemOut`, null otherwise; cleared if the template is deleted). `usageCount` (live, non-trashed items) on `ItemTemplateSummary` and `ItemTemplateOut`. Web template card shows it.
- `ItemTemplateSummary`/`ItemTemplateOut` carry no count of items created from a template; items keep no `templateId`. The old app showed an "Items created" row that was always 0 — removed.
- **Optional:** store `templateId` on items created from a template and return a count, if usage stats are wanted.

### Contract notes (no change needed)
- `PUT /templates/{id}` is a full replace: an absent `defaultLocationId` clears the location, an absent/empty `defaultTagIds` clears tags, and fields missing from `fields` are deleted. The `default*` strings use `SetNillable…`, so `null` **keeps** the old value; the app always sends strings ("" to clear).
- `create-item` ignores the template's `defaultName`/`defaultDescription`: `name` and `description` come only from the body. The app prefills them from the template.

## Wardrobe module gaps (from the app's wardrobe audit, 2026-10-13)

Covers `lib/features/wardrobe/`. Backend: `Hoomi-Test/hoomi/modules/wardrobe/backend/` (handlers `handlers/wardrobe_*.go`, routes `backend/app/api/routes_wardrobe.go`), services under `backend/internal/core/modules/wardrobe/service/` (identical copy under `modules/wardrobe/service/`); ent under `backend/internal/data/ent/`. Paths below are relative to those folders. App-side workarounds already shipped are noted per task. Security / tenant-scoping items first: **WR35** (wishlist fulfil across collections), **WR29** (`ReturnLent` not group-scoped), **WR52** (members see live share tokens), **WR21** (private photos readable by any member), **WR13** (dedup writes check global `IsOwner`). Each task keeps its audit id in brackets; cross-references inside a task use those audit ids.

### Area A — Home, item list, Today, care search

#### Task WR1 — `GET /wardrobe/items` is unordered, unpaginated and N+1 on long-tail fields — ✅ DONE (backend)  _(audit id WA1)_
- Problem: the list has no `ORDER BY`, so the order changes between loads (Postgres returns rows in arbitrary order). Each row also runs its own long-tail query, so a 400-item wardrobe costs 400+ queries per list load. The DTO has no `created_at`/`updated_at`, so the client cannot offer "recently added" or detect stale rows.
- Evidence: `modules/wardrobe/service/itemsvc/service.go:639-680` (`ListItems`: `s.db.Item.Query()...All(ctx)` with no `Order`, then `loadLongTail(ctx, s.db, row.ID)` inside the loop); DTO `service.go:175-183` (no timestamps).
- Needed: order by `item.name` (then id); batch-load long-tail fields with one `ItemIDIn` query; add `created_at`/`updated_at` to `WardrobeItem`; optionally cursor paging like `/search`. The app now sorts client-side (name A–Z / Z–A / type) as a workaround.

#### Task WR2 — Wardrobe writes publish no WebSocket events — ✅ DONE (backend)  _(audit id WA2)_
- Problem: nothing in the wardrobe module calls the event bus, so another member's create/edit/delete/wear/move never reaches open clients. Lists stay stale until pull-to-refresh. The only event the app can react to is the host `item.mutation`, which fires for host Items API edits only.
- Evidence: `grep -rn "Publish(" modules/wardrobe/backend` → no matches; host publishes only from `backend/internal/data/repo/repo_items.go:418` and `repo_item_templates.go:225`.
- Needed: publish `item.mutation` (`eventbus.GroupMutationEvent{GID}`), or a dedicated `wardrobe.mutation` topic, from item create/update/soft-delete, bulk apply/undo, wear log, location move and status change. The app already reloads the item list (debounced) on `item.mutation`.

#### Task WR3 — `GET /wear/today` returns every item, with no "worn today" signal — ✅ DONE (backend)  _(audit id WA3)_
- Problem: the route is the daily check-off list (all active items, most-worn first). It has no per-row flag for today's wears. Both the app's home overview and the dashboard card used its length as "worn today", so they showed the total item count. The app now derives "worn today" from `last_worn` being on the viewer's local day. That is approximate: the server's day is UTC, and `last_worn` can regress (WA4).
- Evidence: `modules/wardrobe/service/wearsvc/service.go:325-357` (`ListToday` lists all profiles), `TodayItem` struct `:360-366` (no today flag); handler `handlers/wardrobe_wear.go:95-107`.
- Needed: add `worn_today_count` (or `worn_today: bool`) per row, computed for a client-supplied timezone (`?tz=Europe/Berlin`). Or add `GET /wear/today/summary` → `{items_total, worn_today}`.

#### Task WR4 — Logging a back-dated wear moves `last_worn` backwards — ✅ DONE (backend)  _(audit id WA4)_
- Problem: `LogWear` sets `last_worn = input.WornOn` unconditionally. Logging yesterday's outfit after today's wear makes the item look last worn yesterday. Cost-per-wear and "unused for 30 days" reports then go wrong.
- Evidence: `modules/wardrobe/service/wearsvc/service.go:204-207` (`SetLastWorn(input.WornOn)`).
- Needed: only set `last_worn` when `input.WornOn` is after the stored value (or recompute it as `MAX(worn_on)` in the same transaction).

#### Task WR5 — `GET /locations/unknown` returns profile ids, so the client fetches every item's location — ✅ DONE (backend)  _(audit id WA5)_
- Problem: the response is `{"profile_ids": [...]}`. Profile ids are not used anywhere else in the API. To show the queue, the client calls `GET /items/{id}/location` for each item until it has matched every profile id. That is up to N requests, which the app now caps at 8 at a time and stops early.
- Evidence: `handlers/wardrobe_locations.go:154-164` (`ListUnknown` → `profile_ids`).
- Needed: return card-ready rows `{item_id, name, wardrobe_type}`, or at least `item_ids`.

#### Task WR6 — Search paging breaks when a sort is requested — ✅ DONE (backend)  _(audit id WA6)_
- Problem: the cursor is always "item_id greater than the last id", even when results are sorted by `name` or `created_at`. With a sort, page 2 skips or repeats rows. The default order is `item_id`, a random UUID order, so unsorted results look random. `score` is always 0.
- Evidence: `modules/wardrobe/service/searchsvc/service.go:246-271` (sort switch + `sql.FieldGT(FieldItemID, cur.LastID)`), `:284-290` (`Score: 0`), cursor payload `:127-130` (id only).
- Needed: keyset paging on the sort key (`(name, item_id)` / `(created_at, item_id)`) with the key in the cursor; default to name order. The app does not send `sort` today because of this.

#### Task WR7 — Search filters on non-indexed keys are silently ignored — ✅ DONE (backend)  _(audit id WA7)_
- Problem: `fieldkey.Valid` accepts about 35 keys, but only 5 have a column. Any other filter (for example `season`, `color`, `occasion`) is skipped with `continue`, so the search returns everything and the user sees wrong results. The doc comment says these keys fall back to full-text, which is not implemented.
- Evidence: `modules/wardrobe/service/searchsvc/service.go:155-161` (`indexedColumns`), `:220-227` (`if col == "" { continue }`).
- Needed: return 400 for filter keys that cannot be applied, or implement the fallback. Saved views created by the web app with such keys currently match all items.

#### Task WR8 — Saved-view and search errors still all surface as HTTP 500 — ✅ DONE (backend)  _(audit id WA8)_
- Problem: the handlers return a module-local `httpErr` (and raw errors) that the host error middleware does not recognise. A 409 pin limit (max 4 pinned), a 404 or a 400 all become `500 Unknown Error`. The app can only show "Couldn't change the pin. You can pin up to 4 views." as a guess.
- Evidence: `handlers/wardrobe_bulk.go:30-41` (`httpErr` has no status accessor the middleware knows), `handlers/wardrobe_search.go:78,96,105,108,126,130` (`newHTTPError(...)`) and `:40,44,57,68,73,80,91,100,110,121,132,145,152,155` (`return err`); pin limit `modules/wardrobe/service/viewsvc/service.go:24,124`.
- Needed: return `validate.NewRequestError(err, status)` (or make `httpErr` implement the middleware's status interface) so 400/404/409 reach the client.

#### Task WR9 — Saved views are scoped per user, not per collection — ✅ DONE (backend)  _(audit id WA9)_
- Problem: every saved-view query filters only by `user_id`. Views created in collection A appear in collection B, and applying one runs its filter against the other collection's items.
- Evidence: `modules/wardrobe/service/viewsvc/service.go:89,119,155,176,202,226,236,250,260,278` (`savedview.UserIDEQ(uid)` with no `GroupIDEQ`).
- Needed: also filter by `GroupIDEQ(gid)` from the request context (the row already stores `group_id`).

### Area B — Item detail, item form, photos, dedup, resale

#### Task WR10 — Dedup compare returns untagged PascalCase JSON — ✅ DONE (backend)  _(audit id B-H1)_
- Problem: `dedupsvc.Match` and `dedupsvc.Evidence` have no `json:` tags, so `POST /wardrobe/dedup/compare` returns `{"SignalKind","CandidateID","CandidateName","Evidence":[{"Key","Canonical","OnSource","OnMatch"}],"IsDismissed","DismissedAt","DetectedAt"}` — not the snake_case every other wardrobe route uses (and the frozen dedup.md contract implies).
- Evidence: `service/dedupsvc/match.go:72-90` (struct definitions without tags); `handlers/wardrobe_dedup.go:65` `server.JSON(w, 200, matches)`.
- Needed: add `json:"signal_kind"`, `candidate_id`, `candidate_name`, `evidence`, `is_dismissed`, `dismissed_at,omitempty`, `detected_at` (and `key`, `canonical`, `on_source`, `on_match` on Evidence). The app now normalizes both shapes (`snakeCaseDedupJson`), so the fix is non-breaking for the client.

#### Task WR11 — Dedup: product-code matching can never hit — ✅ DONE (backend)  _(audit id B-H2)_
- Problem: `FindExact` builds `skuByItem` but never fills it, so a `product_code` key never produces a match; only URL and barcode work.
- Evidence: `service/dedupsvc/match.go:163-196` (`skuByItem := make(...)` then only `eanByItem` is populated from `profRows`).
- Needed: populate `skuByItem` from the profile's SKU column (the import apply path persists `sku`), or drop `product_code` from the request contract.

#### Task WR12 — Dedup: compare does not use the item's own identity keys — ✅ DONE (backend)  _(audit id B-H3)_
- Problem: `POST /dedup/compare` takes `item_id` but only matches on the keys in the body; it never reads the source item's stored EAN/SKU/import URL. A "check this item for duplicates" button therefore always returns `[]` unless the user re-types a key (the app now asks for one).
- Evidence: `handlers/wardrobe_dedup.go:45-66`; `service/dedupsvc/match.go:101-111` (empty keys → `[]Match{}`).
- Needed: when the body keys are empty, default them from the source item's profile (`ean`, `sku`) and latest `ImportSource` URL.

#### Task WR13 — Dedup writes check the legacy global `IsOwner`, not the group role — ✅ DONE (backend)  _(audit id B-H4)_
- Problem: dismiss / flag toggle / precision log pass `auth.User.IsOwner` (the account-level flag) into the service after `requireWardrobeOwner` already checked the active-group role. A group owner who isn't the account owner gets 403 on all three.
- Evidence: `handlers/wardrobe_dedup.go:99, 144, 185` (`ownerService(h.service, auth.User != nil && auth.User.IsOwner)`); `service/dedupsvc/dismiss.go:34`, `flag.go:105, 146`.
- Needed: pass the group-role result (same source as `requireWardrobeOwner`, auth.go:24-38) or drop the second check.

#### Task WR14 — Item PUT cannot clear a purchase amount or date, and the host mirror diverges — ✅ DONE (backend)  _(audit id B-H5)_
- Problem: on update, `price_minor`, `discount_minor`, `tax_minor`, `shipping_minor`, `refund_minor`, `purchase_date`, `return_deadline`, `warranty_expires` use `SetNillable*`, so sending `null` keeps the old value — a user can change these but never remove them. In the same request the host `Item` mirror is cleared (`SetPurchasePrice(0)`, `ClearPurchaseTime()`, `ClearWarrantyExpires()`), so the host item and the wardrobe purchase row disagree after any edit that omits them.
- Evidence: `service/itemsvc/service.go:810-826` (SetNillable on the wardrobe purchase) vs `:828-850` (host mirror cleared on nil).
- Needed: treat an explicit `null` as "clear" (use `Clear*` when the key is present and null — needs a presence-aware request DTO), or make the host mirror also keep the old value. The app shows a note in the form ("Amounts and dates can't be removed once saved").

#### Task WR15 — Item PUT overwrites purchase strings / return status with zero values — ✅ DONE (backend)  _(audit id B-H6)_
- Problem: `store`, `payment_method`, `order_number`, `currency` and `return_status` are unconditionally `Set` from the body, so any client that sends a partial `purchase` object wipes them (`currency` silently becomes `EUR`, `return_status` becomes `none`). The app now always round-trips them, but other clients (web, import) can lose data.
- Evidence: `service/itemsvc/service.go:812-816`; defaults applied in `validatePurchase` `:318-334`.
- Needed: document as full-replace in the API contract, or switch to presence-aware patch semantics. Also wire `ClearPurchase` (`:710`, never set by `handlers/wardrobe_items.go:202-209`).

#### Task WR16 — GET /wardrobe/items/{id} on a soft-deleted item still 500s — ✅ DONE (backend)  _(audit id B-H7)_
- Problem: still present — the handler only maps `ent.IsNotFound`, not `itemsvc.ErrDeleted`.
- Evidence: `handlers/wardrobe_items.go:144-160` vs `Delete()` `:238-240` which handles `ErrDeleted`.
- Needed: `if errors.Is(err, itemsvc.ErrDeleted) { return 404 }`.

#### Task WR17 — Item create/update field errors are a JSON array encoded as a string — ✅ DONE (backend)  _(audit id B-H8)_
- Problem: still present — `validate.NewRequestError(FieldErrors, 422)` double-wraps, so the client receives `{"error":"[{\"field\":...}]"}` instead of `{"fields":{...}}`.
- Evidence: `handlers/wardrobe_items.go:178, 214`.
- Needed: return the `FieldErrors` unwrapped (or give `RequestError` an `Unwrap()`). The app parses the string form today.

#### Task WR18 — Resale: a second POST creates a duplicate listing and breaks the item's resale endpoints — ✅ DONE (backend)  _(audit id B-H9)_
- Problem: `CreateListing` never checks for an existing listing and there is no unique index on `(group_id, item_id)`. Every other resale read/write loads the listing with `.Only(ctx)`, which fails with "not singular" once two rows exist — GET/PUT/sold/reduce/export for that item then fail permanently (422).
- Evidence: `service/resalesvc/service.go:109-187` (no existence check), `:201, 262, 297, 352, 446, 505, 546, 576` (`.Only(ctx)`); `modules/wardrobe/backend/schema/wardrobe_resale_listing.go` (no `Indexes()`).
- Needed: unique index on `(group_id, item_id)` and a 409 on create when a listing exists (or "re-open" the existing delisted listing). The app disables the create button while submitting.

#### Task WR19 — Resale: a draft or delisted listing can never become "listed" — ✅ DONE (backend)  _(audit id B-H10)_
- Problem: status is only chosen at create time (`listed` if a platform is sent, else `draft`); `UpdateListing` never changes status, and there is no relist route. Setting a platform on a draft later, or relisting after delist, is impossible.
- Evidence: `service/resalesvc/service.go:139-142` (status at create), `:189-246` (UpdateListing never touches status), `:252-277` (Delist is one-way).
- Needed: move draft→listed when a platform is set (or an explicit `POST .../resale/list`), and allow delisted→listed.

#### Task WR20 — Resale create: a missing/deleted item returns 422, not 404 — ✅ DONE (backend)  _(audit id B-H11)_
- Problem: `Create` maps every service error to 422, including "wardrobe profile not found in active group".
- Evidence: `handlers/wardrobe_resale.go:61-93`; `service/resalesvc/service.go:128-135`.
- Needed: map the not-found case to 404 via `resaleErrorToStatus`.

#### Task WR21 — Photo privacy is not enforced on the image route — ✅ DONE (backend)  _(audit id B-H12)_
- Problem: wardrobe photos are served by the host route `GET /api/v1/items/{id}/attachments/{attachment_id}`, which scopes by group but ignores the wardrobe `private` flag. Any group member can open a photo the owner marked private. (The app now shows photos via this route, as the Items feature does.)
- Evidence: `backend/app/api/handlers/v1/v1_ctrl_items_attachments.go:178-230` (no wardrobe meta lookup); `mediasvc/service.go:170-180` registers the photo as a normal item Attachment.
- Needed: confirm what `private` should mean. If it means "owner only", the attachment GET (or a wardrobe photo route) must check `wardrobe_photo_meta.private` for non-owners.

#### Task WR22 — Upload accepts photo types the docs don't list; "tag"/"other" are rejected — ✅ DONE (backend)  _(audit id B-H13)_
- Problem: `validPhotoTypes` is `front, back, side, detail, label, care, receipt, damage, worn`. The previous app list (`tag`, `other`) 422'd. The app is fixed. media.md should list the real set.
- Evidence: `service/mediasvc/service.go:23-26`.
- Needed: update the contract doc; expose the list (or a `GET /wardrobe/meta/enums`) so clients don't hardcode it.

### Area C — Looks, outfit rules, calendar, lending

#### Task WR23 — PUT /looks/{id} without `items` deletes every item of the look — ✅ DONE (backend)  _(audit id C1)_
- Problem: the contract (and the `UpdateLookInput` doc comment) says "a nil Items leaves the existing items untouched". But the handler always builds a non-nil slice, so a meta-only PUT empties the look. Rule evaluation also runs against an empty item set.
- Evidence: `handlers/wardrobe_look.go:50-62`: `toItems()` returns `make([]looksvc.LookItemInput, 0, len(b.Items))`, which is never nil. `UpdateLook` passes `Items: body.toItems()` (line 144). `modules/wardrobe/service/looksvc/service.go` `UpdateLook` (`if in.Items != nil { delete all items … }`).
- Needed: make `lookBody.Items` a `*[]lookItemBody` (or check `body.Items == nil`) and pass nil when the field is absent. Client workaround in place: every app PUT now resends the full item list.

#### Task WR24 — PUT /plans/{id} can never change `note` — ✅ DONE (backend)  _(audit id C2)_
- Problem: `planBody.NoteSet` has the tag `json:"-"` and is never set, so `UpdatePlanInput.SetNote` is always false.
- Evidence: `handlers/wardrobe_calendar.go:105` (`SetNote: body.NoteSet`) and `:152-157` (`NoteSet bool json:"-"`). `calendarsvc/service.go:255`.
- Needed: decode `note` as `*string` and set `SetNote = body.Note != nil`. Client workaround in place: a note edit re-creates the plan (POST the new plan, then DELETE the old one, rolling back the new one if the delete fails). Plans are hard-deleted rows with no history, so the only visible side effect is a new plan id and `created_at`.

#### Task WR25 — Rule evaluator never sees item attributes, so colour/category rules are wrong — ✅ DONE (backend)  _(audit id C3)_
- Problem: `ItemMetaFromEnt` returns empty Category/Colour/Season/Formality. As a result:
  - `clashes_with` (colour/colour) never fires.
  - `requires … target_kind=category` always fires, because the category is never found.
  - `restricted_to` is a documented no-op.
  - `matchClashesWith` loops over every item in the group (`items` map), not only the look's items, so once colours are filled in it will fire for any look in a wardrobe that holds both colours.
- Evidence: `modules/wardrobe/service/looksvc/rules.go:88-96` (`ItemMetaFromEnt`), `:185-215` (`matchRequires`), `:217-240` (`matchClashesWith` iterates `items`, not `look.Items`), `:245-250` (`matchRestrictedTo` returns nil).
- Needed: fill ItemMeta from the wardrobe item's attributes (category, primary colour, seasons, formality). Restrict clash matching to `look.Items`. Implement or reject `restricted_to`. The app now only offers the combinations the evaluator implements: excludes item+item, requires item→item/category/any, clashes_with colour+colour.

#### Task WR26 — Rule enums are not validated server-side — ✅ DONE (backend)  _(audit id C4)_
- Problem: `validateRule` only checks that the fields are non-empty. The UI constrains its own pickers, but a bad `kind`/`subject_kind` fails later in ent with a generic 422. The `kind` doc comment also says "5-value enum" while the code declares 4.
- Evidence: `modules/wardrobe/service/rulesvc/service.go:194-205`. `looksvc/rules.go:14-18`.
- Needed: whitelist the enums in `validateRule`, and add a per-kind check of the subject/target combination.

#### Task WR27 — Lending stores no due date and drops the contact — ✅ DONE (backend)  _(audit id C5)_
- Problem:
  - Only `next_reminder_at = due_back - reminder_days` is persisted. Clients must reconstruct the due date; the app now does `nextReminderAt + reminderDays`, defaulting to 3 days.
  - `contact` goes only to the stub `hostLendingCreate` and is lost, so "lent to whom" can never be shown.
- Evidence: `modules/wardrobe/service/lendsvc/service.go:113-121` (`SetNextReminderAt(in.DueBack.AddDate(0,0,-in.ReminderDays))`, no due/contact field) and `:319-321` (stub). Ent `wardrobelendingdetail.go` has no `due_back`/`contact` columns.
- Needed: persist `due_back` and `contact` on `wardrobe_lending_detail` and return them, or wire the real host LendingRecord.

#### Task WR28 — Returning a lending overwrites the lend-time note — ✅ DONE (backend)  _(audit id C6)_
- Problem: `ReturnLent` calls `SetConditionNotes(in.Notes)` unconditionally. Returning without notes erases the note written at lend time. Client workaround in place: the app resends the existing note plus the return note.
- Evidence: `lendsvc/service.go` `ReturnLent`: `detail.Update().SetConditionNotes(in.Notes).ClearNextReminderAt()`.
- Needed: add a separate `return_notes` column, or only set it when it is non-empty.

#### Task WR29 — ReturnLent is not group-scoped and accepts an already-returned lending — ✅ DONE (backend)  _(audit id C7)_
- Problem:
  - `s.tx.WardrobeLendingDetail.Get(ctx, id)` has no `group_id` predicate. An owner of group A who knows the lending id and item id of group B can close group B's lending detail. The status write then runs under group A's context.
  - There is no check that the lending is still open (`next_reminder_at` not null). A second return rewrites the condition and notes, and fails only at the FSM `owned → owned` no-op as a 422.
- Evidence: `lendsvc/service.go` `ReturnLent` (`Get` without a group filter). Compare `ListActiveLentOut` and the double-lend check, which do filter by `GroupIDEQ(gid)`.
- Needed: query with `GroupIDEQ(gid)` and `NextReminderAtNotNil()`. Return 404 when missing and 409 when already returned.

#### Task WR30 — Not-found is 422 on several write routes — ✅ DONE (backend)  _(audit id C8)_
- Problem: these routes return a not-found condition as a generic 422, not 404:
  - `PUT /looks/{id}`, `PUT/DELETE /looks/{id}/items/{itemID}`
  - `POST /items/{id}/lend/return`, `POST /borrowing/{id}/return`
- Evidence: `handlers/wardrobe_look.go:147-157,293-295,323-326`. `handlers/wardrobe_lending.go` return handlers.
- Needed: map `looksvc.ErrLookNotFound`, "look item not found" and ent not-found to 404 (the app already treats 404 on GET /looks/{id} as "look deleted").

#### Task WR31 — Soft-deleted looks: delete is not idempotent, and update and calendar ignore `deleted_at` — ✅ DONE (backend)  _(audit id C9)_
- Problem:
  - `DeleteLook` updates without `DeletedAtIsNil()`, so deleting twice returns 200 and moves `deleted_at`.
  - `UpdateLook` loads the look without `DeletedAtIsNil()`, so a deleted look can be edited.
  - The calendar `loadLookNames` still names plans of deleted looks.
- Evidence: `looksvc/service.go` `DeleteLook`, `UpdateLook` (the `existing` query). `calendarsvc/service.go:292-315`.
- Needed: add `DeletedAtIsNil()` to these queries, and return 404 for a deleted look.

#### Task WR32 — Calendar past/future split uses the UTC day — ✅ DONE (backend)  _(audit id C10)_
- Problem: `key < today`, with `today` taken from `time.Now().UTC()`, decides between `matched/different/not_logged` and "" (future). For users far from UTC, today's plans flip state at UTC midnight, not local midnight. Plan dates are stored as UTC midnight of the chosen calendar day, which is fine.
- Evidence: `calendarsvc/service.go:151,169-173`.
- Needed: accept a `tz` or `today=YYYY-MM-DD` query parameter, or document the UTC behaviour.

#### Task WR33 — `ent` omitempty hides false/zero values in rule and look rows — ✅ DONE (backend)  _(audit id C11)_
- Problem: the rows are serialized with ent's `omitempty` tags, so zero values disappear from the JSON:
  - `WardrobeOutfitRule.enabled=false` disappears. The app used to default the missing key to `true`, so disabled rules showed as enabled; the app now defaults to `false`.
  - Look `rating: 0`, empty `notes`, and lending `condition_after` disappear the same way.
- Evidence: `backend/internal/data/ent/wardrobeoutfitrule.go:42` (`json:"enabled,omitempty"`), `wardrobelook.go:40-42`.
- Needed: return explicit DTOs instead of raw ent rows, or document that every field is optional.

#### Task WR34 — Contract drift: LookDetail is now snake_case — ✅ DONE (backend)  _(audit id C12)_
- Problem: `looksvc.LookDetail` now has the json tags `look`, `items`, `cover_url`, `item_covers`. The frozen contract (looks.md) still says PascalCase `Look`/`Items`, and the app parsed only PascalCase, so the look detail screen showed no items and no meta. `CloneResult` is still untagged (`NewLookID`/`Items`). The app now accepts both spellings.
- Evidence: `looksvc/service.go` `type LookDetail` (json tags) and `dto.go` `CloneResult` (no tags).
- Needed: add json tags to `CloneResult` for consistency, and update looks.md.

### Area D — Trips and packing, wishlist, reports

#### Task WR35 — Wishlist "mark fulfilled" works across collections (security) — ✅ DONE (backend)  _(audit id D-B1)_
- **Problem:** `MarkFulfilled` updates the wishlist row by id alone. Any wardrobe owner in any group can mark another group's wishlist item fulfilled if they know its UUID. `source_item_id` is also not checked: it can be any UUID, including an item in another group or no item at all. An already fulfilled item can be fulfilled again, which overwrites `fulfilled_at`. An unknown id returns 422, not 404.
- **Evidence:** `wishlistsvc/items.go:171-189`: `s.tx.WardrobeWishlistItem.UpdateOneID(id).SetFulfilledAt(now).SetSourceFulfillmentItemID(sourceItemID)` has no `GroupIDEQ(gid)` filter, no item lookup and no `FulfilledAtIsNil` check. `handlers/wardrobe_wishlist.go:346-352` maps only `ErrWishlistNotFound` to 404, and ent's not-found falls through to 422.
- **Needed:** Load the row with `IDEQ(id), GroupIDEQ(gid)` and return `ErrWishlistNotFound` (404) when it is missing. Check that `source_item_id` is an item of the same group (422 if not). Reject an already-fulfilled row with 409, as `UpdateWishlistItem` does.

#### Task WR36 — Packing findings ledger cannot be reduced to "current warnings" — ✅ DONE (backend)  _(audit id D-B2)_
- **Problem:** Every `POST /trips/{id}/warnings` appends a fresh row per finding. A clean run appends nothing. A dismissal appends a copy with `dismissed=true` and leaves the original row `dismissed=false`. `GET /trips/{id}` returns the whole ledger. A client cannot tell from the ledger that the latest run was clean (so old warnings come back after a reload), and has to match dismissals to findings by their English text.
- **Evidence:** `packingsvc/warnings.go:30-112` (`EvaluateTrip` inserts with `SetEvaluatedAt(now)`, and inserts nothing when `all` is empty); `:248-283` (`DismissFinding` appends a copy); `:289-320` (`ListFindings` returns every row); `handlers/wardrobe_trip.go:104-131`.
- **App workaround (in place):** `currentTripFindings()` in `wardrobe_trip_detail_controller.dart` shows the rows with the newest `evaluated_at` and hides any finding whose subject, explanation and item match a dismissal row. A clean run hides warnings only until the screen is reloaded.
- **Needed:** Either return only the current findings (latest run, minus dismissed), or add a run id or `superseded` flag, plus a trip-level `last_evaluated_at` that is also written on clean runs. Dismissals should reference the finding's stable key.

#### Task WR37 — Findings, advice and report reasons are English text with no codes — ✅ DONE (backend)  _(audit id D-B3)_
- **Problem:** Packing findings, wishlist purchase advice and report candidates are fixed English sentences. Numbers and colours are formatted into the text. The German and Arabic apps can only translate them by matching the exact English strings.
- **Evidence:** `packingsvc/warnings.go:88-90` (`"Outfit rule: "` prefix), `:146-176` ("No shoes packed", "No formal outfit", "Too-similar items"); `wishlistsvc/advice.go:186-188, 221-223, 249-251, 270-272` (counts and colour inside `fmt.Sprintf`); `reportsvc/sell.go:34-41`, `keep.go:46`, `donate.go:35`, `replace.go:46`, `repair.go:71`, `buy.go:56-83` (reasons, and metrics such as "from outfit rule" and "from look composition").
- **App workaround (in place):** The known subjects are mapped to localized text in `wardrobe_trip_format.dart` and `wardrobe_wishlist_format.dart`. Report cards build "Owned N days · Worn N times · X per wear" from the structured fields and show the server reason as secondary text.
- **Needed:** Add a stable `code` (e.g. `no_shoes_packed`, `own_similar`) and `params` (`{count: 2}`, `{color: "navy"}`) to every finding, advice row and report candidate, and keep the English text only as a fallback.

#### Task WR38 — Sell report hard-codes the euro sign and leaves out currency — ✅ DONE (backend)  _(audit id D-B4)_
- **Problem:** The Sell reason renders the price as `roughly €12.34` whatever the item's currency. `cost_per_wear_minor` comes with no currency code, so the app can only show a plain number.
- **Evidence:** `reportsvc/sell.go:34` `fmt.Sprintf("roughly €%.2f", ...)`; `reportsvc/dto.go` `Candidate` has no currency field.
- **Needed:** Add `currency` to `Candidate` (from the item's purchase currency) and drop the symbol from the text (see D-B3).

#### Task WR39 — Contract drift: report `reason` is populated — ✅ DONE (contract, 2026-10-19)  _(audit id D-B5)_

- **2026-10-19:** kept the field (the web renders it). Updated `test/features/wardrobe/fixtures/contracts/reports.md`: top-level `reason` is an English summary per verb; candidates carry `code`/`params`/`currency`.
- **Problem:** The frozen contract (`test/features/wardrobe/fixtures/contracts/reports.md`) says the top-level `Report.reason` is always empty. Every verb sets it to an English sentence.
- **Evidence:** `reportsvc/keep.go:46`, `sell.go:41`, `donate.go:35`, `replace.go:46`, `repair.go:71`, `buy.go:83`.
- **Needed:** Either update the contract or drop the field. The app shows its own localized description per verb and ignores this field.

#### Task WR40 — Wishlist PUT cannot clear the purchase deadline; empty enums return 422 — ✅ DONE (backend)  _(audit id D-B6)_
- **Problem:** `PUT /wishlist/{id}` is a full replace for every field except `purchase_deadline`. An empty or missing deadline leaves the stored one unchanged, so a deadline can never be removed. An empty `priority` or `availability` is passed straight to the enum setter and fails with 422 instead of a 400 validation error.
- **Evidence:** `handlers/wardrobe_wishlist.go` `UpdateWishlist` sets `in.PurchaseDeadline` only `if body.PurchaseDeadline != ""`; `wishlistsvc/items.go:147-162` (`SetPriority(*in.Priority)`, `SetNillablePurchaseDeadline(in.PurchaseDeadline)`).
- **App workaround (in place):** The form always sends the complete item. The "clear deadline" button is shown only for a deadline that has not been saved yet.
- **Needed:** Accept an explicit `null` (or `"clear_purchase_deadline": true`) to clear the deadline. Validate the enums and return 400.

#### Task WR41 — Pack-item routes ignore the trip id in the path — ✅ DONE (backend)  _(audit id D-B7)_
- **Problem:** `DELETE /trips/{id}/items/{packItemID}` and `PATCH .../state` look up the pack item by id and group only. A pack item can be changed through another trip's URL, and the counters of the item's real trip are updated.
- **Evidence:** `handlers/wardrobe_trip.go:264-336` (the `{id}` param is never read); `packingsvc/items.go:244-311` (`Where(IDEQ(packItemID), GroupIDEQ(gid))`).
- **Needed:** Add `TripIDEQ(tripID)` to both queries and return 404 when the item does not belong to that trip.

#### Task WR42 — Add pack item / add from look: no validation, duplicates — ✅ DONE (backend)  _(audit id D-B8)_
- **Problem:** `AddPackItem` stores any `item_id` without checking that it exists in the group. `AddItemsFromLook` adds every item of the look again, even items already on the pack list. `position` is whatever the client sends (default 0).
- **Evidence:** `packingsvc/items.go:206-240` (`SetNillableItemID(in.ItemID)` with no lookup); `:382-424` (no existing-row check).
- **App workaround (in place):** The item picker hides items already on the list and sends increasing positions. "Add from Look" can still create duplicates.
- **Needed:** Validate `item_id` against the group's items (422). Skip items already on the trip in from-look, or return them as `skipped`. Optionally assign `max(position)+1` on the server.

#### Task WR43 — DismissFinding: unknown finding returns 422 — ✅ DONE (backend)  _(audit id D-B9)_
- **Problem:** Dismissing a finding id that does not exist in the trip returns 422 with a generic error, not 404.
- **Evidence:** `packingsvc/warnings.go:262-264` returns `fmt.Errorf("packingsvc: finding not found")`; `handlers/wardrobe_trip.go:425-428` maps every error to 422.
- **Needed:** Add an `ErrFindingNotFound` sentinel and map it to 404.

#### Task WR44 — Advisory findings are stored with source `rule` — ✅ DONE (backend)  _(audit id D-B10)_
- **Problem:** `EvaluateTrip` persists every finding, including the advisory checks, with `source = rule`, so the `FindingSource` enum (`rule`/`advisory`) is meaningless. `item_id` is never set on the persisted rows.
- **Evidence:** `packingsvc/warnings.go:96-108` (`SetSource(wardrobepackingfinding.SourceRule)` for `all`).
- **Needed:** Store `advisory` for the advisory findings, and the related item id where there is one.

#### Task WR45 — Trip and wishlist lists are silently capped at 100 — ✅ DONE (backend)  _(audit id D-B11)_
- **Problem:** `GET /trips` and `GET /wishlist` always ask the service for 100 rows from offset 0, with no paging parameters and no total, so row 101 onwards never reaches the app.
- **Evidence:** `handlers/wardrobe_trip.go:97` `ListTrips(..., 100, 0)`; `handlers/wardrobe_wishlist.go` `ListWishlist` `ListWishlistItems(..., includeFulfilled, 100, 0)`.
- **Needed:** Support `limit`/`offset` (or a cursor) and return a total or `has_more`.

#### Task WR46 — Trip dates are timestamps, not calendar days — ✅ DONE (backend)  _(audit id D-B12)_
- **Problem:** `start_date`/`end_date` are parsed as RFC3339 instants and stored as timestamps. A client that sends local midnight shifts the trip by a day for users east of UTC. Season and weather checks use `trip.StartDate` as an instant.
- **Evidence:** `handlers/wardrobe_trip.go:40-48, 149-156` (`time.Parse(time.RFC3339, ...)`); `packingsvc/warnings.go:201-238` (`seasonFor(startDate)`).
- **App workaround (in place):** The app sends UTC midnight of the picked day and always reads the dates back as calendar days.
- **Needed:** Accept and return `YYYY-MM-DD`, or document UTC midnight as the contract.

#### Task WR47 — No realtime events for trips or wishlist — ✅ DONE (backend)  _(audit id D-B13)_
- **Problem:** Trip, pack-list and wishlist writes publish no WebSocket or mutation event, so another device or member sees stale data until a manual refresh.
- **Evidence:** No publish or event-bus calls in `packingsvc/` or `wishlistsvc/` (grep for `Publish|EventBus|bus.` finds nothing).
- **Needed:** Emit `wardrobe.trip.*` / `wardrobe.wishlist.*` mutation events. The app can then refresh the open list and detail.

### Area E — AI, import/export, sharing

#### Task WR48 — Suggestion accept always fails, because the apply facades are never wired — ✅ DONE (backend)  _(audit id W-E1)_
- **Problem:** Accepting any generative suggestion fails with 422 "… facade not wired", and the suggestion stays `pending`. The Flutter app now says "This server can't apply this kind of suggestion yet" instead of showing a generic error.
- **Evidence:** `S/generativesvc/apply.go:54-70` dispatches each kind to a package-level facade (`Looks`, `Packing`, `Wishlist`, `Resale`). Nothing ever assigns these facades (`apply_*.go:42-48`). Nothing assigns them in `M/app/api/routes_wardrobe.go` either.
- **Needed:** Wire the facades in the route mounter, or return 501/503 with a stable `code` until they are wired.

#### Task WR49 — Suggestion audit list is a stub that always returns an empty list — ✅ DONE (backend)  _(audit id W-E2)_
- **Problem:** `GET /wardrobe/suggestions/audit` always returns `{"audit": []}`. The audit screen therefore only ever shows perception batches.
- **Evidence:** `S/generativesvc/service.go:225-231` (`ListAudit`). Rows are written by `audit.go:28-53` and `runner.go:155,212`, but they are never read back.
- **Needed:** Query the stored audit rows, scoped to the group and filtered by `kind`/`limit`.

#### Task WR50 — Create gates read a global AppSetting; the flag routes write a per-group setting — ✅ DONE (backend)  _(audit id W-E3)_
- **Problem:** The suggestions/perception flag switches in AI settings do nothing for create. `POST /suggestions` still returns 409 "disabled" after the flag PUT succeeds.
- **Evidence:**
  - Create checks the global keys in `S/generativesvc/flag.go:47-61` (`service.go:122`) and `S/perceptionsvc/service.go:358-371`.
  - The flag PUT writes per-group `aisettings.generative_enabled` and `perception_enabled` (`handlers/wardrobe_suggestions.go:343`).
  - `setCapability` silently returns 200 when no settings row exists yet (`S/aisettingssvc/service.go:426-428`).
- **Needed:** Make create read the same per-group setting. The flag PUT should either create the row or fail loudly when it is missing.

#### Task WR51 — Perception submit is always 503, and it trusts the caller's `item_id` — ✅ DONE (backend)  _(audit id W-E4)_
- **Problem:** The route mounter wires a nil runner, so submit can never succeed. Submit also does not check that `item_id` belongs to the caller's group.
- **Evidence:** `routes_wardrobe.go:283` (`NewWardrobePerception(db, nil, …)`) and `handlers/wardrobe_perception.go:80-121`.
- **Needed:** Wire the runner, and validate that the item is in the group before creating a batch.

#### Task WR52 — Read endpoints have no role check, so any member sees live share tokens — ✅ DONE (backend)  _(audit id W-E5)_
- **Problem:** Any authenticated group member can list owner shares, including the live `share_token`, so they can copy and forward owner links. The same applies to AI settings (`base_url`/`model`), import preview, proposals, suggestions and batches.
- **Evidence:** `handlers/wardrobe_share.go:119-128` (List), `wardrobe_ai_settings.go:50-64` (GET), `wardrobe_import.go:122` (Preview). The code comments on the audit and flag GETs claim owner/admin-only access, but nothing enforces it.
- **Needed:** Make `GET /shares` owner-only, or omit `share_token` for non-owners. Decide on and enforce the intended role for the AI and import reads.

#### Task WR53 — The share list always reports `item_count: 0` — ✅ DONE (backend)  _(audit id W-E6)_
- **Problem:** The owner's share list cannot show how many items each link contains.
- **Evidence:** `S/sharesvc/service.go:168-185` computes the counts and then discards them.
- **Needed:** Return the computed `item_count` in `ListShares`.

#### Task WR54 — Share create validation gaps — ✅ DONE (backend)  _(audit id W-E7)_
- **Problem:** The server accepts an `expires_at` in the past, which creates a link that is already expired. It also applies no default-deny policy: if `policy` is omitted, every redact flag is false. Five of the seven redact flags have no effect, for example `description` is always returned.
- **Evidence:**
  - Validation: `S/sharesvc/service.go:77-136`.
  - Policy default: `handlers/wardrobe_share.go:84-86`.
  - Ignored flags: `S/sharesvc/redact.go:23-45`.
- **Needed:**
  - Reject `expires_at <= now` with 422.
  - Apply `DefaultPolicy` when `policy` is absent.
  - Honour `redact_internal_notes`, or drop the flag. The app's share sheet now honestly says that the description is visible.

#### Task WR55 — Public share endpoints have no rate limit and write unthrottled audit rows — ✅ DONE (backend)  _(audit id W-E8)_
- **Problem:** `GET /shares/{token}` writes an access row on every hit, and nothing throttles resolve calls or photo streaming. The `/items` endpoints write no audit row, so viewer analytics undercount.
- **Evidence:** `routes_wardrobe.go:271-275` mounts these routes with an empty middleware chain. The tier limiter only lives in `userMW` (`backend/app/api/main.go:325`).
- **Needed:** Add an IP-based rate limit to the public share routes, and record access on `/items` (deduplicated like resolve).

#### Task WR56 — Export returns 500 for bad input — ✅ DONE (backend)  _(audit id W-E9)_
- **Problem:** An invalid `format`, an unsupported `fields` entry or a malformed JSON body returns 500 "Unknown Error" instead of 400/422.
- **Evidence:** `handlers/wardrobe_export.go:41-49` uses `newHTTPError` (`handlers/wardrobe_bulk.go:39`). The host error middleware does not recognise that private type.
- **Needed:** Return `validate.NewRequestError(…, 422)` (or the host's equivalent), and set `Content-Disposition` only after validation passes.

#### Task WR57 — Import reports the email capability as available, and apply drops accepted fields — ✅ DONE (backend, 2026-10-19)  _(audit id W-E10)_

- **2026-10-19:** `email` is reported only when an encryptor is wired (the host wires none, so `false`). `POST /import/apply` now applies brand (→ host item `manufacturer`), price, currency, store, purchase date and the edited name on a new draft; on an existing item / URL re-import only `accepted` fields change and purchase fields are merged. Item responses carry read-only `brand`. Price is always major units (receipt extractor now emits `"19.90"`). Barcode staging: `ean` not 8–14 digits → 422.
- **Problem:**
  - Capabilities report `email: true`, but `StageEmail` always returns 422 because no encryptor is wired. The app hardcodes `email: false`.
  - `POST /import/apply` only persists `ean`/`sku`. The app works around this by prefilling the item form.
  - Barcode staging accepts an empty or non-numeric EAN. The app now validates 8–14 digits client-side.
- **Evidence:**
  - `S/importsvc/orchestrator.go:49-59,215-217`.
  - `S/importsvc/apply.go:142-160`.
  - `handlers/wardrobe_import.go:102-108`.
- **Needed:**
  - Report `email` from the crypto availability.
  - Apply all accepted fields to the draft item.
  - Validate the `ean` format (422).

#### Task WR58 — Spreadsheet column mapping is keyed by the raw header text — ✅ DONE (backend)  _(audit id W-E11)_
- **Problem:** `meta.mapping` keys must match header cells exactly as Go's `encoding/csv` reads them: untrimmed, and with the UTF-8 BOM still attached to the first cell. A header like `" Brand"`, or a BOM-prefixed `Name` from Excel, only maps if the client reproduces that exact text. The app now does, but other clients will hit this.
- **Evidence:** `S/ingestsvc/service.go:225-300` (`ReadCSV`, `columnHeader`) has no `TrimSpace` and no BOM strip.
- **Needed:** Strip the BOM and trim header cells server-side, or match mapping keys case- and whitespace-insensitively.

#### Task WR59 — The AI settings test endpoint error codes are not documented in the contract — ✅ DONE (backend)  _(audit id W-E12)_
- **Problem:** `last_check.error_code` and test `error_code` can be `policy_disabled`, `upstream_unavailable`, `provider_busy`, `provider_error` or `models_unavailable`. `ai.md` documents only four codes. The app maps all nine to localized reasons and falls back to "unknown error" for anything else.
- **Evidence:** `S/codexprobe/probe.go:123-140,170,322-333,428-446`.
- **Needed:** Freeze the list in the contract, or expose a stable, documented set.

## Calendar module gaps (from the app's calendar audit, 2026-10-13)

Covers `lib/features/calendar/` (the core calendar that merges maintenance, subscription renewals and wardrobe outfit plans). The calendar has no backend of its own; it reads `GET /maintenance` (`backend/app/api/handlers/v1/v1_ctrl_maintenance.go`, `backend/internal/data/repo/repo_maintenance.go`), `GET /subscriptions/calendar` (`modules/subscriptions/backend/handlers/v1_ctrl_subscriptions_tracker.go:758`, `repo/repo_subscription.go:1582`) and `GET /wardrobe/calendar` (`modules/wardrobe/backend/handlers/wardrobe_calendar.go`). App-side fixes already shipped: completed maintenance shows on its completion day (entries logged as done have no `scheduledDate` and were hidden), recurring entries are projected app-side with each occurrence's own date, paging stops on an empty page, the month errors out only when every source fails, and the calendar reloads on `maintenance.mutation` / `item.mutation`, local subscription writes and collection switches.

### Task CAL1 — Subscription calendar only returns the next billing date — ✅ DONE (backend)
- **Problem:** `GetCalendarEvents` filters `next_billing` into the requested month, so each subscription appears at most once, in the month of its *next* renewal. Browsing two months ahead shows no monthly renewals; weekly subscriptions show one renewal instead of four or five; past months show nothing. The `paused_until <= now` check also uses today, not the requested month, so a renewal after a pause ends is hidden.
- **Evidence:** `modules/subscriptions/backend/repo/repo_subscription.go:1582-1625` (`NextBillingGTE(monthStart)`, `NextBillingLT(nextMonthStart)`, `PausedUntilLTE(now)`).
- **Needed:** Project renewals from `next_billing` by `billing_cycle` / `custom_days` into the requested month (all occurrences, honouring `cancel_by` / `paused_until` relative to each date). Optionally include past billings from history for past months. The response shape (`{"days": {"yyyy-MM-dd": [SubscriptionOut]}}`) can stay; one subscription may then appear on several days.

### Task CAL2 — `GET /maintenance` has no date-range filter — ✅ DONE (backend)
- **Problem:** To build one month the app downloads every maintenance entry of the collection, for both `status=scheduled` and `status=completed`, page by page. Cost grows with history, and repeats on every reload.
- **Evidence:** `MaintenanceFilters` in `backend/internal/data/repo/repo_maintenance.go:43-54` only has `status`, `q`, `limit`, `page`, `pageSize`.
- **Needed:** `from` / `to` (date-only, inclusive) matching `scheduled_date` or `date` (completed) in range. Recurring scheduled entries must still be returned when their first date is before `from` (the app projects them), e.g. `recurring_interval_days > 0 AND scheduled_date <= to`. `status=both` already exists and would halve the calls once range-filtered.

### Task CAL3 — No WebSocket topic for subscription or outfit-plan changes (low) — ✅ DONE (backend)
- **Problem:** Subscription CRUD and `POST/PUT/DELETE /wardrobe/plans` publish nothing (the subscriptions module only publishes the durable renewal reminder). Changes made on another device appear in the calendar only after pull-to-refresh or a collection switch. Maintenance is covered by `maintenance.mutation` (C2).
- **Needed (optional):** `subscription.mutation` and `wardrobe.plan.mutation` group-scoped topics (no payload needed); the app would map them to a calendar reload.

### Task CAL4 — One aggregated calendar endpoint (optional) — ✅ DONE (backend, 2026-10-19)

- **2026-10-19:** `GET /v1/calendar?month=YYYY-MM[&tz=IANA]` → `{month, items:[{kind, id, parentId?, date, title, subtitle?, amount?, currency?, status?}]}` sorted by date. Kinds: `maintenance` (recurrence projected; parentId = item id; status scheduled/overdue/completed; needs `maintenance:view`), `subscriptions.renewal` (amount/currency), `wardrobe.plan` (parentId = look id; status planned/matched/different/not_logged). Module kinds appear only when the module is on. Bad month/tz → 400; a failing source is skipped. `tz` only sets "today" for statuses.
- **Problem:** A month costs at least four requests (maintenance ×2 statuses, subscriptions, wardrobe), each gated by its own module/permission.
- **Optional:** `GET /calendar?month=YYYY-MM` returning maintenance occurrences, renewals and plans the caller may see, with recurrence projected server-side so web and app agree. Would supersede CAL1/CAL2 for the calendar view.

### Contract notes (no change needed)
- Maintenance `scheduledDate` / `completedDate` and subscription `nextBilling` are date-only (midnight UTC); the app reads the date fields without converting to local time.
- `GET /subscriptions/calendar` keys days by `NextBilling.UTC().Format("2006-01-02")`; the app uses the key, not the timestamp.

## Settings module gaps (from the app's settings audit, 2026-10-13)

Covers `lib/features/settings/` (collection settings, members, invitations, roles, webhook notifiers, share links, trash, tools, API keys, notification log, subscription). Backend source: `backend/app/api/routes.go`, `routes_backup.go`, handlers in `backend/app/api/handlers/v1/`, repos in `backend/internal/data/repo/`. App-side fixes already shipped: role changes send `{roleId}`, members' roles come from `GET /groups/members/roles`, notifier tests send `{url}`, whole-collection shares send `scope: "all"` with a UTC expiry and parse `tagIds`/`itemIds` as JSON strings, trash reads `itemType` / `location.name`, API keys use snake_case + `raw_key` and always send `permissions`, subscription/usage use `SubscriptionContext` / `UserUsageSummary`, the settings backup tiles now open the job-based admin backup screen, and the UI gates actions on the real permission names (`users:invite`, `users:remove`, `roles:*`, `shares:*`, `settings:edit`, `notifications:manage`, `api_keys:create`, `items:edit`/`items:delete`).

### Task SET1 — "Owner" checks use the instance superuser flag (high) — ✅ DONE (backend)
- **Problem:** `UserSummary.IsOwner` is filled from `user.IsSuperuser`, so every "owner only" check means "instance superuser only". Real collection Owners get 403 on all backup endpoints and on wipe-inventory, and the `backups:*` permissions are never consulted. `GET /groups/members` also reports superusers as `isOwner: true` for every collection.
- **Evidence:** `internal/data/repo/repo_users.go:88-91` (`IsOwner: user.IsSuperuser`); `app/api/handlers/v1/v1_ctrl_backups.go:26-31` (`requireOwner` → `ctx.User.IsOwner`); `app/api/handlers/v1/v1_ctrl_actions.go:122-127` (wipe-inventory).
- **Needed:** Decide per endpoint: either check the collection role (`Owner`) / RBAC (`backups:create`, `backups:restore`, `items:delete`) via `mwRequirePermission`, or rename the field to `isSuperuser` and keep these superuser-only on purpose. The app currently shows backup only to superusers and shows wipe to `items:delete` holders (who get the "no permission" message until this is fixed).

### Task SET2 — Creating an API key without `permissions` breaks the key list (high) — ✅ DONE (backend)
- **Problem:** With no or empty `permissions`, create stores `""`. `ApiKeyOut.Permissions` is a `json.RawMessage`, and `""` is not valid JSON, so the POST answers 500 after the key was created and every later `GET /api-keys` for that collection answers 500.
- **Evidence:** `internal/data/repo/repo_api_keys.go:83-85` (`SetPermissions(data.Permissions)`), `:31-41` (`Permissions json.RawMessage`); `app/api/handlers/v1/v1_ctrl_api_keys.go:150-158` (only encodes when `len > 0`).
- **Needed:** Store `{}` (or NULL and map it to `{}`/`null`) when no permissions are given, and repair existing rows with `permissions = ''`. The app now always sends at least `inventory: read_only`, but other clients (web, scripts) can still hit this.

### Task SET3 — Notifier update/delete ignore ownership — ✅ DONE (backend)
- **Problem:** `PUT /notifiers/{id}` updates by id only, so anyone with `notifications:manage` in any collection can rewrite another user's notifier URL (redirecting their alerts). `DELETE` returns 204 even when nothing matched.
- **Evidence:** `internal/data/repo/repo_notifier.go:102-106` (`UpdateOneID(id)` without user/group predicates).
- **Needed:** Scope update and delete by `user_id` and `group_id` (like the list), and return 404 when no row matched.

### Task SET4 — System roles can be renamed or deleted — ✅ DONE (backend)
- **Problem:** Only the Owner role is protected from edits; Admin, Member and Guest can be renamed, and any system role with no members can be deleted, Owner included. `AddMember` looks up the role named "Member" and the guest limit looks for "Guest", so renaming/deleting them breaks invitations and joins.
- **Evidence:** `app/api/handlers/v1/v1_ctrl_roles.go:98-105` (update only rejects `IsSystem && Name == "Owner"`), `:124-134` (delete checks only the member count).
- **Needed:** Reject update and delete for every `IsSystem` role (403). The app already treats system roles as read-only.

### Task SET5 — Validation and expected failures answer 500 — ✅ DONE (backend)
- **Problem:** These return a bare 500 "Unknown Error", so clients can only show a generic message:
  - wrong current password on `PUT /users/self/change-password` (`v1_ctrl_user.go:174-176`) — should be 400/403 with a clear code;
  - empty collection name or currency on `PUT /groups`;
  - duplicate role name on `POST/PUT /roles` (unique index);
  - `POST /subscription/cancel` without a subscription;
  - a failed `POST /notifiers/test` send (should be 422/502 with the provider error);
  - `POST /groups/members` with an unknown user id;
  - malformed JSON bodies on adapter endpoints (`DecodeBody` errors are not RequestErrors).
- **Needed:** Map each to a 4xx with a stable `code`; the app shows 4xx messages as sent and keeps a localized fallback for 5xx.

### Task SET6 — `GET /users/self/payments` returns raw Stripe webhook payloads — ✅ DONE (backend)
- **Problem:** The endpoint lists `PaymentEventOut` rows including `payload` (the full Stripe event) instead of a user-facing billing history (amount, currency, status, date). It leaks provider data and gives clients nothing to render, so the app no longer shows billing history.
- **Evidence:** `internal/data/repo/repo_payment_events.go:41` (`PaymentEventOut`).
- **Needed:** A billing-history DTO `{id, description, amount, currency, status, paidAt}` built from invoices, without `payload`.

### Task SET7 — `POST /groups/members` adds any user by id without consent (security) — ✅ DONE (backend)
- **Problem:** Anyone with `users:invite` can add any existing account to their collection by UUID; the target never accepts. The app does not use this endpoint (it uses invitations).
- **Needed:** Remove it for non-superusers, or turn it into an invitation the target must accept.

### Task SET8 — Smaller permission gaps — ✅ DONE (backend)
- `GET /roles`, `GET /permissions` need no permission (`routes.go:125,130`); `PUT/DELETE /api-keys/{id}` have no permission middleware (`routes.go:261-262`, ownership filtered in the repo). Consider `roles:view` and `api_keys:create`.
- `PUT /groups/storage` needs only `settings:edit`, so a collection admin can raise or remove their own storage quota (`routes.go:142`). Quotas should be superuser/plan-controlled.

### Task SET9 — Notification log paging (low) — ✅ DONE (backend)
- `GET /notifications/log` honours `topic`, `status`, `limit` (default 50) but has no `offset`/cursor and no cap on `limit`. `POST /notifications/log/retry` retries at most 50 entries and reports attempts, not successes.
- **Needed:** cursor paging and a max `limit`; return `{retried, succeeded}`. Also a `GET /notifications/topics` (or include known topics) so clients can offer a topic filter without guessing — the app derives topics from loaded entries.

### Task SET10 — Backup export is asynchronous only (info) — ✅ DONE (backend)
- `POST /backups/export` returns `201 {job_id}`; the file comes from `GET /backups/files/{jobId}` after polling `GET /backups/jobs/{id}`. Import strategies are `clean_restore` and `merge` (`v1_ctrl_backups.go:121,165`). The old settings copy treated export as a synchronous zip and sent `replace`/`skip`; it is removed in favour of the admin backup screen. No change needed beyond SET1.

### Contract notes (no change needed)
- `GET /groups` returns `currency` lowercased and omits it when unset (`repo_group.go:77,526`); the app compares case-insensitively.
- Invitation tokens are returned only by `POST /groups/invitations`; the list never repeats them, so the app shows the link once, right after creation.
- `Group.warrantyAlertDays` is `omitempty`; 0 is a valid value (alerts on the day itself).

## How the app consumes these (for reference)

- **Decoder:** `lib/core/websocket/websocket_service.dart`. `_serverTopics` maps refresh-only topics; `variantForTopic` handles payload topics. `resyncEvents` runs after a reconnect, and `staleAfter` = 35s is the dead-socket watchdog.
- **Event union:** `lib/core/websocket/websocket_event.dart`.
- **Tests:** `test/core/websocket/websocket_service_test.dart` covers the server format, kernel payload decode, the watchdog and reconnect resync.


# Backend developer:
Real-time and notifications (C1–C3, P1–P4, M1, SN11–SN17)
- Every kernel event now goes out on /ws/events to the event's group.
- maintenance.mutation, food.mutation, supplies.mutation, shopping.mutation, recipe.mutation and notification.created are all published.
- Notification topics are registered, so the inbox now fills.
- New: device registration plus an FCM push sender. It is off unless HBOX_PUSH_FCM_CREDENTIALS_FILE is set.
- New: mark one notification read, a time zone for quiet hours, and quiet hours now apply to push as well.

Mobile social login (A1): ?redirect_uri=hoomi://… (any other scheme gets a 400), then a one-time code valid for 60 seconds, then POST
/users/login/exchange.

Security fixes
- R1, R2: recipes and tags from another group now return 404.
- SH1–SH2: public shares return trimmed item fields, and a share with no filter returns 400 unless it sends "scope":"all".

The rest: S1–S6, R3–R13, D1–D12, SH3–SH5, SS1–SS3 and SN1–SN10 are all done. I regenerated swagger, OpenAPI and the TS types in core.

Migrations (SQLite and Postgres)

- 20270710000001_user_devices
- 20270710000002_notification_channel_time_zone
- 20270712000001_item_barcode
- 20270712000001_item_barcode
- 20270713000001_shopping_list_store_color
- 20270714000001_meal_plan_servings
- 20270714000002_pantry_tag_name_ci_unique: merges tags whose names differ only in case before adding the case-insensitive unique index.

Also, the pantry migration 20260803000000_batch_number_unique was never linked into the host, so it never ran. It's linked now.

Postgres migrations were not run against a live server. Run them before deploying.

Response changes the app team needs to know

- GET /shared/{token}: new trimmed body with page, pageSize, total, items and share.
- GET /recipes: returns a lighter RecipeListOut without ingredients, steps or photos. It returns the paging envelope only when page or pageSize is
  sent.
- Spools: limit=0 no longer means "all"; send all=true.
- Expenses: new per-currency totals[]; the old single totals are filled only when there is one currency.
- Maintenance: the duplicate itemID key is gone; only itemId remains.
- Errors: bodies carry a code; limit errors are now 403 instead of 500.
- Recipe photo URLs: they now start with /api/v1.

Fixes I made during the final check

- Repeated alerts now go out once. Spool low/empty alerts are sent once per spool, subscription reminders once per billing date, and the budget
  alert once per period. Before, they fired on every update or every daily scan.
- Fixed a test that hung for 20 minutes because it waited on itself.
- The recipe time parser no longer accepts junk like PT2X.
- The "Link recipe" dialog showed the wrong list, so you could never link a related recipe. It now shows search results.
- Fixed a broken subscriptions test.
- The barcode migration's SQLite rollback did nothing; it now drops the column.

Still failing, and older than this work

- Tests that don't compile:
  - supplies module_test.go: kernel.ImportReplace no longer exists.
  - utilities engine_test.go: DeltaSeries no longer exists.
- Stale repo tests: FoodWarning, FoodAuditLog, Supplies batch and delete, Filament, TestSetBudgets, TestItemCreate_UniqueGroupAssetID,
  TestQueryByAssetIDTotal.
- Printing tests: TestBackup*, TestParseCatalog_*.
- Recipe backup-import tests.
- Frontend: the typecheck reports 365 errors and ESLint 18. None are on lines we added.

Decisions for you

1. Webhooks: with the event bus connected, the old daily webhook digest per household is skipped, and each user's own notifiers are used instead.
   Is that what you want?
2. App links: they return 404 until the HBOX_APP_LINKS_* variables (Android package and fingerprints, Apple team and bundle ID) are set.
3. Mobile login: any Android app can register hoomi:// and catch the login code. Adding a PKCE-style verifier would close that. Want it?
4. Login codes: they live in memory, so they only work on the server instance that issued them. That's fine for a single binary.
5. Auto-archive: finishing a print job never auto-archives an emptied spool, so the app's "auto-archived" notice can't fire after a print. Should
   I fix it?

New locale keys exist only in English in the non-English locale files.

## Decisions — answers (2026-10-12)

1. **Webhooks — yes, per-user notifiers replace the daily household digest.** Conditions: (a) delete the digest code instead of leaving a skipped path; (b) confirm a household that only has a group-level webhook (no per-user notifier) still gets alerts — if not, route events to it so nobody silently loses alerts; (c) note it in release notes.
2. **App links — set the env vars at deploy, no code change.** Android package `com.swovo.hoomi` + SHA-256 of the release signing cert **and** the Play App Signing cert. iOS bundle `com.swovo.hoomi`; Apple team ID still to fill in (not set in the Xcode project). Paths must cover `/shared/*` and the invite path (D12). App side then adds the verified `https` intent filter / associated domains.
3. **Mobile login — yes, add PKCE (S256) now.** Custom-scheme interception is a real attack (RFC 8252 §8.1). App sends `code_challenge` + `code_challenge_method=S256` on `/users/login/{slug}`; exchange requires `code_verifier`. Make it **required** for `hoomi://` redirects — the app login isn't built yet, so there are no old clients to break.
4. **In-memory login codes — accept.** Single binary today. Leave a code comment naming the ceiling: move to DB/Redis if we ever run >1 instance. A restart inside the 60s window just means the user retries.
5. **Auto-archive after print — yes, fix it.** Apply the group `autoArchiveEmpty` setting on every path that empties a spool (print finish, manual edit, Moonraker sync) and publish the enriched `printing.spool.updated` from M1.

**Also before deploy:** run Postgres migrations on staging first; commit the backend work; open a ticket for the pre-existing failing tests and the missing non-English locale strings.
### Decisions — implemented (2026-10-12)

1. **Webhooks:** digest code deleted (`sendAlertToGroup`, `SendNotifiersToday`, the `events == nil` fallbacks). Core alerts publish per-entity kernel events only. Verified by test: a household whose only channel is one member's webhook (no prefs, no triggers) still receives `low_stock`. Webhooks owned by people who **left** the household are not used (sending household alerts to an ex-member would leak data); called out in core `RELEASE_NOTES.md`. Send-time URL re-validation (SSRF guard the digest had) now runs for all notifier sends.
2. **App links:** no code change. `/.well-known/*` already serves `/shared/*` and `/invite/*`. Deploy env:
   `HBOX_APP_LINKS_ANDROID_PACKAGE=com.swovo.hoomi`, `HBOX_APP_LINKS_ANDROID_FINGERPRINTS=<release cert SHA-256>,<Play App Signing SHA-256>` (comma-separated), `HBOX_APP_LINKS_APPLE_BUNDLE_ID=com.swovo.hoomi`, `HBOX_APP_LINKS_APPLE_TEAM_ID=<to provide>`.
3. **PKCE (required for `hoomi://`):** `GET /api/v1/users/login/{slug}?redirect_uri=hoomi://auth/callback&code_challenge=<base64url(sha256(verifier)), 43 chars>&code_challenge_method=S256` → 400 if missing/invalid. `POST /api/v1/users/login/exchange {"code": "...", "code_verifier": "..."}`; verifier per RFC 7636 (43–128 chars `[A-Za-z0-9-._~]`), missing → 400, wrong → 401 and the code is burned.
4. **Login codes:** stay in memory; code comment says they must move to the DB or Redis before running more than one instance.
5. **Auto-archive:** applied on print-job finish / un-finish / delete (incl. Moonraker sync) and on spool PUT that changes `weightTotal` (unless the same request sets `archived` to a new value). Print-job create/update/delete now publish the enriched `printing.spool.updated`.

# Backend developer — 2026-10-13

**Not done**
- **L2:** marker shape is validated (422); markers stay in pixels (converting to 0..1 needs each image size).
- **RPT2:** English and German (`?lang=` / `Accept-Language`); Arabic falls back to English (no Arabic glyphs in the PDF fonts).
- **ST8:** monthly history adds per-month `byCurrency[]`; filters other than `months` are still ignored.
- **WR57:** apply writes profile fields and the draft description; brand, price, store, date and renaming are not applied.
- **CAL4, TPL7, WR39:** skipped (optional / contract doc lives in the app repo).

**Response and behaviour changes the app must know**
- Errors: ent validation → 422 `{code: "validation_failed", fields}`; unique conflicts → 409 `{code: "conflict"}`. Many former 500s are now 400/404/409/422 with a `code`.
- Locations: `DELETE /locations/{id}` with items → 409 `location_has_items` unless `?moveItemsTo=<id>|parent` or `?force=true` (items go to trash). Foreign/cyclic parent → 422 `invalid_location_parent`. `itemCount` is now a count of live items (new `itemCountRecursive`, `totalQuantity`), also on `GET /locations/{id}`. `description` on update is optional. Floor plan replace keeps markers (`?keepMarkers=false` clears).
- Tags: update/delete of unknown/foreign tag → 404; duplicate name (case-insensitive) → 409 `tag_name_taken`; `color` must be hex; `GET /tags?pageSize=` returns `{items, page, pageSize, total}` (plain array without it).
- Maintenance: new `GET /maintenance/{id}` and `PATCH /maintenance/{id}`; filters `scheduledFrom/To`, `completedFrom/To`, `dueBefore`, `from/to`; completed list newest first; `cost` accepted as number or string (returned as string).
- Items: `GET /trash/items` → `{items, page, pageSize, total}`; new `DELETE /trash/items` → `{deleted}`; bulk actions `delete` and `set_archived`; bulk results carry `requested`; bulk `set_location` with no matching ids → 404. `orderBy` = `name|createdAt|updatedAt|assetId|purchasePrice|insuranceValue` (`:asc`/`:desc` or `-`). Import → `{count}`. Duplicate: no English "Copy of" prefix; `nameSuffix`, `quantity`. Lending: `lentDate`/`expectedReturnDate` accept `YYYY-MM-DD`; second active loan → 409 `already_lent`. Attachment `thumbnail` is camelCase. Foreign location/tag/parent on item writes → 422. New `POST /templates/from-item/{id}`, `POST /templates/{id}/duplicate`; `POST /ocr/receipt` accepts `{itemId, attachmentId}`. Template writes publish `template.mutation`.
- Reports: insurance PDF uses the group currency and time zone; value = insured value, else purchase price × quantity; BOM CSV adds `Asset ID`, `Location`, `Currency`.
- Profile/security: re-auth `{password}` or `{code}` required for `DELETE /users/self/totp`, `DELETE /users/self`, recovery-code regenerate and email change (403 `reauth_required`). `PUT /users/self` → 422 field errors, 409 `email_taken`. Login and `/2fa/verify` take `deviceLabel`; new `DELETE /users/self/sessions` → `{revoked}`. Security events add `email_changed`, `session_revoked`, `login_failed`; list takes `?before=`. Preferences never return `null`; unknown module id → 422 `unknown_module`.
- Payments: new `GET /v1/subscription/status` → `{tier, isActive, expiresAt}` (free when no subscription; tier slugs `premium`, `selfhost`). Checkout accepts `{"tier": "<slug>"}`. `/users/self/payments` returns `{id, eventType, description, amount, currency, status, paidAt}`.
- Settings: backups use `backups:*` permissions; `isOwner` in `GET /groups/members` = holds the Owner role; system roles can't be renamed/deleted (403 `system_role`), permissions stay editable; `POST /groups/members` is superuser-only; notifier test failure → 502 `notifier_send_failed`; notification log `?before=`, new `GET /notifications/topics`, retry → `{retried, succeeded}`.
- Food: quantities are fractional. `GET /food/items` hides fully consumed items unless `includeConsumed=true`; `sort`/`order`; `locationId=none`. `expiresWithinDays` = (today, today+N] in the group time zone. Price history moved to `GET /food/items/{id}/price-history`. Batch PUT fields optional, `""` clears. By-location no-location row has `locationName: ""`. Consume response has `warnings`.
- Supplies: `sort`/`order` on items; batch PUT optional fields; category writes publish `supplies.mutation`.
- Subscriptions: new topic `subscriptions.mutation` `{id, action}` (plural; covers CAL3). Action endpoints accept an empty body; conflicts → 409 with codes (`subscription_already_cancelled`, …). Stats `byCategory[]` is per (category, currency); `renewalForecast.currency`. List: `status`, `due`, `risk`, `sortKey`, `sortAsc`. Calendar projects every renewal in the month.
- Printing: `weightUsed: 0` allowed; job update takes `weightUsed`/`printerId`; spool `locationId` omitted = unchanged, `null` clears; filament/manufacturer PUT omitted = unchanged; catalog name clash → 409 `filament_name_conflict`; manufacturer delete conflict code `manufacturer_has_filaments`.
- Wardrobe: writes publish `wardrobe.mutation` `{entity, action, id}` (+ `item.mutation` for items; `wardrobe.plan|trip|wishlist.mutation`). `GET /wear/today?tz=` adds `worn_today_count`. `GET /locations/unknown` → `{items, item_ids, profile_ids}`. Search cursors issued before this change → 400 (restart paging). Item PUT `purchase` replaces the whole record; `clear_purchase: true`. Private photos are owner-only (403 on the core attachment route). Second resale create → 409. Dedup JSON is snake_case. Members get 403 on `GET /shares`, `GET /ai/settings`, `GET /suggestions/audit`. `LookDetail`/`CloneResult` snake_case (`new_look_id`). Lending has `due_back`, `contact`, `return_notes`. Findings/advice/report rows carry `code` + `params`; reports carry `currency`. Trips/wishlist paged (`limit`/`offset`, `has_more`); trip `start_day`/`end_day`. `GET /calendar?tz=`. Share `redact_internal_notes` hides the description; omitted share policy hides everything.

**Migrations (SQLite + Postgres)**
- core `20271013030001_api_keys_empty_permissions`
- pantry `20271013040001_food_quantity_float` (Postgres: double precision; SQLite: no-op)
- wardrobe `20271013070001_wardrobe_lending_due_contact`, `20271013070002_wardrobe_trip_last_evaluated`

**Decisions (answered 2026-10-13):** wipe is collection-Owner-only; item prices nullable — yes; passkeys and store receipts — yes; real link flow — yes. Implemented below.

# Backend developer — 2026-10-13 follow-ups (decisions implemented)

**SET1 — wipe is Owner-only.** `POST /actions/wipe-inventory` → 403 `owner_required` unless the caller holds the collection's Owner role (instance superusers included). `GET /users/self` has `isCollectionOwner` — use it to show/hide wipe.

**IT15 — prices are nullable.** `purchasePrice`, `soldPrice`, `insuranceValue` on `ItemOut`/`ItemSummary`/trash are a number or `null` (unknown); `0` is a real zero. New items start with `null`. `PUT /items/{id}`: `null` or omitted clears (full-replace, like the other PUT fields). Existing 0 values were not converted. CSV: empty cell = unknown. Migration `20271013080001_item_prices_nullable` (SQLite table rebuild, dry-run on a real DB copy; Postgres `DROP NOT NULL` — not yet run on a live server).

**PR5 — passkeys.** New dep `github.com/go-webauthn/webauthn v0.17.4`. Binary fields base64url; `credential` bodies are standard `PublicKeyCredential` JSON. Bad/expired response → 400/401 `webauthn_invalid_response`; not configured → 503 `webauthn_not_configured`.
- `GET /v1/users/self/webauthn` → `{items:[{id, name, createdAt, lastUsedAt?, transports[], aaguid?, attestationType, signCount, backupEligible, backupState}]}`
- `POST /v1/users/self/webauthn/register/begin {password|code}` (403 `reauth_required`) → `{publicKey:{…}}`; `POST …/register/finish {name?, credential}` → 201 `{credential, recoveryCodes?}` (recovery codes on the first second factor)
- `PATCH /v1/users/self/webauthn/{id} {name}`; `DELETE /v1/users/self/webauthn/{id} {password|code}` → 204 / 403 / 404
- 2FA step: `POST /v1/users/self/2fa/webauthn/begin` (tfa_pending token) → options or 400 `no_passkeys`; then `POST /v1/users/self/2fa/verify {method:"webauthn", credential, deviceLabel?}` → `TokenResponse`
- Passwordless: `POST /v1/users/login/webauthn/begin` → options; `POST /v1/users/login/webauthn/finish {credential, stayLoggedIn?, deviceLabel?}` → `TokenResponse`
- `TwoFactorStatus.webauthnCount` is real. `assetlinks.json` adds `get_login_creds`; the Apple file adds `webcredentials`.
- Env: `HBOX_WEBAUTHN_RP_ID` (default: host of `HBOX_OPTIONS_HOSTNAME`), `HBOX_WEBAUTHN_DISPLAY_NAME`, `HBOX_WEBAUTHN_ORIGINS` (add `android:apk-key-hash:<b64url>`; also derived from `HBOX_APP_LINKS_ANDROID_FINGERPRINTS`). Migration `20271013090001_webauthn_credential_flags`.
- Require-2FA policies now let users reach TOTP setup/verify, passkey register and 2FA status, so they can enroll (before, both gates blocked enrollment).

**PAY3 — store receipts.** `POST /v1/subscription/store-receipt {platform:"ios"|"android", productId, receipt}` → PAY1 status `{tier, isActive, expiresAt}`. iOS `receipt` = StoreKit 2 signed transaction (JWS, verified locally against Apple Root CA G3); Android `receipt` = purchase token (verified with the Play Developer API, acknowledged). Idempotent per original transaction id / purchase token; bound to another user → 409 `store_receipt_in_use`. Errors: 503 `store_verification_not_configured`/`store_tier_not_configured`, 422 `store_receipt_invalid`/`store_product_unknown`/`store_purchase_pending`/`store_purchase_inactive`, 502 `store_unavailable`. Self-cancel of a store subscription → 422 (cancel in the store).
- Notifications: `POST /v1/webhooks/appstore` (App Store Server Notifications v2), `POST /v1/webhooks/googleplay?token=<secret>` (Pub/Sub push). Not built: Pub/Sub OIDC auth, `linkedPurchaseToken` replacement handling.
- App: re-send the receipt on launch/restore (without notifications configured a subscription lapses at its expiry date). Verify one real Sandbox transaction before launch.
- Env: `HBOX_STORE_APPLE_ENABLED`, `HBOX_STORE_APPLE_BUNDLE_ID` (com.swovo.hoomi), `HBOX_STORE_APPLE_ENVIRONMENT` (Production; `Production,Sandbox` for TestFlight/App Review), `HBOX_STORE_APPLE_ROOT_CERT_FILE`, `HBOX_STORE_GOOGLE_CREDENTIALS_FILE`, `HBOX_STORE_GOOGLE_PACKAGE_NAME`, `HBOX_STORE_GOOGLE_RTDN_TOKEN`, `HBOX_STORE_PRODUCTS`, `HBOX_STORE_ONE_TIME_PRODUCTS`. Migration `20271013100001_store_purchases`.

**PR6 — linking accounts from the app.**
1. `POST /api/v1/users/self/auth-links/{slug}?redirect_uri=hoomi://auth/linked&code_challenge=<S256>&code_challenge_method=S256` (Bearer) → `{authorizeUrl}`; open in an external browser. 400 bad redirect/PKCE; 404 `provider_not_found`. Slug `oidc` = instance OIDC.
2. Browser returns to `hoomi://auth/linked?status=pending&code=<one-time, 60s>` (or `status=error&code=auth_failed|link_expired`). Nothing is linked yet.
3. `POST /api/v1/users/self/auth-links/complete {code, code_verifier}` (same user's Bearer) → `{status:"linked", link: AuthLinkOut|null}` (null for `oidc`). 401 `invalid_link_code` (code burned), 404 `link_not_found` (other user), 409 `link_already_used`/`oidc_already_linked`.
- `GET /users/self/auth-links/available` → `[{slug, displayName, iconUrl?}]`; links carry `displayName`. Web flow is bound to the starting browser by an HttpOnly cookie.


## App follow-up findings (2026-10-13)

- **Search (SN7):** a `maintenance` hit carries only the entry id, so the app needs an extra `GET /maintenance/{id}` to open the item. Add the item id (e.g. `itemId` on the hit) or a `route` field. A `utilities.contract` hit has no meter id, so the app can only open `/utilities`.
  - **✅ FIXED (backend, 2026-10-19):** `SearchHit` has optional `parentId`: item id on `maintenance` hits, meter id on `utilities.contract` hits (omitted elsewhere).
- **Search (SN7):** `GET /search` requires `items:view` at the route, so a role without it can't search any module, even ones it can read. The per-provider permission checks already cover this.
  - **✅ FIXED (backend, 2026-10-19):** route-level `items:view` gate removed; only per-provider permissions apply.
- **Quiet hours (SN16):** the app sends the device's IANA zone (`flutter_timezone`, refreshed on resume), so quiet hours follow DST and half-hour zones. It falls back to `Etc/GMT∓N` only when the plugin can't tell (tests, desktop). A real IANA zone set from the web is kept unless the device zone is known.
- **Wardrobe (WR2):** `wardrobe.mutation` is only published for item, wear, location move, status, bulk, set, import and plan/trip/wishlist writes. Looks, outfit rules, lending/borrowing, care/wash/damage notes, resale, photos and shares publish nothing, so those screens still only refresh on pull-to-refresh. Wrap those routes in `WithWardrobeMutation` too (`routes_wardrobe.go`).
  - **✅ FIXED (backend, 2026-10-19):** `wardrobe.mutation {entity, action, id?}` now also fires for `photo` (create/update/delete/cutout_save/cutout_discard, + `item.mutation`), `care` (update), `wash` (create), `damage_note` (create), `lending` (lend/return, + `item.mutation`), `borrowing` (create/return; id = borrowing id), `look` (create/update/delete/clone/item_swap/item_remove), `rule` (create/update/delete), `set` (pieces_update), `resale` (create/update/delist/reduce_price/sold/unmark_sold/photo_add/photo_remove; sold/unmark_sold + `item.mutation`), `share` (create/revoke), `perception` (accept, + `item.mutation`), `suggestion` (accept). A route test fails if a new write route publishes nothing.
- **Wardrobe (WR3):** `GET /wear/today` takes only `?tz=` (IANA). The app sends the device's IANA zone (`flutter_timezone`); only when that is unknown does it fall back to `Etc/GMT∓N`, and for half-hour offsets it uses the local `last_worn` day. Accepting `?today=YYYY-MM-DD` as `GET /calendar` does would make the count exact everywhere.
  - **✅ FIXED (backend, 2026-10-19):** `GET /wear/today?today=YYYY-MM-DD` (wins over `tz`; bad format → 400). With `tz` also sent, the day runs midnight–midnight in that zone, else UTC.
- **Utilities readings order:** `GET /utilities/meters/{id}/readings` still returns oldest-first with a fixed 50-row page and ignores `pageSize`/`order` (`repo_utilities.go` `ListReadings`: `Order(meterreading.ByReadingAt())`, `const pageSize = 50`). The newest-first fix noted in the 2026-10-11 utilities audit is not in Hoomi-Modules/utilities. The app works around it (history and the offline reading sync jump to the last page), at the cost of an extra request. Needed: newest-first order (or honour `order=desc`) and honour `pageSize`.
  - **✅ FIXED (backend, 2026-10-19):** `order=asc|desc` (other → 400) and `pageSize` (default 50, max 500). Default stays oldest-first; ties broken by id. Send `order=desc` to drop the last-page workaround. Web meter page now uses `desc`.
- **Utilities contracts:** `PUT` can't clear `validUntil` (nil means "unchanged"), and CSV import drops reading notes. The app hides the clear button on contracts that already have an end date.
  - **✅ FIXED (backend, 2026-10-19):** `PUT /utilities/contracts/{id}` accepts `"clearValidUntil": true` (wins over `validUntil`; overlap check still runs → may 409). Readings have a `note` (string, default `""`): in `ReadingOut`, create, PATCH, CSV import `readings[].note`, CSV export last column, backups. Migration `20271019120001_utilities_reading_note`.

# Backend developer — 2026-10-19

**Done today**
- **ST8, WR57** — see their headings.
- **Search (SN7 follow-ups)** — `parentId` on hits (maintenance → item id, `utilities.contract` → meter id); `GET /search` no longer needs `items:view`.
- **WR2 / WR3 follow-ups, utilities readings/contracts/notes** — see the bullets under "App follow-up findings (2026-10-13)".

**App changes worth making**
- Use `parentId` from search hits to open maintenance and contract hits directly.
- Utilities: send `order=desc` (and `pageSize`) for readings; send `clearValidUntil: true` to clear a contract's end date; show/edit reading `note`.
- Wardrobe: send `?today=YYYY-MM-DD` (plus `tz`) to `GET /wear/today`; subscribe to the new `wardrobe.mutation` entities.
- Subscriptions: monthly-history can take the list filters again.

**Migrations (SQLite + Postgres)**
- utilities `20271019120001_utilities_reading_note`

**Second pass (2026-10-19)** — L2, RPT2, TPL7, CAL4, WR39 done (see their headings). Also fixed every failing backend test, 354 web type errors and the web API tests (several were real bugs: SSRF IPv4-mapped addresses in printing, pantry warning matching dropping other collections' links, expenses template delete leaving tag rows, item create silently renumbering duplicate asset ids, expired sessions not redirecting to login on the web).

**App-visible changes from the second pass**
- Floor plans: PUT returns 200 + body (was 204); send `units`.
- `GET /v1/calendar` (new), `templateId` on items, `usageCount` on templates, `?lang=ar` insurance PDF.
- Printing: catalog refresh/preview with no valid row → error (was "0 imported"); filament `type` validated everywhere (422).
- Utilities: money rounding fixed for exact half cents (`1.005` → `1.01`).

**Migrations (second pass, SQLite + Postgres)**
- core `20271019200001_floor_plan_markers_version`, `20271019200002_item_template_id`

**Still not done**
- Email import stays unavailable until the host wires an encryptor.
