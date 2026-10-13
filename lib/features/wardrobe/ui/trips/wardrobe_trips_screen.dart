// Wardrobe trips screen (Phase 5) — `/wardrobe/trips`.
//
// Shows upcoming and past trips with their packing progress, and lets the
// wardrobe owner plan or delete trips.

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
import '../../controllers/wardrobe_trips_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_secondary_models.dart';
import 'wardrobe_trip_format.dart';

/// Content width cap so cards do not stretch across a desktop window.
const double _kMaxContentWidth = 720;

class WardrobeTripsScreen extends ConsumerWidget {
  const WardrobeTripsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeTripsControllerProvider);
    final controller = ref.read(wardrobeTripsControllerProvider.notifier);
    final canManage = ref.watch(wardrobeCapabilitiesProvider).canManagePlanning;

    Future<void> onRefresh() async {
      await controller.refresh();
      final error = ref.read(wardrobeTripsControllerProvider).error;
      if (error != null && context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.wardrobeTripsLoadError)));
      }
    }

    final now = DateTime.now();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeTripsTitle)),
      floatingActionButton:
          canManage && state.status == WardrobeTripsListStatus.loaded
          ? FloatingActionButton.extended(
              icon: const Icon(Icons.add),
              label: Text(l10n.wardrobeTripNewAction),
              onPressed: () => context.push(Routes.wardrobeTripNew_),
            )
          : null,
      body: SafeArea(
        child: switch (state.status) {
          WardrobeTripsListStatus.initial || WardrobeTripsListStatus.loading =>
            Center(child: LoadingView(semanticsLabel: l10n.wardrobeTripsTitle)),
          WardrobeTripsListStatus.failure => Center(
            child: ErrorView(
              message: l10n.wardrobeTripsLoadError,
              retryLabel: l10n.retry,
              onRetry: controller.retry,
            ),
          ),
          WardrobeTripsListStatus.empty => RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(HoomiSpacing.md),
              children: [
                EmptyStateView(
                  icon: Icons.luggage_outlined,
                  title: l10n.wardrobeTripsEmptyTitle,
                  subtitle: l10n.wardrobeTripsEmptyBody,
                  action: canManage
                      ? FilledButton.icon(
                          icon: const Icon(Icons.add),
                          label: Text(l10n.wardrobeTripNewAction),
                          onPressed: () =>
                              context.push(Routes.wardrobeTripNew_),
                        )
                      : null,
                ),
              ],
            ),
          ),
          WardrobeTripsListStatus.loaded => RefreshIndicator(
            onRefresh: onRefresh,
            child: Builder(
              builder: (context) {
                final trips = sortWardrobeTrips(state.trips, now);
                return ListView.separated(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    HoomiSpacing.md,
                    // Room for the extended FAB over the last card.
                    HoomiSpacing.xl3 + HoomiSpacing.md,
                  ),
                  itemCount: trips.length + (state.hasMore ? 1 : 0),
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: HoomiSpacing.sm),
                  itemBuilder: (context, index) {
                    if (index == trips.length) {
                      return Center(
                        child: state.isLoadingMore
                            ? const CircularProgressIndicator()
                            : TextButton.icon(
                                icon: const Icon(Icons.expand_more),
                                label: Text(l10n.wardrobeSearchLoadMore),
                                onPressed: controller.loadMore,
                              ),
                      );
                    }
                    final trip = trips[index];
                    return Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          maxWidth: _kMaxContentWidth,
                        ),
                        child: _TripTile(
                          trip: trip,
                          now: now,
                          isOwner: canManage,
                          isDeleting: state.pendingDeleteIds.contains(trip.id),
                          onTap: () => context.push(
                            Routes.wardrobeTripDetail_(id: trip.id),
                          ),
                          onDelete: () =>
                              confirmAndDeleteTrip(context, ref, trip),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        },
      ),
    );
  }
}

/// Asks for confirmation, deletes [trip] and reports the result. Returns
/// true when the trip was deleted.
Future<bool> confirmAndDeleteTrip(
  BuildContext context,
  WidgetRef ref,
  WardrobeTrip trip,
) async {
  final l10n = AppLocalizations.of(context)!;
  final colorScheme = Theme.of(context).colorScheme;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      icon: Icon(Icons.delete_outline, color: colorScheme.error),
      title: Text(l10n.wardrobeTripDeleteTitle),
      content: Text(l10n.wardrobeTripDeleteBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: colorScheme.error,
            foregroundColor: colorScheme.onError,
          ),
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l10n.wardrobeTripDeleteAction),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return false;
  final messenger = ScaffoldMessenger.maybeOf(context);
  final ok = await ref
      .read(wardrobeTripsControllerProvider.notifier)
      .deleteTrip(trip.id);
  messenger?.showSnackBar(
    SnackBar(
      content: Text(
        ok ? l10n.wardrobeTripDeleteSuccess : l10n.wardrobeTripDeleteError,
      ),
    ),
  );
  return ok;
}

class _TripTile extends StatelessWidget {
  const _TripTile({
    required this.trip,
    required this.now,
    required this.isOwner,
    required this.isDeleting,
    required this.onTap,
    required this.onDelete,
  });

  final WardrobeTrip trip;
  final DateTime now;
  final bool isOwner;
  final bool isDeleting;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final timing = wardrobeTripTiming(trip, now);
    final isPast = timing == WardrobeTripTiming.past;

    return HoomiCard(
      onTap: isDeleting ? null : onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(top: 2),
                child: Icon(
                  isPast
                      ? Icons.flight_land_rounded
                      : Icons.flight_takeoff_rounded,
                  color: isPast ? colors.inkMuted : colors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trip.destination,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      formatWardrobeTripRange(trip, locale),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (isOwner)
                IconButton(
                  tooltip: l10n.wardrobeTripDeleteAction,
                  icon: isDeleting
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.delete_outline),
                  onPressed: isDeleting ? null : onDelete,
                ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.xs,
            runSpacing: HoomiSpacing.xs,
            children: [
              Chip(
                label: Text(wardrobeTripTimingLabel(l10n, trip, now)),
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
              if (trip.packedCount + trip.missingCount + trip.returnedCount > 0)
                Chip(
                  avatar: const Icon(Icons.checklist_rounded, size: 16),
                  label: Text(
                    l10n.wardrobeTripCounters(
                      trip.packedCount,
                      trip.missingCount,
                      trip.returnedCount,
                    ),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
