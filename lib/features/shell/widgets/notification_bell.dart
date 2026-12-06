import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../notifications/controllers/notifications_controller.dart';

/// Glass bell with the unread count bubble (`IconBtn badge`,
/// `hoomi-core.jsx:330`). Watches [notificationsControllerProvider].
class NotificationBell extends ConsumerWidget {
  const NotificationBell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final unreadCount = ref.watch(notificationsControllerProvider).unreadCount;
    final countLabel = unreadCount > 99 ? '99+' : '$unreadCount';

    return HIconButton(
      icon: unreadCount > 0
          ? Icons.notifications_rounded
          : Icons.notifications_outlined,
      // Screen readers skip the bubble; put the count in the label.
      label: unreadCount > 0
          ? '${l10n.notifBell} ($countLabel)'
          : l10n.notifBell,
      badgeCount: unreadCount,
      onPressed: () {
        final router = GoRouter.of(context);
        // The desktop bar shows the bell on the inbox too; tapping it there
        // must not stack a second inbox.
        // `state` is the top route, pushed ones included.
        final here = router.state.matchedLocation;
        if (here == Routes.notifications_) return;
        router.push(Routes.notifications_);
      },
    );
  }
}
