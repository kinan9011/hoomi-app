import 'package:hoomi_app/features/auth/models/auth_models.dart';

extension AuthUserPermissions on AuthUser {
  /// Returns true if [permission] is present in the user's permissions list.
  /// Permission strings follow the `resource:action` convention (e.g. `items:create`).
  bool can(String permission) => permissions.contains(permission);

  /// Returns true if any permission in [perms] is present in the user's permissions list.
  bool canAny(List<String> perms) => perms.any(permissions.contains);
}
