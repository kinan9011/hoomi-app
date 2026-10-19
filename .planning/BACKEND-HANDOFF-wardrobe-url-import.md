# Backend handoff — wardrobe URL import: images + shop rules (2026-10-19)

Backend checkout: `Hoomi-Test/hoomi/backend`.
Code: `internal/core/modules/wardrobe/service/importsvc/` (`fetch.go`, `extractor_url.go`,
`extract_{jsonld,microdata,opengraph}.go`, `orchestrator.go:159 StageURL`, `apply.go`),
handler `app/api/handlers/v1/wardrobe_import.go`. `importsvc/sites/` exists but is empty.

## Backend status — 2026-10-19

| Item | Status |
|------|--------|
| WI1 copy staged images on apply | ✅ Fixed 2026-10-19 |
| WI2 shop rules (built-in + custom) | ✅ Fixed 2026-10-19 |
| WI3.1 challenge → `blocked` | ✅ Fixed 2026-10-19 |
| WI3.2 Zara/Inditex adapter | ⛔ Not built 2026-10-19 — `products-details?ajax=true` answers 403 "Access Denied" to server fetches, with the importer UA and with a browser UA |
| WI3.3 headless render | ⏸ Not built 2026-10-19 — optional, needs a Chromium sidecar |
| WI3.4 `MaxBodyBytes` 4 MiB | ✅ Fixed 2026-10-19 |

Code lives in the wardrobe module repo (`Hoomi-Modules/wardrobe`); the paths
below are the host paths it is symlinked to.

## What the user saw

"Wardrobe does not import the image from the website when I paste a URL." Wanted:
s.Oliver, Zara and other shops supported out of the box, plus a way for the user to add
their own shop when the import does not work well.

## Root causes

| # | Cause | Where |
|---|-------|-------|
| 1 | App ignored `images` in the staged preview. | **Fixed app-side** (below). |
| 2 | `Apply` never copies `Preview.Images` to the item: images live only in the stage response, and are not persisted. | `orchestrator.go:188`, `apply.go` |
| 3 | Zara (and other Inditex shops) answer every server fetch with a 200 + 2 KB Akamai challenge (`<meta http-equiv="refresh" ... bm-verify=...>`). The chain finds nothing, so it reports `outcome: ok, sparse: true` instead of `blocked`. | `fetch.go` |
| 4 | Some shops render product data client-side only (Uniqlo homepage 2.7 KB, Zalando without JSON-LD/OG on the home page). The generic chain can't see it. | — |

Probe (2026-10-19, UA `HoomiWardrobe/1.0 (+self-hosted household inventory)`, same headers
as `fetch.go:292`):

| URL | Status | Bytes | JSON-LD | og:image | Note |
|-----|--------|-------|---------|----------|------|
| soliver.de/p/t-shirt-192324/ | 200 | 620 KB | yes | yes (`media.soliver.com/i/soliver/2177377.6524_front`, no file extension) | works with generic chain |
| zara.com/de/de/ | 200 | 2 KB | no | no | Akamai challenge |
| tom-tailor.de | 200 | 423 KB | yes | yes | |
| aboutyou.de | 200 | 753 KB | yes | no | |
| c-and-a.com | 200 | 710 KB | yes | no | |
| zalando.de | 200 | 571 KB | no | no | needs a site rule |
| uniqlo.com/de/de/ | 200 | 2.7 KB | no | no | client-rendered |
| hm.com (browser UA) | 403 | — | — | — | blocked |
| mango.com (browser UA) | 429 | — | — | — | rate-limited |

## App side — done (uncommitted)

- `WardrobeImportPreview.images` mapped. The preview shows the images as selectable
  thumbnails (all selected by default).
- After `POST /import/apply` returns `item_id`, the app downloads each selected image
  **on the device** (plain Dio, no auth header to shop CDNs, `image/*` only, ≤10 MiB) and
  uploads it with `POST /wardrobe/items/{id}/photos` (`is_cover` on the first,
  `sort_order` = index). A failed image never fails the apply; the user gets a snackbar
  with the count.
- "Supported shops" sheet + "Add import rules for {domain}" button on empty/sparse URL
  previews. **Hidden until the capability `site_rules: true` is reported** (WI2).
- Files: `lib/features/wardrobe/models/wardrobe_transfer_models.dart`
  (`WardrobeImportSite`, `WardrobeImportSiteRules`, `siteRules` capability),
  `data/wardrobe_transfer_repository.dart` (`attachImageFromUrl`, `listSites`, `saveSite`,
  `deleteSite`), `ui/transfer/wardrobe_import_sites_sheet.dart`.

## WI1 — Copy staged images onto the item on apply (recommended) — ✅ Fixed 2026-10-19

> Done: `import_sources.images` (JSON) holds the staged list (migration
> `20271019210001`); `Preview.images` is now also returned on a plain
> `GET /import/preview/{id}`. `POST /import/apply` takes `images` (subset, in
> order, first = cover; a URL that was not staged → 422) and returns
> `photos_imported` / `photos_failed`. Fetch: `importsvc.FetchImage`, same
> guarded client, `image/*` except SVG, ≤10 MiB. Stored exactly like
> `UploadPhoto`. **Deviation:** absent `images` means *all* staged images only
> for a source not yet linked to an item; a re-apply or a re-import target gets
> none, so photos are never duplicated. New capability `apply_images: true`.
>
> **App team:** gate on `apply_images`. When true, send `images` in apply and
> drop `attachImageFromUrl`. An app that still copies client-side *and* omits
> `images` now gets every image twice — send `images: []` until you switch.

The client-side copy works on mobile but not for the web frontend, and downloads every image
twice (CDN → phone → backend). Server-side:

1. Persist `Preview.Images` with the staged source (new column `images jsonb` on the import
   source, or one row per image).
2. Accept an optional `images: ["<url>", ...]` in `POST /import/apply` (subset of the staged
   list, in the order to store; first = cover). Absent = all staged images.
3. In `Apply`, fetch each through the same SSRF-safe fetcher as the page (`FetchHTML` limits:
   private-range rejection, redirect cap). Accept only `image/*`, ≤10 MiB, then store with the
   same path as `UploadPhoto` (`h.storeBytes(..., "wardrobe_media", ...)`).
4. Return `photos_imported` / `photos_failed` counts in the apply response.

When WI1 ships, tell the app team: the app will send `images` in apply and drop
`attachImageFromUrl`. Until then, do **not** copy images server-side as well, or items get
duplicates.

## WI2 — Shop rules: built-in + per-group custom (feature) — ✅ Fixed 2026-10-19

> Done as specified: capability `site_rules: true`; the four endpoints
> (writes owner-only, reads for members); table `wardrobe_import_sites`
> (unique group+domain → 409); selectors validated with
> `andybalholm/cascadia` (≤300 chars, must compile, ≥1 set → else 422);
> `image_attr` limited to `src|content|href|srcset|data-src|data-srcset`.
> The rule is resolved from the final URL's host (custom first, longest
> matching domain, subdomains match), runs first as `site:<domain>` and shows
> in `url_diagnostics.contributors`. Built-ins, checked against real product
> pages on 2026-10-19: `soliver.de`, `soliver.com` (price + 5 full-size
> gallery shots), `tom-tailor.de` (gallery), `c-and-a.com` (1200 px
> og:image). About You product pages return the homepage shell to a server
> fetch, so it is not seeded.

### Capability

`GET /wardrobe/import/capabilities` → add `"site_rules": true`.

### Endpoints (owner-only writes, members may read)

```
GET    /api/v1/wardrobe/import/sites          → 200 {"sites": [Site, ...]}  built-ins + group's custom
POST   /api/v1/wardrobe/import/sites          body SiteIn → 201 Site
PUT    /api/v1/wardrobe/import/sites/{id}     body SiteIn → 200 Site (full replace, custom only)
DELETE /api/v1/wardrobe/import/sites/{id}     → 204 (custom only; built-in → 403)
```

```jsonc
// Site
{
  "id": "uuid",                 // built-ins: stable string id, e.g. "builtin:soliver"
  "domain": "soliver.de",       // lower-case, no scheme, no "www."; also matches subdomains
  "label": "s.Oliver",
  "built_in": true,
  "rules": {
    "name": "h1.product-name",            // CSS selector; "" = use generic chain
    "brand": "",
    "price": "[data-testid=price]",
    "color": "",
    "description": "",
    "images": "meta[property=\"og:image\"]",
    "image_attr": "content"               // attribute for image URLs; "" = "src". "srcset" → take the largest candidate
  }
}
// SiteIn = { "domain", "label", "rules" }
```

Validation: `domain` must be a host (`^([a-z0-9-]+\.)+[a-z]{2,}$`); 409 on a second custom
rule for the same domain in a group; at least one non-empty selector; each selector
≤ 300 chars and must compile (`github.com/andybalholm/cascadia` or `goquery`); 422 otherwise.

### Extraction

In `RunURLChain`, before the generic chain, resolve the rule: group custom rule for the
final URL's host (or a parent domain), else the built-in. Run it as the **first** extractor
(`Name: "site:<domain>"`) so its values win through the existing fill-if-empty `mergeInto`.
Text = trimmed text content, or the `content` attribute for `<meta>`. Images = attribute
values resolved with `resolveRef` against the final URL. Then the generic chain fills what
is still empty. Add the rule's name to `url_diagnostics.contributors`.

### Built-ins to ship (seed in code, `importsvc/sites/`)

Start with the shops whose pages already parse: verify each with a product URL from a real
fetch, then add selectors only where JSON-LD/OG miss a field:

- `soliver.de` / `soliver.com`: generic chain is enough (JSON-LD + og:image). Seed with
  `images: meta[property="og:image"]`, `image_attr: content`. The CDN URLs have no file
  extension, so never filter images by extension.
- `tom-tailor.de`, `aboutyou.de`, `c-and-a.com`: JSON-LD present; seed images selectors
  (no og:image on About You / C&A).
- `zalando.de`, `zara.com`, `hm.com`, `mango.com`, `uniqlo.com`: need WI3, not only selectors.

## WI3 — Bot-protected / client-rendered shops (Zara first) — partly fixed 2026-10-19

1. ✅ *Fixed 2026-10-19* (`fetch.go looksLikeChallenge`, body ≤32 KiB). **Classify challenges as `blocked`.** A 200 whose body is tiny and contains
   `bm-verify`, `_abck`, `cf-chl`, `challenge-platform`, or a `<meta http-equiv="refresh">`
   with no product markup should return `outcome: "blocked"`. The app already shows
   "This site blocked the request. Try pasting the details instead." for it, and offers
   the shop-rules button.
2. ⛔ *Not built 2026-10-19: the JSON endpoint is 403 for server fetches.* **Zara / Inditex adapter.** The product page id is in the URL (`...-p01234567.html`,
   plus `?v1=<variant>`). Inditex sites expose product JSON
   (`/<cc>/<lang>/products-details?productIds=<id>&ajax=true`, or the page with
   `?ajax=true`), which has `name`, `price` (in cents), `detail.colors[].name` and
   `xmedia` paths for the images (`https://static.zara.net/photos/<path>/w/1024/<name>.jpg`).
   Behind the same Akamai protection, so it may need a browser-like request profile or a
   headless render (below). Verify from the production host before you build it.
3. ⏸ *Not built 2026-10-19.* **Optional headless render.** For shops whose rule has `"render": true` (new optional
   rule flag), fetch via a headless Chromium sidecar (e.g. `chromedp`, or a Browserless
   container) with the same SSRF limits and a 15 s budget. This is the generic fix for
   Zara/H&M/Uniqlo/Zalando. It costs RAM, so make it a host setting that is off by default.
4. ✅ *Fixed 2026-10-19.* Raise `MaxBodyBytes` from 2 MiB to ~4 MiB for HTML: product pages on the probed shops
   run 420–750 KB, and the JSON-LD block is often near the end of the page.

## Contract notes for the app

- `images` in the stage response stays `omitempty`; the app defaults to `[]`.
- `site_rules` capability absent ⇒ the app hides all shop-rule UI.
- Built-in sites are read-only. The app's "Customize" creates a custom copy for the same
  domain via POST (the custom rule wins).
