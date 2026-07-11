# Phase 64: Subscription Tracker Models & Data Layer - Context

**Gathered:** 2026-05-22
**Status:** Ready for planning

<domain>
## Phase Boundary

Build the complete data layer for the Subscription Tracker module: API path constants, Freezed models, repository, and all Riverpod controllers. No UI screens in this phase. The subscription tracker tracks household recurring expenses (Netflix, gym, insurance, etc.) — it is NOT the app's IAP/Stripe payment system (which lives in `lib/features/payments/`).

Reference implementation: `/home/kinan/Other/Develope/Hoomi-Test/hoomi/modules/subscriptions`

### Deliverables

1. **API path constants** — `lib/core/api/subscription_tracker_api_paths.dart`
2. **Freezed models** — `lib/features/subscription_tracker/models/subscription_tracker_models.dart`
3. **Repository** — `lib/features/subscription_tracker/data/subscription_tracker_repository.dart`
4. **Controllers** (3 files):
   - `subscription_tracker_list_controller.dart` — list with category/status filter, search, create mutation
   - `subscription_tracker_detail_controller.dart` — family provider by ID, lifecycle actions (cancel/reactivate/pause/resume), update, delete
   - `subscription_tracker_stats_provider.dart` — FutureProviders for stats, upcoming, monthly history, categories
5. **Route registration** — modify `app_router.dart` to add `/subscription-tracker` nested routes + premium gate
6. **Navigation destination** — modify `navigation_destinations.dart`: update existing `subscriptions` entry (id/route/label) to point to `/subscription-tracker`
7. **Localization keys** — add ~45 subscription tracker keys to `app_en.arb` and `app_ar.arb`

### Backend API Endpoints (all under /api/v1/)

- GET/POST `/subscriptions` — list (optional `?category=X&active=bool`) / create
- GET `/subscriptions/categories` — distinct categories for group
- GET `/subscriptions/stats` — aggregated stats (monthly/yearly totals, by-category, by-currency)
- GET `/subscriptions/upcoming` — next 7 days renewals
- GET/PUT/DELETE `/subscriptions/{id}` — get/update/delete
- POST `/subscriptions/{id}/cancel` — soft cancel (sets cancelled_at, auto_renew=false)
- POST `/subscriptions/{id}/reactivate` — reactivate (clears cancelled_at, auto_renew=true)
- POST `/subscriptions/{id}/pause` — pause (sets paused_at, optional paused_until)
- POST `/subscriptions/{id}/resume` — resume (clears paused_at, paused_until)
- GET `/subscriptions/monthly-history` — last 12 months spend reconstruction

### Data Model

**TrackedSubscription:** name, provider, url, icon, category, amount (double), currency, billingCycle (weekly|monthly|quarterly|yearly|custom), customDays, nextBilling, startedAt, cancelledAt, autoRenew, paymentMethod, contractDuration, cancelBy, notes, pausedAt, pausedUntil, visibility. Computed: monthlyAmount, isPaused, isCancelled, isActive.

**Stats DTOs:** SubscriptionTrackerStats (monthlyTotal, yearlyTotal, lastMonthTotal, activeCount, cancelledCount, nextPayment, byCategory, byCurrency), CategoryTotal (category, total, count), CurrencyTotal (currency, total, count), MonthlySpend (month, year, total).

</domain>

<decisions>
## Implementation Decisions

### Naming Convention
- **D-01:** Feature directory: `lib/features/subscription_tracker/`. Route: `/subscription-tracker`. This avoids collision with existing `/subscriptions` (PaywallScreen) and `lib/features/payments/` (IAP system).
- **D-02:** Model prefix: `TrackedSubscription` (not `Subscription`) to avoid name collision with payment system's `SubscriptionStatus`/`SubscriptionTier`.
- **D-03:** Localization key prefix: `subTracker*` to avoid collision with existing `subscription*` keys.

### Navigation Destination
- **D-04:** Update existing `subscriptions` destination in `navigation_destinations.dart` (line 154-162) — change `id` to `subscriptionTracker`, `route` to `/subscription-tracker`, keep `Icons.receipt_long_outlined`, add `requiresPremium: true`. The PaywallScreen is reached via redirect, not via module drawer.

### Controller Architecture
- **D-05:** ListController uses filter pattern from `food_controller.dart` with category and active/cancelled/paused status filters.
- **D-06:** DetailController has lifecycle action methods: `cancel()`, `reactivate()`, `pause(DateTime? until)`, `resume()` — each calls repository then reloads detail.
- **D-07:** Stats use `FutureProvider.autoDispose` (4 separate providers for stats, upcoming, monthlyHistory, categories).

### Claude's Discretion
- Billing cycle `monthlyAmount` computation: weekly×4.33, quarterly÷3, yearly÷12, custom→(amount÷customDays)×30.44
- `isPaused` getter: `pausedAt != null && cancelledAt == null`
- `isCancelled` getter: `cancelledAt != null`
- `isActive` getter: `!isPaused && !isCancelled`
- DateTime/num nullable handling: same converters as food/supplies models

</decisions>

<existing_patterns>
## Key Reference Files

| Purpose | Path |
|---------|------|
| Freezed model pattern | `lib/features/food/models/food_models.dart` |
| Repository pattern | `lib/features/food/data/food_repository.dart` |
| List controller pattern | `lib/features/food/data/food_controller.dart` |
| Detail controller (family) | `lib/features/supplies/data/supplies_detail_controller.dart` |
| Stats provider pattern | `lib/features/food/data/food_stats_provider.dart` |
| Router structure | `lib/core/routing/app_router.dart` |
| Nav destinations | `lib/core/routing/navigation_destinations.dart:154-162` |
| Premium gate pattern | `lib/core/routing/app_router.dart:298-302` |
| Existing payments feature | `lib/features/payments/` (DO NOT confuse with this module) |

</existing_patterns>
