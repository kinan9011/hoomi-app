import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/api/app_exception.dart';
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

  bool get _isOverdue =>
      widget.entry.scheduledDate != null &&
      widget.entry.scheduledDate!.isBefore(DateTime.now()) &&
      widget.entry.completedDate == null;

  bool get _isCompleted => widget.entry.completedDate != null;

  @override
  void initState() {
    super.initState();
    // Register mutation-error listener once, not on every build.
    // A single listener per card instance ensures exactly one snackbar per
    // error event, even when multiple cards are visible simultaneously.
    ref.listenManual<MaintenanceState>(maintenanceControllerProvider, (
      prev,
      next,
    ) {
      if (next.mutationError != null &&
          prev?.mutationError != next.mutationError) {
        final l10n = AppLocalizations.of(context)!;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              next.mutationError is QueuedOfflineException
                  ? l10n.savedOfflineWillSync
                  : _isScheduled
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(maintenanceControllerProvider);
    final entry = widget.entry;

    final scheduledDateText = entry.scheduledDate != null
        ? DateFormat('MMM d, y').format(entry.scheduledDate!)
        : '—';
    final costText = entry.cost > 0 ? entry.cost.toStringAsFixed(2) : '—';

    return Semantics(
      label: l10n.semanticsOpenMaintenanceEntry,
      button: true,
      child: Container(
        decoration: BoxDecoration(
          color: colors.surfaceAlt,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          onTap: () => context.push(Routes.itemsDetail_(id: entry.itemId)),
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
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: colors.ink,
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    _EntryStatusBadge(
                      isOverdue: _isOverdue,
                      isCompleted: _isCompleted,
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.xs),
                // Metadata row
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 16.0,
                      color: colors.inkMuted,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Text(
                      scheduledDateText,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: colors.inkMuted,
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.md),
                    Icon(
                      Icons.payments_outlined,
                      size: 16.0,
                      color: colors.inkMuted,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Text(
                      costText,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: colors.inkMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.sm),
                // Footer row. Wrap (not Row) so the trailing action buttons
                // flow onto a new line instead of overflowing horizontally
                // at narrow widths under large text scales (e.g. ar@2x).
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  alignment: WrapAlignment.spaceBetween,
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.xs,
                  children: [
                    ConstrainedBox(
                      // minHeight keeps the tap target >= 48dp; maxWidth lets
                      // the label ellipsize instead of forcing the chip to
                      // its full intrinsic (unbounded, in a Wrap) width.
                      constraints: const BoxConstraints(
                        minHeight: 48,
                        maxWidth: 180,
                      ),
                      child: ActionChip(
                        avatar: const Icon(
                          Icons.inventory_2_outlined,
                          size: 14,
                        ),
                        label: Text(
                          entry.itemName ?? entry.itemId,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            color: colors.inkMuted,
                          ),
                        ),
                        backgroundColor: colors.accentSoft,
                        onPressed: () =>
                            context.push(Routes.itemsDetail_(id: entry.itemId)),
                      ),
                    ),
                    // Mark complete (scheduled only)
                    if (_isScheduled)
                      state.isSubmitting
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: colors.accent,
                                side: BorderSide(color: colors.accent),
                              ),
                              onPressed: () => ref
                                  .read(maintenanceControllerProvider.notifier)
                                  .markComplete(entry),
                              child: Text(l10n.maintenanceMarkCompleteAction),
                            ),
                    // Snooze (scheduled only)
                    if (_isScheduled)
                      IconButton(
                        icon: const Icon(Icons.snooze),
                        tooltip: 'Snooze',
                        onPressed: () => _showSnoozeSheet(context),
                      ),
                    // Edit
                    IconButton(
                      icon: Icon(Icons.edit_outlined, color: colors.inkMuted),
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
      ),
    );
  }

  Future<void> _showSnoozeSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Text(
                'Snooze until...',
                style: Theme.of(ctx).textTheme.titleMedium,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('1 week'),
              onTap: () {
                Navigator.pop(ctx);
                if (mounted) _snooze(const Duration(days: 7));
              },
            ),
            ListTile(
              leading: const Icon(Icons.calendar_month),
              title: const Text('2 weeks'),
              onTap: () {
                Navigator.pop(ctx);
                if (mounted) _snooze(const Duration(days: 14));
              },
            ),
            ListTile(
              leading: const Icon(Icons.event),
              title: const Text('1 month'),
              onTap: () {
                Navigator.pop(ctx);
                if (mounted) _snoozeOneMonth();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _snooze(Duration duration) {
    ref
        .read(maintenanceControllerProvider.notifier)
        .snooze(widget.entry, duration);
  }

  void _snoozeOneMonth() {
    final base = widget.entry.scheduledDate ?? DateTime.now();
    final newDate = DateTime(base.year, base.month + 1, base.day);
    ref
        .read(maintenanceControllerProvider.notifier)
        .snoozeToDate(widget.entry, newDate);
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
      // On failure (or a queued offline delete) the ref.listen block shows
      // the error / "saved offline" snackbar instead.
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

class _EntryStatusBadge extends StatelessWidget {
  const _EntryStatusBadge({required this.isOverdue, required this.isCompleted});

  final bool isOverdue;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final Color badgeBackground;
    final Color badgeTextColor;
    final String statusLabel;

    if (isCompleted) {
      badgeBackground = Colors.transparent;
      badgeTextColor = colors.inkMuted;
      statusLabel = l10n.maintenanceStatusCompleted;
    } else if (isOverdue) {
      badgeBackground = colors.danger.withValues(alpha: 0.12);
      badgeTextColor = colors.danger;
      statusLabel = 'Overdue';
    } else {
      // scheduled
      badgeBackground = colors.accentSoft;
      badgeTextColor = colors.accent;
      statusLabel = l10n.maintenanceStatusScheduled;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.xs,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: badgeBackground,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        statusLabel,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: badgeTextColor,
        ),
      ),
    );
  }
}
