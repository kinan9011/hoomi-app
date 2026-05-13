# Research Summary — Hoomi App

## Key Findings

### Stack
**Flutter 3.x + Riverpod + GoRouter + Dio** — already in scaffold and confirmed as 2025/2026 industry standard. Add `RevenueCat (purchases_flutter)` for mobile payments (App Store compliant), `flutter_secure_storage` for token security, and `responsive_framework` or Material 3 adaptive components for multi-form-factor layout. The existing auto-generated `hoomi_api` package from OpenAPI is the correct approach — wrap it in repositories, never expose generated models to UI.

### Table Stakes
- **Auth** (login, register, token management, 2FA)
- **Items CRUD** with search, photos, attachments, custom fields
- **Locations** (tree view) and **Tags** (list + filter)
- **Responsive navigation** (bottom bar → rail → sidebar)
- **User profile** management

### Differentiators
- **Subscription & payment** — dual model (cloud subscription + self-hosting one-time purchase)
- **Module-gated features** — subscription tier controls what modules are accessible
- **Barcode/QR scanning** — hardware integration for physical inventory
- **Maintenance + Lending** — lifecycle tracking that basic inventory apps lack
- **Collections/Groups** with RBAC — multi-user support

### Watch Out For
1. **Payment compliance** — RevenueCat for mobile IAP, Stripe only for web (App Store rules)
2. **Responsive-first architecture** — build adaptive shell before feature screens, not after
3. **API client fragility** — never edit generated code, always wrap in repositories
4. **Token management** — single-refresh locking, secure storage, 401 queue
5. **Feature gating** — build subscription guard infrastructure early, not retroactively
6. **Scale of 194 endpoints** — slice into focused phases, don't try to cover everything at once

### Confidence Levels
| Area | Confidence | Notes |
|------|-----------|-------|
| State management (Riverpod) | ✅ High | Industry standard, already in project |
| Navigation (GoRouter) | ✅ High | Official Flutter recommendation |
| API client approach | ✅ High | OpenAPI generation proven |
| Payment strategy | ✅ High | RevenueCat + Stripe hybrid well-documented |
| Responsive approach | ✅ High | Material 3 adaptive patterns mature |
| Architecture (feature-first) | ✅ High | Clean architecture with Riverpod well-established |
| Offline capabilities | 🟡 Defer | Not needed for v1, add if users demand |

### Architecture Decision
Feature-first directory structure with clean architecture layers (data → domain → presentation). Each feature module is self-contained and exposes routes, providers, and navigation destinations. The adaptive shell handles responsive navigation centrally. Module access is gated by subscription tier.

### Build Order
1. Core infrastructure (theme, error handling, Dio interceptors, breakpoints)
2. Authentication (login, register, token management)
3. Adaptive shell (responsive navigation scaffold)
4. Dashboard (statistics overview)
5. Items (CRUD, search, detail — largest feature)
6. Locations & Tags (organization)
7. Item features (attachments, maintenance, lending)
8. Subscription & Payment (tiers, checkout, self-hosting)
9. Collections/Groups (RBAC)
10. Advanced (notifications, backups, reports, bulk ops)
11. Polish (barcode, QR labels, i18n, branding)
12. Testing & hardening

---
*Synthesized: 2026-04-16*
