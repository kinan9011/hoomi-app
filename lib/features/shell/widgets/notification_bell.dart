import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../l10n/app_localizations.dart';
import '../../notifications/controllers/notifications_controller.dart';

/// Self-contained notification bell with unread count badge.
/// Watches [notificationsControllerProvider] for unread count.
/// Use in AppBar actions or sidebar column.
class NotificationBell extends ConsumerWidget {
  const NotificationBell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final unreadCount = ref.watch(notificationsControllerProvider).unreadCount;

    final countLabel = unreadCount > 99 ? '99+' : '$unreadCount';

    return Badge(
      isLabelVisible: unreadCount > 0,
      label: Text(countLabel),
      child: IconButton(
        icon: Icon(
          unreadCount > 0 ? Icons.notifications : Icons.notifications_outlined,
        ),
        // Screen readers skip the badge; put the count in the label.
        tooltip: unreadCount > 0
            ? '${l10n.notifBell} ($countLabel)'
            : l10n.notifBell,
        onPressed: () => context.push(Routes.notifications_),
      ),
    );
  }
}
