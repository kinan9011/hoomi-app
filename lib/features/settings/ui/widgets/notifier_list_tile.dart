import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(notifiersControllerProvider);
    final controller = ref.read(notifiersControllerProvider.notifier);
    final isTesting = state.testingId == notifier.id;
    final isDeleting = state.deletingId == notifier.id;

    final urlPreview = notifier.url.length > 30
        ? '${notifier.url.substring(0, 30)}...'
        : notifier.url;

    return ListTile(
      leading: Icon(Icons.webhook_outlined, color: colorScheme.secondary),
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
                // TODO(l10n): replace with l10n.notifierActive / l10n.notifierInactive
                notifier.isActive ? 'Active' : 'Inactive',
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
                  // TODO(l10n): replace with l10n.notifierTest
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
                  // TODO(l10n): replace with l10n.notifierDelete
                  tooltip: 'Delete',
                  onPressed: () => controller.deleteNotifier(notifier.id),
                ),
        ],
      ),
    );
  }

  Future<void> _testNotifier(BuildContext context, WidgetRef ref) async {
    await ref.read(notifiersControllerProvider.notifier).testNotifier(notifier.id);
    if (context.mounted) {
      final hasError =
          ref.read(notifiersControllerProvider).sectionError != null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            // TODO(l10n): replace with l10n.notifierTestSuccess / l10n.notifierTestFailed
            hasError
                ? 'Test failed. Check the URL and try again.'
                : 'Notifier test sent.',
          ),
        ),
      );
    }
  }
}
