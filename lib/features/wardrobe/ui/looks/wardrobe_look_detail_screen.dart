// `/wardrobe/looks/:id` — look detail: meta, item list, swap/remove/add,
// clone, delete (Phase 4, task 4). Editing meta fields happens on the
// dedicated edit route (`/wardrobe/looks/:id/edit`); item membership is
// managed here directly against the swap/remove endpoints (plus the
// full-replace "add" path — see wardrobe_look_detail_controller.dart).
//
// Look items only carry an item id; names come from the wardrobe item list
// (wardrobeItemsByIdProvider). An id that is not in that list (sold or
// deleted item) shows a generic "Unknown item" label.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_calendar_controller.dart';
import '../../controllers/wardrobe_look_detail_controller.dart';
import '../../controllers/wardrobe_looks_controller.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../controllers/wardrobe_picker_providers.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_planning_models.dart';
import 'wardrobe_planning_labels.dart';
import 'widgets/wardrobe_look_findings.dart';
import 'widgets/wardrobe_look_item_picker_sheet.dart';

class WardrobeLookDetailScreen extends ConsumerWidget {
  const WardrobeLookDetailScreen({super.key, required this.lookId});

  final String lookId;

  WardrobeLookDetailController _controller(WidgetRef ref) =>
      ref.read(wardrobeLookDetailControllerProvider(lookId).notifier);

  /// Adds [item]; on a `would_be_blocked` reply asks whether to save anyway.
  Future<bool> _addItem(
    BuildContext context,
    WidgetRef ref,
    WardrobeLookItemInput item,
  ) async {
    final controller = _controller(ref);
    var ok = await controller.addItem(item);
    if (!ok && context.mounted) {
      final blocks = ref
          .read(wardrobeLookDetailControllerProvider(lookId))
          .saveBlocks;
      if (blocks != null && blocks.isNotEmpty) {
        final force = await showWardrobeLookBlockedDialog(context, blocks);
        if (!force) {
          controller.clearSaveFeedback();
          return false;
        }
        ok = await controller.addItem(item, forceSave: true);
      }
    }
    return ok;
  }

  Future<void> _openAddItem(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.read(wardrobeLookDetailControllerProvider(lookId));
    final newItem = await showModalBottomSheet<WardrobeLookItemInput>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => WardrobeLookItemPickerSheet(
        excludedItemIds: state.items.map((i) => i.itemId).toSet(),
      ),
    );
    if (newItem == null || !context.mounted) return;
    final ok = await _addItem(context, ref, newItem);
    if (!context.mounted) return;
    if (ok) _afterItemsChanged(ref);
    final warnings = wardrobeLookWarningsMessage(
      l10n,
      ref.read(wardrobeLookDetailControllerProvider(lookId)).lastWarnings,
    );
    _snack(
      context,
      ok
          ? (warnings ?? l10n.wardrobeLookItemAddSuccess)
          : l10n.wardrobeLookItemAddError,
    );
  }

  Future<void> _openSwapItem(
    BuildContext context,
    WidgetRef ref,
    WardrobeLookItem current,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.read(wardrobeLookDetailControllerProvider(lookId));
    final excluded = state.items.map((i) => i.itemId).toSet()
      ..remove(current.itemId);
    final newItem = await showModalBottomSheet<WardrobeLookItemInput>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => WardrobeLookItemPickerSheet(
        excludedItemIds: {...excluded, current.itemId},
        initialRole: current.role,
        initialSlot: current.slot,
        initialPosition: current.position,
        initialRequired: current.isRequired,
      ),
    );
    if (newItem == null || !context.mounted) return;
    final ok = await _controller(ref).swapItem(current.itemId, newItem);
    if (!context.mounted) return;
    if (ok) _afterItemsChanged(ref);
    _snack(
      context,
      ok ? l10n.wardrobeLookItemSwapSuccess : l10n.wardrobeLookItemSwapError,
    );
  }

  Future<void> _removeItem(
    BuildContext context,
    WidgetRef ref,
    WardrobeLookItem item,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final controller = _controller(ref);
    final ok = await controller.removeItem(item.itemId);
    if (!context.mounted) return;
    if (ok) _afterItemsChanged(ref);
    messenger
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? l10n.wardrobeLookItemRemoveSuccess
                : l10n.wardrobeLookItemRemoveError,
          ),
          action: ok
              ? SnackBarAction(
                  label: l10n.wardrobePlanningUndoAction,
                  // Re-adds the same row (same role/slot/position/required).
                  onPressed: () {
                    if (!controller.mounted) return;
                    controller.addItem(
                      WardrobeLookItemInput(
                        itemId: item.itemId,
                        role: item.role,
                        slot: item.slot,
                        position: item.position,
                        isRequired: item.isRequired,
                      ),
                      forceSave: true,
                    );
                  },
                )
              : null,
        ),
      );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final router = GoRouter.of(context);
    final messenger = ScaffoldMessenger.of(context);
    var deleted = false;
    await showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.wardrobeLookDeleteTitle,
        description: l10n.wardrobeLookDeleteBody,
        destructiveLabel: l10n.delete,
        keepLabel: l10n.cancel,
        onConfirm: () async {
          deleted = await ref
              .read(wardrobeLooksControllerProvider.notifier)
              .deleteLook(lookId);
          messenger
            ..clearSnackBars()
            ..showSnackBar(
              SnackBar(
                content: Text(
                  deleted
                      ? l10n.wardrobeLookDeleteSuccess
                      : l10n.wardrobeLookDeleteError,
                ),
              ),
            );
        },
      ),
    );
    if (!deleted || !context.mounted) return;
    // Plans embed the look name; the calendar must drop the deleted look.
    ref.invalidate(wardrobeCalendarControllerProvider);
    if (router.canPop()) {
      router.pop();
    } else {
      router.go(Routes.wardrobeLooks_);
    }
  }

  Future<void> _clone(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final newId = await ref
        .read(wardrobeLooksControllerProvider.notifier)
        .cloneLook(lookId);
    if (!context.mounted) return;
    _snack(
      context,
      newId != null
          ? l10n.wardrobeLookCloneSuccess
          : l10n.wardrobeLookCloneError,
    );
    // Open the copy straight away — duplicating is usually the first step
    // of editing a variant.
    if (newId != null) {
      context.pushReplacement(Routes.wardrobeLookDetail_(id: newId));
    }
  }

  /// Plan-vs-actual states on the calendar depend on the look's items.
  void _afterItemsChanged(WidgetRef ref) {
    ref.invalidate(wardrobeCalendarControllerProvider);
  }

  static void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final provider = wardrobeLookDetailControllerProvider(lookId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final canManage = capabilities.canManagePlanning;

    if (state.status == WardrobeLookDetailStatus.notFound) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.wardrobeLookDetailTitle)),
        body: EmptyStateView(
          icon: Icons.style_outlined,
          title: l10n.wardrobeLookNotFoundTitle,
          action: FilledButton(
            onPressed: () => context.go(Routes.wardrobeLooks_),
            child: Text(l10n.wardrobeLookBackToLooksAction),
          ),
        ),
      );
    }

    if (state.meta == null &&
        (state.status == WardrobeLookDetailStatus.loading ||
            state.status == WardrobeLookDetailStatus.initial)) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.wardrobeLookDetailTitle)),
        body: LoadingView(
          message: l10n.wardrobeLookDetailTitle,
          semanticsLabel: l10n.wardrobeLookDetailTitle,
        ),
      );
    }

    if (state.status == WardrobeLookDetailStatus.failure &&
        state.meta == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.wardrobeLookDetailTitle)),
        body: ErrorView(
          message: l10n.wardrobeLookDetailLoadError,
          retryLabel: l10n.retry,
          onRetry: controller.retry,
        ),
      );
    }

    final meta = state.meta;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final itemsById = ref.watch(wardrobeItemsByIdProvider);
    final busy =
        state.saveStatus == WardrobeMutationStatus.submitting ||
        state.itemMutationStatus == WardrobeMutationStatus.submitting;
    final title = meta?.name?.isNotEmpty == true
        ? meta!.name!
        : l10n.wardrobeLookDetailTitle;

    return Scaffold(
      appBar: AppBar(
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: canManage
            ? [
                IconButton(
                  tooltip: l10n.wardrobeLookEditTitle,
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () =>
                      context.push(Routes.wardrobeLookEdit_(id: lookId)),
                ),
                PopupMenuButton<String>(
                  tooltip: l10n.wardrobePlanningActionsFor(title),
                  onSelected: (value) {
                    if (value == 'clone') _clone(context, ref);
                    if (value == 'delete') _confirmDelete(context, ref);
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'clone',
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.copy_outlined),
                        title: Text(l10n.wardrobeLookCloneAction),
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.delete_outline,
                          color: colors.danger,
                        ),
                        title: Text(l10n.wardrobeLookDeleteAction),
                      ),
                    ),
                  ],
                ),
              ]
            : null,
        bottom: busy
            ? const PreferredSize(
                preferredSize: Size.fromHeight(2),
                child: LinearProgressIndicator(minHeight: 2),
              )
            : null,
      ),
      floatingActionButton: canManage
          ? FloatingActionButton.extended(
              onPressed: busy ? null : () => _openAddItem(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l10n.wardrobeLookItemAddAction),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.md,
                HoomiSpacing.md,
                HoomiSpacing.md,
                HoomiSpacing.md + 72,
              ),
              children: [
                if (meta != null) _LookMetaCard(meta: meta),
                const SizedBox(height: HoomiSpacing.md),
                Semantics(
                  header: true,
                  child: Text(
                    l10n.wardrobeLookItemsHeading,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                if (state.items.isEmpty)
                  EmptyStateView(
                    icon: Icons.checkroom_outlined,
                    title: l10n.wardrobeLookItemsEmptyTitle,
                    subtitle: l10n.wardrobeLookItemsEmptyBody,
                    action: canManage
                        ? FilledButton.tonalIcon(
                            onPressed: busy
                                ? null
                                : () => _openAddItem(context, ref),
                            icon: const Icon(Icons.add),
                            label: Text(l10n.wardrobeLookItemAddAction),
                          )
                        : null,
                  )
                else
                  for (final item in state.items) ...[
                    _LookItemTile(
                      item: item,
                      name:
                          itemsById[item.itemId]?.name ??
                          l10n.wardrobePlanningUnknownItem,
                      canManage: canManage && !busy,
                      onOpenItem: () => context.push(
                        Routes.wardrobeItemDetail_(id: item.itemId),
                      ),
                      onSwap: () => _openSwapItem(context, ref, item),
                      onRemove: () => _removeItem(context, ref, item),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                  ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LookMetaCard extends StatelessWidget {
  const _LookMetaCard({required this.meta});

  final WardrobeLookMeta meta;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final chips = [
      if (meta.occasion != null)
        (Icons.event_outlined, wardrobeOccasionLabel(l10n, meta.occasion!)),
      if (meta.season != null)
        (Icons.wb_sunny_outlined, wardrobeSeasonLabel(l10n, meta.season!)),
      if (meta.weather != null)
        (Icons.cloud_outlined, wardrobeWeatherLabel(l10n, meta.weather!)),
      if (meta.dressCode != null)
        (
          Icons.checkroom_outlined,
          wardrobeDressCodeLabel(l10n, meta.dressCode!),
        ),
    ];
    final rating = meta.rating ?? 0;
    final hasNotes = meta.notes != null && meta.notes!.isNotEmpty;
    if (chips.isEmpty && rating <= 0 && !hasNotes) {
      return const SizedBox.shrink();
    }

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (chips.isNotEmpty)
            Wrap(
              spacing: HoomiSpacing.sm,
              runSpacing: HoomiSpacing.xs,
              children: [
                for (final (icon, label) in chips)
                  Chip(
                    avatar: Icon(icon, size: 18),
                    label: Text(label),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
          if (rating > 0) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Semantics(
              label:
                  '${l10n.wardrobeLookRatingLabel}: '
                  '${l10n.wardrobeLookRatingStars(rating)}',
              excludeSemantics: true,
              child: Wrap(
                children: [
                  for (var star = 1; star <= 5; star++)
                    Icon(
                      star <= rating
                          ? Icons.star_rounded
                          : Icons.star_border_rounded,
                      size: 20,
                      color: colors.accent,
                    ),
                ],
              ),
            ),
          ],
          if (hasNotes) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(meta.notes!, style: theme.textTheme.bodyMedium),
          ],
        ],
      ),
    );
  }
}

class _LookItemTile extends StatelessWidget {
  const _LookItemTile({
    required this.item,
    required this.name,
    required this.canManage,
    required this.onOpenItem,
    required this.onSwap,
    required this.onRemove,
  });

  final WardrobeLookItem item;
  final String name;
  final bool canManage;
  final VoidCallback onOpenItem;
  final VoidCallback onSwap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final unavailable = item.available == false;
    final details = [
      wardrobeLookRoleLabel(l10n, item.role),
      if (item.slot != null && item.slot!.isNotEmpty) item.slot!,
      if (!item.isRequired) l10n.wardrobeLookItemOptionalBadge,
    ].join(' · ');

    return HoomiCard(
      onTap: onOpenItem,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                unavailable ? Icons.error_outline : Icons.checkroom_outlined,
                color: unavailable ? colors.danger : colors.accent,
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      details,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
              if (canManage)
                PopupMenuButton<String>(
                  tooltip: l10n.wardrobePlanningActionsFor(name),
                  onSelected: (value) {
                    if (value == 'swap') onSwap();
                    if (value == 'remove') onRemove();
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'swap',
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.swap_horiz),
                        title: Text(l10n.wardrobeLookItemSwapAction),
                      ),
                    ),
                    PopupMenuItem(
                      value: 'remove',
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Icon(
                          Icons.remove_circle_outline,
                          color: colors.danger,
                        ),
                        title: Text(l10n.wardrobeLookItemRemoveAction),
                      ),
                    ),
                  ],
                ),
            ],
          ),
          // A sold item flips `available` to false server-side (looks.md):
          // prompt the swap instead of only showing the state.
          if (unavailable) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.wardrobeLookItemUnavailableNotice,
              style: theme.textTheme.bodySmall?.copyWith(color: colors.danger),
            ),
            if (canManage)
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  onPressed: onSwap,
                  icon: const Icon(Icons.swap_horiz),
                  label: Text(l10n.wardrobeLookItemSwapAction),
                ),
              ),
          ],
        ],
      ),
    );
  }
}
