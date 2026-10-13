import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/items_controller.dart';
import '../data/trash_bin_controller.dart';
import '../models/item_models.dart';
import '../../../core/routing/adaptive_shell.dart';

class TrashBinScreen extends ConsumerWidget {
  const TrashBinScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(trashBinControllerProvider);
    final notifier = ref.read(trashBinControllerProvider.notifier);
    final items = state.data.valueOrNull ?? const <ItemTrashOut>[];

    return Scaffold(
      appBar: AppBar(
        leading: shellLeading(context),
        title: Text(l10n.trashTitle),
        actions: [
          if (items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: l10n.itemsListTrashEmptyAction,
              onPressed: state.isSubmitting
                  ? null
                  : () => _onEmptyTrash(context, ref, l10n, items.length),
            ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: notifier.load,
          // Every state is scrollable so pull-to-refresh works on the empty
          // and error states too.
          child: state.data.when(
            skipLoadingOnRefresh: true,
            loading: () => const LoadingView(),
            error: (_, _) => _Scrollable(
              child: ErrorView(
                message: l10n.trashLoadError,
                retryLabel: l10n.trashRetry,
                onRetry: notifier.load,
              ),
            ),
            data: (items) => items.isEmpty
                ? _Scrollable(
                    child: EmptyStateView(
                      icon: Icons.delete_outline,
                      title: l10n.trashEmpty,
                      subtitle: l10n.trashEmptyHint,
                    ),
                  )
                : _buildList(context, ref, l10n, items, state),
          ),
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    List<ItemTrashOut> items,
    TrashBinState state,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return ListView.builder(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: HoomiSpacing.lg),
      itemCount: items.length,
      // Mutation failures surface as snackbars; load failures as ErrorView.
      itemBuilder: (_, index) {
        final item = items[index];
        final daysLeft = _daysUntilExpiry(item.expiresAt);
        final busy = state.busyIds.contains(item.id);
        final subtitle = [
          ?item.location?.name,
          if (daysLeft != null) l10n.itemsListTrashExpiresIn(daysLeft),
        ].join(' · ');
        // Title and subtitle stack above the actions instead of competing
        // with a trailing button pair for width (320dp / 2x text).
        return Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.sm,
            HoomiSpacing.sm,
            HoomiSpacing.sm,
          ),
          child: Row(
            children: [
              const Icon(Icons.inventory_2_outlined),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall,
                    ),
                    if (subtitle.isNotEmpty)
                      Text(
                        subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: daysLeft != null && daysLeft <= 2
                              ? colorScheme.error
                              : colorScheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              if (busy)
                const Padding(
                  padding: EdgeInsets.all(HoomiSpacing.md),
                  child: SizedBox.square(
                    dimension: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                )
              else ...[
                IconButton(
                  icon: const Icon(Icons.restore),
                  tooltip: l10n.trashRestore,
                  onPressed: () => _onRestore(context, ref, l10n, item.id),
                ),
                IconButton(
                  icon: Icon(Icons.delete_forever, color: colorScheme.error),
                  tooltip: l10n.trashDeleteForever,
                  onPressed: () =>
                      _onDeleteForever(context, ref, l10n, item.id),
                ),
              ],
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

  /// The items list is kept alive by the shell; refresh it in place so a
  /// restored/purged item shows up (or stays gone) without a manual pull.
  void _refreshItemsList(WidgetRef ref) {
    if (ref.exists(itemsControllerProvider)) {
      ref.read(itemsControllerProvider.notifier).refreshAfterItemMutation();
    }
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
    if (ok) _refreshItemsList(ref);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.trashRestoreSuccess : l10n.trashRestoreError),
      ),
    );
  }

  Future<bool> _confirmDestructive(
    BuildContext context,
    AppLocalizations l10n, {
    required String title,
    required String body,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.trashDeleteForeverConfirm),
          ),
        ],
      ),
    );
    return confirmed == true;
  }

  Future<void> _onDeleteForever(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String id,
  ) async {
    final confirmed = await _confirmDestructive(
      context,
      l10n,
      title: l10n.trashDeleteForeverConfirmTitle,
      body: l10n.trashDeleteForeverConfirmBody,
    );
    if (!confirmed || !context.mounted) return;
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

  Future<void> _onEmptyTrash(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    int count,
  ) async {
    final confirmed = await _confirmDestructive(
      context,
      l10n,
      title: l10n.itemsListTrashEmptyConfirmTitle,
      body: l10n.itemsListTrashEmptyConfirmBody(count),
    );
    if (!confirmed || !context.mounted) return;
    final failed = await ref
        .read(trashBinControllerProvider.notifier)
        .emptyTrash();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          failed == 0
              ? l10n.trashEmpty
              : l10n.itemsListTrashEmptyPartial(failed),
        ),
      ),
    );
  }
}

/// Makes a non-list state fill the viewport and stay scrollable so the
/// surrounding RefreshIndicator can still be pulled.
class _Scrollable extends StatelessWidget {
  const _Scrollable({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(child: child),
        ),
      ),
    );
  }
}
