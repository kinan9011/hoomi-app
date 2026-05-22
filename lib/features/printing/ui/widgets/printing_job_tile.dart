import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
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

    return Semantics(
      label: '${job.name}, status: ${job.status}',
      child: ListTile(
        minTileHeight: 44,
        title: Text(job.name, style: textTheme.titleSmall),
        subtitle: _buildSubtitle(context, colors, textTheme),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _statusBadge(job.status, colors),
            _buildPopupMenu(context),
          ],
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
    final durationText = job.durationMins > 0
        ? '${job.durationMins}min'
        : null;

    if (weightText == null && durationText == null) {
      return const SizedBox.shrink();
    }

    return Wrap(
      spacing: HoomiSpacing.xs,
      children: [
        if (weightText != null)
          Text(
            weightText,
            style: textTheme.bodySmall?.copyWith(
              fontSize: 13,
              color: colors.inkSoft,
            ),
          ),
        if (durationText != null)
          Text(
            durationText,
            style: textTheme.bodySmall?.copyWith(
              fontSize: 13,
              color: colors.inkSoft,
            ),
          ),
      ],
    );
  }

  Widget _statusBadge(String status, HoomiColors colors) {
    final Color badgeColor;
    switch (status) {
      case 'completed':
        badgeColor = colors.success;
      case 'failed':
        badgeColor = colors.danger;
      case 'in_progress':
        badgeColor = colors.info;
      default:
        badgeColor = colors.inkMuted;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: badgeColor,
        ),
      ),
    );
  }

  Widget _buildPopupMenu(BuildContext context) {
    return PopupMenuButton<String>(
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
          const PopupMenuItem<String>(
            value: 'edit',
            child: Text('Edit job'),
          ),
          PopupMenuItem<String>(
            value: 'delete',
            child: Text(
              'Delete job',
              style: TextStyle(color: colors.danger),
            ),
          ),
        ];
      },
    );
  }
}
