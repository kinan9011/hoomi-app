import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';

/// Result of a bulk import. Stays on the catalog screen so the user can retry
/// just the failures; backend guarantees partial success.
class PrintingCatalogBulkResultDialog extends StatelessWidget {
  const PrintingCatalogBulkResultDialog({super.key, required this.result});

  final CatalogBulkImportResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final imported = result.imported.length;
    final skipped = result.skipped.length;
    final errors = result.errors.length;
    final conflicts = result.conflicts.length;
    return AlertDialog(
      title: Text(l10n.printingCatalogBulkResults),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Expanded cells: long German/Arabic labels must not push the
            // three counters past the narrow dialog width.
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Stat(
                  label: l10n.printingCatalogBulkResultImported,
                  value: imported,
                  color: colors.accent,
                ),
                _Stat(
                  label: l10n.printingCatalogBulkResultSkipped,
                  value: skipped + conflicts,
                  color: colors.inkMuted,
                ),
                _Stat(
                  label: l10n.printingCatalogBulkResultErrors,
                  value: errors,
                  color: colors.danger,
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (imported > 0)
              _DetailBlock(
                title: l10n.printingCatalogBulkResultImported,
                rows: result.imported
                    .map((r) => r.externalId)
                    .toList(growable: false),
              ),
            if (skipped > 0)
              _DetailBlock(
                title: l10n.printingCatalogBulkResultSkipped,
                rows: result.skipped
                    .map(
                      (r) =>
                          '${r.externalId} — ${r.reason == 'already_imported' ? l10n.printingImportDuplicateProblem : r.reason}',
                    )
                    .toList(growable: false),
              ),
            // Name clashes are reported by the backend in their own bucket;
            // they used to be dropped from the summary entirely.
            if (conflicts > 0)
              _DetailBlock(
                title: l10n.printingCatalogBulkResultConflicts,
                rows: result.conflicts
                    .map(
                      (c) =>
                          l10n.printingImportNameConflictTitle(c.existing.name),
                    )
                    .toList(growable: false),
              ),
            if (errors > 0)
              _DetailBlock(
                title: l10n.printingCatalogBulkResultErrors,
                rows: result.errors
                    .map(
                      (r) =>
                          '${r.externalId} — ${switch (r.code) {
                            'validation_failed' => l10n.printingCatalogImportErrorValidation,
                            'invalid_filament' => l10n.printingCatalogImportErrorInvalid,
                            'import_failed' => l10n.printingCatalogImportErrorFailed,
                            _ => r.error,
                          }}',
                    )
                    .toList(growable: false),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.printingCatalogBulkResultClose),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, required this.color});
  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$value',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    ),
  );
}

class _DetailBlock extends StatelessWidget {
  const _DetailBlock({required this.title, required this.rows});
  final String title;
  final List<String> rows;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cap = 10;
    final shown = rows.length <= cap ? rows : rows.take(cap).toList();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$title (${rows.length})',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          for (final row in shown)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 1),
              child: Text(row, style: Theme.of(context).textTheme.bodySmall),
            ),
          if (rows.length > cap)
            Text(
              l10n.printingCatalogBulkResultTruncate(rows.length),
              style: Theme.of(context).textTheme.labelSmall,
            ),
        ],
      ),
    );
  }
}
