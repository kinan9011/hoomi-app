// `/wardrobe/looks/:id` — outfit detail (`OutfitDetail`,
// `hoomi-details2.jsx:40-67`): the pieces as big colour tiles (tap opens the
// item; owners swap/remove each), name with occasion/season/weather/dress
// code pills, rating and notes, "Wear this today" (logs a wear per piece),
// "Plan it for a day" (next 7 days, wardrobe calendar plans) and "Pack for a
// trip" (opens Trips, where "Add from Look" packs it). Edit, Duplicate,
// Delete and "Add item" stay. Editing meta fields happens on the dedicated
// edit route (`/wardrobe/looks/:id/edit`); item membership is managed here
// directly against the swap/remove endpoints (plus the full-replace "add"
// path — see wardrobe_look_detail_controller.dart).
//
// Look items only carry an item id; names and colours come from the
// wardrobe item list (wardrobeItemsByIdProvider), photos from
// wardrobeItemCoversProvider. An id that is not in that
// list (sold or deleted item) shows a generic "Unknown item" label.
//
// Not built (D8): the design's "Worn" history — no endpoint lists a look's
// wear events (wear is logged per item; the calendar only matches plans).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../shell/widgets/glass_top_bar.dart';
import '../../controllers/wardrobe_calendar_controller.dart';
import '../../controllers/wardrobe_item_covers_provider.dart';
import '../../controllers/wardrobe_look_detail_controller.dart';
import '../../controllers/wardrobe_looks_controller.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../controllers/wardrobe_picker_providers.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../data/wardrobe_items_repository.dart';
import '../../data/wardrobe_offline_exceptions.dart';
import '../../models/wardrobe_core_models.dart';
import '../../models/wardrobe_planning_models.dart';
import '../home/wardrobe_home_today.dart';
import '../items/wardrobe_item_detail_screen.dart';
import '../items/widgets/wardrobe_item_card.dart';
import '../items/widgets/wardrobe_section_card.dart';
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

    Widget stateScaffold(Widget body) => Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          GlassTopBar(
            leading: TopBarLeading.back,
            title: Text(l10n.wardrobeLookDetailTitle),
            actions: const [],
          ),
          Expanded(child: SafeArea(top: false, child: body)),
        ],
      ),
    );

    if (state.status == WardrobeLookDetailStatus.notFound) {
      return stateScaffold(
        EmptyStateView(
          icon: Icons.style_outlined,
          title: l10n.wardrobeLookNotFoundTitle,
          actionLabel: l10n.wardrobeLookBackToLooksAction,
          onAction: () => context.go(Routes.wardrobeLooks_),
        ),
      );
    }

    if (state.meta == null &&
        (state.status == WardrobeLookDetailStatus.loading ||
            state.status == WardrobeLookDetailStatus.initial)) {
      return stateScaffold(
        LoadingView(
          message: l10n.wardrobeLookDetailTitle,
          semanticsLabel: l10n.wardrobeLookDetailTitle,
        ),
      );
    }

    if (state.status == WardrobeLookDetailStatus.failure &&
        state.meta == null) {
      return stateScaffold(
        ErrorView(
          message: l10n.wardrobeLookDetailLoadError,
          retryLabel: l10n.retry,
          onRetry: controller.retry,
        ),
      );
    }

    final meta = state.meta;
    final g = context.glass;
    final itemsById = ref.watch(wardrobeItemsByIdProvider);
    final covers =
        ref.watch(wardrobeItemCoversProvider).valueOrNull ??
        const <String, String>{};
    final busy =
        state.saveStatus == WardrobeMutationStatus.submitting ||
        state.itemMutationStatus == WardrobeMutationStatus.submitting;
    final title = meta?.name?.isNotEmpty == true
        ? meta!.name!
        : l10n.wardrobeLookDetailTitle;
    final rating = meta?.rating ?? 0;
    final notes = meta?.notes?.trim() ?? '';

    final hero = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.items.isEmpty)
          GlassCard(
            child: EmptyStateView(
              icon: Icons.checkroom_outlined,
              title: l10n.wardrobeLookItemsEmptyTitle,
              subtitle: l10n.wardrobeLookItemsEmptyBody,
              actionLabel: canManage ? l10n.wardrobeLookItemAddAction : null,
              actionIcon: Icons.add_rounded,
              onAction: canManage && !busy
                  ? () => _openAddItem(context, ref)
                  : null,
            ),
          )
        else
          GlassCard(
            padding: const EdgeInsets.all(14),
            child: _LookTiles(
              items: state.items,
              itemsById: itemsById,
              covers: covers,
              canManage: canManage && !busy,
              onOpenItem: (item) =>
                  context.push(Routes.wardrobeItemDetail_(id: item.itemId)),
              onSwap: (item) => _openSwapItem(context, ref, item),
              onRemove: (item) => _removeItem(context, ref, item),
            ),
          ),
        HeroTitle(
          title: title,
          chips: meta == null ? null : _metaPills(l10n, meta),
        ),
        if (rating > 0)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 10, 4, 0),
            child: Semantics(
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
                      color: g.accent,
                    ),
                ],
              ),
            ),
          ),
        if (notes.isNotEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 10, 4, 0),
            child: Text(
              notes,
              style: hText(context, 15, color: g.inkSoft, height: 1.4),
            ),
          ),
        // Wear logging is an item write (owner-only, wear.md).
        if (capabilities.canManageItems && state.items.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: _WearTodayButton(items: state.items),
          ),
      ],
    );

    final body = <Widget>[
      SecTitle(title: l10n.wardrobeLookDetailPlanSection),
      _PlanDays(lookId: lookId, canManage: canManage),
      // "Worn" history is omitted (D8): no API lists a look's wear events.
      Padding(
        padding: const EdgeInsets.only(top: 18),
        child: HButton.glass(
          full: true,
          icon: Icons.luggage_rounded,
          label: l10n.wardrobeLookDetailPackForTrip,
          onPressed: () => context.push(Routes.wardrobeTrips_),
        ),
      ),
      // Keeps the last control clear of the "Add item" button.
      if (canManage) const SizedBox(height: 72),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: canManage
          ? HFab(
              label: l10n.wardrobeLookItemAddAction,
              onPressed: () {
                if (!busy) _openAddItem(context, ref);
              },
            )
          : null,
      body: GlassScreen(
        bottomBar: false,
        onRefresh: controller.refresh,
        top: GlassTopBar(
          leading: TopBarLeading.back,
          actions: canManage
              ? [
                  HIconButton(
                    label: l10n.wardrobeLookEditTitle,
                    icon: Icons.edit_outlined,
                    onPressed: () =>
                        context.push(Routes.wardrobeLookEdit_(id: lookId)),
                  ),
                  PopupMenuButton<String>(
                    tooltip: l10n.wardrobePlanningActionsFor(title),
                    icon: Icon(Icons.more_horiz_rounded, color: g.ink),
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
                            color: context.glass.danger.fg,
                          ),
                          title: Text(l10n.wardrobeLookDeleteAction),
                        ),
                      ),
                    ],
                  ),
                ]
              : const [],
        ),
        children: [
          if (busy)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: LinearProgressIndicator(minHeight: 2),
            ),
          DetailLayout(
            hero: Semantics(container: true, child: hero),
            body: [
              for (final child in body)
                Semantics(container: true, child: child),
            ],
          ),
        ],
      ),
    );
  }

  static List<Widget> _metaPills(AppLocalizations l10n, WardrobeLookMeta meta) {
    return [
      if (meta.occasion != null)
        HPill(
          icon: Icons.event_rounded,
          label: wardrobeOccasionLabel(l10n, meta.occasion!),
        ),
      if (meta.season != null)
        HPill(
          tone: HTone.warn,
          icon: Icons.wb_sunny_rounded,
          label: wardrobeSeasonLabel(l10n, meta.season!),
        ),
      if (meta.weather != null)
        HPill(
          icon: Icons.cloud_rounded,
          label: wardrobeWeatherLabel(l10n, meta.weather!),
        ),
      if (meta.dressCode != null)
        HPill(
          tone: HTone.ok,
          icon: Icons.checkroom_rounded,
          label: wardrobeDressCodeLabel(l10n, meta.dressCode!),
        ),
    ];
  }
}

/// Design outfit hero (`hoomi-details2.jsx:47-51`): the look's pieces as big
/// colour tiles (up to three per row, fewer at large text) with name and
/// role; tap opens the item, owners get Swap / Remove per piece. A sold
/// piece (`available == false`) shows the "no longer available" notice and
/// a Swap button.
class _LookTiles extends StatelessWidget {
  const _LookTiles({
    required this.items,
    required this.itemsById,
    required this.covers,
    required this.canManage,
    required this.onOpenItem,
    required this.onSwap,
    required this.onRemove,
  });

  final List<WardrobeLookItem> items;
  final Map<String, WardrobeItem> itemsById;

  /// Item id → cover photo path (`wardrobeItemCoversProvider`).
  final Map<String, String> covers;
  final bool canManage;
  final ValueChanged<WardrobeLookItem> onOpenItem;
  final ValueChanged<WardrobeLookItem> onSwap;
  final ValueChanged<WardrobeLookItem> onRemove;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1);
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = ((constraints.maxWidth + 8) / (100 * scale + 8))
            .floor()
            .clamp(1, 3);
        final width = (constraints.maxWidth - 8 * (columns - 1)) / columns;
        return Wrap(
          spacing: 8,
          runSpacing: 14,
          children: [
            for (final item in items)
              SizedBox(
                width: width,
                child: _LookTile(
                  item: item,
                  wardrobeItem: itemsById[item.itemId],
                  coverUrl: covers[item.itemId],
                  canManage: canManage,
                  onOpen: () => onOpenItem(item),
                  onSwap: () => onSwap(item),
                  onRemove: () => onRemove(item),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _LookTile extends StatelessWidget {
  const _LookTile({
    required this.item,
    required this.wardrobeItem,
    this.coverUrl,
    required this.canManage,
    required this.onOpen,
    required this.onSwap,
    required this.onRemove,
  });

  final WardrobeLookItem item;
  final WardrobeItem? wardrobeItem;
  final String? coverUrl;
  final bool canManage;
  final VoidCallback onOpen;
  final VoidCallback onSwap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final unavailable = item.available == false;
    final name = wardrobeItem?.name ?? l10n.wardrobePlanningUnknownItem;
    final details = [
      wardrobeLookRoleLabel(l10n, item.role),
      if (item.slot != null && item.slot!.isNotEmpty) item.slot!,
      if (!item.isRequired) l10n.wardrobeLookItemOptionalBadge,
    ].join(' · ');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            Semantics(
              button: true,
              label: name,
              excludeSemantics: true,
              child: Pressable(
                onTap: onOpen,
                borderRadius: BorderRadius.circular(
                  (g.radius - 8).clamp(6, 40).toDouble(),
                ),
                child: WardrobeCoverImage(
                  // A sold piece keeps the warning tile.
                  coverUrl: unavailable ? null : coverUrl,
                  height: 130,
                  thumbWidth: 400,
                  fallback: WardrobeClothSwatch(
                    height: 130,
                    color: wardrobeItem?.attributes.primaryColor,
                    icon: unavailable
                        ? Icons.error_outline_rounded
                        : Icons.checkroom_rounded,
                  ),
                ),
              ),
            ),
            if (canManage)
              PositionedDirectional(
                top: 2,
                end: 2,
                child: PopupMenuButton<String>(
                  tooltip: l10n.wardrobePlanningActionsFor(name),
                  icon: CircleAvatar(
                    radius: 15,
                    backgroundColor: g.field,
                    child: Icon(
                      Icons.more_horiz_rounded,
                      size: 18,
                      color: g.ink,
                    ),
                  ),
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
                          color: context.glass.danger.fg,
                        ),
                        title: Text(l10n.wardrobeLookItemRemoveAction),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: hText(context, 13, weight: FontWeight.w700),
        ),
        Text(
          details,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: hText(context, 12, color: g.inkSoft),
        ),
        // A sold item flips `available` to false server-side (looks.md):
        // prompt the swap instead of only showing the state.
        if (unavailable) ...[
          const SizedBox(height: 4),
          Text(
            l10n.wardrobeLookItemUnavailableNotice,
            style: hText(context, 12, color: g.danger.fg),
          ),
          if (canManage)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: HButton.ghost(
                small: true,
                icon: Icons.swap_horiz_rounded,
                label: l10n.wardrobeLookItemSwapAction,
                onPressed: onSwap,
              ),
            ),
        ],
      ],
    );
  }
}

/// Design "Wear this today": logs a wear for every available piece through
/// the item wear endpoint (there is no look-level wear API).
class _WearTodayButton extends ConsumerStatefulWidget {
  const _WearTodayButton({required this.items});

  final List<WardrobeLookItem> items;

  @override
  ConsumerState<_WearTodayButton> createState() => _WearTodayButtonState();
}

class _WearTodayButtonState extends ConsumerState<_WearTodayButton> {
  bool _busy = false;

  Future<void> _wear() async {
    final l10n = AppLocalizations.of(context)!;
    final repository = ref.read(wardrobeItemsRepositoryProvider);
    setState(() => _busy = true);
    var failed = false;
    var queued = false;
    for (final item in widget.items) {
      if (item.available == false) continue;
      try {
        await repository.logWear(item.itemId, const WardrobeWearRequest());
      } on WardrobeQueuedOfflineException {
        queued = true;
      } catch (_) {
        failed = true;
      }
    }
    if (!mounted) return;
    setState(() => _busy = false);
    refreshWardrobeListSources(ref);
    // The home's Today card ("N worn today", "Wear this") and the calendar's
    // "what was actually worn" change too.
    ref.invalidate(wardrobeHomeTodayProvider);
    ref.invalidate(wardrobeCalendarControllerProvider);
    showHToast(
      context,
      failed
          ? l10n.wardrobeDetailWearLogError
          : queued
          ? l10n.wardrobeQueuedOffline
          : l10n.wardrobeDetailWearLogSuccess,
      icon: failed ? Icons.error_rounded : Icons.check_circle_rounded,
    );
  }

  @override
  Widget build(BuildContext context) {
    return HButton(
      full: true,
      icon: Icons.check_rounded,
      label: AppLocalizations.of(context)!.wardrobeLookDetailWearToday,
      loading: _busy,
      onPressed: _wear,
    );
  }
}

/// Same key as the wardrobe calendar's `wardrobeMonthKey` (`YYYY-MM`).
String _monthKey(DateTime day) =>
    '${day.year.toString().padLeft(4, '0')}-'
    '${day.month.toString().padLeft(2, '0')}';

/// Design "Plan it for a day": chips for today and the next six days. A
/// chip is on when this look is already planned that day (the wardrobe
/// calendar months); tapping an open day creates a plan through the
/// calendar controller (owners only).
class _PlanDays extends ConsumerWidget {
  const _PlanDays({required this.lookId, required this.canManage});

  final String lookId;
  final bool canManage;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = Localizations.localeOf(context).toString();
    final now = DateTime.now();
    final days = [
      for (var i = 0; i < 7; i++) DateTime(now.year, now.month, now.day + i),
    ];
    final months = {
      for (final key in days.map(_monthKey).toSet())
        key: ref.watch(wardrobeCalendarControllerProvider(key)),
    };
    bool planned(DateTime day) =>
        months[_monthKey(day)]?.days.any(
          (d) =>
              DateUtils.isSameDay(d.date, day) &&
              d.plans.any((plan) => plan.lookId == lookId),
        ) ??
        false;
    // Until every shown month has loaded (or after a failed load) we can't
    // tell which days are planned already, so a tap could plan one twice.
    final busy =
        months.values.any((m) => m.response == null) ||
        months.values.any(
          (m) => m.planMutationStatus == WardrobeMutationStatus.submitting,
        );
    final format = DateFormat('EEE d', locale);

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final day in days)
          HChip(
            label: format.format(day),
            selected: planned(day),
            onTap: !canManage || busy || planned(day)
                ? null
                : () => _plan(context, ref, day, format.format(day)),
          ),
      ],
    );
  }

  Future<void> _plan(
    BuildContext context,
    WidgetRef ref,
    DateTime day,
    String label,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await ref
        .read(wardrobeCalendarControllerProvider(_monthKey(day)).notifier)
        .createPlan(WardrobePlanCreateRequest(lookId: lookId, plannedOn: day));
    if (!context.mounted) return;
    showHToast(
      context,
      ok
          ? l10n.wardrobeLookDetailPlannedFor(label)
          : l10n.wardrobeCalendarPlanSaveError,
      icon: ok ? Icons.event_available_rounded : Icons.error_rounded,
    );
  }
}
