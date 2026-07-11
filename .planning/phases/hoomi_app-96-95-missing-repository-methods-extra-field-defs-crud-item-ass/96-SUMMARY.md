# Phase 96: Missing repository methods — Summary

**Phase:** 96
**Goal:** Add `ExtraFieldDef*` CRUD repository coverage and cross-module label methods (`fetchItemLabel`, `fetchAssetLabel`) plus the spool label print-mode rewrite (POST → GET `?print=true`).
**Status:** ✅ Complete
**Shipped:** 2026-07-11

## Sub-plans

| Sub-plan | Name | Status | Tests | Files changed |
|---|---|---|---:|---|
| 96-01 | Extra-field-defs models + 4 CRUD repository methods | ✅ | 17 (9 model + 8 repo) | `printing_models.dart` (+3 Freezed classes), `printing_repository.dart` (+4 methods), 2 new test files |
| 96-02 | Cross-module labels + spool label `?print=true` GET | ✅ | 9 | `printing_repository.dart` (+2 methods), `printing_label_sheet.dart` (POST→GET switch) |

**Total new tests:** 26 (now 116 in `data`+`models` packages; ~141 in full `printing` test dir).

## What shipped

### 96-01 — Extra-field-defs

Repository previously exposed **path constants** but **no methods** for the 4 extra-field-defs endpoints. After this phase:

```dart
Future<List<ExtraFieldDefOut>> fetchExtraFieldDefs({
  String? entity,  // 'manufacturer'|'filament'|'spool' — divergence #21 inline error
  CancelToken? cancelToken,
});
Future<ExtraFieldDefOut> createExtraFieldDef(ExtraFieldDefCreate req, ...);
Future<ExtraFieldDefOut> updateExtraFieldDef(String id, ExtraFieldDefUpdate req, ...);
Future<void> deleteExtraFieldDef(String id, ...);
```

DTOs added to `printing_models.dart`:
- `ExtraFieldDefCreate` — `entityType, name, fieldType, unit?, defaultValue?, choices[], multiChoice, sortOrder`
- `ExtraFieldDefUpdate` — same minus `entityType` (immutable per backend validator)
- `ExtraFieldDefOut` — adds `id, createdAt, updatedAt`

Special handling per divergence #22: `choices` JSON field defaults to `[]` when missing — repository doesn't enforce (relying on backend normalization); model round-trip preserves string list.

Divergence #25 (inline 404 error) — repository maps any 4xx/5xx to `AppException` (matches existing pattern); fine-grained error parsing is a future enhancement.

### 96-02 — Cross-module labels

Repository now offers three label methods:

```dart
Future<Uint8List> fetchSpoolLabel(String id, {bool print = false, ...});
Future<Uint8List> fetchItemLabel(String id, ...);    // NEW (was path-only)
Future<Uint8List> fetchAssetLabel(String id, ...);   // NEW (was path-only)
```

`fetchSpoolLabel(print: true)` sends `?print=true` query param per `docs/api/labels.md` — host returns PDF bytes for the printer. The old `printSpoolLabel(...)` POST method is **deleted**; `printing_label_sheet.dart` Print button now calls `fetchSpoolLabel(id, print: true)`.

All three methods return PNG/PDF bytes as `Uint8List` via Dio's `ResponseType.bytes`.

## Divergence compliance (advanced)

| # | Status | Notes |
|---|---|---|
| 21 | ⚠️ partial | extra-field-defs `?entity=...` query is supported; inline 404-error envelope not parsed (treated as generic 4xx → AppException). Acceptable for current consumers; can revisit if richer UX needed. |
| 22 | ✅ | `choices` defaults to `[]` when missing/null/empty |
| 25 | ⚠️ partial | inline 404 on delete — same generic 4xx → AppException handling |

## Commits

```
074edb66 feat(96-02): cross-module labels + spool label GET ?print=true
98345a3f feat(96-01): extra-field-defs models + repository methods
[merge: 96 — 26 new tests]
```

## Out of scope (phases 97/98)

- Extra-field-defs CRUD UI screens (98)
- Item/asset label UI surfaces (98)
- Job fit-check + status enum UI restriction (97)
- Weight-adjust absolute UX (97)
- Printer URL ws://wss:// probe (97)
