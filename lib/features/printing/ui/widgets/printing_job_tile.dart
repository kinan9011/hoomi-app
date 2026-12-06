import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../models/printing_models.dart';

/// Glass tile for a print job: status pill and a popup menu for edit/delete.
/// Keeps its 16 px side margin so callers can place it straight in a list.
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
    // The status pill text is part of the tile's semantics already.
    return Semantics(
      container: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.xs,
        ),
        child: GlassCard(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 10, 4, 10),
          child: Row(
            children: [
              HThumb(
                icon: Icons.print_outlined,
                hue: HoomiModule.printing.hue,
                size: 44,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      job.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 16, weight: FontWeight.w700),
                    ),
                    _buildSubtitle(context),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        _statusPill(job.status, context),
                        if (job.reviewReason != null)
                          PrintingJobReviewBadge(reason: job.reviewReason!),
                      ],
                    ),
                  ],
                ),
              ),
              _buildPopupMenu(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSubtitle(BuildContext context) {
    final g = context.glass;
    final weightText = job.weightUsed > 0
        ? '${job.weightUsed.toStringAsFixed(0)}g'
        : null;
    final durationText = job.durationMins > 0 ? '${job.durationMins}m' : null;
    final dateText = job.printedAt != null
        ? DateFormat.yMMMd(
            Localizations.localeOf(context).toString(),
          ).format(job.printedAt!)
        : null;

    final parts = <String>[?dateText, ?weightText, ?durationText];
    if (parts.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Text(
        parts.join(' · '),
        style: hText(context, 14, color: g.inkSoft),
      ),
    );
  }

  Widget _statusPill(String status, BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final (label, tone) = switch (status) {
      'completed' => (l10n.printingJobStatusCompleted, HTone.ok),
      'failed' => (l10n.printingJobStatusFailed, HTone.danger),
      'cancelled' => (l10n.printingJobStatusCancelled, null),
      'in_progress' => (l10n.printingJobStatusInProgress, HTone.info),
      _ => (status, null),
    };
    if (tone != null) return HPill(label: label, tone: tone);
    final g = context.glass;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 4, 10, 4),
      decoration: BoxDecoration(
        color: g.field,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: hText(context, 12.5, weight: FontWeight.w700, color: g.inkMuted),
      ),
    );
  }

  Widget _buildPopupMenu(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return PopupMenuButton<String>(
      tooltip: MaterialLocalizations.of(context).showMenuTooltip,
      icon: Icon(Icons.more_vert, color: context.glass.inkSoft),
      onSelected: (value) {
        if (value == 'edit') {
          onEdit();
        } else if (value == 'delete') {
          onDelete();
        }
      },
      itemBuilder: (context) {
        final danger = context.glass.danger.fg;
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
              leading: Icon(Icons.delete_outline, color: danger),
              title: Text(
                l10n.printingJobDeleteMenu,
                style: TextStyle(color: danger),
              ),
              dense: true,
            ),
          ),
        ];
      },
    );
  }
}

/// "Needs review" pill for an auto-charged job the server is unsure about.
/// Tapping opens the Needs attention screen, where it can be confirmed or
/// moved to another spool. The reason is free text: shown, never parsed.
class PrintingJobReviewBadge extends StatelessWidget {
  const PrintingJobReviewBadge({super.key, required this.reason});

  final String reason;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Semantics(
      button: true,
      hint: reason,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => context.push(Routes.printingAttention_),
        child: HPill(
          label: l10n.printingJobNeedsReview,
          tone: HTone.warn,
          icon: Icons.error_outline_rounded,
        ),
      ),
    );
  }
}
