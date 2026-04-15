# Stack Research — Hoomi App

## Recommended 2025/2026 Stack

### Core Framework
- **Flutter 3.x / Dart 3.11+** — Already in scaffold. Single codebase for mobile, tablet, desktop, web.
- **Confidence:** ✅ High — industry standard for cross-platform

### State Management
- **flutter_riverpod ^2.5.1** — Already in scaffold. Industry standard for 2025.
  - Use `riverpod_generator` (`@riverpod`) for code gen to reduce boilerplate
  - `AsyncNotifier` / `FutureProvider` for async state
  - `ref.watch` for UI, `ref.read` for callbacks, `ref.listen` for side effects
- **Confidence:** ✅ High — best DI + reactive state for Flutter

### Navigation
- **go_router ^14.1.4** — Already in scaffold. Official Flutter recommendation.
  - Declarative route tree
  - Named routes for type safety
  - `redirect` callback for auth guards
  - Support for deep linking (important for web)
  - Nested navigation for shell routes (tabs/sidebars)
- **Confidence:** ✅ High — official recommendation

### HTTP / API Client
- **dio ^5.4.3+1** — Already in scaffold. Industry standard.
  - Interceptors for auth token injection (JWT Bearer)
  - Request cancellation & retries for mobile networks
  - Global error handling
- **hoomi_api (local package)** — Auto-generated from OpenAPI 3.0 spec via `openapi-generator-cli`
  - 100% API compatibility guaranteed by spec
  - Regenerate when backend spec changes
- **Confidence:** ✅ High — proven approach

### Local Storage
- **shared_preferences ^2.2.3** — Already in scaffold. For simple key-value (tokens, settings)
- **Consider adding:** 
  - **hive_flutter** or **drift** for structured offline caching (items, locations)
  - Enables offline-first experience on mobile
- **Confidence:** ✅ High for shared_prefs, 🟡 Medium for offline DB (evaluate need in later phases)

### Payments
- **RevenueCat (purchases_flutter)** — For in-app purchases (Google Play / Apple Pay)
  - Wraps native IAP APIs
  - Handles receipt validation, subscription sync, entitlements
  - Free tier up to $2,500/month MRR
  - Cross-platform purchase restore built-in
  - App store compliant for digital goods
- **Stripe (web only)** — Backend already has Stripe integration
  - Use for web-based checkout flows
  - Backend handles Stripe webhooks
- **Confidence:** ✅ High — industry standard hybrid approach

### Responsive/Adaptive UI
- **LayoutBuilder + MediaQuery.sizeOf()** — Core responsive tools
- **Material 3 adaptive components** — NavigationBar (mobile), NavigationRail (tablet), NavigationDrawer (desktop)
- **Breakpoints:**
  - Compact (phone): < 600px
  - Medium (tablet): 600–900px
  - Expanded (desktop): > 900px
- **Consider:** `responsive_framework` for automated scaling
- **Confidence:** ✅ High — Flutter's own recommendation

### Additional Packages (Recommended)
| Package | Purpose | Version |
|---------|---------|---------|
| `cached_network_image` | Image loading with cache | ^3.3.x |
| `flutter_barcode_scanner` or `mobile_scanner` | QR/barcode scanning | latest |
| `url_launcher` | Open URLs (Stripe portal, etc.) | ^6.2.x |
| `flutter_local_notifications` | Push notifications | ^17.x |
| `path_provider` | File system access | ^2.1.x |
| `image_picker` | Camera/gallery access | ^1.0.x |
| `pdf` / `printing` | PDF generation (insurance reports) | ^3.10.x |
| `flutter_secure_storage` | Secure token storage | ^9.0.x |
| `intl` | Internationalization | ^0.19.x |

### What NOT to Use
- **Provider** — superseded by Riverpod, more boilerplate, widget-tree dependent
- **GetX** — convenient but opinionated, poor testability at scale
- **BLoC** — good but more verbose than Riverpod for this scope
- **Native IAP without wrapper** — too error-prone; use RevenueCat

---
*Researched: 2026-04-16*
