import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/items_controller.dart';
import '../data/trash_bin_controller.dart';
import '../models/item_models.dart';

/// Trash (List pattern): rows with a countdown pill, a tonal Restore and a
/// Delete forever button; "Empty trash" in the top bar.
class TrashBinScreen extends ConsumerWidget {
  const TrashBinScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(trashBinControllerProvider);
    final notifier = ref.read(trashBinControllerProvider.notifier);
    final items = state.data.valueOrNull ?? const <ItemTrashOut>[];
    final width = MediaQuery.sizeOf(context).width;

    final top = shellTopBar(
      context,
      actions: [
        if (items.isNotEmpty)
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: width >= 900 ? 220 : width * 0.45,
            ),
            child: HButton.ghost(
              label: l10n.itemsListTrashEmptyAction,
              onPressed: state.isSubmitting
                  ? null
                  : () => _onEmptyTrash(context, ref, l10n, items.length),
            ),
          ),
      ],
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: top,
        onRefresh: notifier.load,
        children: [
          BigTitle(title: l10n.trashTitle),
          // Mutation failures surface as toasts; load failures as ErrorView.
          ...state.data.when(
            skipLoadingOnRefresh: true,
            loading: () => [const SizedBox(height: 320, child: LoadingView())],
            error: (_, _) => [
              ErrorView(
                message: l10n.trashLoadError,
                retryLabel: l10n.trashRetry,
                onRetry: notifier.load,
              ),
            ],
            data: (items) => [
              if (items.isEmpty)
                EmptyStateView(
                  icon: Icons.delete_outline,
                  title: l10n.trashEmpty,
                  subtitle: l10n.trashEmptyHint,
                )
              else
                GlassList(
                  children: [
                    for (final item in items)
                      _TrashRow(
                        name: item.name,
                        subtitle: item.location?.name ?? '',
                        daysLeft: _daysUntilExpiry(item.expiresAt),
                        busy: state.busyIds.contains(item.id),
                        onRestore: () =>
                            _onRestore(context, ref, l10n, item.id),
                        onDelete: () =>
                            _onDeleteForever(context, ref, l10n, item.id),
                      ),
                  ],
                ),
            ],
          ),
        ],
      ),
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
    showHToast(
      context,
      ok ? l10n.trashRestoreSuccess : l10n.trashRestoreError,
      icon: ok ? Icons.check_circle_rounded : Icons.error_rounded,
    );
  }

  Future<void> _onDeleteForever(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String id,
  ) async {
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.delete_forever_rounded,
      title: l10n.trashDeleteForeverConfirmTitle,
      description: l10n.trashDeleteForeverConfirmBody,
      destructiveLabel: l10n.trashDeleteForeverConfirm,
      keepLabel: l10n.cancel,
    );
    if (!confirmed || !context.mounted) return;
    final ok = await ref
        .read(trashBinControllerProvider.notifier)
        .permanentlyDelete(id);
    if (!context.mounted) return;
    showHToast(
      context,
      ok ? l10n.trashDeleteForeverSuccess : l10n.trashDeleteForeverError,
      icon: ok ? Icons.check_circle_rounded : Icons.error_rounded,
    );
  }

  Future<void> _onEmptyTrash(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    int count,
  ) async {
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.delete_sweep_outlined,
      title: l10n.itemsListTrashEmptyConfirmTitle,
      description: l10n.itemsListTrashEmptyConfirmBody(count),
      destructiveLabel: l10n.trashDeleteForeverConfirm,
      keepLabel: l10n.cancel,
    );
    if (!confirmed || !context.mounted) return;
    final failed = await ref
        .read(trashBinControllerProvider.notifier)
        .emptyTrash();
    if (!context.mounted) return;
    showHToast(
      context,
      failed == 0 ? l10n.trashEmpty : l10n.itemsListTrashEmptyPartial(failed),
      icon: failed == 0 ? Icons.check_circle_rounded : Icons.error_rounded,
    );
  }
}

/// One trashed item: thumb, name, [subtitle], countdown pill (warn at two
/// days or less), then a tonal Restore and Delete forever 8 px apart —
/// beside the text from 600 px, under it on phones and at large text.
class _TrashRow extends StatelessWidget {
  const _TrashRow({
    required this.name,
    required this.subtitle,
    required this.daysLeft,
    required this.busy,
    required this.onRestore,
    required this.onDelete,
  });

  final String name;
  final String subtitle;
  final int? daysLeft;
  final bool busy;
  final VoidCallback onRestore;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final days = daysLeft;
    final stacked =
        MediaQuery.sizeOf(context).width < 600 ||
        MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final Widget actions = busy
        ? const SizedBox.square(
            dimension: 44,
            child: Center(
              child: SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: HButton.tonal(
                  label: l10n.trashRestore,
                  onPressed: onRestore,
                ),
              ),
              const SizedBox(width: 8),
              HIconButton(
                icon: Icons.delete_forever_rounded,
                label: l10n.trashDeleteForever,
                onPressed: onDelete,
              ),
            ],
          );

    return HRow(
      leading: HThumb(
        icon: Icons.inventory_2_rounded,
        hue: HoomiModule.inventory.hue,
        size: 44,
      ),
      title: Text(name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (subtitle.isNotEmpty)
            Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
          if (days != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Semantics(
                label: l10n.itemsListTrashExpiresIn(days),
                excludeSemantics: true,
                child: HPill(
                  icon: Icons.schedule_rounded,
                  label: l10n.trashDaysLeft(days),
                  tone: days <= 2 ? HTone.warn : HTone.info,
                ),
              ),
            ),
          if (stacked)
            Padding(padding: const EdgeInsets.only(top: 10), child: actions),
        ],
      ),
      trailing: stacked ? null : actions,
    );
  }
}
