# Phase 8: Settings and Profile - Pattern Map

**Mapped:** 2026-05-13
**Files analyzed:** 16
**Analogs found:** 16 / 16

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/settings/data/settings_repository.dart` | repository | request-response (CRUD) | `lib/features/items/data/items_repository.dart` | exact |
| `lib/features/settings/data/theme_mode_notifier.dart` | provider/notifier | event-driven + file-I/O | `lib/core/api/server_config_provider.dart` | exact |
| `lib/features/settings/data/locale_notifier.dart` | provider/notifier | event-driven + file-I/O | `lib/core/api/server_config_provider.dart` | exact |
| `lib/features/settings/models/settings_models.dart` | model | transform | `lib/features/auth/models/auth_models.dart` | role-match |
| `lib/features/settings/ui/settings_screen.dart` | screen/component | request-response | `lib/features/items/ui/items_list_screen.dart` | role-match |
| `lib/features/settings/ui/change_password_screen.dart` | screen/form | request-response | `lib/features/auth/ui/login_screen.dart` | exact |
| `lib/features/settings/ui/about_screen.dart` | screen/component | — | `lib/features/items/ui/items_list_screen.dart` | role-match |
| `lib/features/profile/data/profile_controller.dart` | controller | request-response | `lib/features/auth/auth_controller.dart` | exact |
| `lib/features/profile/models/profile_models.dart` | model | transform | `lib/features/auth/models/auth_models.dart` | exact |
| `lib/features/profile/ui/profile_screen.dart` | screen/component | request-response | `lib/features/items/ui/items_list_screen.dart` | role-match |
| `lib/features/profile/ui/edit_profile_screen.dart` | screen/form | request-response | `lib/features/items/ui/item_form_screen.dart` | exact |
| `lib/features/profile/ui/widgets/profile_avatar.dart` | widget | — | (no close analog — see No Analog section) | none |
| `lib/core/app.dart` | config (modify) | — | self (already exists) | — |
| `lib/core/routing/app_router.dart` | routing (modify) | — | self (already exists) | — |
| `lib/core/env.dart` | config (modify) | — | self (already exists) | — |
| `lib/l10n/app_en.arb` + `app_ar.arb` | localization (modify) | — | self (already exists) | — |

---

## Pattern Assignments

### `lib/features/settings/data/settings_repository.dart` (repository, request-response)

**Analog:** `lib/features/auth/data/auth_repository.dart` + `lib/features/items/data/items_repository.dart`

**Imports pattern** (`auth_repository.dart` lines 1-6 / `items_repository.dart` lines 1-6):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../models/settings_models.dart';        // swap for actual model file
import '../../auth/models/auth_models.dart';     // reuse AuthUser, WrappedAuthUser
```

**Provider declaration pattern** (`auth_repository.dart` line 8-10):
```dart
final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.read(dioProvider));
});
```

**Constructor pattern** (`auth_repository.dart` lines 12-15):
```dart
class SettingsRepository {
  const SettingsRepository(this._dio);
  final Dio _dio;
```

**GET endpoint pattern** (`auth_repository.dart` lines 49-55):
```dart
Future<AuthUser> fetchProfile() async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/users/self'),
  );
  return WrappedAuthUser.fromJson(response.data ?? const {}).item;
}
```

**PUT endpoint pattern** (`items_repository.dart` lines 58-67):
```dart
Future<AuthUser> updateProfile(UserUpdateRequest request) async {
  final response = await _guard(
    () => _dio.put<Map<String, dynamic>>(
      '/api/v1/users/self',
      data: request.toJson(),
    ),
  );
  // PUT returns partial shape — re-fetch via fetchProfile() after success
  return WrappedAuthUser.fromJson(response.data ?? const {}).item;
}
```

**void PUT pattern for password change** (`auth_repository.dart` line 73-75 — logout uses `put<void>`):
```dart
Future<void> changePassword({
  required String current,
  required String newPassword,
}) async {
  await _guard(
    () => _dio.put<void>(
      '/api/v1/users/change-password',
      data: {'current': current, 'new': newPassword},
    ),
  );
  // 204 No Content — void type prevents body parse error
}
```

**_guard pattern** (`auth_repository.dart` lines 77-88 — copy verbatim):
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    final mapped = error.error;
    if (mapped is Exception) {
      throw mapped;
    }
    throw ApiErrorMapper.map(error);
  }
}
```

---

### `lib/features/settings/data/theme_mode_notifier.dart` (provider/notifier, event-driven + file-I/O)

**Analog:** `lib/core/api/server_config_provider.dart`

**SharedPreferencesStore abstraction** (lines 7-27 — reuse `ServerPreferencesStore` interface or create `AppPreferencesStore` with identical shape):
```dart
// Option A: reuse existing interface from server_config_provider.dart
import '../../../core/api/server_config_provider.dart';

// Option B: new provider for separation of concerns (recommended)
final appPreferencesStoreProvider = Provider<ServerPreferencesStore>((ref) {
  return SharedPreferencesServerStore(SharedPreferencesAsync());
});
// ServerPreferencesStore + SharedPreferencesServerStore are already defined
// in server_config_provider.dart — import and reuse them.
```

**StateNotifierProvider declaration** (`server_config_provider.dart` lines 45-51):
```dart
final themeModeNotifierProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  return ThemeModeNotifier(ref.read(appPreferencesStoreProvider))..load();
  //                                                               ^^ call load() in constructor chain
});
```

**StateNotifier class shape** (`server_config_provider.dart` `ServerConfigController` lines 73-128):
```dart
class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier(this._prefs) : super(ThemeMode.system);
  // Note: super(ThemeMode.system) is the safe default — no flash is acceptable

  final ServerPreferencesStore _prefs;

  Future<void> load() async {
    try {
      final stored = await _prefs.getString(Env.themeModeKey);
      state = _parseThemeMode(stored);
    } catch (_, __) {
      // Keep default on error — do NOT crash
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _prefs.setString(Env.themeModeKey, _serializeThemeMode(mode));
    state = mode;
  }

  ThemeMode _parseThemeMode(String? value) => switch (value) {
    'light' => ThemeMode.light,
    'dark'  => ThemeMode.dark,
    _       => ThemeMode.system,
  };

  String _serializeThemeMode(ThemeMode mode) => switch (mode) {
    ThemeMode.light  => 'light',
    ThemeMode.dark   => 'dark',
    ThemeMode.system => 'system',
  };
}
```

**Env keys to add** (`lib/core/env.dart` line 17 — after `customServerUrlKey`):
```dart
static const String themeModeKey = 'theme_mode';
static const String appLocaleKey = 'app_locale';
static const String notificationsEnabledKey = 'notifications_enabled';
```

---

### `lib/features/settings/data/locale_notifier.dart` (provider/notifier, event-driven + file-I/O)

**Analog:** `lib/core/api/server_config_provider.dart` (same pattern as ThemeModeNotifier)

**Provider + class** (mirror ThemeModeNotifier exactly, swap state type to `Locale?`):
```dart
final localeNotifierProvider =
    StateNotifierProvider<LocaleNotifier, Locale?>((ref) {
  return LocaleNotifier(ref.read(appPreferencesStoreProvider))..load();
});

class LocaleNotifier extends StateNotifier<Locale?> {
  LocaleNotifier(this._prefs) : super(null);
  // null = device default; only 'en' and 'ar' are valid stored values

  final ServerPreferencesStore _prefs;

  Future<void> load() async {
    try {
      final stored = await _prefs.getString(Env.appLocaleKey);
      state = stored != null ? Locale(stored) : null;
    } catch (_, __) {
      // Keep null (device default) on error
    }
  }

  Future<void> setLocale(String languageCode) async {
    // Only accept 'en' or 'ar' — both are in AppLocalizations.supportedLocales
    assert(languageCode == 'en' || languageCode == 'ar');
    await _prefs.setString(Env.appLocaleKey, languageCode);
    state = Locale(languageCode);
  }

  Future<void> clearLocale() async {
    await _prefs.remove(Env.appLocaleKey);
    state = null;
  }
}
```

---

### `lib/features/settings/models/settings_models.dart` (model, transform)

**Analog:** `lib/features/auth/models/auth_models.dart`

**Freezed model pattern** (`auth_models.dart` lines 1-18):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_models.freezed.dart';
part 'settings_models.g.dart';

@freezed
class UserUpdateRequest with _$UserUpdateRequest {
  const factory UserUpdateRequest({
    required String name,
    required String email,   // backend requires both fields even for name-only update
  }) = _UserUpdateRequest;

  factory UserUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$UserUpdateRequestFromJson(json);
}

@freezed
class NotificationPreferences with _$NotificationPreferences {
  const factory NotificationPreferences({
    @Default(true) bool enabled,
  }) = _NotificationPreferences;

  factory NotificationPreferences.fromJson(Map<String, dynamic> json) =>
      _$NotificationPreferencesFromJson(json);
}
```

**Note:** `AuthUser` and `WrappedAuthUser` already exist in `auth_models.dart` (lines 47-73) — import them directly. Do NOT redefine.

---

### `lib/features/settings/ui/settings_screen.dart` (screen, request-response)

**Analog:** `lib/features/items/ui/items_list_screen.dart`

**ConsumerWidget imports pattern** (`items_list_screen.dart` lines 1-22):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/theme_mode_notifier.dart';
import '../data/locale_notifier.dart';
import '../../auth/auth_controller.dart';
```

**ConsumerStatefulWidget or ConsumerWidget** (`items_list_screen.dart` lines 24-28):
```dart
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final themeMode = ref.watch(themeModeNotifierProvider);
    final locale = ref.watch(localeNotifierProvider);
```

**Scaffold + AppBar with sections pattern** (use `ListView` with section headers, not `SingleChildScrollView`):
```dart
return Scaffold(
  appBar: AppBar(title: Text(l10n.settingsTitle)),
  body: ListView(
    children: [
      _SectionHeader(title: l10n.settingsSectionAccount),
      ListTile(
        leading: const Icon(Icons.lock_outline),
        title: Text(l10n.changePasswordTileLabel),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(AppRoutes.settingsChangePassword),
      ),
      ListTile(
        leading: const Icon(Icons.logout),
        title: Text(l10n.signOut),
        onTap: () => ref.read(authControllerProvider.notifier).logout(),
      ),
      const Divider(),
      _SectionHeader(title: l10n.settingsSectionAppearance),
      // ThemeSelector tile ...
      // LanguageSelector tile ...
      const Divider(),
      _SectionHeader(title: l10n.settingsSectionNotifications),
      // NotificationsToggle tile ...
      const Divider(),
      _SectionHeader(title: l10n.settingsSectionServer),
      // ServerUrlStub tile (read-only) ...
      const Divider(),
      ListTile(
        leading: const Icon(Icons.info_outline),
        title: Text(l10n.aboutTitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push(AppRoutes.settingsAbout),
      ),
    ],
  ),
);
```

**LoadingView / ErrorView state guards** (`items_list_screen.dart` lines 63-80):
```dart
// Apply only if settings screen loads async data (notification prefs, server URL)
if (state.status == SettingsStatus.loading) {
  return Scaffold(
    body: LoadingView(message: l10n.settingsTitle, semanticsLabel: l10n.settingsTitle),
  );
}
```

---

### `lib/features/settings/ui/change_password_screen.dart` (screen/form, request-response)

**Analog:** `lib/features/auth/ui/login_screen.dart`

**Form state pattern** (`login_screen.dart` lines 30-39):
```dart
class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isSubmitting = false;
```

**dispose pattern** (`login_screen.dart` lines 43-48):
```dart
@override
void dispose() {
  _currentPasswordController.dispose();
  _newPasswordController.dispose();
  _confirmPasswordController.dispose();
  super.dispose();
}
```

**TextFormField with password toggle** (`login_screen.dart` lines 82-100 — obscureText + suffixIcon):
```dart
TextFormField(
  controller: _currentPasswordController,
  decoration: InputDecoration(
    labelText: l10n.currentPasswordLabel,
    suffixIcon: IconButton(
      icon: Icon(_obscureCurrent ? Icons.visibility_off : Icons.visibility),
      onPressed: () => setState(() => _obscureCurrent = !_obscureCurrent),
    ),
  ),
  obscureText: _obscureCurrent,
  textInputAction: TextInputAction.next,
  validator: (v) => (v == null || v.isEmpty) ? l10n.requiredCurrentPasswordError : null,
),
```

**Submit button disabled while in-flight** (`item_form_screen.dart` lines 65-70):
```dart
FilledButton(
  onPressed: _isSubmitting ? null : _submit,
  child: _isSubmitting
      ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
      : Text(l10n.updatePassword),
),
```

**Confirm password cross-field validation** (no existing analog — implement inline):
```dart
validator: (v) {
  if (v == null || v.isEmpty) return l10n.requiredConfirmPasswordError;
  if (v != _newPasswordController.text) return l10n.passwordMismatchError;
  return null;
},
```

**Scaffold + AppBar pattern** (`item_form_screen.dart` lines 58-65):
```dart
return Scaffold(
  appBar: AppBar(title: Text(l10n.changePasswordTitle)),
  body: SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Form(key: _formKey, child: Column(...)),
    ),
  ),
);
```

---

### `lib/features/settings/ui/about_screen.dart` (screen, static)

**Analog:** `lib/features/items/ui/items_list_screen.dart` (Scaffold + AppBar structure only)

**Scaffold pattern:**
```dart
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.aboutTitle)),
      body: ListView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        children: [
          ListTile(
            title: Text(l10n.appVersionLabel),
            trailing: Text(Env.appVersion, style: theme.textTheme.bodyMedium),
          ),
          ListTile(
            title: Text(l10n.openSourceLicensesLabel),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showLicensePage(context: context),
            // Flutter built-in — no custom implementation needed
          ),
          ListTile(
            title: Text(l10n.privacyPolicyLabel),
            trailing: const Icon(Icons.open_in_new),
            onTap: () { /* url_launcher or no-op */ },
          ),
        ],
      ),
    );
  }
}
```

**Env.appVersion** (`lib/core/env.dart` line 13):
```dart
static const String appVersion = '1.0.0';  // use Env.appVersion — no package_info_plus
```

---

### `lib/features/profile/data/profile_controller.dart` (controller, request-response)

**Analog:** `lib/features/auth/auth_controller.dart`

**StateNotifierProvider pattern** (`auth_controller.dart` lines 51-59):
```dart
final profileControllerProvider =
    StateNotifierProvider.autoDispose<ProfileController, AsyncValue<AuthUser>>((ref) {
  return ProfileController(
    repository: ref.read(settingsRepositoryProvider),
    authController: ref.read(authControllerProvider.notifier),
  )..load();
  // autoDispose: invalidate on logout via authControllerProvider listener
});
```

**StateNotifier class** (`auth_controller.dart` lines 61-68):
```dart
class ProfileController extends StateNotifier<AsyncValue<AuthUser>> {
  ProfileController({
    required SettingsRepository repository,
    required AuthController authController,
  }) : _repository = repository,
       _authController = authController,
       super(const AsyncLoading());

  final SettingsRepository _repository;
  final AuthController _authController;
```

**load() method** (mirrors `auth_controller.dart` `checkSession()` lines 76-101):
```dart
Future<void> load() async {
  state = const AsyncLoading();
  try {
    final user = await _repository.fetchProfile();
    state = AsyncData(user);
  } catch (error, stack) {
    state = AsyncError(error, stack);
  }
}
```

**save(name) method** (mirrors `auth_controller.dart` `login()` lines 103-145):
```dart
Future<void> save({required String name}) async {
  final current = state.valueOrNull;
  if (current == null) return;

  state = const AsyncLoading();
  try {
    await _repository.updateProfile(
      UserUpdateRequest(name: name, email: current.email),
    );
    // Re-fetch to get full AuthUser (PUT returns partial shape)
    final updated = await _repository.fetchProfile();
    // Keep auth state in sync (Pitfall 5)
    _authController.updateUser(updated);
    state = AsyncData(updated);
  } catch (error, stack) {
    state = AsyncError(error, stack);
  }
}
```

**AuthController.updateUser() — new method needed** (`auth_controller.dart` `copyWith` pattern lines 33-48):
```dart
// Add to AuthController in auth_controller.dart:
void updateUser(AuthUser user) {
  state = state.copyWith(user: user);
}
```

---

### `lib/features/profile/models/profile_models.dart` (model, transform)

**Analog:** `lib/features/auth/models/auth_models.dart`

**Note:** `AuthUser` and `WrappedAuthUser` from `auth_models.dart` are reused directly. This file only needs request models if not placed in `settings_models.dart`:

```dart
// If collocated here instead of settings_models.dart:
// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_models.freezed.dart';
part 'profile_models.g.dart';

@freezed
class UserUpdateRequest with _$UserUpdateRequest {
  const factory UserUpdateRequest({
    required String name,
    required String email,
  }) = _UserUpdateRequest;

  factory UserUpdateRequest.fromJson(Map<String, dynamic> json) =>
      _$UserUpdateRequestFromJson(json);
}
```

**Freezed part directive pattern** (`auth_models.dart` lines 1-6):
```dart
// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
part 'profile_models.freezed.dart';
part 'profile_models.g.dart';
```

---

### `lib/features/profile/ui/profile_screen.dart` (screen, request-response)

**Analog:** `lib/features/items/ui/items_list_screen.dart`

**ConsumerWidget replacing placeholder** (`profile_screen.dart` lines 1-20 — full file replace):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/profile_controller.dart';
import 'widgets/profile_avatar.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});
```

**AsyncValue state guards** (mirrors `items_list_screen.dart` lines 63-80):
```dart
@override
Widget build(BuildContext context, WidgetRef ref) {
  final l10n = AppLocalizations.of(context)!;
  final state = ref.watch(profileControllerProvider);

  return state.when(
    loading: () => Scaffold(
      body: LoadingView(message: l10n.profileLoading, semanticsLabel: l10n.profileLoading),
    ),
    error: (e, _) => Scaffold(
      body: ErrorView(
        message: l10n.profileError,
        retryLabel: l10n.profileRetry,
        onRetry: ref.read(profileControllerProvider.notifier).load,
      ),
    ),
    data: (user) => _ProfileBody(user: user),
  );
}
```

**AppBar with Edit action** (`item_form_screen.dart` lines 58-65):
```dart
appBar: AppBar(
  title: Text(l10n.profileTitle),
  actions: [
    IconButton(
      icon: const Icon(Icons.edit_outlined),
      tooltip: l10n.editProfileAction,
      onPressed: () => context.push(AppRoutes.settingsEditProfile),
    ),
  ],
),
```

---

### `lib/features/profile/ui/edit_profile_screen.dart` (screen/form, request-response)

**Analog:** `lib/features/items/ui/item_form_screen.dart`

**ConsumerStatefulWidget form** (`item_form_screen.dart` lines 18-27):
```dart
class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}
```

**Form + controller init pattern** (`login_screen.dart` lines 30-47):
```dart
class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  bool _isSubmitting = false;
  bool _didSeedForm = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
```

**Seed form from loaded state** (`login_screen.dart` lines 55-60 — `_didSeedServer` pattern):
```dart
ref.watch(profileControllerProvider).whenData((user) {
  if (!_didSeedForm) {
    _nameController.text = user.name;
    _didSeedForm = true;
  }
});
```

**Save action in AppBar** (`item_form_screen.dart` lines 62-80):
```dart
appBar: AppBar(
  title: Text(l10n.editProfileTitle),
  actions: [
    Padding(
      padding: const EdgeInsets.only(right: HoomiSpacing.md),
      child: FilledButton(
        onPressed: _isSubmitting ? null : _submit,
        child: Text(l10n.saveProfileChanges),
      ),
    ),
  ],
),
```

**Email read-only field** (no analog — implement as disabled `TextFormField`):
```dart
TextFormField(
  initialValue: user.email,
  decoration: InputDecoration(
    labelText: l10n.emailAddressLabel,
    helperText: l10n.emailReadOnlyCaption,
  ),
  enabled: false,   // read-only per D-03
  readOnly: true,
),
```

---

### `lib/core/app.dart` (config, modify)

**Current file:** `lib/core/app.dart` (full file, 24 lines)

**Modification — add themeMode and locale watchers** (lines 12-24 — replace build method):
```dart
@override
Widget build(BuildContext context, WidgetRef ref) {
  final router    = ref.watch(goRouterProvider);
  final themeMode = ref.watch(themeModeNotifierProvider);   // ADD
  final locale    = ref.watch(localeNotifierProvider);      // ADD

  return MaterialApp.router(
    onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
    theme:      AppTheme.lightTheme,
    darkTheme:  AppTheme.darkTheme,
    themeMode:  themeMode,                                  // ADD
    locale:     locale,                                     // ADD (null = device default)
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    routerConfig: router,
  );
}
```

**New imports to add** (after line 4 `routing/app_router.dart`):
```dart
import '../features/settings/data/theme_mode_notifier.dart';
import '../features/settings/data/locale_notifier.dart';
```

---

### `lib/core/routing/app_router.dart` (routing, modify)

**Analog:** existing file (`app_router.dart`)

**Settings route with sub-routes** (replace lines 122-126 — the current flat `/settings` GoRoute):
```dart
GoRoute(
  path: AppRoutes.settings,
  builder: (context, state) => const SettingsScreen(),
  routes: [
    GoRoute(
      path: 'edit-profile',
      builder: (context, state) => const EditProfileScreen(),
    ),
    GoRoute(
      path: 'change-password',
      builder: (context, state) => const ChangePasswordScreen(),
    ),
    GoRoute(
      path: 'about',
      builder: (context, state) => const AboutScreen(),
    ),
  ],
),
```

**Profile route** (replace lines 229-233 — current `ProfileScreen()` builder already points to placeholder; just ensure it imports the new screen):
```dart
GoRoute(
  path: AppRoutes.profile,
  builder: (context, state) => const ProfileScreen(),
  // ProfileScreen is already imported — will point to new implementation
),
```

**New AppRoutes constants** (after line 255 `settings = '/settings'`):
```dart
static const settingsEditProfile    = '/settings/edit-profile';
static const settingsChangePassword = '/settings/change-password';
static const settingsAbout          = '/settings/about';
```

**_protectedPaths update** (lines 284-302 — add three sub-routes):
```dart
AppRoutes.settingsEditProfile,
AppRoutes.settingsChangePassword,
AppRoutes.settingsAbout,
```

**_isProtectedPath function** (line 318 — extend prefix check):
```dart
bool _isProtectedPath(String path) {
  return _protectedPaths.contains(path) ||
      path.startsWith('${AppRoutes.items}/') ||
      path.startsWith('${AppRoutes.settings}/');  // ADD: cover sub-routes
}
```

---

### `lib/l10n/app_en.arb` + `app_ar.arb` (localization, modify)

**Pattern:** existing arb structure (`app_en.arb` lines 1-30)

**All new keys to append** (add after existing `signOut` key):
```json
  "profileTitle": "Profile",
  "editProfileTitle": "Edit Profile",
  "editProfileAction": "Edit",
  "saveProfileChanges": "Save Changes",
  "profileLoading": "Loading profile...",
  "profileError": "Could not load profile.",
  "profileRetry": "Retry",
  "profileSavedNote": "Profile updated.",
  "displayNameLabel": "Display Name",
  "emailAddressLabel": "Email Address",
  "emailReadOnlyCaption": "Email cannot be changed here.",
  "editProfileError": "Could not save profile changes.",

  "changePasswordTitle": "Change Password",
  "changePasswordAction": "Change Password",
  "updatePassword": "Update Password",
  "currentPasswordLabel": "Current Password",
  "newPasswordLabel": "New Password",
  "confirmNewPasswordLabel": "Confirm New Password",
  "passwordMismatchError": "Passwords do not match.",
  "passwordUpdatedNote": "Password updated.",
  "changePasswordError": "Could not update password. Check your current password.",
  "requiredDisplayNameError": "Display name is required.",
  "requiredCurrentPasswordError": "Current password is required.",
  "requiredNewPasswordError": "New password is required.",
  "requiredConfirmPasswordError": "Please confirm your new password.",

  "settingsTitle": "Settings",
  "settingsSectionAccount": "Account",
  "settingsSectionAppearance": "Appearance",
  "settingsSectionNotifications": "Notifications",
  "settingsSectionServer": "Server",
  "changePasswordTileLabel": "Change Password",
  "themeLabel": "Theme",
  "themeLight": "Light",
  "themeDark": "Dark",
  "themeSystem": "System",
  "languageLabel": "Language",
  "languageEnglish": "English",
  "languageArabic": "Arabic",
  "notificationsToggleLabel": "Push Notifications",
  "notificationsToggleDescription": "Receive alerts for maintenance and activity.",
  "serverUrlStubCaption": "Requires a self-hosted plan.",

  "aboutTitle": "About",
  "appVersionLabel": "App Version",
  "openSourceLicensesLabel": "Open-Source Licenses",
  "privacyPolicyLabel": "Privacy Policy",
  "termsOfServiceLabel": "Terms of Service"
```

**Arabic (`app_ar.arb`) — same keys, RTL values:**
```json
  "profileTitle": "الملف الشخصي",
  "editProfileTitle": "تعديل الملف الشخصي",
  "editProfileAction": "تعديل",
  "saveProfileChanges": "حفظ التغييرات",
  "profileLoading": "جارٍ تحميل الملف الشخصي...",
  "profileError": "تعذّر تحميل الملف الشخصي.",
  "profileRetry": "إعادة المحاولة",
  "profileSavedNote": "تم تحديث الملف الشخصي.",
  "displayNameLabel": "الاسم المعروض",
  "emailAddressLabel": "البريد الإلكتروني",
  "emailReadOnlyCaption": "لا يمكن تغيير البريد الإلكتروني من هنا.",
  "editProfileError": "تعذّر حفظ تغييرات الملف الشخصي.",

  "changePasswordTitle": "تغيير كلمة المرور",
  "changePasswordAction": "تغيير كلمة المرور",
  "updatePassword": "تحديث كلمة المرور",
  "currentPasswordLabel": "كلمة المرور الحالية",
  "newPasswordLabel": "كلمة المرور الجديدة",
  "confirmNewPasswordLabel": "تأكيد كلمة المرور الجديدة",
  "passwordMismatchError": "كلمتا المرور غير متطابقتين.",
  "passwordUpdatedNote": "تم تحديث كلمة المرور.",
  "changePasswordError": "تعذّر تحديث كلمة المرور. تحقق من كلمة المرور الحالية.",
  "requiredDisplayNameError": "الاسم المعروض مطلوب.",
  "requiredCurrentPasswordError": "كلمة المرور الحالية مطلوبة.",
  "requiredNewPasswordError": "كلمة المرور الجديدة مطلوبة.",
  "requiredConfirmPasswordError": "يرجى تأكيد كلمة المرور الجديدة.",

  "settingsTitle": "الإعدادات",
  "settingsSectionAccount": "الحساب",
  "settingsSectionAppearance": "المظهر",
  "settingsSectionNotifications": "الإشعارات",
  "settingsSectionServer": "الخادم",
  "changePasswordTileLabel": "تغيير كلمة المرور",
  "themeLabel": "المظهر",
  "themeLight": "فاتح",
  "themeDark": "داكن",
  "themeSystem": "النظام",
  "languageLabel": "اللغة",
  "languageEnglish": "الإنجليزية",
  "languageArabic": "العربية",
  "notificationsToggleLabel": "الإشعارات الفورية",
  "notificationsToggleDescription": "تلقي تنبيهات للصيانة والنشاط.",
  "serverUrlStubCaption": "يتطلب خطة استضافة ذاتية.",

  "aboutTitle": "حول",
  "appVersionLabel": "إصدار التطبيق",
  "openSourceLicensesLabel": "تراخيص المصدر المفتوح",
  "privacyPolicyLabel": "سياسة الخصوصية",
  "termsOfServiceLabel": "شروط الخدمة"
```

---

## Shared Patterns

### _guard (error mapping)
**Source:** `lib/features/auth/data/auth_repository.dart` lines 77-88
**Apply to:** `SettingsRepository` — copy verbatim
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    final mapped = error.error;
    if (mapped is Exception) throw mapped;
    throw ApiErrorMapper.map(error);
  }
}
```

### SharedPreferences store
**Source:** `lib/core/api/server_config_provider.dart` lines 7-27 + 41-43
**Apply to:** `ThemeModeNotifier`, `LocaleNotifier` — import `ServerPreferencesStore` and `SharedPreferencesServerStore` from `server_config_provider.dart`; define `appPreferencesStoreProvider` separately
```dart
final appPreferencesStoreProvider = Provider<ServerPreferencesStore>((ref) {
  return SharedPreferencesServerStore(SharedPreferencesAsync());
});
```

### AsyncValue state machine (loading / error / data)
**Source:** `lib/features/auth/auth_controller.dart` lines 76-101 + `lib/features/items/ui/items_list_screen.dart` lines 63-80
**Apply to:** `ProfileController`, `ProfileScreen`, `EditProfileScreen`
```dart
// Controller emits: AsyncLoading → AsyncData(user) | AsyncError(e, stack)
// Screen consumes:
state.when(
  loading: () => LoadingView(...),
  error:   (e, _) => ErrorView(onRetry: controller.load, ...),
  data:    (user) => _Body(user: user),
);
```

### Password obscure toggle
**Source:** `lib/features/auth/ui/login_screen.dart` lines 38 + 95-100
**Apply to:** `ChangePasswordScreen` (all three password fields)
```dart
bool _obscure = true;
// ...
suffixIcon: IconButton(
  icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
  onPressed: () => setState(() => _obscure = !_obscure),
),
obscureText: _obscure,
```

### Scaffold + AppBar + FilledButton action
**Source:** `lib/features/items/ui/item_form_screen.dart` lines 58-65
**Apply to:** `EditProfileScreen`, `ChangePasswordScreen`
```dart
appBar: AppBar(
  title: Text(title),
  actions: [
    Padding(
      padding: const EdgeInsets.only(right: HoomiSpacing.md),
      child: FilledButton(onPressed: isSubmitting ? null : _submit, child: Text(label)),
    ),
  ],
),
```

### Localization access
**Source:** `lib/features/items/ui/items_list_screen.dart` line 49
**Apply to:** all screens
```dart
final l10n = AppLocalizations.of(context)!;
```

### StateNotifier + copyWith
**Source:** `lib/features/auth/auth_controller.dart` lines 33-48
**Apply to:** `AuthController.updateUser()` (new method), any state that uses plain class (not AsyncValue)
```dart
void updateUser(AuthUser user) {
  state = state.copyWith(user: user);
}
```

---

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| `lib/features/profile/ui/widgets/profile_avatar.dart` | widget | — | No avatar/initials widget exists in the codebase. Build from scratch: CircleAvatar with fallback Text using user initials, color derived from name hashCode. |
| `lib/features/settings/ui/widgets/theme_selector.dart` | widget | event-driven | No segmented control / radio-group widget pattern exists. Use `SegmentedButton<ThemeMode>` (Material 3) or `RadioListTile` — standard Flutter. |
| `lib/features/settings/ui/widgets/language_selector.dart` | widget | event-driven | Same as theme_selector — no existing radio/segment pattern. |
| `lib/features/settings/ui/widgets/server_url_stub.dart` | widget | — | No disabled-field-with-caption pattern exists. Build as `TextFormField(enabled: false)` with `helperText: l10n.serverUrlStubCaption`. |

---

## Critical Pitfalls (from RESEARCH.md — planner must encode as plan guards)

1. **PUT /api/v1/users/self returns partial shape** — after success always re-fetch via `GET /api/v1/users/self`. Never parse PUT response as `AuthUser`.
2. **`put<void>` for change-password** — use `_dio.put<void>(...)` to prevent Dio body-parse error on 204.
3. **AuthUser sync** — add `updateUser(AuthUser)` to `AuthController` and call it after profile save (prevents stale greeting in DashboardScreen).
4. **LocaleNotifier asserts** — only emit `Locale('en')` or `Locale('ar')`; passing unsupported locale silently breaks MaterialApp.
5. **settings sub-routes protected** — add `path.startsWith('/settings/')` to `_isProtectedPath` and add constants to `_protectedPaths`.

---

## Metadata

**Analog search scope:** `lib/core/`, `lib/features/auth/`, `lib/features/items/`, `lib/features/profile/`, `lib/l10n/`
**Files scanned:** 12 source files read directly
**Pattern extraction date:** 2026-05-13
