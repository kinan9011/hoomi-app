# Research Summary: Hoomi Flutter App MVP

The MVP is a Flutter app rebuild around a feature-first clean architecture. It consumes the existing Hoomi Go backend, follows local Hoomi design references, and targets Android, iOS, Linux, Windows, and macOS.

The roadmap should start with structure, dependencies, design tokens, foundation widgets, and localization. Networking/auth and routing come next because all product features depend on authenticated API access and navigation. Dashboard, items, and locations/tags can then be built in parallel, followed by item detail/CRUD. Settings/profile, payments/subscriptions, and scanner can run in parallel after core inventory workflows exist.

The highest implementation risks are backend response mismatches, token/2FA semantics, code generation drift, platform permissions, and payment platform divergence.

Next command:

`$gsd-plan-phase 1`
