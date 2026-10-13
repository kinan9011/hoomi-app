import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';
import '../../../items/ui/widgets/maintenance_entry_tile.dart'
    show isMaintenanceOverdue;
import '../../../items/ui/widgets/maintenance_form_sheet.dart';
import '../../data/maintenance_controller.dart';

enum _CardAction { snooze, edit, delete }

/// One maintenance task. Tap edits it; the item link opens the item. Secondary
/// actions live in one overflow menu and the chips wrap, so the title keeps
/// the full card width at 320dp / large text instead of wrapping one letter
/// per line next to a row of icon buttons.
class MaintenanceEntryCard extends ConsumerWidget {
  const MaintenanceEntryCard({
    super.key,
    required this.entry,
    this.busy = false,
  });

  final MaintenanceEntrySummary entry;

  /// A mutation for this entry is in flight.
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final dateFormat = DateFormat.yMMMd(locale);
    final completed = entry.completedDate != null;
    final overdue = isMaintenanceOverdue(entry);
    final description = entry.description?.trim() ?? '';
    final itemName = entry.itemName?.trim() ?? '';

    final (statusLabel, statusColor, statusIcon) = completed
        ? (
            l10n.maintenanceStatusCompleted,
            colors.success,
            Icons.check_circle_outline,
          )
        : overdue
        ? (l10n.maintenanceStatusOverdue, colors.danger, Icons.schedule)
        : (
            l10n.maintenanceStatusScheduled,
            colors.accent,
            Icons.event_outlined,
          );

    final dateLabel = completed
        ? l10n.maintenanceCompletedOnDate(
            dateFormat.format(entry.completedDate!),
          )
        : entry.scheduledDate != null
        ? l10n.maintenanceDueOn(dateFormat.format(entry.scheduledDate!))
        : l10n.maintenanceNoDate;

    return Material(
      color: colors.surfaceAlt,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: busy ? null : () => _edit(context, ref),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.sm,
            HoomiSpacing.xs,
            HoomiSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: HoomiSpacing.sm),
                      child: Text(
                        entry.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: colors.ink,
                        ),
                      ),
                    ),
                  ),
                  PopupMenuButton<_CardAction>(
                    tooltip: l10n.itemDetailMoreActions,
                    enabled: !busy,
                    onSelected: (action) => switch (action) {
                      _CardAction.snooze => _snooze(context, ref),
                      _CardAction.edit => _edit(context, ref),
                      _CardAction.delete => _confirmDelete(context, ref),
                    },
                    itemBuilder: (context) => [
                      if (!completed)
                        _menuItem(
                          _CardAction.snooze,
                          Icons.snooze,
                          l10n.maintenanceSnoozeAction,
                        ),
                      _menuItem(
                        _CardAction.edit,
                        Icons.edit_outlined,
                        l10n.maintenanceEditAction,
                      ),
                      _menuItem(
                        _CardAction.delete,
                        Icons.delete_outline,
                        l10n.maintenanceDeleteAction,
                        color: theme.colorScheme.error,
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsetsDirectional.only(end: HoomiSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: HoomiSpacing.xs,
                      runSpacing: HoomiSpacing.xs,
                      children: [
                        HoomiStatusPill(
                          label: statusLabel,
                          icon: statusIcon,
                          color: statusColor,
                        ),
                        HoomiMetaChip(
                          icon: completed ? Icons.done_all : Icons.event,
                          color: overdue ? colors.danger : null,
                          label: dateLabel,
                        ),
                        if (entry.cost > 0)
                          HoomiMetaChip(
                            icon: Icons.payments_outlined,
                            label: NumberFormat.simpleCurrency(
                              locale: locale,
                            ).format(entry.cost),
                          ),
                        if (entry.recurringIntervalDays > 0)
                          HoomiMetaChip(
                            icon: Icons.repeat,
                            label: l10n.itemDetailMaintenanceEveryDays(
                              entry.recurringIntervalDays,
                            ),
                          ),
                      ],
                    ),
                    if (description.isNotEmpty) ...[
                      const SizedBox(height: HoomiSpacing.sm),
                      Text(
                        description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                    ],
                    const SizedBox(height: HoomiSpacing.sm),
                    LayoutBuilder(
                      builder: (context, constraints) => Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: HoomiSpacing.sm,
                        runSpacing: HoomiSpacing.xs,
                        children: [
                          if (itemName.isNotEmpty)
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: constraints.maxWidth,
                              ),
                              child: Semantics(
                                label: l10n.maintenanceOpenItem(itemName),
                                button: true,
                                excludeSemantics: true,
                                child: TextButton.icon(
                                  style: TextButton.styleFrom(
                                    foregroundColor: colors.inkMuted,
                                    minimumSize: const Size(48, 48),
                                  ),
                                  onPressed: () => context.push(
                                    Routes.itemsDetail_(id: entry.itemId),
                                  ),
                                  icon: const Icon(
                                    Icons.inventory_2_outlined,
                                    size: 18,
                                  ),
                                  label: Text(
                                    itemName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ),
                          if (!completed)
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                maxWidth: constraints.maxWidth,
                                minHeight: 48,
                              ),
                              child: busy
                                  ? const Padding(
                                      padding: EdgeInsets.all(HoomiSpacing.sm),
                                      child: SizedBox.square(
                                        dimension: 24,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.5,
                                        ),
                                      ),
                                    )
                                  : FilledButton.tonalIcon(
                                      onPressed: () => ref
                                          .read(
                                            maintenanceControllerProvider
                                                .notifier,
                                          )
                                          .markComplete(entry),
                                      icon: const Icon(Icons.check, size: 18),
                                      label: Text(
                                        l10n.maintenanceMarkCompleteAction,
                                      ),
                                    ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PopupMenuItem<_CardAction> _menuItem(
    _CardAction value,
    IconData icon,
    String label, {
    Color? color,
  }) {
    return PopupMenuItem(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: HoomiSpacing.sm),
          Flexible(
            child: Text(label, style: TextStyle(color: color)),
          ),
        ],
      ),
    );
  }

  Future<void> _edit(BuildContext context, WidgetRef ref) async {
    // Read before the await: the card may be rebuilt away meanwhile.
    final notifier = ref.read(maintenanceControllerProvider.notifier);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) =>
          MaintenanceFormSheet(itemId: entry.itemId, existing: entry),
    );
    if (notifier.mounted) await notifier.load();
  }

  Future<void> _snooze(BuildContext context, WidgetRef ref) async {
    final notifier = ref.read(maintenanceControllerProvider.notifier);
    final l10n = AppLocalizations.of(context)!;
    final dateFormat = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final choice = await showModalBottomSheet<Object>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  HoomiSpacing.md,
                  0,
                  HoomiSpacing.md,
                  HoomiSpacing.sm,
                ),
                child: Text(
                  l10n.maintenanceSnoozeTitle,
                  style: Theme.of(ctx).textTheme.titleMedium,
                ),
              ),
              for (final (option, icon, label) in [
                (
                  MaintenanceSnooze.oneWeek,
                  Icons.calendar_view_week,
                  l10n.maintenanceSnoozeOneWeek,
                ),
                (
                  MaintenanceSnooze.twoWeeks,
                  Icons.date_range,
                  l10n.maintenanceSnoozeTwoWeeks,
                ),
                (
                  MaintenanceSnooze.oneMonth,
                  Icons.calendar_month,
                  l10n.maintenanceSnoozeOneMonth,
                ),
              ])
                ListTile(
                  leading: Icon(icon),
                  title: Text(label),
                  subtitle: Text(
                    dateFormat.format(
                      maintenanceSnoozeTarget(entry, option, now),
                    ),
                  ),
                  onTap: () => Navigator.pop(ctx, option),
                ),
              ListTile(
                leading: const Icon(Icons.edit_calendar),
                title: Text(l10n.maintenanceSnoozePickDate),
                onTap: () => Navigator.pop(ctx, today),
              ),
            ],
          ),
        ),
      ),
    );

    if (choice is MaintenanceSnooze) {
      await notifier.snooze(entry, choice);
    } else if (choice is DateTime && context.mounted) {
      final picked = await showDatePicker(
        context: context,
        initialDate: maintenanceSnoozeTarget(
          entry,
          MaintenanceSnooze.oneWeek,
          now,
        ),
        firstDate: today,
        lastDate: DateTime(today.year + 10, 12, 31),
      );
      if (picked != null) await notifier.snoozeToDate(entry, picked);
    }
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final notifier = ref.read(maintenanceControllerProvider.notifier);
    final l10n = AppLocalizations.of(context)!;
    final danger = Theme.of(context).colorScheme.error;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.maintenanceDeleteConfirmTitle),
        content: Text(l10n.maintenanceDeleteConfirmBody(entry.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.maintenanceDeleteConfirmCancel),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.maintenanceDeleteAction),
          ),
        ],
      ),
    );
    // Success / failure snackbars come from the screen's notice listener.
    if (confirmed == true) await notifier.deleteEntry(entry.id);
  }
}
