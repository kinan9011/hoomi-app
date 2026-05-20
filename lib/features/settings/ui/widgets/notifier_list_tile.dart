import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/notifiers_controller.dart';
import '../../models/settings_models.dart';

class NotifierListTile extends ConsumerWidget {
  const NotifierListTile({
    super.key,
    required this.notifier,
    required this.onEdit,
  });

  final GroupNotifier notifier;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(notifiersControllerProvider);
    final controller = ref.read(notifiersControllerProvider.notifier);
    final isTesting = state.testingId == notifier.id;
    final isDeleting = state.deletingId == notifier.id;

    final urlPreview = _labelForUrl(notifier.url);

    return ListTile(
      leading: Icon(
        _iconForUrl(notifier.url),
        color: colorScheme.secondary,
      ),
      title: Text(notifier.name, style: theme.textTheme.bodyMedium),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            urlPreview,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
          Row(
            children: [
              Icon(
                notifier.isActive ? Icons.circle : Icons.circle_outlined,
                size: 8,
                color: notifier.isActive
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Text(
                notifier.isActive ? l10n.notifierIsActive : 'Inactive',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: notifier.isActive
                      ? colorScheme.primary
                      : colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Switch(
            value: notifier.isActive,
            onChanged: (v) => controller.toggleActive(notifier.id, v),
          ),
          isTesting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : IconButton(
                  icon: Icon(
                    Icons.send_outlined,
                    color: colorScheme.secondary,
                  ),
                  tooltip: 'Test',
                  onPressed: () => _testNotifier(context, ref),
                ),
          isDeleting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : IconButton(
                  icon: Icon(
                    Icons.delete_outline,
                    color: colorScheme.error,
                  ),
                  tooltip: l10n.notifierDelete,
                  onPressed: () => controller.deleteNotifier(notifier.id),
                ),
        ],
      ),
    );
  }

  Future<void> _testNotifier(BuildContext context, WidgetRef ref) async {
    await ref.read(notifiersControllerProvider.notifier).testNotifier(notifier.id);
    if (context.mounted) {
      final l10n = AppLocalizations.of(context)!;
      final hasError =
          ref.read(notifiersControllerProvider).sectionError != null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            hasError ? l10n.notifierTestFailed : l10n.notifierTestSuccess,
          ),
        ),
      );
    }
  }
}

/// Icon lookup from URL scheme prefix.
IconData _iconForUrl(String url) {
  if (url.startsWith('telegram://')) return Icons.telegram;
  if (url.startsWith('discord://')) return Icons.forum_outlined;
  if (url.startsWith('slack://')) return Icons.tag_outlined;
  if (url.startsWith('gotify://')) return Icons.notifications_active_outlined;
  return Icons.webhook_outlined; // generic
}

/// Display label from URL scheme prefix.
String _labelForUrl(String url) {
  if (url.startsWith('telegram://')) return 'Telegram Bot';
  if (url.startsWith('discord://')) return 'Discord';
  if (url.startsWith('slack://')) return 'Slack';
  if (url.startsWith('gotify://')) return 'Gotify';
  return url.length > 40 ? '${url.substring(0, 40)}...' : url;
}
