import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../auth/auth_controller.dart';

/// What the signed-in user may do in an item tab backed by its own
/// permission set (backend `routes.go`: `maintenance:*`, `lending:*`).
typedef ItemTabPermissions = ({bool view, bool create, bool edit, bool delete});

/// Keyed by permission resource, e.g. `'lending'` or `'maintenance'`.
/// Override it in widget tests instead of faking an auth user.
final itemTabPermissionsProvider = Provider.family<ItemTabPermissions, String>((
  ref,
  resource,
) {
  final user = ref.watch(authControllerProvider.select((s) => s.user));
  bool can(String action) => user?.can('$resource:$action') ?? false;
  return (
    view: can('view'),
    create: can('create'),
    edit: can('edit'),
    delete: can('delete'),
  );
});
