# Supplies Consume Widget — Design

**Date:** 2026-07-16
**Status:** Approved
**Scope:** Frontend (lib/) only. Backend endpoint is a contract assumption.

## Problem

`SupplyItemDetailScreen` exposes restock (add stock) and CRUD on batches but no way to
record a consumption event against an item. Users need to decrement item-level stock
when a supply is used.

## Goals

- Inline item-level consume: pick a quantity, submit, decrement `item.quantity`.
- Mirror the existing restock flow for consistency (controller, repository, state).
- No new screen, no navigation; stay inside the detail page.

## Non-Goals

- Batch-level consumption (deferred — food already covers this pattern).
- Mark-as-fully-consumed (one-tap clear).
- Backend implementation (out of repo).

## API Contract (assumed)

```
PATCH /api/v1/supplies/items/{id}/consume
Content-Type: application/json
Body: { "quantity": <num> }
Response: 200 OK — SupplyItemOut (updated)
Errors:  400 (qty<=0), 409 (qty > available), 404 (item gone)
```

Uses PATCH for parity with `PATCH /api/v1/supplies/items/{id}/restock`.

## Data Model

Freezed class, parallels `SupplyRestockRequest`:

```dart
@freezed
class SupplyConsumeRequest with _$SupplyConsumeRequest {
  @JsonSerializable(explicitToJson: true)
  const factory SupplyConsumeRequest({
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) required num quantity,
    String? notes, // optional, reserved for future use; omit from payload if null
  }) = _SupplyConsumeRequest;

  factory SupplyConsumeRequest.fromJson(Map<String, dynamic> json) =>
      _$SupplyConsumeRequestFromJson(json);
}
```

## State (SuppliesDetailState extension)

- New field `consumeStatus: SuppliesMutationStatus`
- New field `consumeError: Object?`
- `copyWith` mirrors restock pattern
- `.initial(itemId)` sets `consumeStatus = idle`

## Controller

New method parallels `restockItem`:

```dart
Future<void> consumeItem(SupplyConsumeRequest request) async {
  state = state.copyWith(consumeStatus: submitting, clearConsumeError: true);
  try {
    await _repository.consumeSupplyItem(state.itemId, request, cancelToken: _cancelToken);
    await _loadDetail(refreshing: true);
    if (!mounted) return;
    if (state.status != SuppliesDetailStatus.failure) {
      state = state.copyWith(consumeStatus: SuppliesMutationStatus.success);
    }
  } on DioException catch (e) { /* mirror restockItem error handling */ }
  catch (error) { /* same */ }
}

void clearConsumeFeedback() { /* mirror clearRestockFeedback */ }
```

## Repository

```dart
Future<SupplyItemOut> consumeSupplyItem(
  String id,
  SupplyConsumeRequest request,
  {CancelToken? cancelToken},
) async {
  final response = await _guard(
    () => _dio.patch<Map<String, dynamic>>(
      PantryApiPaths.suppliesItemConsume(id),
      data: request.toJson(),
      cancelToken: cancelToken,
    ),
  );
  return SupplyItemOut.fromJson(response.data ?? const {});
}
```

Uses `PATCH` for state mutation, matching the restock endpoint convention.

## UI — Inline Stepper in Header Card

`SupplyItemDetailScreen._buildHeaderCard` gains a third row when `item.quantity > 0`:

```
[ − ]  [ qty TextField — "1" ]  [ + ]   [ Consume (FilledButton.danger) ]
```

Visual rules:

- Row sits **below** total stock label, above description.
- IconButtons disabled at boundaries: `−` disabled when qty <= 1, `+` disabled when qty >= item.quantity.
- Consume FilledButton uses `colors.danger` background.
- Disabled (greyed) when `consumeStatus == submitting`.
- Validation error renders inline inside TextField via `errorText`.
- Stepper row **hidden** entirely when `item.quantity <= 0` (item is fully consumed — `consumedAt` set or qty zero).

### Why no new widget file

The stepper is small, local to the header card, and not reusable. Inline
implementation in `_buildHeaderCard` keeps the diff tight. New widget only if a
later screen needs it (YAGNI).

## Screen Wiring (supply_item_detail_screen.dart)

```dart
ref.listen(
  suppliesDetailControllerProvider(itemId).select((s) => s.consumeStatus),
  (prev, next) {
    if (next == SuppliesMutationStatus.success) {
      controller.clearConsumeFeedback();
      if (context.mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.pantrySuppliesConsumeSuccess)));
      }
    } else if (next == SuppliesMutationStatus.failure) {
      if (context.mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.pantrySuppliesConsumeError)));
      }
    }
  },
);
```

Lives next to the existing delete listener. `_buildHeaderCard` receives the
local qty controller + helper callbacks (`_onIncrement`, `_onDecrement`,
`_onConsumePressed`).

## Localization (lib/l10n/app_{en,ar,de}.arb + .dart)

| Key                                  | en string                        |
|--------------------------------------|----------------------------------|
| `pantrySuppliesConsumeCta`           | "Consume"                        |
| `pantrySuppliesConsumeQtyLabel`      | "Quantity"                       |
| `pantrySuppliesConsumeQtyRequired`   | "Enter a valid quantity"         |
| `pantrySuppliesConsumeQtyTooLarge`   | "Quantity exceeds available"     |
| `pantrySuppliesConsumeSuccess`       | "Stock consumed"                 |
| `pantrySuppliesConsumeError`         | "Could not consume stock"        |

Mirrors the existing `foodConsume*` key style.

## Files Changed

1. `lib/core/api/pantry_api_paths.dart` — add `suppliesItemConsume(id)`.
2. `lib/features/supplies/models/supplies_models.dart` — add `SupplyConsumeRequest`.
3. `lib/features/supplies/models/supplies_models.{freezed,g}.dart` — regenerated.
4. `lib/features/supplies/data/supplies_repository.dart` — add `consumeSupplyItem`.
5. `lib/features/supplies/data/supplies_detail_controller.dart` — add state + `consumeItem` + `clearConsumeFeedback`.
6. `lib/features/supplies/ui/supply_item_detail_screen.dart` — stepper in header, listen for `consumeStatus`.
7. `lib/l10n/app_en.arb`, `app_ar.arb`, `app_de.arb`, regenerated `app_localizations*.dart`.

## Error Handling

- `qty <= 0` or non-numeric → inline `errorText`, no submit.
- `qty > item.quantity` → inline `errorText`, no submit (client-side guard).
- Repository exception (Dio) → `consumeStatus = failure`, SnackBar error.
- HTTP 409 (race: another tab consumed meanwhile) → controller's `_loadDetail` refreshes truth; SnackBar still shown.
- HTTP 404 → controller sets `detail = null` on next reload; existing `notFound` fallback renders.

## Testing

Skipped by default per YAGNI. Existing supply_detail widget test (if any) should
still pass — header card additions are additive.

## Open / Out of Scope

- Backend implementation of `POST /api/v1/supplies/items/{id}/consume`.
- Batch-level consume (FIFO drain across batches).
- "Mark as fully consumed" one-tap action (could use same endpoint with `quantity = item.quantity`).
- Audit log of consumption events.
