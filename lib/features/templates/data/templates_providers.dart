import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/websocket/websocket_event.dart';
import '../../../core/websocket/websocket_provider.dart';
import '../../auth/auth_controller.dart';
import '../../items/models/item_models.dart';
import '../../settings/controllers/active_group_notifier.dart';
import 'templates_repository.dart';

/// Reloads [ref]'s provider on every `template.mutation` WebSocket event
/// (TPL6; template writes used to ride on `item.mutation`).
void _reloadOnTemplateMutation(Ref ref) {
  ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, (_, next) {
    next.whenData((event) {
      event.mapOrNull(templateMutated: (_) => ref.invalidateSelf());
    });
  });
}

/// Item templates of the active collection (backend returns them all,
/// sorted by name). Refetches after a collection switch and on WS echoes.
final templatesListProvider = FutureProvider<List<ItemTemplateSummary>>((
  ref,
) async {
  ref.watch(activeGroupIdProvider);
  _reloadOnTemplateMutation(ref);
  final page = await ref.read(templatesRepositoryProvider).fetchTemplates();
  return page.items;
});

/// One full template (defaults, tags, custom fields).
final templateDetailProvider = FutureProvider.autoDispose
    .family<ItemTemplateOut, String>((ref, id) {
      ref.watch(activeGroupIdProvider);
      _reloadOnTemplateMutation(ref);
      return ref.read(templatesRepositoryProvider).fetchTemplate(id);
    });

/// What the signed-in user may do with templates (backend `routes.go` gates
/// them with the item permissions).
typedef TemplatePermissions = ({bool create, bool edit, bool delete});

final templatePermissionsProvider = Provider<TemplatePermissions>((ref) {
  final user = ref.watch(authControllerProvider.select((s) => s.user));
  bool can(String p) => user?.can(p) ?? false;
  return (
    create: can('items:create'),
    edit: can('items:edit'),
    delete: can('items:delete'),
  );
});

/// Refreshes the list (and [id]'s detail) after a write, so both are current
/// even when no WebSocket echo arrives. Takes the container (captured before
/// any await) because the calling widget may be gone by then.
void refreshTemplateViews(ProviderContainer container, [String? id]) {
  container.invalidate(templatesListProvider);
  if (id != null) container.invalidate(templateDetailProvider(id));
}
