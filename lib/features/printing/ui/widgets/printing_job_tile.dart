import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';

/// List tile for a print job with status badge and popup menu for edit/delete.
class PrintingJobTile extends StatelessWidget {
  const PrintingJobTile({
    super.key,
    required this.job,
    required this.onEdit,
    required this.onDelete,
  });

  final PrintJobOut job;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;

    // The status badge text is part of the tile's semantics already.
    return Semantics(
      container: true,
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(color: colors.outline.withValues(alpha: 0.1)),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).shadowColor.withValues(alpha: 0.02),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.xs,
          ),
          leading: Container(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            ),
            child: Icon(Icons.print_outlined, color: colors.primary),
          ),
          title: Text(
            job.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          ),
          subtitle: _buildSubtitle(context, colors, textTheme),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _statusBadge(job.status, colors, context),
              _buildPopupMenu(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubtitle(
    BuildContext context,
    HoomiColors colors,
    TextTheme textTheme,
  ) {
    final weightText = job.weightUsed > 0
        ? '${job.weightUsed.toStringAsFixed(0)}g'
        : null;
    final durationText = job.durationMins > 0 ? '${job.durationMins}m' : null;
    final dateText = job.printedAt != null
        ? DateFormat.yMMMd(
            Localizations.localeOf(context).toString(),
          ).format(job.printedAt!)
        : null;

    final parts = <String>[];
    if (dateText != null) parts.add(dateText);
    if (weightText != null) parts.add(weightText);
    if (durationText != null) parts.add(durationText);

    if (parts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: 4.0),
      child: Wrap(
        spacing: HoomiSpacing.sm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: parts.map((part) {
          final isFirst = part == parts.first;
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!isFirst) ...[
                Container(
                  width: 4,
                  height: 4,
                  margin: const EdgeInsetsDirectional.only(
                    end: HoomiSpacing.sm,
                  ),
                  decoration: BoxDecoration(
                    color: colors.inkMuted.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                ),
              ],
              Text(
                part,
                style: textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  color: colors.inkSoft,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _statusBadge(String status, HoomiColors colors, BuildContext context) {
    final Color badgeColor;
    final l10n = AppLocalizations.of(context)!;
    String displayStatus = status;

    switch (status) {
      case 'completed':
        badgeColor = colors.success;
        displayStatus = l10n.printingJobStatusCompleted;
        break;
      case 'failed':
        badgeColor = colors.danger;
        displayStatus = l10n.printingJobStatusFailed;
        break;
      case 'cancelled':
        badgeColor = colors.inkMuted;
        displayStatus = l10n.printingJobStatusCancelled;
        break;
      case 'in_progress':
        badgeColor = colors.info;
        displayStatus = l10n.printingJobStatusInProgress;
        break;
      default:
        badgeColor = colors.inkMuted;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        border: Border.all(color: badgeColor.withValues(alpha: 0.3)),
      ),
      child: Text(
        displayStatus,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w700,
          color: badgeColor,
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  Widget _buildPopupMenu(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PopupMenuButton<String>(
      tooltip: MaterialLocalizations.of(context).showMenuTooltip,
      icon: Icon(
        Icons.more_vert,
        color: Theme.of(context).extension<HoomiColors>()!.inkSoft,
      ),
      onSelected: (value) {
        if (value == 'edit') {
          onEdit();
        } else if (value == 'delete') {
          onDelete();
        }
      },
      itemBuilder: (context) {
        final colors = Theme.of(context).extension<HoomiColors>()!;
        return [
          PopupMenuItem<String>(
            value: 'edit',
            child: ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: Text(l10n.printingJobEditMenu),
              dense: true,
            ),
          ),
          PopupMenuItem<String>(
            value: 'delete',
            child: ListTile(
              leading: Icon(Icons.delete_outline, color: colors.danger),
              title: Text(
                l10n.printingJobDeleteMenu,
                style: TextStyle(color: colors.danger),
              ),
              dense: true,
            ),
          ),
        ];
      },
    );
  }
}
