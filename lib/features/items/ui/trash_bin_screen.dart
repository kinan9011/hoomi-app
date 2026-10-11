import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../data/trash_bin_controller.dart';
import '../models/item_models.dart';
import '../../../core/routing/adaptive_shell.dart';

class TrashBinScreen extends ConsumerWidget {
  const TrashBinScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final state = ref.watch(trashBinControllerProvider);
    final notifier = ref.read(trashBinControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        leading: shellLeading(context),
        title: Text(l10n.trashTitle),
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (state.sectionError != null)
              AuthErrorBanner(message: state.sectionError!),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async => notifier.load(),
                child: state.data.when(
                  loading: () => const LoadingView(),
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
    List<ItemTrashOut> items,
    bool isSubmitting,
  ) {
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 24),
      itemCount: items.length,
      itemBuilder: (_, i) {
        final item = items[i];
        final daysLeft = _daysUntilExpiry(item.expiresAt);
        return ListTile(
          leading: const Icon(Icons.inventory_2_outlined),
          title: Text(item.name),
          subtitle: Text(
            daysLeft != null
                ? 'Expires in $daysLeft day${daysLeft == 1 ? '' : 's'}'
                : item.location?.name ?? '',
            style: theme.textTheme.bodySmall?.copyWith(
              color: daysLeft != null && daysLeft <= 2
                  ? colorScheme.error
                  : colorScheme.onSurfaceVariant,
            ),
          ),
          trailing: isSubmitting
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.restore),
                      tooltip: l10n.trashRestore,
                      onPressed: () => _onRestore(context, ref, l10n, item.id),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.delete_forever,
                        color: colorScheme.error,
                      ),
                      tooltip: l10n.trashDeleteForever,
                      onPressed: () =>
                          _onDeleteForever(context, ref, l10n, item.id),
                    ),
                  ],
                ),
        );
      },
    );
  }

  int? _daysUntilExpiry(DateTime? expiresAt) {
    if (expiresAt == null) return null;
    final diff = expiresAt.difference(DateTime.now());
    return diff.isNegative ? 0 : diff.inDays;
  }

  Future<void> _onRestore(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String id,
  ) async {
    final ok = await ref
        .read(trashBinControllerProvider.notifier)
        .restoreItem(id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.trashRestoreSuccess : l10n.trashRestoreError),
      ),
    );
  }

  Future<void> _onDeleteForever(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String id,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.trashDeleteForeverConfirmTitle),
        content: Text(l10n.trashDeleteForeverConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.trashDeleteForeverConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final ok = await ref
        .read(trashBinControllerProvider.notifier)
        .permanentlyDelete(id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok ? l10n.trashDeleteForeverSuccess : l10n.trashDeleteForeverError,
        ),
      ),
    );
  }
}
