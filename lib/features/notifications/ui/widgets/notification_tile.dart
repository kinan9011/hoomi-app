import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/notification_models.dart';
import 'notification_module.dart';

/// A single inbox row (`hoomi-screens3.jsx:346`): the module's 42 px tile with
/// an accent dot while unread, the title (800 unread, 600 read), the message
/// and the age.
///
/// Unread rows are told apart by more than colour: a bold title, a dot on the
/// tile, and an "Unread" prefix for screen readers. Rows go inside a
/// `GlassList`, which draws the hair lines between them.
class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.notification,
    this.onTap,
    this.onDelete,
    this.now,
  });

  final AppNotification notification;
  final VoidCallback? onTap;

  /// Exposed as a screen-reader action, the non-swipe way to delete.
  final VoidCallback? onDelete;

  /// Clock override for tests; defaults to [DateTime.now].
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final unread = !notification.isRead;
    final module = notificationModule(notification);

    final age = notificationRelativeTime(
      notification.createdAt,
      now ?? DateTime.now(),
      l10n,
      MaterialLocalizations.of(context).formatMediumDate,
    );
    final ageStyle = hText(
      context,
      12.5,
      weight: FontWeight.w700,
      color: g.inkMuted,
    );
    // Large text: the age moves under the message so the title keeps a
    // readable width.
    final ageBelow = MediaQuery.textScalerOf(context).scale(1) > 1.3;

    final Widget icon = module != null
        ? ModIcon.module(module, size: 42)
        : _NeutralIcon(topic: notification.type);

    final leading = ExcludeSemantics(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          icon,
          if (unread)
            PositionedDirectional(
              top: -3,
              end: -3,
              child: Container(
                key: const ValueKey('notification-unread-dot'),
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: g.accent,
                  shape: BoxShape.circle,
                  // Ring in the opaque glass fill the row sits on, so the
                  // dot reads as cut out of the icon in every theme.
                  border: Border.all(color: g.glassBase, width: 2),
                ),
              ),
            ),
        ],
      ),
    );

    final hasMessage = notification.message.isNotEmpty;
    Widget? subtitle;
    if (hasMessage || ageBelow) {
      subtitle = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasMessage)
            Text(
              notification.message,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          if (ageBelow) Text(age, style: ageStyle),
        ],
      );
    }

    // One node per row: "Unread, <title>, <message>, <age>" plus actions.
    return MergeSemantics(
      child: Semantics(
        button: onTap != null,
        label: unread ? l10n.notificationsUnreadSemantics : null,
        customSemanticsActions: {
          CustomSemanticsAction(label: l10n.delete): ?onDelete,
        },
        child: HRow(
          onTap: onTap,
          leading: leading,
          title: Text(
            notification.title,
            style: TextStyle(
              fontWeight: unread ? FontWeight.w800 : FontWeight.w600,
            ),
          ),
          subtitle: subtitle,
          trailing: ageBelow
              ? null
              : Text(
                  age,
                  style: ageStyle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
        ),
      ),
    );
  }
}

/// 42 px tile for a notification whose module is unknown.
class _NeutralIcon extends StatelessWidget {
  const _NeutralIcon({required this.topic});

  final String? topic;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: g.accentSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(notificationIconForTopic(topic), color: g.accentText),
    );
  }
}

/// Icon for a backend event topic (`food.expiring`, `maintenance.due`, …),
/// chosen by the module the topic belongs to.
IconData notificationIconForTopic(String? topic) {
  final t = topic ?? '';
  for (final (prefix, icon) in _topicIcons) {
    if (t.startsWith(prefix)) return icon;
  }
  return Icons.notifications_outlined;
}

const _topicIcons = <(String, IconData)>[
  ('inventory', Icons.inventory_2_outlined),
  ('item', Icons.inventory_2_outlined),
  ('warranty', Icons.verified_user_outlined),
  ('maintenance', Icons.build_outlined),
  ('location', Icons.place_outlined),
  ('pantry', Icons.kitchen_outlined),
  ('food', Icons.kitchen_outlined),
  ('suppl', Icons.cleaning_services_outlined),
  ('shopping', Icons.shopping_cart_outlined),
  ('recipe', Icons.restaurant_menu_outlined),
  ('subscription', Icons.autorenew),
  ('printing', Icons.print_outlined),
  ('utilit', Icons.bolt_outlined),
  ('meter', Icons.bolt_outlined),
  ('expense', Icons.account_balance_wallet_outlined),
  ('wardrobe', Icons.checkroom_outlined),
  ('warning', Icons.warning_amber_outlined),
  ('error', Icons.error_outline),
  ('success', Icons.check_circle_outline),
];

/// "Just now", "5 minutes ago", "3 days ago", then a localized date.
String notificationRelativeTime(
  DateTime createdAt,
  DateTime now,
  AppLocalizations l10n,
  String Function(DateTime date) formatDate,
) {
  final diff = now.difference(createdAt);
  if (diff.inMinutes < 1) return l10n.notificationsJustNow;
  if (diff.inHours < 1) return l10n.notificationsMinutesAgo(diff.inMinutes);
  if (diff.inDays < 1) return l10n.notificationsHoursAgo(diff.inHours);
  if (diff.inDays < 7) return l10n.notificationsDaysAgo(diff.inDays);
  return formatDate(createdAt.toLocal());
}
