import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';
import '../../../items/ui/widgets/maintenance_form_sheet.dart';
import '../../data/maintenance_controller.dart';

/// Shared by the list rows and the task detail: the actions on one entry and
/// the due wording (`hoomi-screens3.jsx:9`).

/// The entry a "Done" is in flight for, so the screen's completion notice can
/// say when the next one is due (the controller's notice carries no entry
/// for recurring tasks). Set only while [completeMaintenanceEntry] runs, so a
/// completion made any other way never reuses an older interval.
final maintenanceLastCompletedProvider =
    StateProvider<MaintenanceEntrySummary?>((ref) => null);

/// Completes [entry] (PATCH); the screen's notice listener confirms it (the
/// notice is emitted before the returned future completes).
Future<bool> completeMaintenanceEntry(
  WidgetRef ref,
  MaintenanceEntrySummary entry,
) async {
  // Captured up front: the detail page pops (disposing [ref]) right away.
  final last = ref.read(maintenanceLastCompletedProvider.notifier)
    ..state = entry;
  try {
    return await ref
        .read(maintenanceControllerProvider.notifier)
        .markComplete(entry);
  } finally {
    if (identical(last.state, entry)) last.state = null;
  }
}

/// Days until [entry] is due (negative = late), or null when undated.
int? maintenanceDueDays(MaintenanceEntrySummary entry, DateTime now) {
  final d = entry.scheduledDate;
  if (d == null) return null;
  final today = DateUtils.dateOnly(now);
  return DateUtils.dateOnly(d).difference(today).inDays;
}

/// Urgency groups: Late (danger), This week ≤ 7 days (warn), Later (ok).
enum MaintenanceGroup { late, thisWeek, later }

MaintenanceGroup maintenanceGroupFor(int? days) => days == null
    ? MaintenanceGroup.later
    : days < 0
    ? MaintenanceGroup.late
    : days <= 7
    ? MaintenanceGroup.thisWeek
    : MaintenanceGroup.later;

HTone maintenanceGroupTone(MaintenanceGroup group) => switch (group) {
  MaintenanceGroup.late => HTone.danger,
  MaintenanceGroup.thisWeek => HTone.warn,
  MaintenanceGroup.later => HTone.ok,
};

IconData maintenanceGroupIcon(MaintenanceGroup group) => switch (group) {
  MaintenanceGroup.late => Icons.error_rounded,
  MaintenanceGroup.thisWeek => Icons.schedule_rounded,
  MaintenanceGroup.later => Icons.event_rounded,
};

String maintenanceGroupTitle(AppLocalizations l10n, MaintenanceGroup group) =>
    switch (group) {
      MaintenanceGroup.late => l10n.maintenanceGroupLate,
      MaintenanceGroup.thisWeek => l10n.maintenanceFilterThisWeek,
      MaintenanceGroup.later => l10n.maintenanceGroupLater,
    };

/// "N days late" / "Today" / "Tomorrow" / "In N days" / "No date".
String maintenanceDueLabel(AppLocalizations l10n, int? days) => switch (days) {
  null => l10n.maintenanceNoDate,
  < 0 => l10n.maintenanceDaysLate(-days),
  0 => l10n.maintenanceDueToday,
  1 => l10n.maintenanceDueTomorrow,
  _ => l10n.maintenanceDueInDays(days),
};

/// "{item} · Every N days" (either part may be missing).
String maintenanceItemLine(
  AppLocalizations l10n,
  MaintenanceEntrySummary entry,
) => [
  if ((entry.itemName?.trim() ?? '').isNotEmpty) entry.itemName!.trim(),
  if (entry.recurringIntervalDays > 0)
    l10n.itemDetailMaintenanceEveryDays(entry.recurringIntervalDays),
].join(' · ');

/// Opens the shared maintenance form (item detail uses the same sheet), then
/// reloads the list.
Future<void> editMaintenanceEntry(
  BuildContext context,
  WidgetRef ref,
  MaintenanceEntrySummary entry,
) async {
  // Read before the await: the caller may be rebuilt away meanwhile.
  final notifier = ref.read(maintenanceControllerProvider.notifier);
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => MaintenanceFormSheet(itemId: entry.itemId, existing: entry),
  );
  if (notifier.mounted) await notifier.load();
}

/// "Snooze until": 1 week / 2 weeks / 1 month / Pick a date.
Future<void> showMaintenanceSnoozeSheet(
  BuildContext context,
  WidgetRef ref,
  MaintenanceEntrySummary entry,
) async {
  final notifier = ref.read(maintenanceControllerProvider.notifier);
  final l10n = AppLocalizations.of(context)!;
  final dateFormat = DateFormat.yMMMd(
    Localizations.localeOf(context).toLanguageTag(),
  );
  final now = DateTime.now();
  final today = DateUtils.dateOnly(now);

  final choice = await showGlassSheet<Object>(
    context,
    title: l10n.maintenanceSnoozeTitle,
    builder: (ctx) => GlassList(
      children: [
        for (final (option, icon, label) in [
          (
            MaintenanceSnooze.oneWeek,
            Icons.calendar_view_week_rounded,
            l10n.maintenanceSnoozeOneWeek,
          ),
          (
            MaintenanceSnooze.twoWeeks,
            Icons.date_range_rounded,
            l10n.maintenanceSnoozeTwoWeeks,
          ),
          (
            MaintenanceSnooze.oneMonth,
            Icons.calendar_month_rounded,
            l10n.maintenanceSnoozeOneMonth,
          ),
        ])
          HRow(
            leading: Icon(icon, color: ctx.glass.inkSoft),
            title: Text(label),
            subtitle: Text(
              dateFormat.format(maintenanceSnoozeTarget(entry, option, now)),
            ),
            onTap: () => Navigator.pop(ctx, option),
          ),
        HRow(
          leading: Icon(Icons.edit_calendar_rounded, color: ctx.glass.inkSoft),
          title: Text(l10n.maintenanceSnoozePickDate),
          onTap: () => Navigator.pop(ctx, today),
        ),
      ],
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

/// "Delete maintenance entry?" — true when confirmed.
Future<bool> confirmMaintenanceDelete(
  BuildContext context,
  MaintenanceEntrySummary entry,
) async {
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
  return confirmed == true;
}

enum MaintenanceEntryAction { snooze, edit, delete }

/// Snooze (scheduled only) / Edit / Delete menu items, for an overflow
/// `PopupMenuButton`.
List<PopupMenuEntry<MaintenanceEntryAction>> maintenanceMenuItems(
  BuildContext context,
  MaintenanceEntrySummary entry,
) {
  final l10n = AppLocalizations.of(context)!;
  final danger = Theme.of(context).colorScheme.error;
  PopupMenuItem<MaintenanceEntryAction> item(
    MaintenanceEntryAction value,
    IconData icon,
    String label, {
    Color? color,
  }) => PopupMenuItem(
    value: value,
    child: Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 12),
        Flexible(
          child: Text(label, style: TextStyle(color: color)),
        ),
      ],
    ),
  );
  return [
    if (entry.completedDate == null)
      item(
        MaintenanceEntryAction.snooze,
        Icons.snooze_rounded,
        l10n.maintenanceSnoozeAction,
      ),
    item(
      MaintenanceEntryAction.edit,
      Icons.edit_outlined,
      l10n.maintenanceEditAction,
    ),
    item(
      MaintenanceEntryAction.delete,
      Icons.delete_outline_rounded,
      l10n.maintenanceDeleteAction,
      color: danger,
    ),
  ];
}

/// Runs a menu [action] on [entry]. Delete asks first; the screen's notice
/// listener reports the result.
Future<void> runMaintenanceAction(
  BuildContext context,
  WidgetRef ref,
  MaintenanceEntrySummary entry,
  MaintenanceEntryAction action, {
  VoidCallback? beforeDelete,
}) async {
  switch (action) {
    case MaintenanceEntryAction.snooze:
      await showMaintenanceSnoozeSheet(context, ref, entry);
    case MaintenanceEntryAction.edit:
      await editMaintenanceEntry(context, ref, entry);
    case MaintenanceEntryAction.delete:
      final notifier = ref.read(maintenanceControllerProvider.notifier);
      if (!await confirmMaintenanceDelete(context, entry)) return;
      beforeDelete?.call();
      await notifier.deleteEntry(entry.id);
  }
}
