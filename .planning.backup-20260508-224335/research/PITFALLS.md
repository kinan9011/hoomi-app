# Pitfalls Research — Hoomi App

## Critical Pitfalls

### 1. Auto-Generated API Client Fragility
**Risk:** The `hoomi_api` package is auto-generated. Hand-editing it or depending on its internal structure will break on regeneration.

**Warning Signs:**
- Editing files inside `packages/hoomi_api/lib/` directly
- Casting to generated types in UI layer
- Tight coupling between UI and generated model field names

**Prevention:**
- Wrap ALL API calls in repository classes
- Map generated models to domain models in the repository layer
- NEVER import generated models directly in presentation layer
- Automate regeneration with a script: `dart run openapi-generator-cli generate ...`
- Add `.openapi-generator-ignore` for any necessary customizations

**Phase:** 1 (Core Infrastructure)

---

### 2. Token Management & 401 Handling
**Risk:** Mobile apps lose tokens, race-condition on token refresh, infinite redirect loops.

**Warning Signs:**
- User logged out randomly
- Multiple simultaneous 401 → multiple refresh attempts → token invalidation
- Token stored in plain SharedPreferences (insecure)

**Prevention:**
- Use `flutter_secure_storage` for token persistence
- Implement a Dio interceptor that queues concurrent 401s and refreshes ONCE
- Lock mechanism: only one refresh at a time, other requests wait
- Handle refresh failure → clear tokens → redirect to login

**Phase:** 2 (Authentication)

---

### 3. Responsive Layout Afterthought
**Risk:** Building phone-only and "adding responsive later" results in a complete rewrite.

**Warning Signs:**
- Hardcoded widths/heights everywhere
- `MediaQuery.of(context)` scattered through widget code
- No shared layout constants

**Prevention:**
- Build the adaptive shell FIRST (before feature screens)
- Use LayoutBuilder, not MediaQuery, at the component level
- Define breakpoints as constants
- Every screen must work at 320px (small phone) and 1920px (desktop) from day 1
- Test on multiple form factors every phase

**Phase:** 3 (Adaptive Shell)

---

### 4. Payment Integration Complexity
**Risk:** App Store rejection for using wrong payment method. RevenueCat / native IAP is complex with many edge cases.

**Warning Signs:**
- Using Stripe inside the mobile app for digital goods
- Not testing on real devices with sandbox accounts
- Ignoring receipt validation

**Prevention:**
- RevenueCat for ALL in-app digital purchases (mandatory for App Store compliance)
- Stripe ONLY for web checkout or backend-to-backend flows
- Test with Apple sandbox accounts + Google test tracks
- Handle edge cases: purchase pending, deferred, refunded, restored
- Backend subscription status is source of truth (RevenueCat → webhook → backend)

**Phase:** 8 (Subscription & Payment)

---

### 5. Over-Engineering Early
**Risk:** Building offline-first, caching layers, complex state machines before the core works.

**Warning Signs:**
- Adding Drift/Hive database in Phase 1
- Building sync engine before basic CRUD works
- Complex error retry logic before happy path exists

**Prevention:**
- Start with pure online-only: API call → display result
- Add caching only when users report performance/connectivity issues
- Keep first pass simple: loading → data → error states
- SharedPreferences for settings, API for everything else

**Phase:** All phases — discipline required

---

### 6. Monolithic Feature Screen
**Risk:** Building one massive screen per feature instead of composable widgets.

**Warning Signs:**
- ItemsScreen.dart > 500 lines
- Business logic mixed with UI
- Copy-pasting widget subtrees between screens

**Prevention:**
- Extract reusable widgets early (ItemCard, LocationPicker, TagChips)
- Keep screen files under 200 lines
- Business logic lives in providers/notifiers, NEVER in build methods
- Separate "container" widgets (fetch data) from "presentational" widgets (display data)

**Phase:** 4+ (Dashboard onwards)

---

### 7. Navigation State Loss on Resize
**Risk:** When window resizes (tablet rotation, desktop resize), navigation state resets.

**Warning Signs:**
- User navigates to item detail → rotates device → back to items list
- Selected tab resets when crossing breakpoint
- Scroll position lost on layout change

**Prevention:**
- GoRouter handles preservation but test cross-breakpoint navigation
- Use `StatefulShellRoute` for tab-based navigation
- Persist scroll positions with ScrollController + provider

**Phase:** 3 (Adaptive Shell)

---

### 8. Ignoring the 194-Endpoint Scale
**Risk:** Trying to build UI for all 194 endpoints at once, getting overwhelmed.

**Warning Signs:**
- Phase plans that try to cover 30+ endpoints each
- UI screens with too many features crammed in

**Prevention:**
- Fine granularity (chosen ✓) — many focused phases
- Each phase covers a cohesive feature group (5-15 endpoints)
- Priority: Items (20 endpoints) and Locations (7) before advanced features
- Many endpoints are admin-only — don't build UI for those

**Phase:** All phases — scope discipline

---

### 9. Self-Hosting URL Validation
**Risk:** Users enter invalid URLs, app gets stuck trying to connect, bad error messages.

**Warning Signs:**
- No URL validation before saving
- No connection test
- App hangs on bad URL without timeout

**Prevention:**
- Validate URL format before accepting
- Ping `/v1/status` endpoint to verify connectivity
- Show clear error: "Could not connect to server" with specific reason
- Allow easy reset back to cloud URL
- Connection timeout: 5 seconds max

**Phase:** 8 (Settings / Self-hosting)

---

### 10. Not Gating Features by Subscription
**Risk:** Building all features accessible, then trying to add paywall gates retroactively.

**Warning Signs:**
- No subscription check middleware
- Features work without checking `allowedModules`
- No free tier experience testing

**Prevention:**
- Build `SubscriptionGuard` widget early
- Check `subscriptionContext.allowedModules` before rendering module UI
- Design free vs paid experience from Phase 1
- Show "upgrade" prompts, not blank screens

**Phase:** 1 (Core Infrastructure — the guard), 8 (Subscription — the enforcement)

---
*Researched: 2026-04-16*
