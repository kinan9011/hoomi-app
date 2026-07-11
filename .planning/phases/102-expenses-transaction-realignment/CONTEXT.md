# Phase 102 — Context

**Goal:** Transaction model + sub-resource realignment. Split `TransactionCreate`/`Out` shapes, align enums, add splits/calendar/map/dup-check/location/pictures/tags/batch models + repository methods.

**Source of truth:** `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml` (lines 1969-2185 + 301-731)

**Backend DTOs (verbatim shapes):**

- `TransactionType` (string enum): `income | expense | transfer | modify_balance`
- `TransactionStatus` (string enum): `cleared | pending | reconciled`
- `TransactionCreate` (line 1975) — required: `type, accountId, amount, destAmount, transactionTime, timezoneUtcOffset, comment, hideAmount, scheduledCreated`; optional: `destAccountId, categoryId, geoLongitude, geoLatitude, locationName, merchant, status, referenceId, batchId`. NOTE: NO `payee`, NO `date`, NO `sourceAccountId`, NO `destinationAmount`, NO `rate` — backend uses `merchant`, `transactionTime` (Int64String ms), `destAccountId`, `destAmount`, `exchangeRate` (only in Out).
- `TransactionUpdate` (line 2029) — all optional: `accountId, destAccountId, categoryId, amount, destAmount, transactionTime, timezoneUtcOffset, comment, hideAmount, geoLongitude, geoLatitude, locationName, merchant, status, referenceId`. NO `type`, NO `payee`, NO `date`.
- `TransactionOut` (line 2064) — required: `id, type, accountId, amount, destAmount, transactionTime, timezoneUtcOffset, comment, hideAmount, scheduledCreated, merchant, status, exchangeRate, referenceId, tags, createdAt, updatedAt`; optional: `destAccountId, categoryId, relatedId, geoLongitude, geoLatitude, locationName, splitLines`. NO `payee`, NO `date`, NO `sourceAccountId`, NO `destinationAmount`, NO `rate`.
- `TransactionSplitLine` (line 2012) — required: `categoryId, amount`; categoryId nullable.
- `TransactionCreateWithSplits` (line 2021) — all of `TransactionCreate` + optional `splits: List<TransactionSplitLine>`.
- `CalendarOut` (line 2125) — `days: Map<String, List<TransactionOut>>` (ISO date keys).
- `TransactionMapPoint` (line 2134) — `id, transactionTime, amount, comment, geoLongitude, geoLatitude, locationName, type, category_name`.
- `DuplicateCheckOut` (line 2147) — `isDuplicate: bool, existingTransactionId: String?`.
- `SetLocationRequest` (line 2153) — required: `geoLongitude, geoLatitude, locationName`.
- `BatchDeleteRequest` (line 2160) — required: `ids: List<UUID>`.
- `PictureOut` (line 2171) — required: `id, transactionId, groupId, storageBackend, storagePath, originalFilename, fileSize, mimeType, deleted, createdAt, updatedAt`. File size is Int64String.
- `TagOut` (line 2235) — needed because `TransactionOut.tags` references it; also for `AssignTagsRequest` response. Required: `id, name, color, displayOrder, hidden, deleted, createdAt, updatedAt`; optional: `tagGroupId`.
- `AssignTagsRequest` (line 2251) — required: `tagIds: List<UUID>`.

**Backend routes (mounted in `routes_expenses.go`):**

| Method | Path | Returns |
|---|---|---|
| DELETE | `/expenses/transactions/batch` | 204 |
| GET | `/expenses/transactions/calendar` | `CalendarOut` |
| GET | `/expenses/transactions/export` | text/csv (or tsv/zip) |
| GET | `/expenses/transactions/map` | `List<TransactionMapPoint>` |
| GET | `/expenses/transactions/duplicate-check` | `DuplicateCheckOut` (query: `amount, dateMs, merchant`) |
| GET | `/expenses/transactions/{id}/tags` | `List<TagOut>` |
| PUT | `/expenses/transactions/{id}/tags` | 204 (body: `AssignTagsRequest`) |
| PUT | `/expenses/transactions/{id}/location` | 204 (body: `SetLocationRequest`) |
| GET | `/expenses/transactions/{id}/pictures` | `List<PictureOut>` |
| POST | `/expenses/transactions/{id}/pictures` | 201 (multipart `file=...`) → `PictureOut` |
| DELETE | `/expenses/transactions/{id}/pictures/{pictureId}` | 204 |

**Flutter current state (Phase 101 baseline):**
- `TransactionOut` already realigned to backend (`accountId, comment, sourceAccountId, destinationAccountId, destinationAmount, rate, date` — partial, wrong names).
- `TransactionCreate` shape wrong: still has `payee, comment, date, sourceAccountId, destinationAccountId, destinationAmount, rate` (none of those are in backend `TransactionCreate`).
- `TransactionType` enum missing `modify_balance` value.
- No `TransactionStatus` enum.
- `ExpensesApiPaths` already has all the new sub-resource constants.
- Repository only has basic CRUD + sub-resource path constants; no method bodies yet for new endpoints.

**Constraints:**
- No backend changes — consume API as-is.
- All previous 27 tests must still pass after refactor.
- `flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/` must remain clean.
- Models use `@JsonSerializable(fieldRename: FieldRename.snake)` (matching backend snake_case JSON keys).
- Monetary fields `Int64String` → Dart `String` (already convention).
- Timestamps `Int64String` (ms epoch) → Dart `String` (parse via `DateTime.fromMillisecondsSinceEpoch(int.parse(s))` if needed; stored as String to preserve precision).
- DateTime fields (`createdAt`, `updatedAt`) → Dart `DateTime?` via existing `_nullableDateTimeFromJson` helper.
- For backward-compat with the existing list/detail/form screens, add derived getters on `TransactionOut`: `date` (DateTime? from `transactionTime` Int64String) and keep `merchant` field. The form screen will be updated to construct `TransactionCreate` with `merchant` (was `payee`) and `transactionTime` (was `date`, converted to ms).

**Lock decisions:**

1. **Field rename — TransactionOut**:
   - `payee` → `merchant` (String, default `''`)
   - `date` → `transactionTime` (String Int64String ms; keep derived `date` getter for list/detail screens)
   - `destinationAccountId` → `destAccountId` (String?)
   - `destinationAmount` → `destAmount` (String?)
   - `rate` → `exchangeRate` (String?)
2. **Field rename — TransactionCreate**:
   - Drop `payee` (was wrong), `date` (was wrong), `sourceAccountId` (never in backend), `destinationAccountId`, `destinationAmount`, `rate`
   - Add `destAccountId`, `destAmount`, `transactionTime`, `timezoneUtcOffset`, `hideAmount`, `scheduledCreated`, `geoLongitude`, `geoLatitude`, `locationName`, `merchant`, `status`, `referenceId`, `batchId`
   - Required fields per backend: `type, accountId, amount, destAmount, transactionTime, timezoneUtcOffset, comment, hideAmount, scheduledCreated`
3. **Field rename — TransactionUpdate**:
   - Drop `payee`, `date`
   - Add `destAccountId`, `destAmount`, `transactionTime`, `timezoneUtcOffset`, `hideAmount`, `geoLongitude`, `geoLatitude`, `locationName`, `merchant`, `status`, `referenceId`
   - All fields optional (PATCH semantics)
4. **Enums**:
   - `TransactionType`: add `modify_balance`
   - New `TransactionStatus`: `cleared, pending, reconciled`
5. **New models**: `TransactionSplitLine`, `TransactionCreateWithSplits`, `CalendarOut`, `TransactionMapPoint`, `DuplicateCheckOut`, `SetLocationRequest`, `BatchDeleteRequest`, `PictureOut`, `TagOut` (dependency), `AssignTagsRequest` (dependency).
6. **Repository — 11 new methods** (API-03 + API-04):
   - `batchDeleteTransactions(BatchDeleteRequest)` → DELETE
   - `fetchTransactionCalendar({query})` → GET
   - `exportTransactionsCsv({query})` → GET (returns `String` body)
   - `fetchTransactionsMap({query})` → GET
   - `checkTransactionDuplicate({query})` → GET (query: `amount, dateMs, merchant`)
   - `setTransactionLocation(id, SetLocationRequest)` → PUT
   - `assignTransactionTags(id, AssignTagsRequest)` → PUT
   - `getTransactionTags(id)` → GET (returns `List<TagOut>`)
   - `fetchPictures(txId)` → GET
   - `uploadPicture(txId, filePath)` → POST multipart
   - `deletePicture(txId, pictureId)` → DELETE
7. **No new UI screens** (data-layer only). Update 3 transaction screens (list, detail, form) for field renames + `TransactionCreate` shape change.
8. **DELETE-with-body**: `batchDeleteTransactions` uses `dio.delete(url, data: body)` — README explicitly warns against FormData for this endpoint.
9. **Multipart upload**: reuse `MultipartFile.fromFile` + `FormData.fromMap({'file': ...})` pattern (matches `items_repository.dart:208`).

**Out-of-scope (deferred):**
- Tag/TagGroup full model family (Phase 103) — except minimal `TagOut` + `AssignTagsRequest` required by TransactionOut.tags
- Receipt OCR (`ReceiptResult`) → Phase 107
- Statistics models → Phase 108