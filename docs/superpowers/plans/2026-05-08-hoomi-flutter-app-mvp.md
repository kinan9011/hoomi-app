# Hoomi Flutter App MVP Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build the Hoomi Flutter app MVP (Phases 1–10) — a cross-platform home inventory management app targeting Android, iOS, and desktop (Linux/Windows/macOS) that connects to the Hoomi Go backend REST API, supports cloud subscriptions and self-hosted purchases.

**Architecture:** Feature-first clean architecture with `core/` for shared infrastructure and `features/` for self-contained feature modules. Each feature has `data/` (repository), `models/` (freezed classes), and `ui/` (screens + widgets). Riverpod for state, GoRouter for navigation, Dio for HTTP, Drift for local cache.

**Tech Stack:** Flutter 3.x, Riverpod (code-gen), GoRouter, Dio, Drift, freezed + json_serializable, flutter_secure_storage, in_app_purchase, mobile_scanner, fl_chart, qr_flutter, google_fonts.

**Design Reference:** `/home/kinan/Other/Develope/Design/hoomi app/project/` — read `tokens.jsx` for design tokens, `screens-auth.jsx` for auth screens, `screens-modules.jsx` for feature screens, `screens-more.jsx` for settings/profile, `ui.jsx` for shared components.

**Backend API:** `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/` — all routes in `app/api/routes_*.go`, handlers in `app/api/handlers/v1/`.

**Existing code to keep:** `pubspec.yaml` (update deps), `analysis_options.yaml`, platform dirs, `lib/src/theme/` (refine), `lib/src/env.dart`, `lib/src/services/secure_storage_provider.dart`, `l10n.yaml`, ARB files (extend), assets dir.

**Existing code to remove:** `packages/hoomi_api/`, all `lib/src/features/`, `lib/src/routing/`, `lib/src/services/api_client_provider.dart`, `lib/src/services/dio_provider.dart`, `.planning/`, `conductor/`, `tools/`, `configs/`.

---

## Phase 1: Project Setup & Design System

**Goal:** Clean project structure, updated dependencies, refined design tokens, and foundation widgets.

### Task 1.1: Clean Up Project — Remove Old Code

**Files:**
- Remove: `packages/hoomi_api/` (entire directory)
- Remove: `lib/src/features/` (entire directory)
- Remove: `lib/src/routing/` (entire directory)
- Remove: `lib/src/services/api_client_provider.dart`
- Remove: `lib/src/services/dio_provider.dart`
- Remove: `.planning/` (entire directory)
- Remove: `conductor/` (entire directory)
- Remove: `tools/` (entire directory)
- Remove: `configs/` (entire directory)
- Remove: `lib/src/app.dart`
- Remove: `lib/src/app_init.dart`
- Modify: `lib/main.dart`

- [ ] **Step 1: Remove old directories and files**

```bash
cd /home/kinan/Other/Develope/hoomi_app
rm -rf packages/hoomi_api
rm -rf lib/src/features
rm -rf lib/src/routing
rm -rf .planning
rm -rf conductor tools configs
rm -f lib/src/services/api_client_provider.dart
rm -f lib/src/services/dio_provider.dart
rm -f lib/src/app.dart
rm -f lib/src/app_init.dart
rm -f lib/generated/assets.dart
rm -f flutter_analyze.txt
```

- [ ] **Step 2: Create new directory structure**

```bash
mkdir -p lib/core/api
mkdir -p lib/core/auth
mkdir -p lib/core/cache
mkdir -p lib/core/routing
mkdir -p lib/core/widgets
mkdir -p lib/features
```

- [ ] **Step 3: Move existing theme files to new location**

```bash
mv lib/src/theme lib/core/theme
mv lib/src/env.dart lib/core/env.dart
mv lib/src/services/secure_storage_provider.dart lib/core/auth/secure_storage_provider.dart
mv lib/src/utils/breakpoints.dart lib/core/theme/breakpoints.dart
rm -rf lib/src/services lib/src/utils lib/src/common_widgets
```

- [ ] **Step 4: Create minimal main.dart**

```dart
// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: HoomiApp()));
}
```

- [ ] **Step 5: Create placeholder app.dart**

```dart
// lib/core/app.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../l10n/app_localizations.dart';
import 'theme/app_theme.dart';

class HoomiApp extends ConsumerWidget {
  const HoomiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Hoomi',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(
        body: Center(child: Text('Hoomi — Phase 1 Setup Complete')),
      ),
    );
  }
}
```

- [ ] **Step 6: Update import paths in kept files**

Update `lib/core/theme/app_theme.dart` — change imports from relative `hoomi_colors.dart` (already relative, should work as-is since files moved together). Verify `lib/core/theme/hoomi_colors.dart`, `hoomi_typography.dart`, `hoomi_spacing.dart` have no broken imports.

Update `lib/core/auth/secure_storage_provider.dart` — fix any imports pointing to old paths.

- [ ] **Step 7: Commit**

```bash
git add -A
git commit -m "chore: clean project structure, remove old features and auto-generated API client"
```

### Task 1.2: Update pubspec.yaml Dependencies

**Files:**
- Modify: `pubspec.yaml`

- [ ] **Step 1: Update pubspec.yaml with new dependencies**

Replace the `dependencies` and `dev_dependencies` sections. Key changes:
- Remove `hoomi_api` path dependency
- Remove `http` (replaced by Dio)
- Add `freezed_annotation`, `json_annotation` (runtime)
- Add `riverpod_annotation` (code-gen providers)
- Add `drift`, `sqlite3_flutter_libs`, `path_provider`, `path` (local cache)
- Add `in_app_purchase` (payments)
- Add `mobile_scanner` (barcode scanning)
- Add `fl_chart` (analytics charts)
- Add `image_picker` (photos)
- Add `url_launcher` (Stripe checkout on desktop)
- Add `freezed`, `build_runner`, `json_serializable`, `riverpod_generator`, `drift_dev` to dev_dependencies

```yaml
name: hoomi_app
description: "Hoomi — Home Inventory Management"
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: ^3.7.0

dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter

  # State management
  flutter_riverpod: ^2.6.1
  riverpod_annotation: ^2.6.1

  # Routing
  go_router: ^14.8.1

  # HTTP & networking
  dio: ^5.7.0

  # Local cache
  drift: ^2.22.1
  sqlite3_flutter_libs: ^0.5.28
  path_provider: ^2.1.5
  path: ^1.9.1

  # Secure storage
  flutter_secure_storage: ^10.0.0

  # Models (runtime)
  freezed_annotation: ^2.4.4
  json_annotation: ^4.9.0

  # Payments
  in_app_purchase: ^3.2.0

  # Scanner
  mobile_scanner: ^6.0.2

  # Charts
  fl_chart: ^0.70.2

  # Image handling
  image_picker: ^1.1.2

  # QR code generation
  qr_flutter: ^4.1.0

  # URL launcher (Stripe desktop)
  url_launcher: ^6.3.1

  # Fonts
  google_fonts: ^6.2.1

  # Localization
  intl: ^0.20.2

  # UI utilities
  shimmer: ^3.0.0
  cupertino_icons: ^1.0.8
  pinput: ^6.0.2
  cached_network_image: ^3.4.1
  connectivity_plus: ^6.1.4

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^6.0.0
  mocktail: ^1.0.5

  # Code generation
  build_runner: ^2.4.13
  freezed: ^2.5.7
  json_serializable: ^6.8.0
  riverpod_generator: ^2.6.3
  drift_dev: ^2.22.1

flutter:
  generate: true
  uses-material-design: true
  assets:
    - assets/
    - assets/images/
```

- [ ] **Step 2: Create assets directories**

```bash
mkdir -p assets/images
```

- [ ] **Step 3: Run flutter pub get**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter pub get
```

Expected: Resolves all dependencies without errors.

- [ ] **Step 4: Verify the app builds**

```bash
flutter analyze --no-fatal-infos
```

Fix any import errors from the restructuring.

- [ ] **Step 5: Commit**

```bash
git add pubspec.yaml pubspec.lock assets/
git commit -m "chore: update dependencies — add freezed, drift, riverpod codegen, in_app_purchase, mobile_scanner, fl_chart"
```

### Task 1.3: Refine Design Tokens from Mockups

**Files:**
- Modify: `lib/core/theme/hoomi_colors.dart` — add semantic colors (success, warning, danger, info) and accent tokens from `tokens.jsx`
- Modify: `lib/core/theme/hoomi_spacing.dart` — add density constants from `tokens.jsx`
- Modify: `lib/core/theme/app_theme.dart` — register new extensions
- Create: `lib/core/theme/hoomi_shadows.dart` — shadow tokens

The design file at `tokens.jsx` defines:
- Accents: 12 hues with light/deep variants
- Semantic colors: success (oklch 0.55 0.13 150), warning (oklch 0.70 0.15 75), danger (oklch 0.55 0.20 25), info (oklch 0.55 0.13 230)
- Density scales: compact/comfortable/cozy with different paddings
- Card styles: flat/outlined/elevated
- Shadows: sm and default

- [ ] **Step 1: Add semantic color tokens to HoomiColors**

Add `success`, `successContainer`, `warning`, `warningContainer`, `danger`, `dangerContainer`, `info`, `infoContainer` fields to `HoomiColors`. Map from the oklch values in `tokens.jsx`:

```dart
// Add to HoomiColors class fields:
final Color success;
final Color successContainer;
final Color warning;
final Color warningContainer;
final Color danger;
final Color dangerContainer;
final Color info;
final Color infoContainer;

// Add to light const:
success: Color(0xFF2E7D32),       // oklch(0.55 0.13 150) → approx green
successContainer: Color(0xFFE8F5E9),
warning: Color(0xFFF9A825),       // oklch(0.70 0.15 75) → approx amber
warningContainer: Color(0xFFFFF8E1),
danger: Color(0xFFC62828),        // oklch(0.55 0.20 25) → approx red
dangerContainer: Color(0xFFFFEBEE),
info: Color(0xFF1565C0),          // oklch(0.55 0.13 230) → approx blue
infoContainer: Color(0xFFE3F2FD),

// Add to dark const:
success: Color(0xFF81C784),
successContainer: Color(0xFF1B5E20),
warning: Color(0xFFFFD54F),
warningContainer: Color(0xFF5D4037),
danger: Color(0xFFEF9A9A),
dangerContainer: Color(0xFF8C1D18),
info: Color(0xFF64B5F6),
infoContainer: Color(0xFF0D47A1),
```

Update `copyWith()` and `lerp()` methods to include new fields. Update the constructor `required` parameters.

- [ ] **Step 2: Add density constants**

Add to `lib/core/theme/hoomi_spacing.dart`:

```dart
// Density presets from design tokens
enum HoomiDensity { compact, comfortable, cozy }

extension HoomiDensityValues on HoomiDensity {
  double get rowPadding => switch (this) {
    HoomiDensity.compact => 10.0,
    HoomiDensity.comfortable => 14.0,
    HoomiDensity.cozy => 18.0,
  };
  double get cardPadding => switch (this) {
    HoomiDensity.compact => 12.0,
    HoomiDensity.comfortable => 16.0,
    HoomiDensity.cozy => 20.0,
  };
  double get gap => switch (this) {
    HoomiDensity.compact => 10.0,
    HoomiDensity.comfortable => 14.0,
    HoomiDensity.cozy => 18.0,
  };
  double get listItemHeight => switch (this) {
    HoomiDensity.compact => 56.0,
    HoomiDensity.comfortable => 64.0,
    HoomiDensity.cozy => 72.0,
  };
  double get fontShift => switch (this) {
    HoomiDensity.compact => -1.0,
    HoomiDensity.comfortable => 0.0,
    HoomiDensity.cozy => 1.0,
  };
}
```

- [ ] **Step 3: Create shadow tokens**

```dart
// lib/core/theme/hoomi_shadows.dart
import 'package:flutter/material.dart';

abstract final class HoomiShadows {
  static const List<BoxShadow> sm = [
    BoxShadow(
      color: Color(0x0A281E14),
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
  ];

  static const List<BoxShadow> md = [
    BoxShadow(
      color: Color(0x0A281E14),
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
    BoxShadow(
      color: Color(0x0F281E14),
      blurRadius: 28,
      offset: Offset(0, 12),
    ),
  ];
}
```

- [ ] **Step 4: Update AppTheme to register new extensions**

Ensure the new semantic colors are included in the theme. No separate extension needed — they're part of `HoomiColors`.

- [ ] **Step 5: Verify the app still compiles**

```bash
flutter analyze --no-fatal-infos
```

- [ ] **Step 6: Commit**

```bash
git add lib/core/theme/
git commit -m "feat: add semantic colors (success/warning/danger/info), density scale, and shadow tokens"
```

### Task 1.4: Foundation Widgets

**Files:**
- Create: `lib/core/widgets/loading_view.dart`
- Create: `lib/core/widgets/error_view.dart`
- Create: `lib/core/widgets/empty_state_view.dart`
- Create: `lib/core/widgets/hoomi_card.dart`

- [ ] **Step 1: Create LoadingView**

```dart
// lib/core/widgets/loading_view.dart
import 'package:flutter/material.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key, this.message});

  final String? message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          if (message != null) ...[
            const SizedBox(height: 16),
            Text(message!, style: theme.textTheme.bodyMedium),
          ],
        ],
      ),
    );
  }
}
```

- [ ] **Step 2: Create ErrorView**

```dart
// lib/core/widgets/error_view.dart
import 'package:flutter/material.dart';
import '../theme/hoomi_spacing.dart';

class ErrorView extends StatelessWidget {
  const ErrorView({
    super.key,
    required this.message,
    this.onRetry,
  });

  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 48, color: theme.colorScheme.error),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              message,
              style: theme.textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 3: Create EmptyStateView**

```dart
// lib/core/widgets/empty_state_view.dart
import 'package:flutter/material.dart';
import '../theme/hoomi_spacing.dart';

class EmptyStateView extends StatelessWidget {
  const EmptyStateView({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.action,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: theme.colorScheme.outline),
            const SizedBox(height: HoomiSpacing.md),
            Text(title, style: theme.textTheme.titleMedium),
            if (subtitle != null) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                subtitle!,
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: HoomiSpacing.lg),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
```

- [ ] **Step 4: Create HoomiCard**

```dart
// lib/core/widgets/hoomi_card.dart
import 'package:flutter/material.dart';
import '../theme/hoomi_spacing.dart';
import '../theme/hoomi_shadows.dart';

enum HoomiCardStyle { flat, outlined, elevated }

class HoomiCard extends StatelessWidget {
  const HoomiCard({
    super.key,
    required this.child,
    this.style = HoomiCardStyle.elevated,
    this.padding,
    this.onTap,
  });

  final Widget child;
  final HoomiCardStyle style;
  final EdgeInsets? padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effectivePadding = padding ?? const EdgeInsets.all(HoomiSpacing.md);

    final decoration = switch (style) {
      HoomiCardStyle.flat => BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      HoomiCardStyle.outlined => BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border.all(color: theme.colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      HoomiCardStyle.elevated => BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        boxShadow: HoomiShadows.md,
      ),
    };

    final card = Container(
      decoration: decoration,
      padding: effectivePadding,
      child: child,
    );

    if (onTap != null) {
      return GestureDetector(onTap: onTap, child: card);
    }
    return card;
  }
}
```

- [ ] **Step 5: Verify build**

```bash
flutter analyze --no-fatal-infos
```

- [ ] **Step 6: Commit**

```bash
git add lib/core/widgets/
git commit -m "feat: add foundation widgets — LoadingView, ErrorView, EmptyStateView, HoomiCard"
```

### Task 1.5: Extend Localization

**Files:**
- Modify: `l10n.yaml`
- Modify: `lib/l10n/app_en.arb` (or wherever ARB files are)
- Modify: `lib/l10n/app_ar.arb`

- [ ] **Step 1: Verify l10n.yaml config**

The existing `l10n.yaml` should point to the ARB files. Verify it has:

```yaml
arb-dir: lib/l10n
template-arb-file: app_en.arb
output-localization-file: app_localizations.dart
```

- [ ] **Step 2: Add auth-related keys to English ARB**

Add to `app_en.arb`:

```json
{
  "signIn": "Sign in",
  "signUp": "Create account",
  "email": "Email",
  "password": "Password",
  "forgotPassword": "Forgot?",
  "keepMeSignedIn": "Keep me signed in",
  "serverUrl": "Server",
  "connected": "Connected",
  "noAccount": "Don't have an account?",
  "alreadyHaveAccount": "Already have an account?",
  "twoFactorTitle": "Two-Factor Authentication",
  "twoFactorSubtitle": "Enter the 6-digit code from your authenticator app",
  "verifyCode": "Verify",
  "dashboard": "Home",
  "items": "Items",
  "scan": "Scan",
  "analytics": "Analytics",
  "profile": "Profile",
  "settings": "Settings",
  "signOut": "Sign out",
  "cancel": "Cancel",
  "save": "Save",
  "delete": "Delete",
  "edit": "Edit",
  "search": "Search",
  "filter": "Filter",
  "sort": "Sort",
  "all": "All",
  "noResults": "No results found",
  "totalItems": "{count} items",
  "@totalItems": {
    "placeholders": {
      "count": {"type": "int"}
    }
  },
  "totalValue": "Total value: {value}",
  "@totalValue": {
    "placeholders": {
      "value": {"type": "String"}
    }
  }
}
```

- [ ] **Step 3: Add corresponding Arabic translations**

Add matching keys to `app_ar.arb` with Arabic translations.

- [ ] **Step 4: Run flutter gen-l10n**

```bash
flutter gen-l10n
```

Expected: Generates `app_localizations.dart` and locale-specific files without errors.

- [ ] **Step 5: Commit**

```bash
git add lib/l10n/ l10n.yaml
git commit -m "feat: extend l10n with auth, navigation, and common UI keys (en + ar)"
```

### Task 1.6: Verify Phase 1 Complete

- [ ] **Step 1: Run full build check**

```bash
cd /home/kinan/Other/Develope/hoomi_app
flutter analyze --no-fatal-infos
flutter build linux --debug 2>&1 | tail -5  # or appropriate platform
```

- [ ] **Step 2: Run the app to confirm it starts**

```bash
flutter run -d linux  # or chrome for web
```

Expected: App launches showing "Hoomi — Phase 1 Setup Complete" placeholder text, with correct theme colors.

- [ ] **Step 3: Commit final state if any fixes were needed**

```bash
git add -A
git commit -m "chore: phase 1 complete — project setup and design system"
```

---

## Phase 2: Networking & Authentication

**Goal:** Dio HTTP client with interceptor chain, typed exceptions, base repository pattern, full auth flow (login, register, 2FA, token refresh, logout), and auth UI screens.

**Backend API endpoints:**
- `POST /api/v1/users/login` — accepts `{username, password}`, returns `{token, expiresAt, attachmentToken, twoFactorRequired}`
- `POST /api/v1/users/register` — accepts `services.UserRegistration` body
- `POST /api/v1/users/logout` — requires Bearer token
- `GET /api/v1/users/self` — returns user profile with permissions and group role
- `PUT /api/v1/users/self` — update user profile
- `PUT /api/v1/users/self/change-password` — change password
- Token format: `"Bearer " + token` in Authorization header or `hb.auth.token` cookie

### Task 2.1: Typed Exceptions

**Files:**
- Create: `lib/core/api/exceptions.dart`

- [ ] **Step 1: Create typed exception hierarchy**

```dart
// lib/core/api/exceptions.dart
sealed class AppException implements Exception {
  const AppException(this.message);
  final String message;

  @override
  String toString() => message;
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'No internet connection']);
}

class ServerException extends AppException {
  const ServerException(this.statusCode, [super.message = 'Server error']);
  final int statusCode;
}

class AuthException extends AppException {
  const AuthException([super.message = 'Authentication failed']);
}

class SessionExpiredException extends AuthException {
  const SessionExpiredException() : super('Session expired');
}

class ValidationException extends AppException {
  const ValidationException(super.message, {this.fields = const {}});
  final Map<String, String> fields;
}

class ForbiddenException extends AppException {
  const ForbiddenException([super.message = 'Access denied']);
}

class NotFoundException extends AppException {
  const NotFoundException([super.message = 'Not found']);
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/core/api/exceptions.dart
git commit -m "feat: add typed exception hierarchy for API error mapping"
```

### Task 2.2: Dio Client & Interceptors

**Files:**
- Create: `lib/core/api/dio_provider.dart`
- Create: `lib/core/api/auth_interceptor.dart`
- Create: `lib/core/api/error_interceptor.dart`
- Modify: `lib/core/env.dart`

- [ ] **Step 1: Create error interceptor**

```dart
// lib/core/api/error_interceptor.dart
import 'dart:io';
import 'package:dio/dio.dart';
import 'exceptions.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final exception = switch (err.type) {
      DioExceptionType.connectionTimeout ||
      DioExceptionType.sendTimeout ||
      DioExceptionType.receiveTimeout =>
        const NetworkException('Connection timed out'),
      DioExceptionType.connectionError =>
        const NetworkException(),
      DioExceptionType.badResponse => _mapStatusCode(err.response),
      _ => err.error is SocketException
        ? const NetworkException()
        : ServerException(0, err.message ?? 'Unknown error'),
    };
    handler.reject(DioException(
      requestOptions: err.requestOptions,
      error: exception,
      type: err.type,
      response: err.response,
    ));
  }

  AppException _mapStatusCode(Response? response) {
    final statusCode = response?.statusCode ?? 0;
    final body = response?.data;
    final message = body is Map ? (body['message'] as String? ?? '') : '';

    return switch (statusCode) {
      401 => const SessionExpiredException(),
      403 => ForbiddenException(message.isNotEmpty ? message : 'Access denied'),
      404 => NotFoundException(message.isNotEmpty ? message : 'Not found'),
      422 => ValidationException(message.isNotEmpty ? message : 'Validation failed'),
      >= 500 => ServerException(statusCode, message.isNotEmpty ? message : 'Server error'),
      _ => ServerException(statusCode, message.isNotEmpty ? message : 'Request failed'),
    };
  }
}
```

- [ ] **Step 2: Create auth interceptor**

```dart
// lib/core/api/auth_interceptor.dart
import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../auth/secure_storage_provider.dart';
import '../env.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._storage);

  final SecureStorageProvider _storage;
  bool _isRefreshing = false;
  final _pendingRequests = <({Completer<void> completer, RequestOptions options, ErrorInterceptorHandler handler})>[];

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final token = await _storage.read(Env.authTokenKey);
    if (token != null) {
      options.headers['Authorization'] = token;
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401 && !_isRefreshing) {
      // For now, just pass through — token refresh will be added when we have the refresh endpoint wired
      handler.next(err);
      return;
    }
    handler.next(err);
  }
}
```

- [ ] **Step 3: Create Dio provider**

```dart
// lib/core/api/dio_provider.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../auth/secure_storage_provider.dart';
import '../env.dart';
import 'auth_interceptor.dart';
import 'error_interceptor.dart';

part 'dio_provider.g.dart';

@riverpod
Dio dio(Ref ref) {
  final storage = ref.watch(secureStorageProviderProvider);
  final baseUrl = ref.watch(baseUrlProvider);

  final dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: Duration(seconds: Env.requestTimeoutSeconds),
    receiveTimeout: Duration(seconds: Env.requestTimeoutSeconds),
    headers: {'Content-Type': 'application/json'},
  ));

  dio.interceptors.addAll([
    AuthInterceptor(storage),
    ErrorInterceptor(),
    LogInterceptor(requestBody: true, responseBody: true), // debug only
  ]);

  return dio;
}

@riverpod
class BaseUrl extends _$BaseUrl {
  @override
  String build() => Env.defaultBaseUrl;

  void setUrl(String url) => state = url;
}
```

Note: `secureStorageProviderProvider` — the naming depends on how the existing `secure_storage_provider.dart` is structured. Adapt the import/name to match. If it's not already a Riverpod provider, wrap it as one.

- [ ] **Step 4: Run build_runner for code generation**

```bash
dart run build_runner build --delete-conflicting-outputs
```

Expected: Generates `.g.dart` files for Riverpod providers.

- [ ] **Step 5: Commit**

```bash
git add lib/core/api/ lib/core/auth/
git commit -m "feat: add Dio HTTP client with auth and error interceptors"
```

### Task 2.3: Auth Models

**Files:**
- Create: `lib/features/auth/models/auth_models.dart`

- [ ] **Step 1: Create auth models**

```dart
// lib/features/auth/models/auth_models.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_models.freezed.dart';
part 'auth_models.g.dart';

@freezed
class LoginRequest with _$LoginRequest {
  const factory LoginRequest({
    required String username,
    required String password,
    @Default(false) bool stayLoggedIn,
  }) = _LoginRequest;
  factory LoginRequest.fromJson(Map<String, dynamic> json) => _$LoginRequestFromJson(json);
}

@freezed
class TokenResponse with _$TokenResponse {
  const factory TokenResponse({
    required String token,
    required DateTime expiresAt,
    required String attachmentToken,
    @Default(false) bool twoFactorRequired,
  }) = _TokenResponse;
  factory TokenResponse.fromJson(Map<String, dynamic> json) => _$TokenResponseFromJson(json);
}

@freezed
class UserOut with _$UserOut {
  const factory UserOut({
    required String id,
    required String name,
    required String email,
    required bool isSuperuser,
    required String groupId,
    required String groupName,
    String? groupRole,
    @Default([]) List<String> permissions,
  }) = _UserOut;
  factory UserOut.fromJson(Map<String, dynamic> json) => _$UserOutFromJson(json);
}

@freezed
class UserRegistration with _$UserRegistration {
  const factory UserRegistration({
    required String name,
    required String email,
    required String password,
    String? groupToken,
  }) = _UserRegistration;
  factory UserRegistration.fromJson(Map<String, dynamic> json) => _$UserRegistrationFromJson(json);
}
```

- [ ] **Step 2: Run code generation**

```bash
dart run build_runner build --delete-conflicting-outputs
```

- [ ] **Step 3: Commit**

```bash
git add lib/features/auth/
git commit -m "feat: add auth models — LoginRequest, TokenResponse, UserOut, UserRegistration"
```

### Task 2.4: Auth Repository

**Files:**
- Create: `lib/features/auth/data/auth_repository.dart`

- [ ] **Step 1: Create auth repository**

```dart
// lib/features/auth/data/auth_repository.dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/exceptions.dart';
import '../models/auth_models.dart';

part 'auth_repository.g.dart';

class AuthRepository {
  AuthRepository(this._dio);
  final Dio _dio;

  Future<TokenResponse> login(LoginRequest request) async {
    try {
      final response = await _dio.post(
        '/api/v1/users/login',
        data: request.toJson(),
      );
      return TokenResponse.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.error is AppException) rethrow;
      throw const AuthException('Login failed');
    }
  }

  Future<void> register(UserRegistration registration) async {
    try {
      await _dio.post(
        '/api/v1/users/register',
        data: registration.toJson(),
      );
    } on DioException catch (e) {
      if (e.error is AppException) rethrow;
      throw const AuthException('Registration failed');
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post('/api/v1/users/logout');
    } on DioException {
      // Logout errors are non-critical — clear local state regardless
    }
  }

  Future<UserOut> getSelf() async {
    final response = await _dio.get('/api/v1/users/self');
    final data = response.data as Map<String, dynamic>;
    final item = data['item'] as Map<String, dynamic>;
    return UserOut.fromJson(item);
  }
}

@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepository(ref.watch(dioProvider));
}
```

- [ ] **Step 2: Run code generation**

```bash
dart run build_runner build --delete-conflicting-outputs
```

- [ ] **Step 3: Commit**

```bash
git add lib/features/auth/
git commit -m "feat: add auth repository — login, register, logout, getSelf"
```

### Task 2.5: Auth State Provider

**Files:**
- Create: `lib/features/auth/data/auth_controller.dart`

- [ ] **Step 1: Create auth controller with Riverpod**

```dart
// lib/features/auth/data/auth_controller.dart
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/auth/secure_storage_provider.dart';
import '../../../core/env.dart';
import '../models/auth_models.dart';
import 'auth_repository.dart';

part 'auth_controller.g.dart';

enum AuthStatus { initial, authenticated, unauthenticated }

@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStatus.initial) AuthStatus status,
    UserOut? user,
    @Default(false) bool twoFactorRequired,
  }) = _AuthState;
}
// Note: AuthState uses freezed — add part directives and regenerate

@riverpod
class AuthController extends _$AuthController with ChangeNotifier {
  @override
  AuthState build() {
    _checkExistingSession();
    return const AuthState();
  }

  Future<void> _checkExistingSession() async {
    final storage = ref.read(secureStorageProviderProvider);
    final token = await storage.read(Env.authTokenKey);
    if (token != null) {
      try {
        final repo = ref.read(authRepositoryProvider);
        final user = await repo.getSelf();
        state = AuthState(status: AuthStatus.authenticated, user: user);
      } catch (_) {
        await storage.delete(Env.authTokenKey);
        state = const AuthState(status: AuthStatus.unauthenticated);
      }
    } else {
      state = const AuthState(status: AuthStatus.unauthenticated);
    }
    notifyListeners();
  }

  Future<void> login(LoginRequest request) async {
    final repo = ref.read(authRepositoryProvider);
    final storage = ref.read(secureStorageProviderProvider);

    final tokenResponse = await repo.login(request);

    if (tokenResponse.twoFactorRequired) {
      state = const AuthState(
        status: AuthStatus.unauthenticated,
        twoFactorRequired: true,
      );
      notifyListeners();
      return;
    }

    await storage.write(Env.authTokenKey, tokenResponse.token);
    final user = await repo.getSelf();
    state = AuthState(status: AuthStatus.authenticated, user: user);
    notifyListeners();
  }

  Future<void> register(UserRegistration registration) async {
    final repo = ref.read(authRepositoryProvider);
    await repo.register(registration);
  }

  Future<void> logout() async {
    final repo = ref.read(authRepositoryProvider);
    final storage = ref.read(secureStorageProviderProvider);
    await repo.logout();
    await storage.delete(Env.authTokenKey);
    state = const AuthState(status: AuthStatus.unauthenticated);
    notifyListeners();
  }
}
```

Note: The `ChangeNotifier` mixin is needed for `GoRouter.refreshListenable`. This pattern combines Riverpod's codegen providers with GoRouter's listenable-based redirect. If the codegen approach doesn't support mixins cleanly, use a manual `StateNotifierProvider` instead.

- [ ] **Step 2: Run code generation**

```bash
dart run build_runner build --delete-conflicting-outputs
```

- [ ] **Step 3: Commit**

```bash
git add lib/features/auth/
git commit -m "feat: add auth controller — session management, login, register, logout"
```

### Task 2.6: Auth UI — Login Screen

**Files:**
- Create: `lib/features/auth/ui/login_screen.dart`

Design reference: `screens-auth.jsx` — `ScreenSignIn` function. Shows:
- Server field (with "Connected" chip if reachable)
- Email field
- Password field (with eye toggle)
- "Keep me signed in" checkbox
- "Forgot?" link
- Primary "Sign in" button
- "Don't have an account?" link to register

- [ ] **Step 1: Build login screen matching design**

```dart
// lib/features/auth/ui/login_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/api/exceptions.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/auth_controller.dart';
import '../models/auth_models.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _keepSignedIn = true;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    setState(() { _isLoading = true; _errorMessage = null; });
    try {
      await ref.read(authControllerProvider.notifier).login(
        LoginRequest(
          username: _emailController.text.trim(),
          password: _passwordController.text,
          stayLoggedIn: _keepSignedIn,
        ),
      );
    } on AppException catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (e) {
      setState(() => _errorMessage = 'An unexpected error occurred');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Logo placeholder
                  Icon(Icons.home_rounded, size: 64, color: theme.colorScheme.primary),
                  const SizedBox(height: HoomiSpacing.sm),
                  Text('Hoomi', style: theme.textTheme.headlineLarge, textAlign: TextAlign.center),
                  const SizedBox(height: HoomiSpacing.xs),
                  Text('Home Inventory', style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
                  const SizedBox(height: HoomiSpacing.xl),

                  // Error banner
                  if (_errorMessage != null) ...[
                    Container(
                      padding: const EdgeInsets.all(HoomiSpacing.sm),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.errorContainer,
                        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                      ),
                      child: Text(_errorMessage!, style: TextStyle(color: theme.colorScheme.error)),
                    ),
                    const SizedBox(height: HoomiSpacing.md),
                  ],

                  // Email
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: l10n.email,
                      border: const OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: HoomiSpacing.md),

                  // Password
                  TextField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: l10n.password,
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                      ),
                    ),
                    obscureText: _obscurePassword,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _handleLogin(),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),

                  // Keep signed in + Forgot
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(
                            value: _keepSignedIn,
                            onChanged: (v) => setState(() => _keepSignedIn = v ?? true),
                          ),
                          Text(l10n.keepMeSignedIn, style: theme.textTheme.bodySmall),
                        ],
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(l10n.forgotPassword),
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.md),

                  // Sign in button
                  FilledButton(
                    onPressed: _isLoading ? null : _handleLogin,
                    child: _isLoading
                      ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                      : Text(l10n.signIn),
                  ),
                  const SizedBox(height: HoomiSpacing.md),

                  // Register link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(l10n.noAccount, style: theme.textTheme.bodySmall),
                      TextButton(
                        onPressed: () {}, // GoRouter push to register — wired in Phase 3
                        child: Text(l10n.signUp),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

- [ ] **Step 2: Commit**

```bash
git add lib/features/auth/ui/
git commit -m "feat: add login screen with email/password, keep-signed-in, error handling"
```

### Task 2.7: Auth UI — Register Screen

**Files:**
- Create: `lib/features/auth/ui/register_screen.dart`

- [ ] **Step 1: Build register screen**

Follow the same pattern as login — fields: name, email, password, optional group token. Primary button "Create account". Link back to login.

The register screen is similar in structure to login. Build it with the same patterns (TextEditingControllers, error handling, loading state, localized strings).

- [ ] **Step 2: Commit**

```bash
git add lib/features/auth/ui/register_screen.dart
git commit -m "feat: add register screen — name, email, password, group token"
```

### Task 2.8: Auth UI — 2FA Verification Screen

**Files:**
- Create: `lib/features/auth/ui/verify_2fa_screen.dart`

- [ ] **Step 1: Build 2FA verification screen**

Uses `pinput` package for 6-digit code entry. Shows title, subtitle, PIN input, verify button.

- [ ] **Step 2: Commit**

```bash
git add lib/features/auth/ui/verify_2fa_screen.dart
git commit -m "feat: add 2FA verification screen with pinput"
```

### Task 2.9: Wire Up & Verify Phase 2

- [ ] **Step 1: Update app.dart to use login screen as home temporarily**

```dart
// Update lib/core/app.dart to show LoginScreen
import '../features/auth/ui/login_screen.dart';
// Change home: to LoginScreen()
```

- [ ] **Step 2: Run code generation and verify**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze --no-fatal-infos
```

- [ ] **Step 3: Run app and test login screen renders**

```bash
flutter run -d linux
```

- [ ] **Step 4: Commit**

```bash
git add -A
git commit -m "chore: phase 2 complete — networking, auth flow, login/register/2FA screens"
```

---

## Phase 3: Adaptive Shell & Navigation

**Goal:** GoRouter with StatefulShellRoute, AdaptiveShell (bottom nav → nav rail → sidebar), 5 static tabs, module drawer, auth-guarded routes, deep linking.

### Task 3.1: GoRouter Configuration

**Files:**
- Create: `lib/core/routing/app_router.dart`

- [ ] **Step 1: Create router with auth redirect and shell routes**

5 static tab branches: `/dashboard`, `/items`, `/scan`, `/analytics`, `/profile`
Auth routes outside shell: `/login`, `/register`, `/verify-2fa`
Module routes (drawer): `/pantry`, `/shopping`, `/recipes`, etc. (placeholder screens)

The router watches `authControllerProvider` and redirects unauthenticated users to `/login`.

- [ ] **Step 2: Commit**

```bash
git add lib/core/routing/
git commit -m "feat: add GoRouter with StatefulShellRoute, 5 tabs, auth redirect"
```

### Task 3.2: Adaptive Shell Widget

**Files:**
- Create: `lib/core/routing/adaptive_shell.dart`

- [ ] **Step 1: Build adaptive shell**

Uses `StatefulNavigationShell` from GoRouter. Switches between:
- `NavigationBar` (bottom) for phone (<600px)
- `NavigationRail` (left) for tablet (600–900px)
- Full sidebar drawer for desktop (>900px)

5 destinations: Home (dashboard_outlined), Items (inventory_2_outlined), Scan (qr_code_scanner), Analytics (analytics_outlined), Profile (person_outlined).

Hamburger icon in app bar opens module drawer.

- [ ] **Step 2: Commit**

```bash
git add lib/core/routing/adaptive_shell.dart
git commit -m "feat: add AdaptiveShell — responsive navigation (bottom nav / rail / sidebar)"
```

### Task 3.3: Module Drawer

**Files:**
- Create: `lib/core/routing/module_drawer.dart`

- [ ] **Step 1: Build module drawer**

Shows pinned modules (Inventory, Pantry, Shopping, Recipes) with counts, then "All modules" section. Footer with Settings and Sign out. All modules shown regardless of subscription — gating happens on tap (Phase 9).

- [ ] **Step 2: Commit**

```bash
git add lib/core/routing/module_drawer.dart
git commit -m "feat: add module drawer with pinned modules and module list"
```

### Task 3.4: Placeholder Screens for All Tab Targets

**Files:**
- Create: `lib/features/dashboard/ui/dashboard_screen.dart` (placeholder)
- Create: `lib/features/items/ui/items_list_screen.dart` (placeholder)
- Create: `lib/features/scanner/ui/scanner_screen.dart` (placeholder)
- Create: `lib/features/analytics/ui/analytics_screen.dart` (placeholder)
- Create: `lib/features/profile/ui/profile_screen.dart` (placeholder)

- [ ] **Step 1: Create placeholder screens**

Each is a simple `Scaffold` with centered text showing the feature name. These will be replaced in their respective phases.

- [ ] **Step 2: Commit**

```bash
git add lib/features/
git commit -m "feat: add placeholder screens for all 5 navigation tabs"
```

### Task 3.5: Wire Router into App & Verify

**Files:**
- Modify: `lib/core/app.dart`

- [ ] **Step 1: Switch app.dart to use MaterialApp.router**

```dart
// lib/core/app.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import '../l10n/app_localizations.dart';
import 'routing/app_router.dart';
import 'theme/app_theme.dart';

class HoomiApp extends ConsumerWidget {
  const HoomiApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(goRouterProvider);
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: router,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
```

- [ ] **Step 2: Verify full navigation works**

```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze --no-fatal-infos
flutter run -d linux
```

Test: App starts → login screen → (mock login or skip auth check) → dashboard with bottom nav → tap all 5 tabs → open drawer.

- [ ] **Step 3: Commit**

```bash
git add -A
git commit -m "chore: phase 3 complete — adaptive shell, navigation, module drawer"
```

---

## Phase 4: Dashboard (Parallel with 5, 6)

**Goal:** Dashboard home screen with stats cards, recent items, maintenance alerts, responsive layout.

**Backend API:**
- `GET /api/v1/groups/statistics` — inventory statistics
- `GET /api/v1/items?orderBy=createdAt&order=desc&pageSize=10` — recent items
- `GET /api/v1/groups/statistics/maintenance` — upcoming maintenance

### Task 4.1: Dashboard Models

**Files:**
- Create: `lib/features/dashboard/models/dashboard_models.dart`

Freezed models for: `GroupStatistics` (totalItems, totalValue, totalLocations, etc.), `RecentItem` (id, name, imageUrl, location, createdAt).

### Task 4.2: Dashboard Repository

**Files:**
- Create: `lib/features/dashboard/data/dashboard_repository.dart`

Hand-crafted Dio calls to the statistics and items endpoints.

### Task 4.3: Dashboard Controller

**Files:**
- Create: `lib/features/dashboard/data/dashboard_controller.dart`

AsyncNotifier that loads statistics + recent items + maintenance alerts in parallel.

### Task 4.4: Dashboard UI — Stats Cards

**Files:**
- Replace placeholder: `lib/features/dashboard/ui/dashboard_screen.dart`
- Create: `lib/features/dashboard/ui/widgets/stat_card.dart`

Design reference: `screens-auth.jsx` — `ScreenDashboard`. Shows:
- "Good morning, Name" greeting
- Stats cards in responsive grid (total items, total value, total locations)
- Recent items horizontal scroll
- Maintenance alerts section

### Task 4.5: Dashboard UI — Recent Items & Alerts

**Files:**
- Create: `lib/features/dashboard/ui/widgets/recent_items_section.dart`
- Create: `lib/features/dashboard/ui/widgets/maintenance_alerts_section.dart`

### Task 4.6: Pull-to-Refresh & Responsive Layout

RefreshIndicator wrapping the dashboard. Responsive grid: 1 column phone, 2 columns tablet, 3 columns desktop.

---

## Phase 5: Items List & Search (Parallel with 4, 6)

**Goal:** Items grid/list view with search, filter panel, sort, pagination, bulk selection.

**Backend API:**
- `GET /api/v1/items` — paginated items list with query params: `q` (search), `locations` (IDs), `labels` (IDs), `orderBy`, `order`, `page`, `pageSize`
- Item model fields: id, name, description, quantity, location, labels, imageUrl, purchasePrice, createdAt, updatedAt

### Task 5.1: Item Models

**Files:**
- Create: `lib/features/items/models/item_models.dart`

Freezed models: `Item`, `ItemSummary` (lightweight for list), `ItemFilter`, `PaginatedResult<T>`.

### Task 5.2: Items Repository

**Files:**
- Create: `lib/features/items/data/items_repository.dart`

### Task 5.3: Items Controller

**Files:**
- Create: `lib/features/items/data/items_controller.dart`

AsyncNotifier managing items list state, search query, active filters, sort order, pagination.

### Task 5.4: Items List Screen

**Files:**
- Replace placeholder: `lib/features/items/ui/items_list_screen.dart`
- Create: `lib/features/items/ui/widgets/item_card.dart`
- Create: `lib/features/items/ui/widgets/search_bar.dart`
- Create: `lib/features/items/ui/widgets/filter_panel.dart`

Design reference: `screens-modules.jsx` — `ScreenInventory`. Grid of item cards with thumbnail, name, location badge, value. Search bar at top. Filter button opens bottom sheet.

### Task 5.5: Bulk Selection Mode

Multi-select with long press → bulk action bar (delete, move, export).

---

## Phase 6: Locations & Tags (Parallel with 4, 5)

**Goal:** Location tree view, CRUD for locations, tag management, tag-based filtering integration.

**Backend API:**
- `GET /api/v1/locations/tree` — tree structure
- `POST /api/v1/locations` — create location
- `PUT /api/v1/locations/{id}` — update
- `DELETE /api/v1/locations/{id}` — delete
- `GET /api/v1/labels` — all labels
- `POST /api/v1/labels` — create label
- `PUT /api/v1/labels/{id}` — update
- `DELETE /api/v1/labels/{id}` — delete

### Task 6.1: Location & Tag Models

### Task 6.2: Locations Repository & Tags Repository

### Task 6.3: Location Tree Screen

Design reference: `screens-modules.jsx` — `ScreenLocations`. Expandable tree with item counts per location, swipe actions for edit/delete, FAB for new location.

### Task 6.4: Tag Management UI

Tag chips with color, inline create/edit, delete confirmation.

---

## Phase 7: Item Detail & CRUD

**Goal:** Full item detail screen, create/edit forms, photo capture + gallery, attachment upload, delete.

**Backend API:**
- `GET /api/v1/items/{id}` — full item detail
- `POST /api/v1/items` — create
- `PUT /api/v1/items/{id}` — update
- `PATCH /api/v1/items/{id}` — partial update
- `DELETE /api/v1/items/{id}` — delete
- `POST /api/v1/items/{id}/attachments` — upload attachment
- `DELETE /api/v1/items/{id}/attachments/{attachmentId}` — delete attachment
- `GET /api/v1/items/{id}/full-path` — full location path

### Task 7.1: Full Item Model

Freezed model with all fields: custom fields, warranty, purchase info, insurance info, condition, notes.

### Task 7.2: Item Detail Screen

Design reference: `screens-modules.jsx` — `ScreenItemDetail`. Shows:
- Hero image with photo carousel
- Name, description, location breadcrumb
- Value/purchase info section
- Custom fields section
- Attachments/documents section
- Maintenance history
- Action buttons (edit, duplicate, delete, share)

### Task 7.3: Create/Edit Item Form

Multi-step or scrollable form with all item fields. Location picker, tag selector, photo capture/gallery, attachment upload.

### Task 7.4: Photo & Attachment Handling

`image_picker` for camera/gallery. Multipart upload to backend. Cached thumbnails with `cached_network_image`.

---

## Phase 8: Settings & Profile (Parallel with 9, 10)

**Goal:** User profile, password change, appearance settings, server URL config (gated), about screen.

**Backend API:**
- `GET /api/v1/users/self` — user profile
- `PUT /api/v1/users/self` — update profile
- `PUT /api/v1/users/self/change-password` — change password

### Task 8.1: Settings Repository

### Task 8.2: Profile Screen (full implementation, replacing placeholder)

Design reference: `screens-more.jsx` — `ScreenProfile`.

### Task 8.3: Settings Screen

Theme toggle (light/dark/system), language selector, notifications preferences, server URL field (gated — disabled until self-hosting purchase verified, wired in Phase 9).

### Task 8.4: About Screen

App version, licenses, links.

---

## Phase 9: Payments & Subscriptions (Parallel with 8, 10)

**Goal:** Tier comparison, native store purchases (iOS/Android), Stripe for desktop, self-host purchase, restore, SubscriptionGuard.

### Task 9.1: Subscription Models

Freezed: `SubscriptionTier`, `SubscriptionStatus`, `PurchaseState`.

### Task 9.2: Payment Repository

Platform-aware repository:
- Mobile: `in_app_purchase` for StoreKit/Google Billing
- Desktop: `url_launcher` → Stripe Checkout session URL

### Task 9.3: SubscriptionGuard Widget

The guard widget from the spec — checks `subscriptionProvider`, renders child or `UpgradePrompt`.

### Task 9.4: Paywall Screen

Design reference: `screens-more.jsx`. Tier comparison table, pricing, feature lists per tier, subscribe buttons.

### Task 9.5: Self-Hosting Purchase Flow

One-time purchase product. On success: unlock server URL field in settings, show server URL input with health check validation.

### Task 9.6: Restore Purchases

Button in settings that calls `InAppPurchase.instance.restorePurchases()` on mobile, or checks Stripe subscription status on desktop.

---

## Phase 10: Scanner & Barcode (Parallel with 8, 9)

**Goal:** QR/barcode scanning via camera, scan-to-find-item, scan-to-add-item, QR label generation.

### Task 10.1: Scanner Screen (full implementation)

Design reference: `screens-modules.jsx` — `ScreenScanner`.
Uses `mobile_scanner` package. Camera preview with overlay. Detected barcode → search items or create new.

### Task 10.2: Scan-to-Find Flow

Barcode detected → API search → show matching item or "not found" with option to add.

### Task 10.3: QR Label Generation

`qr_flutter` to generate QR codes containing item deep link URL. Save/share as image.

### Task 10.4: Replace Scanner Placeholder

Replace the placeholder scanner tab with the full implementation.

---

## Cross-Phase Integration Notes

### After Phases 4+5+6 complete:
- Dashboard recent items link to item detail (Phase 7)
- Items list filter panel uses locations and tags from Phase 6
- Location screen shows item count from items data

### After Phases 8+9+10 complete:
- Settings server URL gated by SubscriptionGuard from Phase 9
- Scanner tab fully functional
- Module drawer items gated by SubscriptionGuard
- Profile shows subscription status

### Build verification after each phase:
```bash
dart run build_runner build --delete-conflicting-outputs
flutter analyze --no-fatal-infos
flutter run -d linux  # smoke test
```
