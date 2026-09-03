# Wardrobe Contract — Wishlist (Phase 5 freeze)

Backend source: `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe`
Handler: `backend/handlers/wardrobe_wishlist.go`
Service: `backend/service/wishlistsvc/`

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| POST | /api/v1/wardrobe/wishlist | `WardrobeWishlist.CreateWishlist` (wardrobe_wishlist.go:68) | owner-only | no | 201 | 400, 403, 422 |
| GET | /api/v1/wardrobe/wishlist | `WardrobeWishlist.ListWishlist` (wardrobe_wishlist.go:103) | any authenticated group member | no | 200 | 422 |
| GET | /api/v1/wardrobe/wishlist/{id} | `WardrobeWishlist.GetWishlist` (wardrobe_wishlist.go:115) | any authenticated group member | no | 200 | 400, 404, 422 |
| PUT | /api/v1/wardrobe/wishlist/{id} | `WardrobeWishlist.UpdateWishlist` (wardrobe_wishlist.go:146) | owner-only | no | 200 | 400, 403, 404, 409, 422 |
| DELETE | /api/v1/wardrobe/wishlist/{id} | `WardrobeWishlist.DeleteWishlist` (wardrobe_wishlist.go:206) | owner-only | no | 200 | 400, 403, 404, 422 |
| POST | /api/v1/wardrobe/wishlist/{id}/price-events | `WardrobeWishlist.AddPriceEvent` (wardrobe_wishlist.go:242) | owner-only | no | 201 | 400, 403, 404, 422 |
| GET | /api/v1/wardrobe/wishlist/{id}/price-events | `WardrobeWishlist.ListPriceEvents` (wardrobe_wishlist.go:289) | any authenticated group member | no | 200 | 400, 422 |
| GET | /api/v1/wardrobe/wishlist/{id}/advice | `WardrobeWishlist.ComputeAdvice` (wardrobe_wishlist.go:306) | any authenticated group member | no | 200 | 400, 404, 422 |
| POST | /api/v1/wardrobe/wishlist/{id}/fulfill | `WardrobeWishlist.MarkFulfilled` (wardrobe_wishlist.go:326) | owner-only | no | 200 | 400, 403, 404, 422 |

## Enums
- `Priority`: `low`, `medium`, `high`
- `Availability`: `in_stock`, `backorder`, `discontinued`
