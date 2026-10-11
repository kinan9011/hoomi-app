# Wardrobe Contract — Duplicate & Similarity Detection (Phase 5 freeze)

Backend source: `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe`
Handler: `backend/handlers/wardrobe_dedup.go`
Service: `backend/service/dedupsvc/`

## Route inventory

| Method | Path (absolute, `/api/v1` prefix) | Handler func (file:line) | Auth (actual, verified in code) | module.json declared? | Success codes | Failure codes |
|---|---|---|---|---|---|---|
| POST | /api/v1/wardrobe/dedup/compare | `WardrobeDedup.Compare` (wardrobe_dedup.go:45) | any authenticated group member | no | 200 | 400, 422 |
| POST | /api/v1/wardrobe/dedup/dismiss | `WardrobeDedup.Dismiss` (wardrobe_dedup.go:80) | owner-only | no | 200 | 400, 403, 422 |
| GET | /api/v1/wardrobe/dedup/flag | `WardrobeDedup.FlagStatus` (wardrobe_dedup.go:113) | any authenticated group member | no | 200 | 422 |
| PUT | /api/v1/wardrobe/dedup/flag | `WardrobeDedup.Flag` (wardrobe_dedup.go:133) | owner-only | no | 200 | 400, 403, 409, 422 |
| POST | /api/v1/wardrobe/dedup/precision | `WardrobeDedup.LogPrecision` (wardrobe_dedup.go:174) | owner-only | no | 201 | 400, 403, 422 |

## Enums
- `SignalKind`: `exact`, `perceptual`
