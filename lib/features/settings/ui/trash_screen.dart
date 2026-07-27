import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../auth/ui/auth_error_banner.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/trash_controller.dart';
import '../../../core/widgets/responsive_scaffold.dart';

class TrashScreen extends ConsumerWidget {
  const TrashScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(trashControllerProvider);
    final notifier = ref.read(trashControllerProvider.notifier);

    return ResponsiveScaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      appBar: AppBar(title: Text(l10n.trashTitle)),
      floatingActionButton: state.data.maybeWhen(
        data: (items) => items.isEmpty
            ? null
            : FloatingActionButton.extended(
                onPressed: state.isSubmitting
                    ? null
                    : () => _onRestoreAll(context, ref, l10n),
                icon: const Icon(Icons.restore),
                label: Text(l10n.trashRestoreAll),
              ),
        orElse: () => null,
      ),
      body: Column(
        children: [
          if (state.sectionError != null)
            AuthErrorBanner(message: state.sectionError!),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => notifier.load(),
              child: state.data.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AuthErrorBanner(message: e.toString()),
                      TextButton(
                        onPressed: () => notifier.load(),
                        child: Text(l10n.trashRetry),
                      ),
                    ],
                  ),
                ),
                data: (items) => items.isEmpty
                    ? _buildEmptyState(context, theme, colorScheme, l10n)
                    : _buildList(
                        context,
                        ref,
                        theme,
                        colorScheme,
                        l10n,
                        items,
                        state.isSubmitting,
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(
    BuildContext context,
    ThemeData theme,
    ColorScheme colorScheme,
    AppLocalizations l10n,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.delete_outline,
              size: 64,
              color: colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(l10n.trashEmpty, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              l10n.trashEmptyHint,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    ThemeData theme,
    ColorScheme colorScheme,
    AppLocalizations l10n,
    List items,
    bool isSubmitting,
  ) {
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 80),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final item = items[i];
        return ListTile(
          leading: Icon(
            _iconForType(item.type),
            color: colorScheme.onSurfaceVariant,
          ),
          title: Text(item.name),
          subtitle: Text(
            item.locationName ?? _formatDate(item.deletedAt),
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          trailing: isSubmitting
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : IconButton(
                  icon: const Icon(Icons.restore),
                  tooltip: l10n.trashRestore,
                  onPressed: () => _onRestore(context, ref, l10n, item.id),
                ),
        );
      },
    );
  }

  IconData _iconForType(String type) {
    switch (type) {
      case 'location':
        return Icons.location_on;
      default:
        return Icons.inventory_2;
    }
  }

  String _formatDate(DateTime dt) {
    return DateFormat('MMM d, y').format(dt);
  }

  Future<void> _onRestore(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String id,
  ) async {
    await ref.read(trashControllerProvider.notifier).restoreItem(id);
    if (!context.mounted) return;
    final state = ref.read(trashControllerProvider);
    if (state.sectionError == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.trashRestoreSuccess)));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.trashRestoreError)));
    }
  }

  Future<void> _onRestoreAll(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.trashRestoreAllConfirmTitle),
        content: Text(l10n.trashRestoreAllConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.trashRestoreAllConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;
    await ref.read(trashControllerProvider.notifier).restoreAll();
    if (!context.mounted) return;
    final state = ref.read(trashControllerProvider);
    if (state.sectionError == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.trashRestoreSuccess)));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.trashRestoreError)));
    }
  }
}
