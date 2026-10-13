// Wardrobe trip detail screen (Phase 5) — `/wardrobe/trips/:id`.
//
// Trip header, packing progress, packing advice (latest "Check packing" run,
// dismissable) and the pack list. Each row only offers the moves the backend
// state machine allows (planned -> packed/missing, missing -> packed,
// packed -> returned).

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_mutation_status.dart';
import '../../controllers/wardrobe_picker_providers.dart';
import '../../controllers/wardrobe_trip_detail_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_core_models.dart';
import '../../models/wardrobe_secondary_models.dart';
import '../widgets/wardrobe_picker_sheet.dart';
import 'wardrobe_trip_form_screen.dart';
import 'wardrobe_trip_format.dart';
import 'wardrobe_trips_screen.dart' show confirmAndDeleteTrip;

const double _kMaxContentWidth = 720;

enum _TripMenuAction { edit, delete }

class WardrobeTripDetailScreen extends ConsumerWidget {
  const WardrobeTripDetailScreen({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final provider = wardrobeTripDetailControllerProvider(tripId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManagePlanning;
    final trip = state.trip;
    final evaluating =
        state.evaluateWarningsStatus == WardrobeMutationStatus.submitting;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          trip?.destination ?? l10n.wardrobeTripsTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          if (canManage && trip != null) ...[
            IconButton(
              tooltip: l10n.wardrobeTripEvaluateWarningsAction,
              onPressed: evaluating
                  ? null
                  : () => _evaluateWarnings(context, controller),
              icon: evaluating
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.fact_check_outlined),
            ),
            PopupMenuButton<_TripMenuAction>(
              tooltip: l10n.wardrobeTripMoreActions,
              onSelected: (action) async {
                switch (action) {
                  case _TripMenuAction.edit:
                    await Navigator.of(context).push<bool>(
                      MaterialPageRoute(
                        builder: (_) =>
                            WardrobeTripFormScreen(initialTrip: trip),
                      ),
                    );
                  case _TripMenuAction.delete:
                    final deleted = await confirmAndDeleteTrip(
                      context,
                      ref,
                      trip,
                    );
                    if (deleted && context.mounted) _leave(context);
                }
              },
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: _TripMenuAction.edit,
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.edit_outlined),
                    title: Text(l10n.wardrobeTripEditTitle),
                  ),
                ),
                PopupMenuItem(
                  value: _TripMenuAction.delete,
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.delete_outline,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    title: Text(l10n.wardrobeTripDeleteAction),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
      body: SafeArea(
        child: switch (state.status) {
          WardrobeTripDetailStatus.initial ||
          WardrobeTripDetailStatus.loading => Center(
            child: LoadingView(semanticsLabel: l10n.wardrobeTripsTitle),
          ),
          WardrobeTripDetailStatus.notFound => Center(
            child: EmptyStateView(
              icon: Icons.luggage_outlined,
              title: l10n.wardrobeTripNotFoundTitle,
              subtitle: l10n.wardrobeTripNotFoundBody,
              action: OutlinedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: Text(l10n.wardrobeTripBackToTrips),
                onPressed: () => _leave(context),
              ),
            ),
          ),
          WardrobeTripDetailStatus.failure => Center(
            child: ErrorView(
              message: l10n.wardrobeTripLoadError,
              retryLabel: l10n.retry,
              onRetry: controller.retry,
            ),
          ),
          WardrobeTripDetailStatus.loaded =>
            trip == null
                ? Center(
                    child: ErrorView(
                      message: l10n.wardrobeTripLoadError,
                      retryLabel: l10n.retry,
                      onRetry: controller.retry,
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: () async {
                      await controller.refresh();
                      if (ref.read(provider).error != null && context.mounted) {
                        _snack(context, l10n.wardrobeTripLoadError);
                      }
                    },
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(HoomiSpacing.md),
                      children: [
                        _constrained(_TripHeaderCard(trip: trip)),
                        const SizedBox(height: HoomiSpacing.md),
                        if (state.items.isNotEmpty) ...[
                          _constrained(_PackingProgressCard(state: state)),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        if (state.activeFindings.isNotEmpty) ...[
                          _constrained(
                            _FindingsSection(
                              findings: state.activeFindings,
                              pendingIds: state.pendingDismissFindingIds,
                              isOwner: canManage,
                              onDismiss: (id) async {
                                final ok = await controller.dismissFinding(id);
                                if (!ok && context.mounted) {
                                  _snack(
                                    context,
                                    l10n.wardrobeTripDismissFindingError,
                                  );
                                }
                              },
                            ),
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        _constrained(
                          _PackListSection(
                            tripId: tripId,
                            state: state,
                            isOwner: canManage,
                          ),
                        ),
                      ],
                    ),
                  ),
        },
      ),
    );
  }

  static Widget _constrained(Widget child) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _kMaxContentWidth),
      child: child,
    ),
  );

  void _leave(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.wardrobeTrips_);
    }
  }

  Future<void> _evaluateWarnings(
    BuildContext context,
    WardrobeTripDetailController controller,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final count = await controller.evaluateWarnings();
    if (!context.mounted) return;
    _snack(context, switch (count) {
      null => l10n.wardrobeTripEvaluateWarningsError,
      0 => l10n.wardrobeTripNoFindings,
      _ => l10n.wardrobeTripFindingsCount(count),
    });
  }
}

void _snack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

class _TripHeaderCard extends StatelessWidget {
  const _TripHeaderCard({required this.trip});

  final WardrobeTrip trip;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final activities = decodeWardrobeTripActivities(trip.activitiesJson);
    final days =
        wardrobeTripDay(
          trip.endDate,
        ).difference(wardrobeTripDay(trip.startDate)).inDays +
        1;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.flight_takeoff_rounded,
                color: colors.primary,
                size: 24,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trip.destination,
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${formatWardrobeTripRange(trip, locale)} · '
                      '${l10n.wardrobeTripDurationLabel(days)}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              Chip(
                label: Text(
                  wardrobeTripTimingLabel(l10n, trip, DateTime.now()),
                ),
                visualDensity: VisualDensity.compact,
              ),
              Chip(
                avatar: const Icon(Icons.luggage_outlined, size: 16),
                label: Text(wardrobeLuggageLabel(l10n, trip.luggageCapacity)),
                visualDensity: VisualDensity.compact,
              ),
              if (trip.laundryAvailable)
                Chip(
                  avatar: const Icon(
                    Icons.local_laundry_service_outlined,
                    size: 16,
                  ),
                  label: Text(l10n.wardrobeTripLaundryLabel),
                  visualDensity: VisualDensity.compact,
                ),
              for (final activity in kWardrobeTripActivities)
                if (activities.contains(activity))
                  Chip(
                    label: Text(wardrobeTripActivityLabel(l10n, activity)),
                    visualDensity: VisualDensity.compact,
                  ),
            ],
          ),
          if (trip.notes != null && trip.notes!.trim().isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(trip.notes!.trim(), style: theme.textTheme.bodyMedium),
          ],
        ],
      ),
    );
  }
}

class _PackingProgressCard extends StatelessWidget {
  const _PackingProgressCard({required this.state});

  final WardrobeTripDetailState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final total = state.items.length;
    final done = state.packedOrDoneCount;
    final missing = state.items
        .where((i) => i.state == WardrobePackState.missing)
        .length;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.wardrobeTripPackedProgress(done, total),
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Semantics(
            label: l10n.wardrobeTripPackedProgress(done, total),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
              child: LinearProgressIndicator(
                value: total == 0 ? 0 : done / total,
                minHeight: 8,
                backgroundColor: theme.colorScheme.surfaceContainerHighest,
                color: colors.success,
              ),
            ),
          ),
          if (missing > 0) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Icon(
                  Icons.report_gmailerrorred_outlined,
                  size: 18,
                  color: colors.warning,
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    l10n.wardrobeTripMissingCount(missing),
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _FindingsSection extends StatelessWidget {
  const _FindingsSection({
    required this.findings,
    required this.pendingIds,
    required this.isOwner,
    required this.onDismiss,
  });

  final List<WardrobePackingFinding> findings;
  final Set<String> pendingIds;
  final bool isOwner;
  final ValueChanged<String> onDismiss;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.tips_and_updates_outlined, color: colors.warning),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: Text(
                  l10n.wardrobeTripFindingsHeading,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          for (final finding in findings) ...[
            const Divider(height: HoomiSpacing.lg),
            _FindingRow(
              finding: finding,
              isOwner: isOwner,
              isPending: pendingIds.contains(finding.id),
              onDismiss: () => onDismiss(finding.id),
            ),
          ],
        ],
      ),
    );
  }
}

class _FindingRow extends StatelessWidget {
  const _FindingRow({
    required this.finding,
    required this.isOwner,
    required this.isPending,
    required this.onDismiss,
  });

  final WardrobePackingFinding finding;
  final bool isOwner;
  final bool isPending;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final text = wardrobePackingFindingText(l10n, finding);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text.title,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        if (text.body != null) ...[
          const SizedBox(height: 2),
          Text(
            text.body!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
        if (isOwner)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: isPending ? null : onDismiss,
              child: isPending
                  ? const SizedBox.square(
                      dimension: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.wardrobeTripDismissFindingAction),
            ),
          ),
      ],
    );
  }
}

class _PackListSection extends ConsumerWidget {
  const _PackListSection({
    required this.tripId,
    required this.state,
    required this.isOwner,
  });

  final String tripId;
  final WardrobeTripDetailState state;
  final bool isOwner;

  WardrobeTripDetailController _controller(WidgetRef ref) =>
      ref.read(wardrobeTripDetailControllerProvider(tripId).notifier);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final itemsById = ref.watch(wardrobeItemsByIdProvider);
    final adding =
        state.addItemStatus == WardrobeMutationStatus.submitting ||
        state.addFromLookStatus == WardrobeMutationStatus.submitting;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.wardrobeTripPackListHeading,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          if (isOwner) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.sm,
              runSpacing: HoomiSpacing.xs,
              children: [
                FilledButton.tonalIcon(
                  icon: adding
                      ? const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.add, size: 18),
                  label: Text(l10n.wardrobeTripPackItemAddAction),
                  onPressed: adding ? null : () => _pickItems(context, ref),
                ),
                OutlinedButton.icon(
                  icon: const Icon(Icons.style_outlined, size: 18),
                  label: Text(l10n.wardrobeTripPackFromLookAction),
                  onPressed: adding ? null : () => _pickLook(context, ref),
                ),
              ],
            ),
          ],
          const SizedBox(height: HoomiSpacing.sm),
          if (state.items.isEmpty)
            EmptyStateView(
              icon: Icons.luggage_outlined,
              title: l10n.wardrobeTripPackItemEmpty,
              subtitle: isOwner ? l10n.wardrobeTripPackItemEmptyBody : null,
            )
          else
            for (final (index, item) in state.items.indexed) ...[
              if (index > 0) const Divider(height: 1),
              _PackItemRow(
                item: item,
                wardrobeItem: item.itemId == null
                    ? null
                    : itemsById[item.itemId],
                isOwner: isOwner,
                isPending:
                    state.pendingItemStateIds.contains(item.id) ||
                    state.pendingRemoveItemIds.contains(item.id),
                onChangeState: (next) => _changeState(context, ref, item, next),
                onRemove: () => _remove(context, ref, item),
              ),
            ],
        ],
      ),
    );
  }

  Future<void> _changeState(
    BuildContext context,
    WidgetRef ref,
    WardrobePackListItem item,
    String next,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final ok = await _controller(ref).updatePackItemState(item.id, next);
    if (!ok && context.mounted) {
      _snack(context, l10n.wardrobeTripPackStateError);
    }
  }

  Future<void> _remove(
    BuildContext context,
    WidgetRef ref,
    WardrobePackListItem item,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.wardrobeTripPackItemRemoveTitle),
        content: Text(l10n.wardrobeTripPackItemRemoveBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.wardrobeTripPackItemRemoveAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final ok = await _controller(ref).removePackItem(item.id);
    if (!context.mounted) return;
    _snack(
      context,
      ok
          ? l10n.wardrobeTripPackItemRemoved
          : l10n.wardrobeTripPackItemRemoveError,
    );
  }

  Future<void> _pickItems(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final selected = await showWardrobeItemPicker(
      context,
      title: l10n.wardrobeTripPackItemPickerTitle,
      multiSelect: true,
      excludeIds: {
        for (final item in state.items)
          if (item.itemId != null) item.itemId!,
      },
    );
    if (selected == null || selected.isEmpty || !context.mounted) return;
    final added = await _controller(ref).addPackItems(selected);
    if (!context.mounted) return;
    _snack(
      context,
      added == selected.length
          ? l10n.wardrobeTripPackItemsAdded(added)
          : l10n.wardrobeTripPackItemAddError,
    );
  }

  Future<void> _pickLook(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final lookId = await showWardrobeLookPicker(
      context,
      title: l10n.wardrobeTripPackFromLookTitle,
    );
    if (lookId == null || !context.mounted) return;
    final added = await _controller(ref).addItemsFromLook(lookId);
    if (!context.mounted) return;
    _snack(context, switch (added) {
      null => l10n.wardrobeTripPackItemAddError,
      0 => l10n.wardrobeTripPackFromLookNothingAdded,
      _ => l10n.wardrobeTripPackItemsAdded(added),
    });
  }
}

class _PackItemRow extends StatelessWidget {
  const _PackItemRow({
    required this.item,
    required this.wardrobeItem,
    required this.isOwner,
    required this.isPending,
    required this.onChangeState,
    required this.onRemove,
  });

  final WardrobePackListItem item;
  final WardrobeItem? wardrobeItem;
  final bool isOwner;
  final bool isPending;
  final ValueChanged<String> onChangeState;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final name = wardrobeItem?.name ?? l10n.wardrobeTripPackItemUnknown;
    final next = wardrobeNextPackStates(item.state);
    final canPack = isOwner && next.contains(WardrobePackState.packed);
    final isPacked =
        item.state == WardrobePackState.packed ||
        item.state == WardrobePackState.returned;
    final stateColor = switch (item.state) {
      WardrobePackState.packed => colors.success,
      WardrobePackState.returned => colors.info,
      WardrobePackState.missing => colors.warning,
      _ => theme.colorScheme.onSurfaceVariant,
    };
    final subtitle = [
      wardrobePackStateLabel(l10n, item.state),
      if (item.source == WardrobePackSource.fromLook)
        l10n.wardrobeTripPackSourceFromLook,
      if (item.note != null && item.note!.trim().isNotEmpty) item.note!.trim(),
    ].join(' · ');

    final Widget leading;
    if (isPending) {
      leading = const SizedBox.square(
        dimension: 48,
        child: Center(
          child: SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    } else if (canPack) {
      leading = IconButton(
        tooltip: l10n.wardrobeTripMarkPackedAction(name),
        icon: Icon(Icons.radio_button_unchecked, color: stateColor),
        onPressed: () => onChangeState(WardrobePackState.packed),
      );
    } else {
      leading = SizedBox.square(
        dimension: 48,
        child: Icon(
          isPacked
              ? Icons.check_circle_rounded
              : (item.state == WardrobePackState.missing
                    ? Icons.help_outline_rounded
                    : Icons.radio_button_unchecked),
          color: stateColor,
        ),
      );
    }

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: leading,
      title: Text(
        name,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: isPacked
            ? TextStyle(color: theme.colorScheme.onSurfaceVariant)
            : null,
      ),
      subtitle: Text(
        subtitle,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.bodySmall?.copyWith(color: stateColor),
      ),
      onTap: wardrobeItem == null
          ? null
          : () =>
                context.push(Routes.wardrobeItemDetail_(id: wardrobeItem!.id)),
      trailing: isOwner && !isPending
          ? PopupMenuButton<String>(
              tooltip: l10n.wardrobeTripPackItemActions(name),
              onSelected: (value) {
                if (value == _removeValue) {
                  onRemove();
                } else {
                  onChangeState(value);
                }
              },
              itemBuilder: (context) => [
                for (final state in next)
                  PopupMenuItem(
                    value: state,
                    child: Text(_moveLabel(l10n, state)),
                  ),
                PopupMenuItem(
                  value: _removeValue,
                  child: Text(l10n.wardrobeTripPackItemRemoveAction),
                ),
              ],
            )
          : null,
    );
  }

  static const String _removeValue = '__remove__';

  String _moveLabel(AppLocalizations l10n, String state) {
    return switch (state) {
      WardrobePackState.packed => l10n.wardrobeTripMoveToPacked,
      WardrobePackState.missing => l10n.wardrobeTripMoveToMissing,
      WardrobePackState.returned => l10n.wardrobeTripMoveToReturned,
      _ => wardrobePackStateLabel(l10n, state),
    };
  }
}
