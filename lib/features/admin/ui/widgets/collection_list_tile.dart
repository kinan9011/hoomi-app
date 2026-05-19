import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/collections_controller.dart';
import '../../models/admin_models.dart';

class CollectionListTile extends ConsumerWidget {
  const CollectionListTile({super.key, required this.collection});

  final AdminCollection collection;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(collectionsControllerProvider);
    final isDeleting = state.deletingId == collection.id;

    return ListTile(
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: colorScheme.primaryContainer,
        child: const Icon(Icons.folder_outlined),
      ),
      title: Text(collection.name, style: theme.textTheme.bodyLarge),
      subtitle: Row(
        children: [
          Flexible(
            child: Text(
              collection.owners.isNotEmpty ? collection.owners.first : '',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            ' · ${collection.memberCount} members',
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
      trailing: isDeleting
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : IconButton(
              icon: const Icon(Icons.delete_outline),
              color: colorScheme.error,
              onPressed: () => _confirmDelete(context, ref),
            ),
      onTap: null,
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hoomiColors = theme.extension<HoomiColors>();

    final result = await showDialog<bool?>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminDeleteCollection),
        content: Text(l10n.adminDeleteCollectionConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: hoomiColors?.danger ?? colorScheme.error,
            ),
            child: Text(l10n.adminDelete),
          ),
        ],
      ),
    );

    if (result == true) {
      if (!context.mounted) return;
      ref
          .read(collectionsControllerProvider.notifier)
          .deleteCollection(collection.id);
    }
  }
}
