import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/notification_models.dart';

/// A single notification row: module icon, title, message and age.
///
/// Unread rows are told apart by more than colour: a bold title, a dot next
/// to it, an accent edge on the leading side, and an "Unread" prefix for
/// screen readers.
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
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final unread = !notification.isRead;

    final typeColor = notificationColorForTopic(notification.type, colors);
    final age = notificationRelativeTime(
      notification.createdAt,
      now ?? DateTime.now(),
      l10n,
      MaterialLocalizations.of(context).formatMediumDate,
    );

    final content = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.md - 4,
        HoomiSpacing.sm + 4,
        HoomiSpacing.md,
        HoomiSpacing.sm + 4,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: typeColor.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                notificationIconForTopic(notification.type),
                color: typeColor,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm + 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: textTheme.bodyLarge?.copyWith(
                          fontWeight: unread
                              ? FontWeight.w700
                              : FontWeight.w400,
                          color: colors.ink,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (unread)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: HoomiSpacing.sm,
                          top: 6,
                        ),
                        child: Container(
                          key: const ValueKey('notification-unread-dot'),
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: colors.accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
                if (notification.message.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    notification.message,
                    style: textTheme.bodyMedium?.copyWith(
                      color: unread ? colors.ink : colors.inkSoft,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  age,
                  style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );

    // One node per row: "Unread, <title>, <message>, <age>" plus actions.
    return MergeSemantics(
      child: Semantics(
        button: onTap != null,
        label: unread ? l10n.notificationsUnreadSemantics : null,
        customSemanticsActions: {
          CustomSemanticsAction(label: l10n.delete): ?onDelete,
        },
        child: Card(
          color: unread ? colors.surface : colors.surfaceAlt,
          elevation: 0,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            side: BorderSide(
              color: unread ? colors.hairline : colors.hairlineSoft,
            ),
          ),
          margin: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.xs,
          ),
          child: InkWell(
            onTap: onTap,
            child: Container(
              constraints: const BoxConstraints(minHeight: 56),
              decoration: BoxDecoration(
                border: BorderDirectional(
                  start: BorderSide(
                    color: unread ? colors.accent : Colors.transparent,
                    width: 4,
                  ),
                ),
              ),
              child: content,
            ),
          ),
        ),
      ),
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

/// Severity colour inferred from the topic wording.
Color notificationColorForTopic(String? topic, HoomiColors colors) {
  final t = topic ?? '';
  bool has(List<String> words) => words.any(t.contains);
  if (has(const ['error', 'fail'])) return colors.danger;
  if (has(const ['warn', 'expir', 'overdue', 'due', 'low'])) {
    return colors.warning;
  }
  if (has(const ['success', 'complete', 'done'])) return colors.success;
  return colors.info;
}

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
