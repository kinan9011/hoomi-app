import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../controllers/trash_controller.dart';
import '../models/settings_models.dart';
import 'widgets/settings_error_text.dart';

class TrashScreen extends ConsumerWidget {
  const TrashScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(trashControllerProvider);
    final notifier = ref.read(trashControllerProvider.notifier);
    final canManage =
        ref.watch(authControllerProvider).user?.can('items:delete') ?? false;
    final items = state.data.valueOrNull ?? const <TrashItem>[];

    return ResponsiveScaffold(
      appBar: AppBar(
        title: Text(l10n.trashTitle),
        actions: [
          if (canManage && items.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: l10n.settingsTrashEmptyAction,
              onPressed: state.isSubmitting
                  ? null
                  : () => _onEmptyTrash(context, ref, l10n),
            ),
        ],
      ),
      floatingActionButton: canManage && items.isNotEmpty
          ? FloatingActionButton.extended(
              onPressed: state.isSubmitting
                  ? null
                  : () => _onRestoreAll(context, ref, l10n),
              icon: const Icon(Icons.restore),
              label: Text(l10n.trashRestoreAll),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: notifier.load,
        child: state.data.when(
          loading: () => const LoadingView(),
          error: (e, _) => ErrorView(
            message: settingsErrorText(l10n, e, fallback: l10n.trashLoadError),
            retryLabel: l10n.trashRetry,
            onRetry: notifier.load,
          ),
          data: (items) {
            if (items.isEmpty) {
              return EmptyStateView(
                icon: Icons.delete_outline,
                title: l10n.trashEmpty,
                subtitle: l10n.trashEmptyHint,
              );
            }
            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(
                    HoomiSpacing.md,
                    HoomiSpacing.sm,
                    HoomiSpacing.md,
                    HoomiSpacing.sm,
                  ),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          l10n.trashRetentionHint,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                        ),
                        if (state.sectionError != null) ...[
                          const SizedBox(height: HoomiSpacing.sm),
                          HoomiInlineErrorBanner(
                            message: settingsErrorText(
                              l10n,
                              state.sectionError,
                            ),
                            retryLabel: l10n.retry,
                            onRetry: notifier.load,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.only(bottom: 96),
                  sliver: SliverList.separated(
                    itemCount: items.length,
                    itemBuilder: (context, i) => _TrashTile(
                      item: items[i],
                      busy: state.busyIds.contains(items[i].id),
                      canManage: canManage,
                    ),
                    separatorBuilder: (context, _) => Divider(
                      height: 1,
                      color: Theme.of(
                        context,
                      ).extension<HoomiColors>()!.hairlineSoft,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _onEmptyTrash(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) {
    final messenger = ScaffoldMessenger.of(context);
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_sweep_outlined,
        title: l10n.settingsTrashEmptyTitle,
        description: l10n.settingsTrashEmptyBody,
        destructiveLabel: l10n.settingsTrashEmptyAction,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          final deleted = await ref
              .read(trashControllerProvider.notifier)
              .emptyTrash();
          if (deleted != null) {
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.settingsTrashEmptied(deleted))),
            );
          }
        },
      ),
    );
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
    if (confirmed != true || !context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    final failed = await ref
        .read(trashControllerProvider.notifier)
        .restoreAll();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          failed == 0 ? l10n.trashRestoreSuccess : l10n.trashRestoreError,
        ),
      ),
    );
  }
}

class _TrashTile extends ConsumerWidget {
  const _TrashTile({
    required this.item,
    required this.busy,
    required this.canManage,
  });

  final TrashItem item;
  final bool busy;
  final bool canManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final format = DateFormat.yMMMd(l10n.localeName);
    final details = [
      if (item.locationName?.isNotEmpty ?? false) item.locationName!,
      l10n.trashDeletedOn(format.format(item.deletedAt.toLocal())),
    ].join(' · ');

    return ListTile(
      leading: Icon(
        Icons.inventory_2_outlined,
        color: colorScheme.onSurfaceVariant,
      ),
      title: Text(item.name, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            details,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          if (item.expiresAt != null)
            Text(
              l10n.trashPurgesOn(format.format(item.expiresAt!.toLocal())),
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.error,
              ),
            ),
        ],
      ),
      trailing: !canManage
          ? null
          : busy
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.restore),
                  tooltip: l10n.trashRestore,
                  onPressed: () => _restore(context, ref),
                ),
                IconButton(
                  icon: Icon(
                    Icons.delete_forever_outlined,
                    color: colorScheme.error,
                  ),
                  tooltip: l10n.trashDeleteForever,
                  onPressed: () => _confirmDelete(context, ref),
                ),
              ],
            ),
    );
  }

  Future<void> _restore(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await ref
        .read(trashControllerProvider.notifier)
        .restoreItem(item.id);
    messenger.showSnackBar(
      SnackBar(
        content: Text(ok ? l10n.trashRestoreSuccess : l10n.trashRestoreError),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_forever_outlined,
        title: l10n.trashDeleteForeverTitle(item.name),
        description: l10n.trashDeleteForeverBody,
        destructiveLabel: l10n.trashDeleteForever,
        keepLabel: l10n.cancel,
        onConfirm: () => ref
            .read(trashControllerProvider.notifier)
            .deletePermanently(item.id),
      ),
    );
  }
}
