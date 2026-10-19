# Backend handoff — food barcode lookup (2026-10-19)

Backend checkout: `Hoomi-Test/hoomi/backend`.
Endpoint: `GET /api/v1/food/barcode?ean=` → `app/api/handlers/v1/v1_ctrl_food_barcode.go`
(route `app/api/routes_pantry.go:44`).

App-side already fixed (no backend change needed for these):
- Camera scan screen: removed `scanWindow` (mobile_scanner 6.x Android filter drops codes) and fixed the restart guard.
- Saved `imageURL` is now rendered in food list/grid/table avatars and the detail header.
  The backend was already persisting it (`repo_food_items.go:513,574`).

## FB1 — Send a User-Agent to OpenFoodFacts (bug, small) — ✅ DONE (backend, 2026-10-19)

`HandleFoodBarcodeLookup` builds the request without a `User-Agent`, so Go sends
`Go-http-client/1.1`. OpenFoodFacts asks every client for a custom UA and may
throttle or block anonymous ones. The items endpoint already sets one
(`v1_ctrl_product_search.go:144`).

```go
req.Header.Set("User-Agent", "Hoomi/1.0 (https://hoomi-backend.kinan.me)")
```

## FB2 — Return richer product data (feature) — ✅ DONE (backend, 2026-10-19)

Handler decodes only 6 upstream fields. OpenFoodFacts has much more. Switch to v2
with a `fields` filter (smaller payload than v0's full product):

```
https://world.openfoodfacts.org/api/v2/product/{ean}?fields=product_name,generic_name,brands,quantity,image_front_url,image_url,categories,ingredients_text,allergens_tags,labels,nutriscore_grade,nova_group,serving_size,nutriments
```

v2 still returns `status: 0|1`. Add fields to `FoodBarcodeResult` **additively**
(the app's freezed model ignores unknown keys; existing 6 keys must stay):

```go
type FoodBarcodeResult struct {
	Barcode     string `json:"barcode"`
	Name        string `json:"name"`
	Description string `json:"description"`
	Brand       string `json:"brand"`
	Quantity    string `json:"quantity"`    // package size text, e.g. "400 g"
	ImageURL    string `json:"imageURL"`
	// new
	Categories     string          `json:"categories"`     // comma text, may be ""
	Ingredients    string          `json:"ingredients"`    // ingredients_text
	Allergens      []string        `json:"allergens"`      // allergens_tags minus "en:" prefix, never null
	Labels         string          `json:"labels"`
	NutriScore     string          `json:"nutriScore"`     // "a".."e" or ""
	NovaGroup      int             `json:"novaGroup"`      // 0 = unknown
	ServingSize    string          `json:"servingSize"`
	NutrimentsPer100g FoodNutriments `json:"nutrimentsPer100g"`
}

type FoodNutriments struct { // all per 100 g/ml, null when missing
	EnergyKcal    *float64 `json:"energyKcal"`    // energy-kcal_100g
	Fat           *float64 `json:"fat"`           // fat_100g
	SaturatedFat  *float64 `json:"saturatedFat"`  // saturated-fat_100g
	Carbohydrates *float64 `json:"carbohydrates"` // carbohydrates_100g
	Sugars        *float64 `json:"sugars"`        // sugars_100g
	Fiber         *float64 `json:"fiber"`         // fiber_100g
	Proteins      *float64 `json:"proteins"`      // proteins_100g
	Salt          *float64 `json:"salt"`          // salt_100g
}
```

Note: OFF `nutriments` values are sometimes strings; decode into `json.Number`/`any`
and convert, or one odd product breaks decoding (currently → HTTP 500).

## FB3 — Persist brand / package size (+ optional nutrition) on food items (feature) — ✅ DONE (backend, 2026-10-19)

`ent/schema/food_item.go` has no `brand`, `package_size`, or nutrition fields, so
even with FB2 nothing beyond name/description/image/barcode can be saved.
Proposal (all optional, default ""/null; add to `FoodItemCreate`, `FoodItemUpdate`,
`FoodItemOut`, and to the PUT full-replace path):

| JSON | ent field | type |
|---|---|---|
| `brand` | `brand` | string, MaxLen 200 |
| `packageSize` | `package_size` | string, MaxLen 100 |
| `allergens` | `allergens` | []string (JSON) |
| `nutriScore` | `nutri_score` | string, MaxLen 1 |
| `nutrimentsPer100g` | `nutriments` | JSON (FoodNutriments) |

Do **not** map `quantity` ("400 g") onto inventory quantity or brand onto batch
`manufacturer`; they mean different things. Remember PUT replaces all fields: an
old client that omits the new keys would blank them — either treat missing keys
as "keep" or ship the app update together.

## FB4 — Cache food lookups (perf, small) — ✅ DONE (backend, 2026-10-19)

The items endpoint uses `ctrl.repo.ProductCache`; the food endpoint hits OFF every
time and spends the 30/min group bucket. Reuse `ProductCache` (key = ean, source
`OpenFoodFacts`, include a negative "none" sentinel with a TTL). Check the cache
before the rate limiter.

## FB5 — Reconcile OpenAPI (docs) — ✅ DONE (backend, 2026-10-19)

`docs/api/openapi.yaml` points `/v1/food/barcode` at `BarcodeLookupResult`
(`found`, `ean`, `productName`, …). The real handler returns `FoodBarcodeResult`
and answers unknown products with 404, not `found:false`. Regenerate swagger from
the handler godoc after FB2.

## Optional — FB6 image copy — ⏭ SKIPPED (2026-10-19)

`image_url` hotlinks images.openfoodfacts.org. If offline display or OFF URL
changes matter, download once into Hoomi attachment storage at create time.
Not needed for the current bug.

## Acceptance

- `GET /api/v1/food/barcode?ean=3017620422003` → 200 with the 6 existing keys plus
  FB2 keys; `allergens` = `["milk","nuts","soybeans"]`.
- Unknown EAN → 404; malformed → 400; OFF down → 503 (unchanged).
- Create food item with `brand`/`packageSize` → GET returns them.
- Tell the app team when FB2/FB3 ship; app then maps the new fields in
  `FoodBarcodeResult` / `FoodItemCreate` and shows them on the detail screen.

# Backend developer — 2026-10-19

Changes are **uncommitted** in `Hoomi-Modules/pantry` (+ small core change in `Hoomi-Modules/hoomi`).

- **FB1:** UA `Hoomi/1.0 (https://hoomi-backend.kinan.me)`.
- **FB2:** v2 endpoint with the `fields` filter; all keys from the proposal, the 6 old keys unchanged. `allergens` has `en:` stripped, de-duplicated, never null. `nutriScore` is `a`–`e` or `""`; `novaGroup` 1–4 or 0. Nutriment numbers sent as strings (`"30.9"`, `"10,6"`) are converted; junk becomes `null`. OFF v2 404 → our 404. Unparseable upstream body → 502 (was 500).
- **FB3:** `brand`, `packageSize`, `allergens`, `nutriScore`, `nutrimentsPer100g` on create/update/out and backups. PUT: missing or `null` key **keeps** the stored value; `""` / `[]` / `{}` clears it — old clients don't blank them. `allergens` is always an array in output. Migration `20271019010001_food_item_product_facts` (SQLite + Postgres, `jsonb` on Postgres).
- **FB4:** order is validate → cache → rate limit → OFF. Found products cached 30 days, unknown EANs 24 h. If OFF is down, an expired cached product is served. Cache rows use source `OpenFoodFacts:food` (not plain `OpenFoodFacts`: the items search reads that key with different meaning, and a food "none" marker there would stop its fallback sources); the items search skips food rows.
- **FB5:** the wrong `BarcodeLookupResult` was in the pantry module's spec (`pantry/docs/api/openapi.yaml`, `food_paths.yaml`, `food-barcode.md`, `food.md`), not core — fixed there: `FoodBarcodeResult` + `FoodNutriments`, 400/404/429/502/503. Handler godoc updated.
- **Web:** pantry `frontend/types/food.ts` gains the new optional fields (no UI yet).
