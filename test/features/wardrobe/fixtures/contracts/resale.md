# Wardrobe Contract — Resale (Phase 5 freeze)

Backend source: `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe`
Handler: `backend/handlers/wardrobe_resale.go`
Service: `backend/service/resalesvc/`

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| GET | /api/v1/wardrobe/items/{id}/resale | `WardrobeResale.Get` (wardrobe_resale.go:35) | any authenticated group member | no | 200 | 400, 422 |
| POST | /api/v1/wardrobe/items/{id}/resale | `WardrobeResale.Create` (wardrobe_resale.go:61) | owner-only | no | 201 | 400, 403, 422 |
| PUT | /api/v1/wardrobe/items/{id}/resale | `WardrobeResale.Update` (wardrobe_resale.go:95) | owner-only | no | 200 | 400, 403, 404, 409, 422 |
| DELETE | /api/v1/wardrobe/items/{id}/resale | `WardrobeResale.Delist` (wardrobe_resale.go:128) | owner-only | no | 200 | 400, 403, 404, 409, 422 |
| POST | /api/v1/wardrobe/items/{id}/resale/reduce | `WardrobeResale.ReducePrice` (wardrobe_resale.go:155) | owner-only | no | 201 | 400, 403, 404, 409, 422 |
| POST | /api/v1/wardrobe/items/{id}/resale/sold | `WardrobeResale.MarkSold` (wardrobe_resale.go:190) | owner-only | no | 200 | 400, 403, 404, 409, 422 |
| POST | /api/v1/wardrobe/items/{id}/resale/unmark | `WardrobeResale.UnmarkSold` (wardrobe_resale.go:238) | owner-only | no | 200 | 400, 403, 404, 409, 422 |
| GET | /api/v1/wardrobe/items/{id}/resale/description | `WardrobeResale.Description` (wardrobe_resale.go:267) | any authenticated group member | no | 200 | 400, 404, 422 |
| GET | /api/v1/wardrobe/items/{id}/resale/export | `WardrobeResale.Export` (wardrobe_resale.go:305) | any authenticated group member | no | 200 | 400, 404, 422, 500 |
| POST | /api/v1/wardrobe/items/{id}/resale/photos | `WardrobeResale.AddPhoto` (wardrobe_resale.go:364) | owner-only | no | 201 | 400, 403, 404, 409, 422 |
| DELETE | /api/v1/wardrobe/items/{id}/resale/photos/{photoID} | `WardrobeResale.RemovePhoto` (wardrobe_resale.go:398) | owner-only | no | 200 | 400, 403, 404, 409, 422 |

## Supported Shapes
- `kleinanzeigen`, `vinted`, `ebay`
