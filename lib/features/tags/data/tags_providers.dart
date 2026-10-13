import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../auth/auth_controller.dart';
import '../../locations/data/taxonomy_controller.dart';
import '../../settings/controllers/active_group_notifier.dart';
import '../models/tag_models.dart';
import 'tags_repository.dart';

/// Tags of the active collection, as shown on the Tags screen.
///
/// Refetches after a collection switch and on every `tag.mutation` /
/// `item.mutation` WebSocket event (item counts change when items are
/// tagged elsewhere). Screens that mutate tags invalidate it as well, so the
/// list is current even without a socket.
final tagsListProvider = FutureProvider<List<InventoryTag>>((ref) {
  ref.watch(activeGroupIdProvider.select((id) => id));
  ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
    next.whenData((event) {
      event.mapOrNull(
        tagMutated: (_) => ref.invalidateSelf(),
        itemUpdated: (_) => ref.invalidateSelf(),
      );
    });
  });
  return ref.read(tagsRepositoryProvider).fetchTags();
});

/// What the signed-in user may do with tags (backend `routes.go`:
/// `tags:create`, `tags:edit`, `tags:delete`).
typedef TagPermissions = ({bool create, bool edit, bool delete});

final tagPermissionsProvider = Provider<TagPermissions>((ref) {
  final user = ref.watch(authControllerProvider.select((s) => s.user));
  bool can(String p) => user?.can(p) ?? false;
  return (
    create: can('tags:create'),
    edit: can('tags:edit'),
    delete: can('tags:delete'),
  );
});

/// Refreshes every view that lists tags after a create/update/delete, so
/// they are current even when no WebSocket echo arrives.
void refreshTagViews(WidgetRef ref) {
  ref.invalidate(tagsListProvider);
  if (ref.exists(taxonomyControllerProvider)) {
    unawaited(ref.read(taxonomyControllerProvider.notifier).refresh());
  }
}
