// Wardrobe trip detail screen (Phase 5) — `/wardrobe/trips/:id`.
//
// Shows trip header, pack list with state chips (planned, packed, missing, returned),
// add item / add from look actions, and packing advice evaluation with dismissal.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../controllers/wardrobe_items_controller.dart';
import '../../controllers/wardrobe_looks_controller.dart';
import '../../controllers/wardrobe_trip_detail_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_secondary_models.dart';

class WardrobeTripDetailScreen extends ConsumerWidget {
  const WardrobeTripDetailScreen({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeTripDetailControllerProvider(tripId));
    final controller =
        ref.read(wardrobeTripDetailControllerProvider(tripId).notifier);
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final canManage = capabilities.canManagePlanning;

    return Scaffold(
      appBar: AppBar(
        title: Text(state.trip?.destination ?? l10n.wardrobeTripsTitle),
        actions: [
          if (canManage && state.trip != null)
            IconButton(
              icon: const Icon(Icons.fact_check_outlined),
              tooltip: l10n.wardrobeTripEvaluateWarningsAction,
              onPressed: () => _evaluateWarnings(context, controller),
            ),
        ],
      ),
      body: SafeArea(
        child: switch (state.status) {
          WardrobeTripDetailStatus.initial ||
          WardrobeTripDetailStatus.loading => Center(
              child: LoadingView(message: l10n.wardrobeTripsLoadError),
            ),
          WardrobeTripDetailStatus.notFound => Center(
              child: EmptyStateView(
                icon: Icons.luggage_outlined,
                title: l10n.wardrobeTripsEmptyTitle,
                subtitle: l10n.wardrobeTripsEmptyBody,
              ),
            ),
          WardrobeTripDetailStatus.failure => Center(
              child: ErrorView(
                message: l10n.wardrobeTripsLoadError,
                retryLabel: l10n.retry,
                onRetry: controller.refresh,
              ),
            ),
          WardrobeTripDetailStatus.loaded => state.trip == null
              ? Center(
                  child: EmptyStateView(
                    icon: Icons.luggage_outlined,
                    title: l10n.wardrobeTripsEmptyTitle,
                    subtitle: l10n.wardrobeTripsEmptyBody,
                  ),
                )
              : RefreshIndicator(
                  onRefresh: controller.refresh,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _TripHeaderCard(trip: state.trip!),
                        const SizedBox(height: HoomiSpacing.md),
                        if (state.findings.isNotEmpty) ...[
                          _FindingsSection(
                            findings: state.findings,
                            isOwner: canManage,
                            onDismiss: controller.dismissFinding,
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                        ],
                        _PackListSection(
                          tripId: tripId,
                          items: state.items,
                          isOwner: canManage,
                          onUpdateState: controller.updatePackItemState,
                          onRemoveItem: controller.removePackItem,
                          onAddItem: (itemId) => controller.addPackItem(
                            WardrobeAddPackItemRequest(itemId: itemId),
                          ),
                          onAddFromLook: (lookId) =>
                              controller.addItemsFromLook(lookId),
                        ),
                      ],
                    ),
                  ),
                ),
        },
      ),
    );
  }

  Future<void> _evaluateWarnings(
    BuildContext context,
    WardrobeTripDetailController controller,
  ) async {
    final success = await controller.evaluateWarnings();
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? 'Packing warnings evaluated'
              : l10n.wardrobeTripNoFindings,
        ),
      ),
    );
  }
}

class _TripHeaderCard extends StatelessWidget {
  const _TripHeaderCard({required this.trip});

  final WardrobeTrip trip;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final startStr = trip.startDate.toIso8601String().split('T').first;
    final endStr = trip.endDate.toIso8601String().split('T').first;

    return HoomiCard(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.flight_takeoff_rounded,
                  color: colors.primary,
                  size: 24,
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Text(
                    trip.destination,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              '$startStr → $endStr',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Wrap(
              spacing: HoomiSpacing.xs,
              runSpacing: HoomiSpacing.xs,
              children: [
                Chip(
                  avatar: const Icon(Icons.luggage, size: 16),
                  label: Text(trip.luggageCapacity),
                  visualDensity: VisualDensity.compact,
                ),
                if (trip.laundryAvailable)
                  Chip(
                    avatar: const Icon(Icons.local_laundry_service, size: 16),
                    label: Text(l10n.wardrobeTripLaundryLabel),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            if (trip.notes != null && trip.notes!.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                trip.notes!,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _FindingsSection extends StatelessWidget {
  const _FindingsSection({
    required this.findings,
    required this.isOwner,
    required this.onDismiss,
  });

  final List<WardrobePackingFinding> findings;
  final bool isOwner;
  final ValueChanged<String> onDismiss;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final activeFindings = findings.where((f) => !f.dismissed).toList();

    if (activeFindings.isEmpty) return const SizedBox.shrink();

    return HoomiCard(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.tips_and_updates_outlined, color: colors.warning),
                const SizedBox(width: HoomiSpacing.xs),
                Text(
                  l10n.wardrobeTripFindingsHeading,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            for (final finding in activeFindings)
              ListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                title: Text(finding.subjectSummary),
                subtitle: Text(finding.explanation),
                trailing: isOwner
                    ? TextButton(
                        onPressed: () => onDismiss(finding.id),
                        child: Text(l10n.wardrobeTripDismissFindingAction),
                      )
                    : null,
              ),
          ],
        ),
      ),
    );
  }
}

class _PackListSection extends ConsumerWidget {
  const _PackListSection({
    required this.tripId,
    required this.items,
    required this.isOwner,
    required this.onUpdateState,
    required this.onRemoveItem,
    required this.onAddItem,
    required this.onAddFromLook,
  });

  final String tripId;
  final List<WardrobePackListItem> items;
  final bool isOwner;
  final void Function(String packItemId, String newState) onUpdateState;
  final void Function(String packItemId) onRemoveItem;
  final Future<bool> Function(String itemId) onAddItem;
  final Future<bool> Function(String lookId) onAddFromLook;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return HoomiCard(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.wardrobeTripPackListHeading,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (isOwner) ...[
                  TextButton.icon(
                    icon: const Icon(Icons.style_outlined, size: 16),
                    label: Text(l10n.wardrobeTripPackFromLookAction),
                    onPressed: () => _pickLook(context, ref),
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  FilledButton.icon(
                    icon: const Icon(Icons.add, size: 16),
                    label: Text(l10n.wardrobeTripPackItemAddAction),
                    onPressed: () => _pickItem(context, ref),
                  ),
                ],
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
                child: Center(
                  child: Text(
                    l10n.wardrobeTripPackItemEmpty,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = items[index];
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(item.itemId ?? 'Item ${index + 1}'),
                    subtitle: Text('Source: ${item.source}'),
                    trailing: Wrap(
                      spacing: HoomiSpacing.xs,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        DropdownButton<String>(
                          value: item.state,
                          underline: const SizedBox.shrink(),
                          items: [
                            DropdownMenuItem(
                              value: WardrobePackState.planned,
                              child: Text(l10n.wardrobeTripStatePlanned),
                            ),
                            DropdownMenuItem(
                              value: WardrobePackState.packed,
                              child: Text(l10n.wardrobeTripStatePacked),
                            ),
                            DropdownMenuItem(
                              value: WardrobePackState.missing,
                              child: Text(l10n.wardrobeTripStateMissing),
                            ),
                            DropdownMenuItem(
                              value: WardrobePackState.returned,
                              child: Text(l10n.wardrobeTripStateReturned),
                            ),
                          ],
                          onChanged: isOwner
                              ? (val) {
                                  if (val != null) onUpdateState(item.id, val);
                                }
                              : null,
                        ),
                        if (isOwner)
                          IconButton(
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () => onRemoveItem(item.id),
                          ),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickItem(BuildContext context, WidgetRef ref) async {
    final itemsState = ref.read(wardrobeItemsControllerProvider);
    final selected = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => ListView.builder(
        itemCount: itemsState.items.length,
        itemBuilder: (context, index) {
          final it = itemsState.items[index];
          return ListTile(
            title: Text(it.name),
            onTap: () => Navigator.of(ctx).pop(it.id),
          );
        },
      ),
    );
    if (selected != null && selected.isNotEmpty) {
      await onAddItem(selected);
    }
  }

  Future<void> _pickLook(BuildContext context, WidgetRef ref) async {
    final looksState = ref.read(wardrobeLooksControllerProvider);
    final selected = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => ListView.builder(
        itemCount: looksState.looks.length,
        itemBuilder: (context, index) {
          final look = looksState.looks[index];
          return ListTile(
            title: Text(look.name ?? 'Look ${index + 1}'),
            onTap: () => Navigator.of(ctx).pop(look.id),
          );
        },
      ),
    );
    if (selected != null && selected.isNotEmpty) {
      await onAddFromLook(selected);
    }
  }
}
