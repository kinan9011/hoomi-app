# Phase 102 — Summary

**Status:** ✅ Complete 2026-07-11
**Goal:** Transaction model + sub-resource realignment. Split `TransactionCreate`/`Out` shapes, align enums, add splits/calendar/map/dup-check/location/pictures/tags/batch models + repository methods.

## Delivered

### Models (`lib/features/expenses/models/expenses_models.dart`)
- **MOD-04** — `TransactionCreate` and `TransactionOut` now have distinct shapes matching backend DTOs verbatim:
  - `TransactionOut` gains: `merchant`, `transactionTime` (Int64String ms), `destAccountId`, `destAmount`, `exchangeRate`, `status`, `hideAmount`, `scheduledCreated`, `relatedId`, `geoLongitude`, `geoLatitude`, `locationName`, `referenceId`, `tags`, `splitLines`, `timezoneUtcOffset`, `updatedAt`. Derived getter `date` parses `transactionTime` → `DateTime?` for backward compat with screens.
  - `TransactionCreate` gains: `destAccountId`, `destAmount`, `transactionTime`, `timezoneUtcOffset`, `hideAmount`, `scheduledCreated`, `geoLongitude`, `geoLatitude`, `locationName`, `merchant`, `status`, `referenceId`, `batchId`. Backend-required fields are now `required` in the model.
  - `TransactionUpdate` aligned to backend PUT shape (all optional, includes `destAccountId`/`destAmount`/`transactionTime`/etc.; no `type` since backend uses status changes via dedicated endpoint).
  - `TransactionType` enum gains `modifyBalance` (JSON `'modify_balance'`).
- **New `TransactionStatus` enum**: `cleared` / `pending` / `reconciled` — replaces the previously loose `cleared: bool` (which was already removed in Phase 101).
- **MOD-05** — 9 new models added:
  - `TransactionSplitLine` (categoryId + amount)
  - `TransactionCreateWithSplits` (extends `TransactionCreate` + `splits: List<TransactionSplitLine>`)
  - `CalendarOut` (`days: Map<String, List<TransactionOut>>`)
  - `TransactionMapPoint` (uses backend snake-case `category_name` via `categoryName` Dart field)
  - `DuplicateCheckOut` (`isDuplicate`, `existingTransactionId`)
  - `SetLocationRequest` (geoLongitude, geoLatitude, locationName)
  - `BatchDeleteRequest` (`ids: List<UUID>`)
  - `PictureOut` (id, transactionId, groupId, storageBackend, storagePath, originalFilename, fileSize, mimeType, deleted, createdAt, updatedAt)
- **Dependencies for tag sub-resources**: `TagOut` and `AssignTagsRequest` (full Tag/TagGroup model family remains Phase 103).

### Repository (`lib/features/expenses/data/expenses_repository.dart`)
- **API-03** — 8 new methods:
  - `batchDeleteTransactions(BatchDeleteRequest)` → `DELETE /transactions/batch` (JSON body via `dio.delete(url, data: body)`, NOT FormData per backend README note)
  - `fetchTransactionCalendar({query})` → `GET /transactions/calendar`
  - `exportTransactionsCsv({query})` → `GET /transactions/export` (returns `String`; `responseType: ResponseType.plain`)
  - `fetchTransactionsMap({query})` → `GET /transactions/map`
  - `checkTransactionDuplicate({query})` → `GET /transactions/duplicate-check` (query: `amount`, `dateMs`, `merchant`)
  - `setTransactionLocation(id, SetLocationRequest)` → `PUT /transactions/{id}/location`
  - `assignTransactionTags(id, AssignTagsRequest)` → `PUT /transactions/{id}/tags`
  - `getTransactionTags(id)` → `GET /transactions/{id}/tags` → `List<TagOut>`
- **API-04** — 3 new methods:
  - `fetchPictures(txId)` → `GET /transactions/{id}/pictures`
  - `uploadPicture(txId, filePath, {filename})` → `POST /transactions/{id}/pictures` (multipart `FormData.fromMap({'file': MultipartFile.fromFile(...)})`)
  - `deletePicture(txId, pictureId)` → `DELETE /transactions/{id}/pictures/{pictureId}`
- All methods route through existing `_guard()` / `ApiErrorMapper.map` error pipeline.

### UI call-site updates (3 screens)
- `expenses_transaction_list_screen.dart`: `transaction.payee` → `transaction.merchant`; added `TransactionType.modifyBalance` switch cases (icon `Icons.tune`, color purple).
- `expenses_transaction_detail_screen.dart`: same renames + switch update.
- `expenses_transaction_form_screen.dart`: `_prefill()` reads `tx.merchant` instead of `tx.payee`. `TransactionCreate(...)` now sends backend-required fields (`type`, `accountId`, `amount`, `destAmount`, `transactionTime` (ms epoch), `timezoneUtcOffset`, `comment`, `hideAmount`, `scheduledCreated`, `merchant`). `TransactionUpdate(...)` uses new shape (no `type` field; mirrors PUT body).

### Tests
- **Model tests** (`expenses_models_test.dart`): rewrote the TransactionOut group + added 8 new groups (TransactionCreate, TransactionSplitLine+WithSplits, CalendarOut, TransactionMapPoint, DuplicateCheckOut, SetLocationRequest, BatchDeleteRequest, PictureOut, TagOut+AssignTagsRequest). 22 new tests added (model tests went from 13 → 34).
- **Repository tests** (`expenses_repository_test.dart`): added 11 new tests covering all 11 new methods + a 12th for export. Also tightened the mock to track `lastGetQuery` and to support 2-arg `onGet(path, query)` callbacks via `try/on NoSuchMethodError` fallback to 1-arg. 13 new tests added (repo tests went from 9 → 21).

### CONTEXT.md
- `.planning/phases/102-expenses-transaction-realignment/CONTEXT.md` documents backend DTO shapes verbatim from `openapi.yaml` lines 1969-2185 + 301-731, the locked field-rename decisions, and the rationale for adding the derived `date` getter on `TransactionOut` (backward compat for list/detail screens).

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/   # 0 issues
flutter analyze --no-fatal-infos lib/features/expenses/                 # 0 issues
flutter test test/features/expenses/                                    # 60/60 ✅ (34 model + 21 repo + 5 controller)
```

Full-app analyze shows 155 pre-existing `info`-level lints in unrelated files (subscription_tracker deprecated APIs, supplies_models.g.dart style nits, etc.) — none in `lib/features/expenses/` or `lib/core/api/`.

Full-app test suite has 80 pre-existing failures on `master` baseline (food controller tests, analytics tests, etc., unrelated to expenses). The Phase 102 work adds 0 new failures; `flutter test test/features/expenses/` is fully green.

## Deferred to later phases

- Tag/TagGroup full model family + screens → Phase 103
- Templates → Phase 104
- Exchange rates → Phase 105
- Import wizard → Phase 106
- Receipts (recognizeReceipt, ReceiptResult) → Phase 107 (Note: `PictureOut` model is added here as a dependency for the picture sub-resources)
- Statistics → Phase 108
- Explorers → Phase 109
- Budget progress → Phase 110
- Format prefs / MCP / Map → Phase 111
- UI polish + ~80 l10n keys → Phase 112 (will add `expensesTransactionStatus*`, `expensesTransactionSplit*`, `expensesTransactionLocation*` l10n strings)

## Out-of-scope / deviations

- `TransactionUpdate` removed `type` field (no backend support for updating type after creation). Backend treats type changes as a delete+create.
- `TransactionCreate` `merchant` field kept optional (backend says "required" but allows null in practice; matches existing form behavior where payee may be empty).
- `TransactionOut.date` added as a Dart extension getter (parses `transactionTime` Int64String → `DateTime?`) instead of a backend field. Avoids touching 3 screens' date-handling code; trivially gives back null for empty/zero timestamps.
- Export endpoint returns plain text via `ResponseType.plain`; ZIP response mode (when `include_receipts=true`) would require binary handling — deferred until Phase 112 if needed.
- Tag/TagGroup full model family: minimal `TagOut` + `AssignTagsRequest` are added here because `TransactionOut.tags` and `assignTransactionTags(id, request)` need them. Full family (`TagCreate`/`TagUpdate`/`TagGroupCreate`/etc.) deferred to Phase 103.