// `/wardrobe/looks/:id` — look detail: meta, item list, swap/remove/add,
// clone, delete (Phase 4, task 4). Editing meta fields happens on the
// dedicated edit route (`/wardrobe/looks/:id/edit`); item membership is
// managed here directly against the swap/remove endpoints (plus the
// full-replace "add" path — see wardrobe_look_detail_controller.dart).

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
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_planning_models.dart';
import '../items/wardrobe_item_format.dart';
import 'widgets/wardrobe_look_item_picker_sheet.dart';

class WardrobeLookDetailScreen extends ConsumerWidget {
  const WardrobeLookDetailScreen({super.key, required this.lookId});

  final String lookId;

  Future<void> _openAddItem(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.read(wardrobeLookDetailControllerProvider(lookId));
    final newItem = await showModalBottomSheet<WardrobeLookItemInput>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => WardrobeLookItemPickerSheet(
        excludedItemIds: state.items.map((i) => i.itemId).toSet(),
      ),
    );
    if (newItem == null || !context.mounted) return;
    final ok = await ref
        .read(wardrobeLookDetailControllerProvider(lookId).notifier)
        .addItem(newItem);
    if (!context.mounted) return;
    _afterLookMutation(ref);
    _snack(
      context,
      ok ? l10n.wardrobeLookItemAddSuccess : l10n.wardrobeLookItemAddError,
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
      builder: (_) => WardrobeLookItemPickerSheet(
        excludedItemIds: excluded,
        initialRole: current.role,
        initialSlot: current.slot,
        initialPosition: current.position,
      ),
    );
    if (newItem == null || !context.mounted) return;
    final ok = await ref
        .read(wardrobeLookDetailControllerProvider(lookId).notifier)
        .swapItem(current.itemId, newItem);
    if (!context.mounted) return;
    _afterLookMutation(ref);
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
    final ok = await ref
        .read(wardrobeLookDetailControllerProvider(lookId).notifier)
        .removeItem(item.itemId);
    if (!context.mounted) return;
    _afterLookMutation(ref);
    _snack(
      context,
      ok
          ? l10n.wardrobeLookItemRemoveSuccess
          : l10n.wardrobeLookItemRemoveError,
    );
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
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
          final ok = await ref
              .read(wardrobeLooksControllerProvider.notifier)
              .deleteLook(lookId);
          if (!context.mounted) return;
          if (ok) {
            _afterLookMutation(ref);
            context.pop();
          }
          _snack(
            context,
            ok ? l10n.wardrobeLookDeleteSuccess : l10n.wardrobeLookDeleteError,
          );
        },
      ),
    );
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
  }

  /// A look mutation must refresh item availability and the calendar where
  /// applicable (Phase 4 verification requirement): the looks list (names/
  /// counts) and every calendar month instance (plans embed `look_name`)
  /// are invalidated after any structural look change.
  void _afterLookMutation(WidgetRef ref) {
    ref.invalidate(wardrobeLooksControllerProvider);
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

    if (state.status == WardrobeLookDetailStatus.loading &&
        state.meta == null) {
      return Scaffold(
        appBar: AppBar(),
        body: LoadingView(
          message: l10n.wardrobeLookDetailTitle,
          semanticsLabel: l10n.wardrobeLookDetailTitle,
        ),
      );
    }

    if (state.status == WardrobeLookDetailStatus.failure &&
        state.meta == null) {
      return Scaffold(
        appBar: AppBar(),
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

    return Scaffold(
      appBar: AppBar(
        title: Text(
          meta?.name?.isNotEmpty == true
              ? meta!.name!
              : l10n.wardrobeLookDetailTitle,
        ),
        actions: canManage
            ? [
                IconButton(
                  tooltip: l10n.wardrobeLookEditTitle,
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () async {
                    await context.push(Routes.wardrobeLookEdit_(id: lookId));
                    if (context.mounted) controller.refresh();
                  },
                ),
                IconButton(
                  tooltip: l10n.wardrobeLookCloneAction,
                  icon: const Icon(Icons.copy_outlined),
                  onPressed: () => _clone(context, ref),
                ),
                IconButton(
                  tooltip: l10n.wardrobeLookDeleteAction,
                  icon: Icon(Icons.delete_outline, color: colors.danger),
                  onPressed: () => _confirmDelete(context, ref),
                ),
              ]
            : null,
      ),
      floatingActionButton: canManage
          ? FloatingActionButton(
              tooltip: l10n.wardrobeLookItemAddAction,
              onPressed: () => _openAddItem(context, ref),
              child: const Icon(Icons.add),
            )
          : null,
      body: RefreshIndicator(
        onRefresh: controller.refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(HoomiSpacing.md),
          children: [
            if (meta != null)
              HoomiCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: HoomiSpacing.sm,
                      runSpacing: HoomiSpacing.xs,
                      children: [
                        if (meta.occasion != null)
                          Chip(
                            label: Text(
                              formatWardrobeEnumValue(meta.occasion!),
                            ),
                          ),
                        if (meta.season != null)
                          Chip(
                            label: Text(formatWardrobeEnumValue(meta.season!)),
                          ),
                        if (meta.weather != null)
                          Chip(
                            label: Text(formatWardrobeEnumValue(meta.weather!)),
                          ),
                        if (meta.dressCode != null)
                          Chip(
                            label: Text(
                              formatWardrobeEnumValue(meta.dressCode!),
                            ),
                          ),
                      ],
                    ),
                    if (meta.notes != null && meta.notes!.isNotEmpty) ...[
                      const SizedBox(height: HoomiSpacing.sm),
                      Text(meta.notes!, style: theme.textTheme.bodyMedium),
                    ],
                    if (meta.rating != null && meta.rating! > 0) ...[
                      const SizedBox(height: HoomiSpacing.sm),
                      Row(
                        children: [
                          for (var star = 1; star <= 5; star++)
                            Icon(
                              star <= meta.rating!
                                  ? Icons.star
                                  : Icons.star_border,
                              size: 18,
                              color: colors.accent,
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.wardrobeLookItemsHeading,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            if (state.items.isEmpty)
              EmptyStateView(
                icon: Icons.checkroom_outlined,
                title: l10n.wardrobeLookItemsEmptyTitle,
                subtitle: l10n.wardrobeLookItemsEmptyBody,
              )
            else
              for (final item in state.items) ...[
                _LookItemTile(
                  item: item,
                  canManage: canManage,
                  onOpenItem: () =>
                      context.push(Routes.wardrobeItemDetail_(id: item.itemId)),
                  onSwap: () => _openSwapItem(context, ref, item),
                  onRemove: () => _removeItem(context, ref, item),
                ),
                const SizedBox(height: HoomiSpacing.sm),
              ],
          ],
        ),
      ),
    );
  }
}

class _LookItemTile extends StatelessWidget {
  const _LookItemTile({
    required this.item,
    required this.canManage,
    required this.onOpenItem,
    required this.onSwap,
    required this.onRemove,
  });

  final WardrobeLookItem item;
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

    return HoomiCard(
      onTap: onOpenItem,
      child: Row(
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
                  formatWardrobeEnumValue(item.role),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (item.slot != null && item.slot!.isNotEmpty)
                  Text(
                    item.slot!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                    ),
                  ),
                if (unavailable)
                  Text(
                    l10n.wardrobeLookItemUnavailableNotice,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.danger,
                    ),
                  ),
              ],
            ),
          ),
          if (canManage)
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'swap') onSwap();
                if (value == 'remove') onRemove();
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'swap',
                  child: Text(l10n.wardrobeLookItemSwapAction),
                ),
                PopupMenuItem(
                  value: 'remove',
                  child: Text(l10n.wardrobeLookItemRemoveAction),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
