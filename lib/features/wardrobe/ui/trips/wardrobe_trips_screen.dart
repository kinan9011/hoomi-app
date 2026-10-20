// Wardrobe trips screen (Phase 5) — `/wardrobe/trips`.
//
// Shows upcoming and past trips with their packing progress, and lets the
// wardrobe owner plan or delete trips.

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
import '../../controllers/wardrobe_trips_controller.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_secondary_models.dart';
import 'wardrobe_trip_format.dart';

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

    void openNew() => context.push(Routes.wardrobeTripNew_);

    final now = DateTime.now();
    final List<Widget> content = switch (state.status) {
      WardrobeTripsListStatus.initial || WardrobeTripsListStatus.loading => [
        SizedBox(
          height: 320,
          child: LoadingView(semanticsLabel: l10n.wardrobeTripsTitle),
        ),
      ],
      WardrobeTripsListStatus.failure => [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 320),
          child: ErrorView(
            message: l10n.wardrobeTripsLoadError,
            retryLabel: l10n.retry,
            onRetry: controller.retry,
          ),
        ),
      ],
      WardrobeTripsListStatus.empty => [
        EmptyStateView(
          icon: Icons.luggage_outlined,
          title: l10n.wardrobeTripsEmptyTitle,
          subtitle: l10n.wardrobeTripsEmptyBody,
          action: canManage
              ? HButton(
                  icon: Icons.add_rounded,
                  label: l10n.wardrobeTripNewAction,
                  onPressed: openNew,
                )
              : null,
        ),
      ],
      WardrobeTripsListStatus.loaded => [
        for (final trip in sortWardrobeTrips(state.trips, now))
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _TripTile(
              trip: trip,
              now: now,
              isOwner: canManage,
              isDeleting: state.pendingDeleteIds.contains(trip.id),
              onTap: () =>
                  context.push(Routes.wardrobeTripDetail_(id: trip.id)),
              onDelete: () => confirmAndDeleteTrip(context, ref, trip),
            ),
          ),
        if (state.hasMore)
          Center(
            child: HButton.ghost(
              icon: Icons.expand_more_rounded,
              label: l10n.wardrobeSearchLoadMore,
              loading: state.isLoadingMore,
              onPressed: controller.loadMore,
            ),
          ),
        // Keeps the last card clear of the FAB.
        const SizedBox(height: 72),
      ],
    };

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton:
          canManage && state.status == WardrobeTripsListStatus.loaded
          ? HFab(label: l10n.wardrobeTripNewAction, onPressed: openNew)
          : null,
      body: GlassScreen(
        top: shellTopBar(context),
        onRefresh: onRefresh,
        children: [
          BigTitle(
            title: l10n.wardrobeTripsTitle,
            module: HoomiModule.wardrobe,
          ),
          ...content,
        ],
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
  final confirmed = await ConfirmDeleteSheet.show(
    context,
    icon: Icons.delete_outline_rounded,
    title: l10n.wardrobeTripDeleteTitle,
    description: l10n.wardrobeTripDeleteBody,
    destructiveLabel: l10n.wardrobeTripDeleteAction,
    keepLabel: l10n.cancel,
  );
  if (!confirmed || !context.mounted) return false;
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
    final g = context.glass;
    final locale = Localizations.localeOf(context).toString();
    final timing = wardrobeTripTiming(trip, now);
    final isPast = timing == WardrobeTripTiming.past;

    return GlassCard(
      onTap: isDeleting ? null : onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HThumb(
                icon: isPast
                    ? Icons.flight_land_rounded
                    : Icons.flight_takeoff_rounded,
                hue: HoomiModule.wardrobe.hue,
                size: 44,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trip.destination,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 16, weight: FontWeight.w700),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      formatWardrobeTripRange(trip, locale),
                      style: hText(context, 14, color: g.inkSoft),
                    ),
                  ],
                ),
              ),
              if (isOwner)
                isDeleting
                    ? const SizedBox.square(
                        dimension: 44,
                        child: Center(
                          child: SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      )
                    : HIconButton(
                        icon: Icons.delete_outline_rounded,
                        label: l10n.wardrobeTripDeleteAction,
                        onPressed: onDelete,
                      ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              HPill(
                label: wardrobeTripTimingLabel(l10n, trip, now),
                tone: isPast ? HTone.info : HTone.ok,
              ),
              HPill(
                icon: Icons.luggage_outlined,
                label: wardrobeLuggageLabel(l10n, trip.luggageCapacity),
              ),
              if (trip.laundryAvailable)
                HPill(
                  icon: Icons.local_laundry_service_outlined,
                  label: l10n.wardrobeTripLaundryLabel,
                ),
              if (trip.packedCount + trip.missingCount + trip.returnedCount > 0)
                HPill(
                  icon: Icons.checklist_rounded,
                  label: l10n.wardrobeTripCounters(
                    trip.packedCount,
                    trip.missingCount,
                    trip.returnedCount,
                  ),
                  tone: trip.missingCount > 0 ? HTone.warn : HTone.info,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
