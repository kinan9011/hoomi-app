import 'package:flutter/material.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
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
    final theme = Theme.of(context);
    final job = state.job;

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

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    statusLabel,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (state.status == ImportJobPollStatus.polling)
                  TextButton.icon(
                    onPressed: onCancel,
                    icon: const Icon(Icons.visibility_off_outlined),
                    label: Text(l10n.expensesImportJobStopTracking),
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
                style: theme.textTheme.bodyMedium,
              ),
              if (job.errorMessage.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  job.errorMessage,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.error,
                  ),
                ),
              ],
            ],
            if (pollError != null &&
                state.status != ImportJobPollStatus.completed) ...[
              const SizedBox(height: 8),
              Text(
                userErrorMessage(pollError, l10n.expensesImportJobPollError),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
            if (state.status == ImportJobPollStatus.cancelled &&
                job?.status != 'cancelled') ...[
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: onResume ?? onRetry,
                icon: const Icon(Icons.visibility_outlined),
                label: Text(l10n.expensesImportJobResume),
              ),
            ],
            if (state.status == ImportJobPollStatus.failed) ...[
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: Text(l10n.expensesImportJobRetry),
              ),
            ],
            if (state.status == ImportJobPollStatus.stalled) ...[
              const SizedBox(height: 12),
              Text(
                l10n.expensesImportJobStalled,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: onResume ?? onRetry,
                icon: const Icon(Icons.refresh),
                label: Text(l10n.expensesImportJobResume),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
