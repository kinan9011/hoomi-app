import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/permissions/auth_user_permissions.dart';
import '../../../auth/auth_controller.dart';

/// Permission strings the backend checks for location/item routes
/// (`<module>:view|create|edit|delete`; there is no `:write`).
abstract final class LocationPerms {
  static const create = 'locations:create';
  static const edit = 'locations:edit';
  static const delete = 'locations:delete';
  static const itemsCreate = 'items:create';
  static const itemsEdit = 'items:edit';
  static const itemsDelete = 'items:delete';
  static const maintenanceCreate = 'maintenance:create';
}

/// Mirrors the backend `mwRequirePermission`: superusers bypass, everyone
/// else needs the exact permission. When no session is known (boot, widget
/// tests) the affordance stays visible; the backend still enforces.
bool canLocationAction(WidgetRef ref, String permission) {
  if (!ref.exists(authControllerProvider)) return true;
  final user = ref.watch(authControllerProvider.select((s) => s.user));
  if (user == null) return true;
  return user.isSuperuser || user.can(permission);
}
