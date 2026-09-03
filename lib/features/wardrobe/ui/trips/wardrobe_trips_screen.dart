// Wardrobe trips screen (Phase 5) — `/wardrobe/trips`.
//
// Shows all planned and past trips, packing counters, and allows creating trips.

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

class WardrobeTripsScreen extends ConsumerWidget {
  const WardrobeTripsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(wardrobeTripsControllerProvider);
    final controller = ref.read(wardrobeTripsControllerProvider.notifier);
    final capabilities = ref.watch(wardrobeCapabilitiesProvider);
    final canManage = capabilities.canManagePlanning;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.wardrobeTripsTitle),
      ),
      floatingActionButton: canManage
          ? FloatingActionButton(
              tooltip: l10n.wardrobeTripNewAction,
              onPressed: () => context.push(Routes.wardrobeTripNew_),
              child: const Icon(Icons.add),
            )
          : null,
      body: SafeArea(
        child: switch (state.status) {
          WardrobeTripsListStatus.initial ||
          WardrobeTripsListStatus.loading => Center(
              child: LoadingView(message: l10n.wardrobeTripsLoadError),
            ),
          WardrobeTripsListStatus.failure => Center(
              child: ErrorView(
                message: l10n.wardrobeTripsLoadError,
                retryLabel: l10n.retry,
                onRetry: controller.retry,
              ),
            ),
          WardrobeTripsListStatus.empty => Center(
              child: EmptyStateView(
                icon: Icons.luggage_outlined,
                title: l10n.wardrobeTripsEmptyTitle,
                subtitle: l10n.wardrobeTripsEmptyBody,
                action: canManage
                    ? FilledButton.icon(
                        icon: const Icon(Icons.add),
                        label: Text(l10n.wardrobeTripNewAction),
                        onPressed: () => context.push(Routes.wardrobeTripNew_),
                      )
                    : null,
              ),
            ),
          WardrobeTripsListStatus.loaded => RefreshIndicator(
              onRefresh: controller.refresh,
              child: ListView.separated(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                itemCount: state.trips.length,
                separatorBuilder: (_, _) =>
                    const SizedBox(height: HoomiSpacing.sm),
                itemBuilder: (context, index) {
                  final trip = state.trips[index];
                  return _TripTile(
                    trip: trip,
                    isOwner: canManage,
                    isDeleting: state.pendingDeleteIds.contains(trip.id),
                    onTap: () => context.push(
                      Routes.wardrobeTripDetail_(id: trip.id),
                    ),
                    onDelete: () => _confirmDelete(context, controller, trip),
                  );
                },
              ),
            ),
        },
      ),
    );
  }

  void _confirmDelete(
    BuildContext context,
    WardrobeTripsController controller,
    WardrobeTrip trip,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    showDialog<bool>(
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
            onPressed: () {
              Navigator.of(dialogContext).pop(true);
              controller.deleteTrip(trip.id);
            },
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
  }
}

class _TripTile extends StatelessWidget {
  const _TripTile({
    required this.trip,
    required this.isOwner,
    required this.isDeleting,
    required this.onTap,
    required this.onDelete,
  });

  final WardrobeTrip trip;
  final bool isOwner;
  final bool isDeleting;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final startStr = trip.startDate.toIso8601String().split('T').first;
    final endStr = trip.endDate.toIso8601String().split('T').first;

    return HoomiCard(
      onTap: isDeleting ? null : onTap,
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
                  size: 20,
                ),
                const SizedBox(width: HoomiSpacing.xs),
                Expanded(
                  child: Text(
                    trip.destination,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (isOwner)
                  IconButton(
                    icon: isDeleting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.delete_outline, size: 20),
                    onPressed: isDeleting ? null : onDelete,
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              '$startStr → $endStr',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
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
                  label: Text(_formatLuggage(l10n, trip.luggageCapacity)),
                  visualDensity: VisualDensity.compact,
                ),
                if (trip.laundryAvailable)
                  Chip(
                    avatar: const Icon(Icons.local_laundry_service, size: 16),
                    label: Text(l10n.wardrobeTripLaundryLabel),
                    visualDensity: VisualDensity.compact,
                  ),
                Chip(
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
      ),
    );
  }

  String _formatLuggage(AppLocalizations l10n, String capacity) {
    switch (capacity) {
      case WardrobeLuggageCapacity.carryOn:
        return l10n.wardrobeTripLuggageCarryOn;
      case WardrobeLuggageCapacity.small:
        return l10n.wardrobeTripLuggageSmall;
      case WardrobeLuggageCapacity.medium:
        return l10n.wardrobeTripLuggageMedium;
      case WardrobeLuggageCapacity.large:
        return l10n.wardrobeTripLuggageLarge;
      default:
        return capacity;
    }
  }
}
