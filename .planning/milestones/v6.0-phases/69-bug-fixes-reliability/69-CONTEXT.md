# Phase 69: Bug Fixes & Reliability - Context

**Gathered:** 2026-06-13
**Status:** Ready for planning
**Mode:** Auto-generated (--auto mode — all decisions at Claude's discretion)

<domain>
## Phase Boundary

Fix five confirmed runtime bugs:
- BUG-01: WebSocket `connected` state set before stream handshake completes
- BUG-02: Static `StreamSubscription` in `PaymentRepository` orphaned on provider re-creation
- BUG-03: `ErrorInterceptor.onError` calls `handler.reject()`, short-circuiting the auth interceptor so 401s never trigger auto-logout
- BUG-04: Forced unwraps on nullable state in `item_detail_controller.dart`, `label_sheet_controller.dart`, `pantry_expiry_widget.dart`
- BUG-05: `_scheduleUserFetchRetry` uses fixed 10-second delay with no exponential backoff

</domain>

<decisions>
## Implementation Decisions

### BUG-01: WebSocket Connected State Race
- **File:** `lib/core/websocket/websocket_service.dart`
- **Root cause:** `connectionState.value = WsConnectionState.connected` is set immediately after `WebSocketChannel.connect()`, before the WS handshake completes
- **Fix:** Move connected state assignment into `_channel.ready.then((_) { if (!_disposed) connectionState.value = WsConnectionState.connected; })`. Keep `WsConnectionState.connecting` while waiting for ready.
- **[auto] Chosen:** `_channel.ready.then()` — cleanest contract, no dependency on first message timing

### BUG-02: Static IAP StreamSubscription Leak
- **File:** `lib/features/payments/data/payment_repository.dart`
- **Root cause:** `static StreamSubscription<List<PurchaseDetails>>? _iapSub` — shared across all instances; orphaned when provider is re-created
- **Fix:**
  1. Remove `static` from `_iapSub` field → make it an instance variable
  2. Remove `const` from constructor (mutable instance variable incompatible with const)
  3. Add `void dispose()` that calls `_iapSub?.cancel(); _iapSub = null;`
  4. Update provider: `final repo = PaymentRepository(ref.read(dioProvider)); ref.onDispose(repo.dispose); return repo;`
- **[auto] Chosen:** Instance variable + `dispose()` + `ref.onDispose()` — minimal change, no new abstractions

### BUG-03: 401 Short-Circuited by ErrorInterceptor
- **File:** `lib/core/api/interceptors/error_interceptor.dart`
- **Root cause:** Dio processes `onError` interceptors in REVERSE add-order. `ErrorInterceptor` (added last) runs FIRST and calls `handler.reject()`, bypassing `AuthInterceptor.onError` which handles token refresh and auto-logout on 401.
- **Fix:** Change `handler.reject(err.copyWith(error: mappedError))` → `handler.next(err.copyWith(error: mappedError))` so the mapped error continues to `AuthInterceptor` which handles 401 → refresh → logout.
- **[auto] Chosen:** `handler.next()` — minimal targeted change, correct Dio interceptor semantics
- **No new files needed** — `AuthInterceptor` already has full 401 handling with `_refreshToken` and `onLogout`

### BUG-04: Forced Unwraps on Nullable State
- **Pattern for all fixes:** capture in local variable before use, so Dart flow analysis can verify non-null
- **`item_detail_controller.dart:251,257,277,288,290,295`:**
  - Replace `if (state.detail == null) return; ... state.detail!.xxx` with `final detail = state.detail; if (detail == null) return; ... detail.xxx`
  - In async methods (setPrimaryPhoto, patchQuantity), capture `state.detail` before the first `await` to avoid stale `state.detail!` after async gap
- **`label_sheet_controller.dart:128,132`:**
  - Line 128: `repaintKey.currentContext!` — context was already checked for null and stored in local `context`; change to `context.findRenderObject()` (context is already non-null at this point)
  - Line 132: `byteData!` — `toByteData()` can return null; add `if (byteData == null) { state = state.copyWith(isLoading: false, error: 'Failed to generate image'); return; }`
- **`pantry_expiry_widget.dart:22,26`:**
  - Line 22: `i.expiryDate!` inside where closure — use local: `final expiry = i.expiryDate; return expiry != null && expiry.difference(now).inDays <= 7;`
  - Line 26: `a.expiryDate!.compareTo(b.expiryDate!)` inside sort — safe logically (all items passed the where filter) but use `?? DateTime(0)` as fallback: `(a.expiryDate ?? DateTime(0)).compareTo(b.expiryDate ?? DateTime(0))`
- **[auto] Chosen:** Local variable capture pattern — clearest Dart idiom, eliminates race risk in async methods

### BUG-05: Fixed Delay Retry — No Backoff
- **File:** `lib/features/auth/auth_controller.dart`
- **Root cause:** `_scheduleUserFetchRetry` always retries after exactly 10 seconds; under persistent outage this fires repeatedly
- **Fix:**
  1. Add `int _userFetchRetryCount = 0;` instance variable alongside existing `_userFetchRetryTimer`
  2. Compute delay: `Duration(seconds: (2 * (1 << _userFetchRetryCount.clamp(0, 5))).clamp(2, 64))`
     - Sequence: 2s, 4s, 8s, 16s, 32s, 64s (max)
  3. After 5 failed retries (count >= 5), stop retrying — leave state as-is (already offline)
  4. Reset `_userFetchRetryCount = 0` on success in `_scheduleUserFetchRetry`
  5. Reset count in `dispose()` (already exists)
- **[auto] Chosen:** 2s base, double per attempt, 64s max, 5 retries max — standard mobile backoff profile

</decisions>

<existing_code_insights>
## Existing Code Insights

### Reusable Assets
- `AuthInterceptor.onError` — already complete 401 → refresh → logout logic; BUG-03 fix just needs to let errors reach it
- `WebSocketService` — already has `_disposed` guard and `_reconnectAttempts` tracking for reconnect backoff; reuse pattern for BUG-01
- `QueuedInterceptor` base class for `AuthInterceptor` — serializes concurrent 401 handling correctly
- `paymentRepositoryProvider` — already uses `Provider<PaymentRepository>((ref) { ... })` pattern; adding `ref.onDispose` is one line

### Established Patterns
- `final detail = state.detail; if (detail == null) return;` — use this everywhere for null-safe state access
- `ref.onDispose(() => thing.dispose())` — established pattern for resource cleanup in providers (see Phase 68 EventBus cleanup)
- `_userFetchRetryTimer` — existing timer infrastructure; extend with count variable

### Integration Points
- `dio_provider.dart` — no changes needed (BUG-03 fix is in ErrorInterceptor only)
- `payment_repository.dart:paymentRepositoryProvider` — update to non-const + ref.onDispose
</existing_code_insights>

<canonical_refs>
## Canonical Refs
- `.planning/AUDIT-REPORT.md` — source of truth for all BUG requirements
- `lib/core/api/interceptors/error_interceptor.dart` — BUG-03 target
- `lib/core/api/interceptors/auth_interceptor.dart` — BUG-03 reference (already correct)
- `lib/core/websocket/websocket_service.dart` — BUG-01 target
- `lib/features/payments/data/payment_repository.dart` — BUG-02 target
- `lib/features/items/data/item_detail_controller.dart` — BUG-04 target
- `lib/features/reports/ui/controllers/label_sheet_controller.dart` — BUG-04 target
- `lib/features/dashboard/ui/widgets/pantry_expiry_widget.dart` — BUG-04 target
- `lib/features/auth/auth_controller.dart` — BUG-05 target
</canonical_refs>
