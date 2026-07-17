// User preferences (locale, currency, enabled modules, dashboard layout).
// Path matches backend `v1Router.Get/Patch("/users/self/preferences", ...)`
// mounted under the `/api` prefix → `/api/v1/users/self/preferences`.
// ignore_for_file: prefer_single_quotes

abstract final class UserPreferencesApiPaths {
  /// GET + PATCH share the same path.
  static const String preferences = '/api/v1/users/self/preferences';
}
