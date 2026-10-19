# Food barcode scanning and product data

> **Status 2026-10-19 (later):** app-side fixes applied — scanner `scanWindow`
> removed, restart guard now checks only `isRunning`, saved `imageURL` rendered in
> food avatars and the detail header. Backend work is in
> `.planning/BACKEND-HANDOFF-food-barcode.md` (FB1–FB6). The same handler also
> lives in `Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_food_barcode.go`.

Investigated on 2026-10-19 against the local Flutter app and the sibling
`Hoomi-Modules/pantry` backend checkout. This is a source-level diagnosis;
the deployed backend, your device, and your particular barcode were not inspected.

## Is it the app or the backend?

There are confirmed app issues and a backend limitation. A missing photo on screen
does not, by itself, mean that saving lost the photo.

| Symptom | Finding | Responsibility |
| --- | --- | --- |
| Camera fails to recognize a code, but manual entry finds it | Camera decoding runs locally, before product lookup. Both entry methods eventually return a string to the same lookup. There is a confirmed camera restart defect, described below. Whether it explains your first attempt requires a device check. | App/device path; the manual lookup succeeding points away from a lookup failure for that same code. |
| No photo after saving | The create form sends `imageURL`, and the backend stores and returns it. However, list/grid avatars and the detail header render an icon or initial and never use the saved photo. | Confirmed app display gap. Actual persistence for your item remains unverified. |
| Brand and package size disappear | Lookup returns `brand` and `quantity`, but the create form does not copy either into saved data. The food-item create models also have no dedicated brand or package-size fields. | App mapping gap and persistence-model limitation across app/backend. |
| No ingredients, nutrition, allergens, or product categories | The backend reads only six upstream product properties and exposes six normalized fields. Richer upstream data never reaches the app. | Backend lookup-contract limitation; saving/displaying those fields would also require app support. |

### Confirmed camera restart defect

In `lib/features/food/ui/food_barcode_scan_screen.dart:79`, `_startCamera()` exits
when **either** `isRunning` **or** `isInitialized` is true. With the installed
`mobile_scanner` 6.0.11, stopping the controller sets `isRunning` to false but
keeps `isInitialized` true. Initialization failures also leave it initialized.
Consequently the app can refuse to restart after:

- Backgrounding the app and returning to the scanner.
- Opening manual entry and dismissing it without submitting.
- Retrying certain camera initialization failures.

The implementation must distinguish an initialized controller from a running
camera. This is a concrete bug, but it does not prove the cause of a failure on
the first uninterrupted scan. Focus, lighting, permissions, scan-window handling,
and the actual device still require reproduction. Native Linux/Windows scanning
is deliberately disabled in this screen; web scanning follows a separate platform path.

Sources: `food_barcode_scan_screen.dart:41,79,115,168` and installed package
`mobile_scanner-6.0.11/lib/src/mobile_scanner_controller.dart:185,284`.

### Photo: storage and display are separate

The current path is:

1. Lookup returns `imageURL`.
2. The form accepts it only if it is HTTPS and matches its Open Food Facts host
   allowlist. An empty or rejected URL leaves the form without a photo.
3. The form previews accepted URLs and includes `imageURL` in create/update JSON.
4. The backend saves the URL string in `image_url`; it does not copy the image
   file into Hoomi storage.
5. Food list/grid cards and the detail header ignore that URL when rendering.

Accepted host roots are `world.openfoodfacts.org`, `images.openfoodfacts.org`,
`static.openfoodfacts.org`, and `fr.openfoodfacts.org`, including their subdomains.
An unavailable remote image can also fail to load even when its URL is saved.

Sources:

- [Form allowlist, lookup mapping, and save](../../lib/features/food/ui/food_item_create_screen.dart): lines 52, 196, 699, 871.
- [Create JSON serialization](../../lib/features/food/models/food_models.g.dart): line 164.
- [List/grid avatar](../../lib/features/food/ui/widgets/food_item_visuals.dart): line 142.
- [Detail header](../../lib/features/food/ui/food_item_detail_screen.dart): line 600.
- [Backend create/read mapping](../../../Hoomi-Modules/pantry/backend/repo/repo_food_items.go): lines 251, 513, 574.
- [Backend photo column](../../../Hoomi-Modules/pantry/backend/schema/food_item.go): line 38.

To distinguish an actual save problem from the display gap, inspect the lookup
response, the create request, and a subsequent item GET for the same `imageURL`:

| Observation | Where to investigate |
| --- | --- |
| Lookup has no image URL | Upstream product data or backend image mapping. |
| Lookup has an image URL, create request sends an empty string | App prefill/host validation. |
| Create sends the URL, subsequent item GET omits or empties it | Deployed backend persistence/response behavior. |
| Subsequent item GET contains the URL, screen shows an icon/initial | App display; this gap is present in the inspected code. |

No production item was created or modified during this investigation.

## Which API is used?

```text
Camera decode or manual entry
    -> Flutter: GET /api/v1/food/barcode?ean={barcode}
    -> Hoomi backend: GET https://world.openfoodfacts.org/api/v0/product/{barcode}.json
    -> Hoomi's six-field response
    -> Form prefill
    -> POST /api/v1/food/items
```

The provider is **Open Food Facts**. The backend code currently calls **v0**.
The Flutter app calls Hoomi's authenticated proxy, rather than Open Food Facts
directly. The backend registers `/v1/food/barcode` under the host's `/api` prefix.

Lookup is read-only and does not save an item. Saving is a separate request.

Sources: [Flutter endpoint](../../lib/core/api/pantry_api_paths.dart): line 36;
[repository lookup](../../lib/features/food/data/food_repository.dart): line 371;
[backend handler](../../../Hoomi-Modules/pantry/backend/handlers/v1_ctrl_food_barcode.go): line 183.

The upstream API offers richer product data, including ingredients, allergens,
categories, and nutrients. See its [official product response documentation](https://openfoodfacts.github.io/documentation/docs/Product-Opener/v2/products/get-product-by-code/)
and [official API specification](https://github.com/openfoodfacts/openfoodfacts-server/blob/main/docs/api/ref/api.yaml).
These references describe upstream capabilities; they do not imply that Hoomi's
current proxy returns those fields or uses that documented v2 endpoint.

## Current Hoomi API contract

```http
GET /api/v1/food/barcode?ean=3017620422003
Authorization: Bearer <Hoomi access token>
Accept: application/json
```

`ean` is a string of 8–14 ASCII digits after trimming. Keep it as a string to
preserve leading zeros. The implementation checks length and digits, not the
barcode checksum. The backend applies a per-group token bucket with capacity 30,
refilling at 30 tokens per minute.

The successful response is a plain JSON object with all six string keys present:

```json
{
  "barcode": "3017620422003",
  "name": "Example product",
  "description": "Example generic description",
  "brand": "Example brand",
  "quantity": "330 ml",
  "imageURL": "https://images.openfoodfacts.org/images/products/example.jpg"
}
```

This is an illustrative shape, not a live result for that barcode or a working
image URL. Fields other than `barcode` and `name` may be empty strings.

| Hoomi field | Upstream source | Current form behavior |
| --- | --- | --- |
| `barcode` | Validated input `ean` | Saves the entered/scanned barcode. |
| `name` | Trimmed `product.product_name` | Fills only an empty name. |
| `description` | Trimmed `product.generic_name`, falling back to trimmed `product.brands` | Fills only an empty description. |
| `brand` | Trimmed `product.brands` | Ignored as a separate value. |
| `quantity` | Trimmed `product.quantity` | Ignored. This is package size text, not inventory count. |
| `imageURL` | Nonempty `product.image_front_url`, falling back to `product.image_url` | Fills only an empty photo, subject to host validation. |

`"330 ml"` must not be treated automatically as 330 stocked items. A purchase of
one 330 ml container and a stock quantity of 330 ml require different inventory
choices. Brand also must not be silently equated with a batch manufacturer.

| HTTP status | Meaning in the current lookup path |
| --- | --- |
| `200` | Product found with a nonblank name. |
| `400` | Missing or malformed `ean`. |
| `401` | Authentication failure. |
| `404` | Upstream reports no product, or the product name is blank. |
| `429` | Per-group lookup bucket exhausted. |
| `500` | Request construction or upstream JSON parsing failed. |
| `502` | Upstream HTTP response was not 200. |
| `503` | Upstream request failed, including timeout/unavailability. |

The machine-readable [JSON Schema](food-barcode-response.schema.json) describes
this success response, with definitions for the query and the upstream subset
consumed by the handler. It deliberately permits an empty `imageURL`.

### Existing backend OpenAPI discrepancy

The sibling backend's `docs/api/openapi.yaml:1173` points this endpoint at
`BarcodeLookupResult` (`:5903`), which describes `found`, `ean`, `productName`,
arrays of brands/categories, ingredients, and nutriments. That differs from the
actual handler's `FoodBarcodeResult` at `v1_ctrl_food_barcode.go:139` and the
Flutter model at `food_models.dart:491`. Unknown products currently return HTTP
404, not a successful object containing `found: false`.

The schema supplied here follows the inspected handler. The backend OpenAPI
document should be reconciled before generating clients from it.

## Verification and limits

- Inspected the app camera flow, lookup model, prefill, serialization, photo
  rendering, and backend lookup/create/update/read/schema code.
- Ran `flutter test --no-pub test/features/food/food_wire_contract_test.dart --reporter expanded`:
  **16 tests passed**. These exercise existing wire contracts and sync behavior;
  they do not establish physical camera recognition or deployed photo persistence.
- Validated the JSON Schema with a Draft 2020-12 validator, checked valid and
  invalid examples, and matched its six required response keys against the Go
  handler's JSON tags. All local documentation links resolve.
- No application or backend runtime code was changed. No physical camera test,
  authenticated production request, or full-suite run was performed.
