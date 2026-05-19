# Milestones: Hoomi Flutter App

## v1.0 — Hoomi Flutter App MVP

**Shipped:** 2026-05-17
**Phases:** 31 (Phases 1-31)
**Plans:** 186
**Timeline:** 31 days (2026-04-16 → 2026-05-17)
**Commits:** 728
**App Code:** 89,086 LOC Dart (312 files)
**Test Code:** 16,364 LOC Dart

### Delivered

Full-featured cross-platform Flutter home inventory app with web-frontend feature parity, consuming the existing Hoomi Go backend REST API.

### Key Accomplishments

1. **Foundation and Auth** — Feature-first clean architecture with Dio networking, full email/password + 2FA + OIDC auth flow, and adaptive navigation shell
2. **Inventory Core** — Items list with search/filter/sort/pagination/bulk-edit, location tree CRUD with floor plans, tag management, item detail with 5 tabs (details, maintenance, lending, activity, condition history), and full create/edit forms with attachment management and receipt OCR
3. **Feature Parity** — Dashboard with stats/charts, analytics (7 fl_chart visualizations), reports (insurance/BOM/label sheets), calendar, templates, maintenance, scanner with barcode lookup and QR label generation
4. **Settings and Profile** — Complete settings suite (collection, members, invites, roles, notifiers, shared links, import/export, tools, subscription management, trash), profile with security sub-screen (2FA, WebAuthn, OIDC links, delete account)
5. **Admin Panel** — 10-screen admin panel with superuser guard covering users, unblock requests, subscription tiers, collections, branding, landing page, auth providers, AI config, backups, and module toggles
6. **Cross-Cutting Polish** — Real-time WebSocket updates with reconnection, global search overlay, quick-create FAB, desktop keyboard shortcuts, notification system with bell badge, collection switcher with per-request API header, and permission-based UI gating

### Tech Stack

Flutter 3.x, Riverpod (StateNotifier), GoRouter, Dio, Freezed + json_serializable, fl_chart, mobile_scanner, qr_flutter, in_app_purchase, file_picker, table_calendar

### Known Gaps at Close

- 14/31 phases lack formal VERIFICATION.md (pre-date verification workflow)
- 10 human UAT items pending (Phases 29 and 31)
- 2 deeplink routes missing auth protection
- 8 use_build_context_synchronously lints (info-level)

### Archive

- Roadmap: `.planning/milestones/v1.0-ROADMAP.md`
- Requirements: `.planning/milestones/v1.0-REQUIREMENTS.md`
- Audit: `.planning/milestones/v1.0-MILESTONE-AUDIT.md`
