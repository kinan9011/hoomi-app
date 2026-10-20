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
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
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

enum _TripMenuAction { edit, delete }

class WardrobeTripDetailScreen extends ConsumerWidget {
  const WardrobeTripDetailScreen({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final provider = wardrobeTripDetailControllerProvider(tripId);
    final state = ref.watch(provider);
    final controller = ref.read(provider.notifier);
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManagePlanning;
    final trip = state.trip;
    final evaluating =
        state.evaluateWarningsStatus == WardrobeMutationStatus.submitting;

    final actions = <Widget>[
      if (canManage && trip != null) ...[
        evaluating
            ? const SizedBox.square(
                dimension: 44,
                child: Center(
                  child: SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              )
            : HIconButton(
                icon: Icons.fact_check_outlined,
                label: l10n.wardrobeTripEvaluateWarningsAction,
                onPressed: () => _evaluateWarnings(context, controller),
              ),
        PopupMenuButton<_TripMenuAction>(
          tooltip: l10n.wardrobeTripMoreActions,
          icon: Icon(Icons.more_horiz_rounded, color: g.ink),
          onSelected: (action) async {
            switch (action) {
              case _TripMenuAction.edit:
                await Navigator.of(context).push<bool>(
                  MaterialPageRoute(
                    builder: (_) => WardrobeTripFormScreen(initialTrip: trip),
                  ),
                );
              case _TripMenuAction.delete:
                final deleted = await confirmAndDeleteTrip(context, ref, trip);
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
                leading: Icon(Icons.delete_outline, color: g.danger.fg),
                title: Text(l10n.wardrobeTripDeleteAction),
              ),
            ),
          ],
        ),
      ],
    ];

    final List<Widget> content = switch (state.status) {
      WardrobeTripDetailStatus.initial || WardrobeTripDetailStatus.loading => [
        SizedBox(
          height: 320,
          child: LoadingView(semanticsLabel: l10n.wardrobeTripsTitle),
        ),
      ],
      WardrobeTripDetailStatus.notFound => [
        EmptyStateView(
          icon: Icons.luggage_outlined,
          title: l10n.wardrobeTripNotFoundTitle,
          subtitle: l10n.wardrobeTripNotFoundBody,
          action: HButton.glass(
            icon: Icons.arrow_back_rounded,
            label: l10n.wardrobeTripBackToTrips,
            onPressed: () => _leave(context),
          ),
        ),
      ],
      WardrobeTripDetailStatus.failure => [_loadError(l10n, controller)],
      WardrobeTripDetailStatus.loaded =>
        trip == null
            ? [_loadError(l10n, controller)]
            : [
                DetailLayout(
                  hero: _TripHero(trip: trip, state: state),
                  body: [
                    if (state.activeFindings.isNotEmpty) ...[
                      SecTitle(title: l10n.wardrobeTripFindingsHeading),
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
                    ],
                    SecTitle(title: l10n.wardrobeTripPackListHeading),
                    _PackListSection(
                      tripId: tripId,
                      state: state,
                      isOwner: canManage,
                    ),
                  ],
                ),
              ],
    };

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        top: shellTopBar(
          context,
          title: trip?.destination ?? l10n.wardrobeTripsTitle,
          actions: actions,
        ),
        onRefresh: state.status == WardrobeTripDetailStatus.loaded
            ? () async {
                await controller.refresh();
                if (ref.read(provider).error != null && context.mounted) {
                  _snack(context, l10n.wardrobeTripLoadError);
                }
              }
            : null,
        children: content,
      ),
    );
  }

  Widget _loadError(AppLocalizations l10n, WardrobeTripDetailController c) =>
      ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 320),
        child: ErrorView(
          message: l10n.wardrobeTripLoadError,
          retryLabel: l10n.retry,
          onRetry: c.retry,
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

/// Hero column: tinted box, destination, dates, chips, notes and packing
/// progress.
class _TripHero extends StatelessWidget {
  const _TripHero({required this.trip, required this.state});

  final WardrobeTrip trip;
  final WardrobeTripDetailState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final activities = decodeWardrobeTripActivities(trip.activitiesJson);
    final days =
        wardrobeTripDay(
          trip.endDate,
        ).difference(wardrobeTripDay(trip.startDate)).inDays +
        1;
    final total = state.items.length;
    final done = state.packedOrDoneCount;
    final missing = state.items
        .where((i) => i.state == WardrobePackState.missing)
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HeroBox(
          hue: HoomiModule.wardrobe.hue,
          icon: Icons.flight_takeoff_rounded,
          height: 150,
        ),
        HeroTitle(
          title: trip.destination,
          subtitle:
              '${formatWardrobeTripRange(trip, locale)} · '
              '${l10n.wardrobeTripDurationLabel(days)}',
          chips: [
            HPill(label: wardrobeTripTimingLabel(l10n, trip, DateTime.now())),
            HPill(
              icon: Icons.luggage_outlined,
              label: wardrobeLuggageLabel(l10n, trip.luggageCapacity),
            ),
            if (trip.laundryAvailable)
              HPill(
                icon: Icons.local_laundry_service_outlined,
                label: l10n.wardrobeTripLaundryLabel,
              ),
            for (final activity in kWardrobeTripActivities)
              if (activities.contains(activity))
                HPill(label: wardrobeTripActivityLabel(l10n, activity)),
          ],
        ),
        if (trip.notes != null && trip.notes!.trim().isNotEmpty)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 12, 4, 0),
            child: Text(
              trip.notes!.trim(),
              style: hText(context, 15, color: g.inkSoft),
            ),
          ),
        if (total > 0)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.wardrobeTripPackedProgress(done, total),
                    style: hText(context, 15.5, weight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  HBar(
                    value: done / total,
                    hue: HoomiModule.wardrobe.hue,
                    semanticLabel: l10n.wardrobeTripPackedProgress(done, total),
                  ),
                  if (missing > 0) ...[
                    const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.report_gmailerrorred_outlined,
                          size: 18,
                          color: g.warn.fg,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.wardrobeTripMissingCount(missing),
                            style: hText(context, 13.5, color: g.inkSoft),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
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
    return GlassList(
      children: [
        for (final finding in findings)
          _FindingRow(
            finding: finding,
            isOwner: isOwner,
            isPending: pendingIds.contains(finding.id),
            onDismiss: () => onDismiss(finding.id),
          ),
      ],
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
    final g = context.glass;
    final text = wardrobePackingFindingText(l10n, finding);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.tips_and_updates_outlined, size: 20, color: g.warn.fg),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      text.title,
                      style: hText(context, 15, weight: FontWeight.w700),
                    ),
                    if (text.body != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          text.body!,
                          style: hText(context, 13.5, color: g.inkSoft),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          if (isOwner)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: HButton.ghost(
                small: true,
                label: l10n.wardrobeTripDismissFindingAction,
                loading: isPending,
                onPressed: onDismiss,
              ),
            ),
        ],
      ),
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
    final itemsById = ref.watch(wardrobeItemsByIdProvider);
    final adding =
        state.addItemStatus == WardrobeMutationStatus.submitting ||
        state.addFromLookStatus == WardrobeMutationStatus.submitting;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isOwner)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                HButton.tonal(
                  icon: Icons.add_rounded,
                  label: l10n.wardrobeTripPackItemAddAction,
                  loading: adding,
                  onPressed: adding ? null : () => _pickItems(context, ref),
                ),
                HButton.glass(
                  icon: Icons.style_outlined,
                  label: l10n.wardrobeTripPackFromLookAction,
                  onPressed: adding ? null : () => _pickLook(context, ref),
                ),
              ],
            ),
          ),
        if (state.items.isEmpty)
          EmptyStateView(
            icon: Icons.luggage_outlined,
            title: l10n.wardrobeTripPackItemEmpty,
            subtitle: isOwner ? l10n.wardrobeTripPackItemEmptyBody : null,
          )
        else
          GlassList(
            children: [
              for (final item in state.items)
                _PackItemRow(
                  item: item,
                  wardrobeItem: item.itemId == null
                      ? null
                      : itemsById[item.itemId],
                  isOwner: isOwner,
                  isPending:
                      state.pendingItemStateIds.contains(item.id) ||
                      state.pendingRemoveItemIds.contains(item.id),
                  onChangeState: (next) =>
                      _changeState(context, ref, item, next),
                  onRemove: () => _remove(context, ref, item),
                ),
            ],
          ),
      ],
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
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.remove_circle_outline_rounded,
      title: l10n.wardrobeTripPackItemRemoveTitle,
      description: l10n.wardrobeTripPackItemRemoveBody,
      destructiveLabel: l10n.wardrobeTripPackItemRemoveAction,
      keepLabel: l10n.cancel,
    );
    if (!confirmed || !context.mounted) return;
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
    final g = context.glass;
    final name = wardrobeItem?.name ?? l10n.wardrobeTripPackItemUnknown;
    final next = wardrobeNextPackStates(item.state);
    final canPack = isOwner && next.contains(WardrobePackState.packed);
    final isPacked =
        item.state == WardrobePackState.packed ||
        item.state == WardrobePackState.returned;
    final stateColor = switch (item.state) {
      WardrobePackState.packed => g.ok.fg,
      WardrobePackState.returned => g.info.fg,
      WardrobePackState.missing => g.warn.fg,
      _ => g.inkSoft,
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
        dimension: 44,
        child: Center(
          child: SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    } else if (canPack) {
      leading = HIconButton(
        label: l10n.wardrobeTripMarkPackedAction(name),
        icon: Icons.radio_button_unchecked,
        onPressed: () => onChangeState(WardrobePackState.packed),
      );
    } else {
      leading = SizedBox.square(
        dimension: 44,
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

    return HRow(
      leading: leading,
      title: Text(
        name,
        style: hText(
          context,
          16,
          weight: FontWeight.w700,
          color: isPacked ? g.inkSoft : g.ink,
        ),
      ),
      subtitle: Text(
        subtitle,
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: hText(context, 13.5, color: stateColor),
      ),
      onTap: wardrobeItem == null
          ? null
          : () =>
                context.push(Routes.wardrobeItemDetail_(id: wardrobeItem!.id)),
      trailing: isOwner && !isPending
          ? PopupMenuButton<String>(
              tooltip: l10n.wardrobeTripPackItemActions(name),
              icon: Icon(Icons.more_horiz_rounded, color: g.inkSoft),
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
