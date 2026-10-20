import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../auth/auth_controller.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../controllers/trash_controller.dart';
import '../models/settings_models.dart';
import 'widgets/settings_error_text.dart';

/// Settings trash (List pattern): retention hint, rows with a countdown
/// pill, Restore and Delete forever; "Empty trash" in the top bar and a
/// "Restore all" FAB.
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
    final width = MediaQuery.sizeOf(context).width;
    final managing = canManage && items.isNotEmpty;

    final top = shellTopBar(
      context,
      actions: [
        if (managing)
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: width >= 900 ? 220 : width * 0.45,
            ),
            child: HButton.ghost(
              label: l10n.settingsTrashEmptyAction,
              onPressed: state.isSubmitting
                  ? null
                  : () => _onEmptyTrash(context, ref, l10n),
            ),
          ),
      ],
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      // Hidden while a restore/delete runs, so Restore all can't overlap it.
      floatingActionButton: managing && !state.isSubmitting
          ? HFab(
              icon: Icons.restore_rounded,
              label: l10n.trashRestoreAll,
              onPressed: () => _onRestoreAll(context, ref, l10n),
            )
          : null,
      body: GlassScreen(
        top: top,
        onRefresh: notifier.load,
        children: [
          BigTitle(title: l10n.trashTitle, subtitle: l10n.trashRetentionHint),
          ...state.data.when(
            loading: () => [const SizedBox(height: 320, child: LoadingView())],
            error: (e, _) => [
              ErrorView(
                message: settingsErrorText(
                  l10n,
                  e,
                  fallback: l10n.trashLoadError,
                ),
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
              else ...[
                if (state.sectionError != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: HoomiInlineErrorBanner(
                      message: settingsErrorText(l10n, state.sectionError),
                      retryLabel: l10n.retry,
                      onRetry: notifier.load,
                    ),
                  ),
                GlassList(
                  children: [
                    for (final item in items)
                      _TrashTile(
                        item: item,
                        busy: state.busyIds.contains(item.id),
                        canManage: canManage,
                      ),
                  ],
                ),
                // Keeps the last row clear of the FAB.
                if (managing) const SizedBox(height: 72),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _onEmptyTrash(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
  ) async {
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.delete_sweep_outlined,
      title: l10n.settingsTrashEmptyTitle,
      description: l10n.settingsTrashEmptyBody,
      destructiveLabel: l10n.settingsTrashEmptyAction,
      keepLabel: l10n.cancel,
    );
    if (!confirmed) return;
    final deleted = await ref
        .read(trashControllerProvider.notifier)
        .emptyTrash();
    if (deleted != null && context.mounted) {
      showHToast(context, l10n.settingsTrashEmptied(deleted));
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
    if (confirmed != true || !context.mounted) return;
    final failed = await ref
        .read(trashControllerProvider.notifier)
        .restoreAll();
    if (!context.mounted) return;
    showHToast(
      context,
      failed == 0 ? l10n.trashRestoreSuccess : l10n.trashRestoreError,
      icon: failed == 0 ? Icons.check_circle_rounded : Icons.error_rounded,
    );
  }
}

/// Whole days until [expiresAt] (0 once past), or null without a date.
int? _daysUntil(DateTime? expiresAt) {
  if (expiresAt == null) return null;
  final diff = expiresAt.difference(DateTime.now());
  return diff.isNegative ? 0 : diff.inDays;
}

/// One trashed item: thumb, name, "location · Deleted {date}", countdown
/// pill (warn at two days or less), then a tonal Restore and Delete forever
/// 8 px apart — beside the text from 600 px, under it on phones and at
/// large text. No actions without the delete permission.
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
    final format = DateFormat.yMMMd(l10n.localeName);
    final details = [
      if (item.locationName?.isNotEmpty ?? false) item.locationName!,
      l10n.trashDeletedOn(format.format(item.deletedAt.toLocal())),
    ].join(' · ');
    final expires = item.expiresAt;
    final days = _daysUntil(expires);
    final stacked =
        MediaQuery.sizeOf(context).width < 600 ||
        MediaQuery.textScalerOf(context).scale(1) > 1.3;

    final Widget? actions = !canManage
        ? null
        : busy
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
                  onPressed: () => _restore(context, ref),
                ),
              ),
              const SizedBox(width: 8),
              HIconButton(
                icon: Icons.delete_forever_rounded,
                label: l10n.trashDeleteForever,
                onPressed: () => _confirmDelete(context, ref),
              ),
            ],
          );

    return HRow(
      leading: HThumb(
        icon: Icons.inventory_2_rounded,
        hue: HoomiModule.inventory.hue,
        size: 44,
      ),
      title: Text(item.name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(details, maxLines: 2, overflow: TextOverflow.ellipsis),
          if (days != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Semantics(
                label: l10n.trashPurgesOn(format.format(expires!.toLocal())),
                excludeSemantics: true,
                child: HPill(
                  icon: Icons.schedule_rounded,
                  label: l10n.trashDaysLeft(days),
                  tone: days <= 2 ? HTone.warn : HTone.info,
                ),
              ),
            ),
          if (stacked && actions != null)
            Padding(padding: const EdgeInsets.only(top: 10), child: actions),
        ],
      ),
      trailing: stacked ? null : actions,
    );
  }

  Future<void> _restore(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    // The row is gone once restored; toast from the navigator instead.
    final nav = Navigator.of(context);
    final ok = await ref
        .read(trashControllerProvider.notifier)
        .restoreItem(item.id);
    if (!nav.mounted) return;
    showHToast(
      nav.context,
      ok ? l10n.trashRestoreSuccess : l10n.trashRestoreError,
      icon: ok ? Icons.check_circle_rounded : Icons.error_rounded,
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.delete_forever_outlined,
      title: l10n.trashDeleteForeverTitle(item.name),
      description: l10n.trashDeleteForeverBody,
      destructiveLabel: l10n.trashDeleteForever,
      keepLabel: l10n.cancel,
    );
    if (!confirmed) return;
    await ref.read(trashControllerProvider.notifier).deletePermanently(item.id);
  }
}
