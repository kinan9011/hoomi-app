import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';
import '../../../items/ui/widgets/maintenance_form_sheet.dart';
import '../../data/maintenance_controller.dart';

class MaintenanceEntryCard extends ConsumerStatefulWidget {
  const MaintenanceEntryCard({super.key, required this.entry});

  final MaintenanceEntrySummary entry;

  @override
  ConsumerState<MaintenanceEntryCard> createState() =>
      _MaintenanceEntryCardState();
}

class _MaintenanceEntryCardState extends ConsumerState<MaintenanceEntryCard> {
  bool get _isScheduled => widget.entry.completedDate == null;

  @override
  void initState() {
    super.initState();
    // Register mutation-error listener once, not on every build.
    // A single listener per card instance ensures exactly one snackbar per
    // error event, even when multiple cards are visible simultaneously.
    ref.listenManual<MaintenanceState>(maintenanceControllerProvider,
        (prev, next) {
      if (next.mutationError != null &&
          prev?.mutationError != next.mutationError) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isScheduled
                  ? l10n.maintenanceMarkCompleteErrorSnackbar
                  : l10n.maintenanceDeleteErrorSnackbar,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final textTheme = Theme.of(context).textTheme;
    final state = ref.watch(maintenanceControllerProvider);
    final entry = widget.entry;

    final scheduledDateText = entry.scheduledDate != null
        ? DateFormat('MMM d, y').format(entry.scheduledDate!)
        : '—';
    final costText = entry.cost > 0 ? entry.cost.toStringAsFixed(2) : '—';

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      elevation: 0,
      color: colors.surfaceVariant,
      child: InkWell(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        onTap: () => context.push(AppRoutes.itemDetail(entry.itemId)),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      entry.name,
                      style: textTheme.titleMedium?.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  _StatusBadge(isScheduled: _isScheduled),
                ],
              ),
              const SizedBox(height: HoomiSpacing.xs),
              // Metadata row
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 16.0,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Text(
                    scheduledDateText,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Icon(
                    Icons.payments_outlined,
                    size: 16.0,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: HoomiSpacing.xs),
                  Text(
                    costText,
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.sm),
              // Footer row
              Row(
                children: [
                  ActionChip(
                    avatar: const Icon(Icons.inventory_2_outlined, size: 14),
                    label: Text(
                      entry.itemName ?? entry.itemId,
                      style: textTheme.bodySmall,
                    ),
                    backgroundColor: colors.primaryContainer,
                    onPressed: () =>
                        context.push(AppRoutes.itemDetail(entry.itemId)),
                    visualDensity: VisualDensity.compact,
                  ),
                  const Spacer(),
                  // Mark complete (scheduled only)
                  if (_isScheduled)
                    state.isSubmitting
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : IconButton(
                            icon: Icon(
                              Icons.check_circle_outline,
                              color: colors.primary,
                            ),
                            tooltip: l10n.maintenanceMarkCompleteAction,
                            onPressed: () => ref
                                .read(maintenanceControllerProvider.notifier)
                                .markComplete(entry),
                          ),
                  // Edit
                  IconButton(
                    icon: Icon(
                      Icons.edit_outlined,
                      color: colors.onSurfaceVariant,
                    ),
                    tooltip: l10n.maintenanceEditAction,
                    onPressed: () async {
                      await showModalBottomSheet<void>(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => MaintenanceFormSheet(
                          itemId: entry.itemId,
                          existing: entry,
                        ),
                      );
                      if (context.mounted) {
                        ref
                            .read(maintenanceControllerProvider.notifier)
                            .load();
                      }
                    },
                  ),
                  // Delete
                  IconButton(
                    icon: Icon(Icons.delete_outlined, color: colors.danger),
                    tooltip: l10n.maintenanceDeleteAction,
                    onPressed: () => _confirmDelete(context, l10n, colors),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.maintenanceDeleteConfirmTitle),
        content: Text(l10n.maintenanceDeleteConfirmBody(widget.entry.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.maintenanceDeleteConfirmCancel),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: colors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.maintenanceDeleteAction),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await ref
          .read(maintenanceControllerProvider.notifier)
          .deleteEntry(widget.entry.id);
      // Snackbar is shown only after the delete completes successfully.
      // On failure the ref.listen block shows the error snackbar instead.
      if (context.mounted) {
        final state = ref.read(maintenanceControllerProvider);
        if (state.mutationError == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.maintenanceDeletedSnackbar)),
          );
        }
      }
    }
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.isScheduled});

  final bool isScheduled;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;
    final textTheme = Theme.of(context).textTheme;

    return Chip(
      label: Text(
        isScheduled ? l10n.maintenanceStatusScheduled : l10n.maintenanceStatusCompleted,
        style: textTheme.labelSmall?.copyWith(
          color: isScheduled ? colors.warning : colors.success,
        ),
      ),
      backgroundColor:
          isScheduled ? colors.warningContainer : colors.successContainer,
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.xs,
        vertical: 0,
      ),
    );
  }
}
