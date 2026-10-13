import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_tab_permissions.dart';
import '../../data/lending_tab_controller.dart';
import '../../models/item_models.dart';
import 'lend_item_sheet.dart';

/// Calendar-date comparison for date-only fields. Server dates arrive as
/// UTC midnight, so their own year/month/day is the calendar date; "today" is
/// the device's local calendar date.
bool isLendingOverdue(LendingRecord record, {DateTime? now}) {
  final due = record.expectedReturnDate;
  if (record.isReturned || due == null) return false;
  final today = now ?? DateTime.now();
  final dueDay = DateTime(due.year, due.month, due.day);
  final todayDay = DateTime(today.year, today.month, today.day);
  return dueDay.isBefore(todayDay);
}

enum _LendingAction { markReturned, delete }

class LendingRecordTile extends StatelessWidget {
  const LendingRecordTile({
    super.key,
    required this.record,
    this.onMarkReturned,
    this.onDelete,
  });

  final LendingRecord record;

  /// Ignored for returned records. A null action is hidden (no permission).
  final VoidCallback? onMarkReturned;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final dateFormat = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    );
    final isReturned = record.isReturned;
    final overdue = isLendingOverdue(record);
    final notes = record.notes?.trim() ?? '';
    final canReturn = !isReturned && onMarkReturned != null;

    final (statusLabel, statusColor, statusIcon) = isReturned
        ? (
            l10n.lendingStatusReturned,
            colors.inkMuted,
            Icons.assignment_turned_in_outlined,
          )
        : overdue
        ? (l10n.itemDetailOverdue, colors.danger, Icons.schedule)
        : (l10n.lendingStatusActive, colors.accent, Icons.handshake_outlined);

    // Status and dates live under the title in a Wrap, and all actions sit
    // behind one overflow button, so the borrower name keeps the full row
    // width even at 320dp with large text.
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        record.borrowerName,
        style: isReturned
            ? theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              )
            : null,
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: HoomiSpacing.xs),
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
                if (record.lentDate != null)
                  HoomiMetaChip(
                    icon: Icons.call_made,
                    label: l10n.itemDetailLendingLentOn(
                      dateFormat.format(record.lentDate!),
                    ),
                  ),
                if (record.expectedReturnDate != null && !isReturned)
                  HoomiMetaChip(
                    icon: Icons.event_outlined,
                    color: overdue ? colors.danger : null,
                    label: l10n.itemDetailLendingDueOn(
                      dateFormat.format(record.expectedReturnDate!),
                    ),
                  ),
                if (record.returnedDate != null)
                  HoomiMetaChip(
                    icon: Icons.call_received,
                    label: l10n.itemDetailLendingReturnedOn(
                      dateFormat.format(record.returnedDate!.toLocal()),
                    ),
                  ),
              ],
            ),
            if (notes.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.xs),
              Text(notes, maxLines: 3, overflow: TextOverflow.ellipsis),
            ],
          ],
        ),
      ),
      trailing: !canReturn && onDelete == null
          ? null
          : PopupMenuButton<_LendingAction>(
              tooltip: l10n.itemDetailMoreActions,
              onSelected: (action) => switch (action) {
                _LendingAction.markReturned => onMarkReturned?.call(),
                _LendingAction.delete => onDelete?.call(),
              },
              itemBuilder: (context) => [
                if (canReturn)
                  PopupMenuItem(
                    value: _LendingAction.markReturned,
                    child: _MenuRow(
                      icon: Icons.assignment_return_outlined,
                      label: l10n.lendingMarkReturnedAction,
                    ),
                  ),
                if (onDelete != null)
                  PopupMenuItem(
                    value: _LendingAction.delete,
                    child: _MenuRow(
                      icon: Icons.delete_outline,
                      label: l10n.lendingDeleteAction,
                      color: theme.colorScheme.error,
                    ),
                  ),
              ],
            ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.icon, required this.label, this.color});

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: HoomiSpacing.sm),
        Flexible(
          child: Text(label, style: TextStyle(color: color)),
        ),
      ],
    );
  }
}

/// A lending record row with swipe and menu actions wired to
/// [lendingTabControllerProvider]: swipe start→end to mark returned, end→start
/// to delete, both confirmed first. Failures restore the row and show a
/// snackbar naming the action that failed.
class LendingRecordItem extends ConsumerWidget {
  const LendingRecordItem({
    super.key,
    required this.itemId,
    required this.record,
  });

  final String itemId;
  final LendingRecord record;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;
    final controller = ref.read(lendingTabControllerProvider(itemId).notifier);
    final perms = ref.watch(itemTabPermissionsProvider('lending'));
    final canReturn = perms.edit && !record.isReturned;
    final messenger = ScaffoldMessenger.of(context);

    Future<void> markReturned() async {
      final ok = await controller.markReturned(record.id);
      messenger
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              ok ? l10n.lendingReturnSuccess : l10n.lendingReturnError,
            ),
          ),
        );
    }

    Future<void> delete() async {
      final ok = await controller.deleteRecord(record.id);
      if (!ok) {
        messenger
          ..clearSnackBars()
          ..showSnackBar(SnackBar(content: Text(l10n.lendingDeleteError)));
      }
    }

    final deleteBackground = Container(
      alignment: AlignmentDirectional.centerEnd,
      color: colorScheme.error,
      padding: const EdgeInsetsDirectional.only(end: HoomiSpacing.md),
      child: Icon(Icons.delete_outline, color: colorScheme.onError),
    );

    final tile = LendingRecordTile(
      record: record,
      onMarkReturned: canReturn
          ? () async {
              final ok = await confirmLendingReturned(
                context,
                record.borrowerName,
              );
              if (ok == true) await markReturned();
            }
          : null,
      onDelete: perms.delete
          ? () async {
              final ok = await confirmLendingDelete(
                context,
                record.borrowerName,
              );
              if (ok == true) await delete();
            }
          : null,
    );
    if (!canReturn && !perms.delete) return tile;

    return Dismissible(
      // The key changes with the returned flag so the row rebuilds as a fresh
      // Dismissible after an optimistic "returned" flip.
      key: ValueKey('${record.id}-${record.isReturned}'),
      direction: !canReturn
          ? DismissDirection.endToStart
          : perms.delete
          ? DismissDirection.horizontal
          : DismissDirection.startToEnd,
      background: !canReturn
          ? deleteBackground
          : Container(
              alignment: AlignmentDirectional.centerStart,
              color: colorScheme.secondaryContainer,
              padding: const EdgeInsetsDirectional.only(start: HoomiSpacing.md),
              child: Icon(
                Icons.assignment_return_outlined,
                color: colorScheme.onSecondaryContainer,
              ),
            ),
      secondaryBackground: canReturn && perms.delete ? deleteBackground : null,
      confirmDismiss: (direction) async {
        final confirmed = await (direction == DismissDirection.startToEnd
            ? confirmLendingReturned(context, record.borrowerName)
            : confirmLendingDelete(context, record.borrowerName));
        return confirmed ?? false;
      },
      onDismissed: (direction) =>
          direction == DismissDirection.startToEnd ? markReturned() : delete(),
      child: tile,
    );
  }
}

Future<bool?> confirmLendingReturned(
  BuildContext context,
  String borrowerName,
) {
  final l10n = AppLocalizations.of(context)!;
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.lendingMarkReturnedAction),
      content: Text(l10n.itemDetailLendingReturnConfirmBody(borrowerName)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(l10n.lendingMarkReturnedAction),
        ),
      ],
    ),
  );
}

Future<bool?> confirmLendingDelete(BuildContext context, String borrowerName) {
  final l10n = AppLocalizations.of(context)!;
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(l10n.lendingDeleteDialogTitle),
      content: Text(l10n.lendingDeleteDialogBody(borrowerName)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(MaterialLocalizations.of(ctx).cancelButtonLabel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: Theme.of(ctx).colorScheme.error,
            foregroundColor: Theme.of(ctx).colorScheme.onError,
          ),
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(l10n.lendingDeleteConfirmAction),
        ),
      ],
    ),
  );
}

/// Opens the "lend this item" sheet.
Future<void> showLendItemSheet(BuildContext context, String itemId) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (_) => LendItemSheet(itemId: itemId),
  );
}
