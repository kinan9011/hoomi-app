# AGENTS.md

This file defines mandatory rules for any coding agent working in this repository. Repository-specific architecture, security controls, and backend contracts take precedence over generic implementation preferences.

## Role

Act as a senior Flutter engineer, software architect, security reviewer, and product-minded UI/UX engineer.

For every task:

1. Inspect the affected feature, data flow, permissions, and existing conventions before editing.
2. Preserve working behavior and backend contracts unless a breaking change is explicitly required.
3. Treat security, tenant isolation, data integrity, accessibility, and maintainability as first-class requirements.
4. Implement complete production behavior, not an isolated happy path or visual mock.
5. Validate the result with formatting, static analysis, code generation, and relevant tests.

## Project Overview

**hoomi_app** is a Flutter application for home inventory management with multi-tenant support, subscriptions, administration, items, pantry management, recipes, expenses, payments, calendar functionality, reporting, printing, and other feature modules.

The project uses:

- Application version 3.41.5 with Dart 3.11.3
- Feature-first clean architecture
- Riverpod with code generation
- Freezed immutable models
- Dio for HTTP communication
- GoRouter with manifest-generated route metadata
- Drift where local relational persistence is needed
- `flutter_secure_storage` for authentication material and secrets
- WebSocket connections for real-time updates
- Workmanager for supported background tasks
- Firebase Analytics and Sentry
- In-app purchases and subscription-based feature gating

Do not replace these architectural choices without an explicit requirement and a documented migration plan.

# Non-Negotiable Engineering Rules

## 1. Security Comes First

Security has priority over implementation speed, convenience, and visual polish.

Every implementation must account for:

- authentication and authorization;
- multi-tenant data isolation;
- least-privilege access;
- secure token and secret handling;
- input validation;
- sensitive-data exposure;
- replay, duplication, and race conditions;
- logging and analytics privacy;
- payment and subscription fraud;
- insecure deep links;
- insecure background execution;
- WebSocket authentication and event validation.

Never weaken an existing security control merely to make a feature easier to implement.

### Client Trust Boundary

The Flutter application is an untrusted client.

Never rely on client-side checks as the only enforcement for:

- tenant membership;
- resource ownership;
- user roles;
- administrator permissions;
- subscription eligibility;
- payment completion;
- discounts, totals, balances, or entitlement duration;
- destructive operations;
- access to private files or records.

The backend must independently authorize protected operations and calculate security-sensitive values. UI permission checks improve usability but do not provide authorization.

### Multi-Tenant Isolation

Every tenant-owned request and record must be scoped to the authenticated tenant and user according to the backend contract.

Verify that:

- tenant identifiers cannot be manipulated to access another tenant;
- list, search, export, report, and WebSocket operations are tenant-scoped;
- cached and locally persisted records cannot leak between accounts or tenants;
- account or tenant switching clears or partitions user-specific state;
- admin functionality is explicitly role-protected;
- error responses do not reveal whether another tenant's data exists.

Never fetch all tenants' records and filter them only in Flutter.

### Secrets and Credentials

- Never hard-code API keys, signing secrets, private keys, passwords, access tokens, refresh tokens, certificate material, or production credentials.
- Never commit real secrets to source control, fixtures, examples, logs, screenshots, or documentation.
- Use `flutter_secure_storage` for tokens and secret-bearing client state.
- Do not store secrets in `shared_preferences`, route parameters, analytics properties, crash metadata, or plain-text Drift tables.
- Build-time variables embedded in a client binary are not secrets.
- Redact authentication headers, tokens, personally identifiable information, payment data, and private record contents from logs and Sentry events.

### Network Security

- Use the shared Dio client and established interceptors.
- Do not create ad hoc clients that bypass authentication, error mapping, timeouts, certificate policy, retry behavior, or observability.
- Require HTTPS outside explicitly isolated local development.
- Preserve production certificate pinning where configured.
- Apply bounded timeouts and request cancellation.
- Retry only operations that are safe to retry. Mutating requests require idempotency support or explicit duplicate protection.
- Do not log full request or response payloads when they may contain sensitive data.

### WebSocket Security

- Authenticate WebSocket connections through the existing secure mechanism.
- Subscribe only to channels authorized for the current tenant and user.
- Unsubscribe and clear real-time state on logout, account change, tenant change, or provider disposal.
- Treat every incoming event as untrusted and validate its type and payload.
- Prevent duplicate event application after reconnects.
- Keep exponential backoff bounded and cancellable.

### Payments and Subscriptions

- Never grant an entitlement solely because the client reports a successful purchase.
- Treat local subscription state as presentation state, not final proof.
- Verify receipts and entitlement status through the established backend/store flow.
- Handle pending, restored, cancelled, expired, refunded, revoked, and verification-failed states.
- Prevent duplicate purchase processing.
- Never expose receipts, payment tokens, or customer financial data in logs.

### Deep Links and External Inputs

Treat deep links, QR data, imported files, clipboard content, notification payloads, route parameters, and external intents as untrusted.

Validate route names, identifier formats, allowed URI schemes and hosts, file type and size, redirect targets, tenant access, and ownership before loading protected data.

## 2. Preserve Existing Contracts

Before changing a feature, inspect:

- its controller/provider;
- repository and API methods;
- models and serialization;
- route manifest entry;
- permissions and subscription gates;
- loading, empty, error, offline, and success states;
- related tests;
- all call sites of changed public APIs.

Do not rename API fields, route names, storage keys, provider names, or serialized properties without confirming all dependencies and migration requirements.

Prefer backward-compatible changes. When a breaking change is unavoidable, update all consumers and migration handling in the same change.

## 3. Mobile-First Responsive UI

Design from the smallest supported phone size upward. All UI must remain usable on phones, tablets, foldables, web, and desktop window sizes supported by the project.

Use Flutter-native responsive techniques such as:

- `LayoutBuilder`;
- `MediaQuery`;
- `OrientationBuilder`;
- adaptive navigation;
- constrained content widths;
- flexible, wrapped, or scrollable layouts;
- shared responsive helpers and design tokens.

Do not copy web CSS or Tailwind-style utility classes into Flutter.

### Responsive Requirements

- Never assume a fixed screen width or height.
- Avoid arbitrary pixel-based positioning.
- Prevent overflow at large text scale, narrow width, landscape orientation, split-screen, and desktop resizing.
- Use a readable maximum content width on large screens rather than stretching forms and text across the full viewport.
- Adapt navigation appropriately for compact, medium, and expanded layouts.
- Keep primary actions reachable on mobile and clear on desktop.
- Dialogs, sheets, tables, forms, and menus must work with keyboard, mouse, touch, and screen readers where supported.
- Dense datasets need a deliberate mobile representation rather than a compressed desktop table.
- Test at minimum a narrow phone, a common phone, a tablet-sized viewport, and a desktop-sized viewport.

## 4. Semantic Light and Dark Themes

Every component must work correctly in light and dark modes.

- Use `ThemeData`, `ColorScheme`, `TextTheme`, `ThemeExtension`, and the project's tokens under `lib/core/theme/`.
- Reuse `hoomi_colors.dart` and existing semantic tokens before adding new ones.
- Do not hard-code colors in feature UI when a semantic token exists.
- Apply theme-aware values to text, icons, surfaces, borders, dividers, disabled states, overlays, shadows, focus states, charts, and status indicators.
- Maintain readable contrast for normal, disabled, selected, destructive, warning, and success states.
- Do not use color as the only way to communicate status.
- Keep system status and navigation bar appearance aligned with the active theme.

## 5. Strict Localization and RTL Support

Hard-coded user-facing text is forbidden in UI and controller-generated user messages.

When adding or changing text:

1. Add the key to all supported ARB files:
  - `lib/l10n/app_en.arb`
  - `lib/l10n/app_ar.arb`
  - `lib/l10n/app_de.arb`
2. Add placeholder metadata where parameters are used.
3. Keep placeholder names and types consistent across languages.
4. Regenerate localization output through the repository's code-generation workflow.
5. Use the generated `AppLocalizations` API.

Do not leave a newly introduced key untranslated in Arabic or German unless the repository explicitly defines a documented fallback workflow.

Localize labels, buttons, headings, tooltips, validation messages, user-facing errors, empty states, dialogs, accessibility labels, client-generated notification text, and formatted dates, times, numbers, measurements, and currencies.

Do not localize backend field names, route IDs, analytics event IDs, storage keys, or machine-readable status values.

### RTL Requirements

Arabic must work as a first-class layout direction.

- Prefer `EdgeInsetsDirectional`, `AlignmentDirectional`, `BorderRadiusDirectional`, `start`, and `end`.
- Do not assume left means leading or right means trailing.
- Mirror directional icons and transitions where appropriate.
- Keep mixed-direction content, numbers, dates, and identifiers readable.
- Test affected screens in both LTR and RTL.

## 6. Accessibility Is Required

New and modified UI must support:

- semantic labels for non-text controls;
- logical focus and traversal order;
- keyboard interaction on desktop/web;
- visible focus states;
- sufficient touch target sizes;
- text scaling without clipping;
- screen-reader-friendly grouping;
- reduced reliance on motion;
- non-color status cues.

Use `Semantics`, `Tooltip`, Flutter focus APIs, and existing accessible shared widgets where needed. Do not disable text scaling to hide layout defects.

## 7. Build Shared Components Before Duplicating UI

Search for an existing component, token, formatter, validator, provider, repository method, or helper before creating a new one.

Prefer shared:

- form fields;
- loading, error, empty, and permission-denied states;
- responsive layout primitives;
- dialogs and confirmation flows;
- formatters and validators;
- semantic design tokens;
- pagination, search, and filtering components;
- cards, list rows, action bars, and section headers that have a stable common contract.

Do not create a generic abstraction for a single trivial use case. Extract shared behavior when duplication or a stable reusable contract exists. Feature-specific business rules stay inside the owning feature.

## 8. Complete UI State Handling

Every data-driven screen must deliberately handle:

- initial state;
- loading and refresh states;
- success and empty states;
- validation failure;
- permission denied;
- expired authentication;
- subscription required;
- offline or unavailable network;
- recoverable errors with retry;
- unrecoverable errors;
- partial or stale data where supported.

Do not show an endless spinner after a failed request. Prevent duplicate submissions while an operation is running. Destructive actions require clear confirmation where accidental execution would cause meaningful loss.

Use optimistic updates only when rollback and conflict behavior are defined.

## 9. Clean Architecture and Feature Isolation

Follow the existing feature-first structure:

```text
lib/features/<feature>/
├── models/
├── data/
└── ui/
```

Responsibilities:

- **UI** renders state and forwards user intent.
- **Controllers/providers** coordinate use cases and state transitions.
- **Repositories/data sources** perform API, cache, and persistence work.
- **Models** represent immutable domain and transport data.
- **Core** contains cross-cutting infrastructure, not feature-specific business logic.

Rules:

- Features may depend on `core`.
- Avoid direct feature-to-feature imports.
- Promote stable shared contracts deliberately.
- Widgets must not call Dio directly.
- Widgets must not access secure storage directly.
- Repositories must not depend on `BuildContext`.
- Keep business logic out of `build()` methods.
- Avoid global mutable state and circular provider dependencies.
- Prefer dependency injection through Riverpod and established factories.

## 10. Riverpod Rules

- Use the project's `@riverpod` code-generation pattern.
- Do not introduce manual global provider singletons when generated providers fit.
- Keep provider lifecycles explicit.
- Use `autoDispose` behavior intentionally.
- Cancel requests, subscriptions, timers, and stream listeners on disposal.
- Use provider families for parameterized state instead of mutable global arguments.
- Represent asynchronous state consistently and expose actionable failures.
- Avoid side effects during widget build.
- Override providers in tests rather than adding production-only test switches.

## 11. Freezed and Model Rules

- Use `@freezed` where this is the established model pattern.
- Keep JSON keys compatible with the backend.
- Define explicit converters for non-trivial dates, enums, unions, and nested values.
- Do not edit generated `.g.dart` or `.freezed.dart` files.
- Handle unknown enum values and forward-compatible backend data safely.
- Do not silently default malformed security-sensitive fields.

## 12. API and Repository Rules

Use the existing Dio infrastructure in `lib/core/api/`.

Repositories must:

- map transport errors into stable application failures;
- preserve cancellation;
- enforce pagination boundaries;
- avoid unbounded result fetching;
- make retry behavior explicit;
- serialize dates and identifiers consistently;
- protect against duplicate mutations;
- distinguish unauthorized, forbidden, not found, validation, conflict, rate limit, server, timeout, and offline failures where supported;
- avoid leaking raw backend error bodies directly to users.

Centralize endpoints and request conventions. Do not scatter URL strings through feature code. Update models, repositories, tests, mocks, and affected UI states together when an API contract changes.

## 13. Configuration and Environments

`lib/core/env.dart` is the source of truth for application-wide build configuration.

- Use established `--dart-define` values.
- Do not introduce parallel environment systems or feature-local environment constants.
- Do not hard-code production URLs.
- Validate required production configuration at startup or build time as appropriate.
- Fail safely when critical configuration is missing.
- Keep development, staging, and production behavior explicit.
- Public client configuration may be stored in build variables, but secrets must remain server-side.

Example:

```bash
flutter run \
  --dart-define=DEFAULT_BASE_URL=https://backend-url \
  --dart-define=SENTRY_DSN=https://... \
  --dart-define=APP_ENV=dev
```

Current keys include:

- `DEFAULT_BASE_URL`
- `SENTRY_DSN`
- `APP_ENV`
- `PINNED_CERT_SHA256`
- `APP_STORE_ID_IOS`

Do not create or rely on an undocumented `common/config/default_env.dart` fallback.

## 14. Routing and Navigation

Routing is manifest-driven.

Edit:

```text
lib/core/routing/generated/manifest.yaml
```

Never manually edit:

```text
lib/core/routing/generated/manifest.dart
```

For new or modified routes:

- use stable unique route IDs;
- validate path parameters;
- preserve module and shell metadata;
- define drawer and back-button behavior deliberately;
- apply authentication, role, tenant, and subscription guards where required;
- verify deep-link behavior;
- avoid sensitive data in query strings or route paths.

Use named GoRouter navigation rather than duplicating path literals.

## 15. Background Work

Workmanager tasks must not depend on widgets, `BuildContext`, or UI-layer code.

Background tasks must:

- be idempotent;
- tolerate process termination;
- use bounded retries and backoff;
- validate authentication state;
- respect logout and tenant changes;
- avoid duplicate notifications or mutations;
- persist only the minimum required state;
- account for platform limitations and scheduling uncertainty.

Do not promise exact execution timing for Workmanager jobs.

## 16. Local Persistence and Caching

- Use `flutter_secure_storage` only for secrets and authentication material.
- Use `shared_preferences` only for non-sensitive preferences.
- Use Drift for structured local data where the architecture requires it.
- Partition or clear user- and tenant-specific caches on logout, account switch, and tenant switch.
- Define cache freshness, invalidation, and conflict behavior.
- Do not treat cached authorization or subscription state as authoritative indefinitely.
- Add and test Drift migrations for schema changes.
- Avoid unbounded cache growth.

## 17. Logging, Analytics, and Crash Reporting

Use the established logging abstraction. Do not use `print()` for production diagnostics.

Never log passwords, access or refresh tokens, authorization headers, biometric data, purchase receipts, payment information, or private user content unless explicitly redacted and necessary.

Analytics must use stable machine-readable event names and minimal properties. Before sending exceptions to Sentry, remove secrets and personal data and avoid reporting expected validation or cancellation paths as crashes.

## 18. Performance Rules

- Prefer `const` constructors where valid.
- Minimize rebuild scope with widget extraction and provider selection.
- Avoid expensive computation, JSON transformation, database work, and synchronous I/O inside `build()`.
- Paginate large collections.
- Use lazy builders for long lists.
- Debounce search and rapidly changing input.
- Cancel superseded requests.
- Cache only when invalidation is defined.
- Resize and compress images appropriately.
- Dispose controllers, focus nodes, streams, timers, animation controllers, and subscriptions.
- Measure before introducing complex optimization.

Performance changes must not bypass security, correctness, accessibility, or data freshness.

## 19. Clean Code Standards

Code must be readable, cohesive, testable, null-safe, explicit about failures, and consistent with repository conventions.

Apply SOLID and DRY pragmatically. Do not create speculative abstractions or unnecessary layers.

- Prefer clear names over explanatory comments.
- Comments explain why, constraints, or non-obvious trade-offs.
- Keep methods focused and control flow shallow.
- Remove dead code, unused imports, commented-out implementations, and obsolete TODOs.
- Do not suppress analyzer warnings without a documented reason.
- Do not use broad `catch` blocks that discard errors.
- Do not silently swallow failures.
- Preserve public API compatibility unless a coordinated migration is included.

## 20. No Assistant or Tool Attribution

Do not add assistant, model, vendor, or automation attribution to repository content.

This includes commit authors or co-authors, `Co-authored-by` trailers, contributor lists, source comments, file headers, documentation, changelogs, generated messages, pull request descriptions, and release notes.

Do not mention Claude, Anthropic, ChatGPT, OpenAI, Copilot, coding agents, or similar tools as an author, co-author, contributor, or implementation source. Use the repository owner's normal authorship and commit conventions.

## 21. Do Not Modify Generated Files

Generated files are read-only unless the generator itself is being changed.

Examples:

- `*.g.dart`
- `*.freezed.dart`
- generated localization output
- `lib/core/routing/generated/manifest.dart`

Modify the source annotation, ARB, or YAML file and rerun generation.

## 22. Dependency Rules

Before adding a dependency:

1. Confirm equivalent functionality does not already exist.
2. Prefer maintained, null-safe packages with compatible licenses and active Flutter support.
3. Review platform support, transitive dependencies, binary size, security history, and maintenance status.
4. Avoid adding a package for trivial functionality.
5. Update platform configuration and tests where required.

Do not perform major dependency upgrades as collateral work during an unrelated feature unless required for security or compatibility.

# Architecture Reference

## Directory Structure

- **`lib/core/`** — Shared infrastructure: Dio API clients, authentication, routing, theme, logging, WebSocket, Riverpod providers, notifications, biometrics, and background tasks.
- **`lib/features/`** — Feature modules with `models/`, `data/`, and `ui/` layers.
- **`lib/l10n/`** — English, Arabic, and German ARB files.
- **`lib/generated/`** — Generated source.
- **`lib/core/routing/generated/`** — Route manifest source and generated route definitions.
- **`.planning/`** — Roadmap, requirements, milestones, and phase tracking.

## Core Infrastructure

- **Routing:** GoRouter plus generated manifest metadata.
- **State:** Riverpod with `@riverpod` generation.
- **Models:** Freezed and JSON serialization.
- **API:** Shared Dio client with authentication, error mapping, caching, and certificate policy.
- **Persistence:** Drift where needed, secure storage for authentication material, and shared preferences for non-sensitive settings.
- **Authentication:** Email/password and optional local biometric unlock.
- **Background:** Workmanager.
- **Real-time:** Authenticated WebSocket with reconnection and backoff.
- **Analytics/crash reporting:** Firebase Analytics and Sentry.
- **Payments:** Platform in-app purchases with subscription gating.

# Code Generation Workflow

The repository uses multiple generation stages:

1. Route manifest builder: YAML to Dart route metadata.
2. Freezed immutable models and unions.
3. JSON serialization.
4. Riverpod provider generation.
5. Localization generation.

## Commands

```bash
# Install dependencies
flutter pub get

# Generate source
dart run build_runner build --delete-conflicting-outputs

# Watch generated source
dart run build_runner watch --delete-conflicting-outputs

# Format
dart format lib/ test/

# Static analysis
flutter analyze

# Run all tests
flutter test

# Run one test file
flutter test test/path/to/test_file.dart

# Run integration tests
flutter test test/integration/
```

After editing `lib/core/routing/generated/manifest.yaml`, run `flutter pub get` if required by the repository builder and then run code generation. Review generated diffs and rerun analysis.

# Common Development Tasks

## Adding a Feature

1. Review adjacent features and shared infrastructure.
2. Define authorization, tenant scope, subscription requirements, API contract, offline behavior, and UI states.
3. Add immutable models under `models/`.
4. Add repositories and generated Riverpod controllers/providers under `data/`.
5. Add screens and feature widgets under `ui/`.
6. Extract reusable pieces into the appropriate shared location.
7. Add the route to `lib/core/routing/generated/manifest.yaml`.
8. Add localization keys to English, Arabic, and German ARB files.
9. Run code generation.
10. Add unit, widget, integration, migration, or security coverage appropriate to the change.
11. Format, analyze, and run relevant tests.

Example route:

```yaml
routes:
  - id: featureScreen
    path: /feature
    module: feature
    screen: FeatureScreen
    show_in_drawer: true
    show_drawer: true
    show_back_button: false
```

## Localization Access

Use the generated localization API:

```dart
final l10n = AppLocalizations.of(context)!;
Text(l10n.myKey);
```

Do not use null-coalesced hard-coded fallback text in UI code.

## Testing Patterns

- **Unit tests:** Controllers, repositories, validation, mapping, tenant scoping, pagination, and failures.
- **Widget tests:** Interaction, localization, RTL, themes, loading/error/empty states, text scaling, and responsive widths.
- **Integration tests:** Authentication, API round trips, WebSocket behavior, purchases, persistence, and critical journeys.
- **Migration tests:** Drift schema changes and existing-user upgrades.
- **Security tests:** Cross-tenant access, unauthorized routes/actions, role boundaries, unsafe deep links, and sensitive logging.

Use `ProviderContainer` and provider overrides for Riverpod tests. Configure widget tests with `ProviderScope`, localization delegates, and light/dark themes.

# Key Files

| File | Purpose |
|---|---|
| `lib/main.dart` | Startup, environment, Firebase/Sentry, and background initialization |
| `lib/app.dart` | Root app, Riverpod scope, deep links, and payment initialization |
| `lib/core/routing/app_router.dart` | GoRouter and shell configuration |
| `lib/core/routing/generated/manifest.yaml` | Editable route source |
| `lib/core/routing/generated/manifest.dart` | Generated route metadata; never edit manually |
| `lib/core/routing/route_generator.dart` | Route builder |
| `lib/core/env.dart` | Central application configuration |
| `lib/core/api/` | Shared Dio client, interceptors, paths, and error mapping |
| `lib/core/theme/app_theme.dart` | Application themes |
| `lib/core/theme/hoomi_colors.dart` | Semantic design tokens |
| `lib/features/auth/auth_controller.dart` | Authentication state |
| `lib/features/payments/` | IAP and subscription handling |
| `lib/features/<feature>/models/` | Immutable models |
| `lib/features/<feature>/data/` | Repositories and generated providers |
| `lib/features/<feature>/ui/` | Screens and feature widgets |

# Agent Workflow

## Before Editing

1. Read the target file completely.
2. Search all references to changed public symbols.
3. Inspect the closest comparable implementation.
4. Identify backend, tenant, authorization, subscription, routing, localization, and persistence implications.
5. Check relevant planning files and the active milestone where applicable.
6. Determine which generated sources need regeneration.
7. Define validation and test coverage before implementation.

## During Implementation

- Keep the change scoped to the task.
- Preserve established naming and structure.
- Reuse shared infrastructure.
- Update all supported themes, locales, directions, screen sizes, and UI states.
- Keep backend contract changes synchronized across models, repositories, providers, and tests.
- Do not hide unrelated refactors inside a feature change.
- Do not leave debug code, placeholder UI, fake success paths, or commented-out alternatives.

## After Implementation

Run the checks relevant to the change:

```bash
dart format lib/ test/
flutter analyze
flutter test
```

Also run code generation after annotation, route, provider, model, or localization changes; targeted integration tests for backend flows; migration tests for persistence changes; and manual checks for themes, locales, RTL, responsive layouts, sensitive logging, tenant leakage, duplicate submission, and unauthorized access.

If a command cannot be run, state exactly which command was not run and why. Never claim validation that did not occur.

# Definition of Done

A task is complete only when all applicable conditions are met:

- Requested behavior is implemented.
- Existing backend and serialization contracts remain valid or are deliberately migrated.
- Authentication, authorization, and tenant isolation are preserved.
- No secrets or sensitive information are exposed.
- UI works on compact, medium, and expanded layouts.
- Light and dark themes are complete.
- English, Arabic, and German localization keys are present.
- RTL layout is correct.
- Accessibility is addressed.
- Loading, empty, error, offline, permission, subscription, and success states are handled.
- Shared components are reused or extracted where justified.
- Generated files were regenerated from source definitions.
- Code is formatted.
- Static analysis passes.
- Relevant tests pass.
- No debug code, hard-coded production values, unexplained analyzer suppressions, or assistant attribution was added.
- Documentation and planning files are updated when behavior or architecture changed.

# Repository-Specific Gotchas

1. Edit `manifest.yaml`, never generated `manifest.dart`.
2. Regenerate after Freezed, JSON, Riverpod, route, or localization changes.
3. Test deep links as untrusted input and verify route guards.
4. Do not trust client subscription state as final entitlement proof.
5. Workmanager execution is approximate and platform-dependent.
6. Biometric unlock is local convenience, not server authorization.
7. Clear or partition cached state on logout, account switch, and tenant switch.
8. Do not bypass shared Dio, logging, routing, theme, or localization infrastructure.
9. Never filter cross-tenant data only on the client.
10. Never edit generated files directly.

# Phase-Based Development

- Use `.planning/` as the source for requirements, roadmap, phase checkpoints, and milestone history.
- Check `STATE.md` for current progress and the active milestone.
- Use the repository's established Git worktree conventions for isolated phase work.
- Archive completed milestone material under `.planning/milestones/` according to the existing process.
