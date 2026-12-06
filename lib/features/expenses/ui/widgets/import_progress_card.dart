import 'package:flutter/material.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/expenses/data/import_job_status_controller.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

/// Phase 22 (v2.3): progress card for an async import job.
///
/// Shows:
///   - rowsProcessed / totalRows progress bar
///   - inserted / skipped / failed counters
///   - errorMessage on failure
///   - retry CTA when status == failed (server re-runs the job)
///   - "stop tracking" CTA when status == polling (the server job keeps
///     running — there is no server-side cancel endpoint)
///   - "stalled" inline error + resume CTA when polling stops making progress
///     or keeps failing; resume only restarts polling (the backend rejects
///     retry with 409 for jobs that are still pending/processing)
///   - the last polling error, so connectivity problems are visible
class ImportProgressCard extends StatelessWidget {
  const ImportProgressCard({
    super.key,
    required this.state,
    required this.onRetry,
    required this.onCancel,
    this.onResume,
  });

  final ImportJobPollState state;
  final Future<void> Function() onRetry;
  final VoidCallback onCancel;

  /// Restart polling after a stall / stop. Falls back to [onRetry].
  final VoidCallback? onResume;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final job = state.job;
    final danger = hText(context, 14, color: g.danger.fg);

    final statusLabel = switch (state.status) {
      ImportJobPollStatus.idle => l10n.expensesImportJobQueued,
      ImportJobPollStatus.polling => l10n.expensesImportJobProcessing,
      ImportJobPollStatus.completed => l10n.expensesImportJobCompleted,
      ImportJobPollStatus.failed => l10n.expensesImportJobFailed,
      ImportJobPollStatus.stalled => l10n.expensesImportJobStalledTitle,
      ImportJobPollStatus.cancelled =>
        job?.status == 'cancelled'
            ? l10n.expensesImportJobCancelled
            : l10n.expensesImportJobStoppedTracking,
    };
    final pollError = state.lastError;

    final total = job?.totalRows ?? 0;
    final processed = job?.rowsProcessed ?? 0;
    final fraction = total > 0 ? (processed / total).clamp(0.0, 1.0) : 0.0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    statusLabel,
                    style: hText(context, 17, weight: FontWeight.w800),
                  ),
                ),
                if (state.status == ImportJobPollStatus.polling)
                  HButton.ghost(
                    small: true,
                    icon: Icons.visibility_off_rounded,
                    label: l10n.expensesImportJobStopTracking,
                    onPressed: onCancel,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (job == null && state.status == ImportJobPollStatus.polling)
              const LinearProgressIndicator(),
            if (job != null) ...[
              LinearProgressIndicator(
                // Indeterminate only while work is still ongoing.
                value: state.status == ImportJobPollStatus.polling
                    ? (fraction == 0 ? null : fraction)
                    : (total > 0 ? fraction : 1.0),
              ),
              const SizedBox(height: 12),
              Text(
                l10n.expensesImportJobProgress(
                  processed,
                  total,
                  job.inserted,
                  job.skipped,
                  job.failed,
                ),
                style: hText(context, 14, color: g.inkSoft),
              ),
              if (job.errorMessage.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(job.errorMessage, style: danger),
              ],
            ],
            if (pollError != null &&
                state.status != ImportJobPollStatus.completed) ...[
              const SizedBox(height: 8),
              Text(
                userErrorMessage(pollError, l10n.expensesImportJobPollError),
                style: hText(context, 13, color: g.danger.fg),
              ),
            ],
            if (state.status == ImportJobPollStatus.cancelled &&
                job?.status != 'cancelled') ...[
              const SizedBox(height: 12),
              HButton.glass(
                icon: Icons.visibility_rounded,
                label: l10n.expensesImportJobResume,
                onPressed: onResume ?? onRetry,
              ),
            ],
            if (state.status == ImportJobPollStatus.failed) ...[
              const SizedBox(height: 12),
              HButton(
                icon: Icons.refresh_rounded,
                label: l10n.expensesImportJobRetry,
                onPressed: onRetry,
              ),
            ],
            if (state.status == ImportJobPollStatus.stalled) ...[
              const SizedBox(height: 12),
              Text(l10n.expensesImportJobStalled, style: danger),
              const SizedBox(height: 12),
              HButton(
                icon: Icons.refresh_rounded,
                label: l10n.expensesImportJobResume,
                onPressed: onResume ?? onRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
