# Wardrobe Contract — Trips & Packing (Phase 5 freeze)

Backend source: `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe`
Handler: `backend/handlers/wardrobe_trip.go`
Service: `backend/service/packingsvc/`

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| POST | /api/v1/wardrobe/trips | `WardrobeTrip.CreateTrip` (wardrobe_trip.go:61) | owner-only | no | 201 | 400, 403, 422 |
| GET | /api/v1/wardrobe/trips | `WardrobeTrip.ListTrips` (wardrobe_trip.go:93) | any authenticated group member | no | 200 | 422 |
| GET | /api/v1/wardrobe/trips/{id} | `WardrobeTrip.GetTrip` (wardrobe_trip.go:104) | any authenticated group member | no | 200 | 400, 404, 422 |
| PUT | /api/v1/wardrobe/trips/{id} | `WardrobeTrip.UpdateTrip` (wardrobe_trip.go:135) | owner-only | no | 200 | 400, 403, 404, 422 |
| DELETE | /api/v1/wardrobe/trips/{id} | `WardrobeTrip.DeleteTrip` (wardrobe_trip.go:187) | owner-only | no | 200 | 400, 403, 404, 422 |
| POST | /api/v1/wardrobe/trips/{id}/items | `WardrobeTrip.AddPackItem` (wardrobe_trip.go:224) | owner-only | no | 201 | 400, 403, 404, 422 |
| DELETE | /api/v1/wardrobe/trips/{id}/items/{packItemID} | `WardrobeTrip.RemovePackItem` (wardrobe_trip.go:264) | owner-only | no | 200 | 400, 403, 404, 422 |
| PATCH | /api/v1/wardrobe/trips/{id}/items/{packItemID}/state | `WardrobeTrip.UpdatePackItemState` (wardrobe_trip.go:298) | owner-only | no | 200 | 400, 403, 404, 422 |
| POST | /api/v1/wardrobe/trips/{id}/items/from-look | `WardrobeTrip.AddItemsFromLook` (wardrobe_trip.go:338) | owner-only | no | 201 | 400, 403, 404, 422 |
| POST | /api/v1/wardrobe/trips/{id}/warnings | `WardrobeTrip.EvaluateWarnings` (wardrobe_trip.go:374) | owner-only | no | 200 | 400, 403, 404, 422 |
| POST | /api/v1/wardrobe/trips/{id}/warnings/dismiss | `WardrobeTrip.DismissFinding` (wardrobe_trip.go:409) | owner-only | no | 200 | 400, 403, 404, 422 |

## Enums
- `LuggageCapacity`: `carry_on`, `small`, `medium`, `large`
- `PackState`: `planned`, `packed`, `missing`, `returned`
- `PackSource`: `manual`, `from_look`
- `FindingSource`: `rule`, `advisory`
