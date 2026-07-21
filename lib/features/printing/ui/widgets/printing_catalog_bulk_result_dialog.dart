import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/printing_models.dart';

/// Result of a bulk import. Stays on the catalog screen so the user can retry
/// just the failures; backend guarantees partial success.
class PrintingCatalogBulkResultDialog extends StatelessWidget {
  const PrintingCatalogBulkResultDialog({
    super.key,
    required this.result,
  });

  final CatalogBulkImportResult result;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final imported = result.imported.length;
    final skipped = result.skipped.length;
    final errors = result.errors.length;
    final nothing = imported + skipped + errors == 0;
    return AlertDialog(
      title: Text(l10n.printingCatalogBulkResults),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520, maxHeight: 480),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _Stat(label: l10n.printingCatalogBulkResultImported, value: imported, color: colors.accent),
                _Stat(label: l10n.printingCatalogBulkResultSkipped, value: skipped, color: colors.inkMuted),
                _Stat(label: l10n.printingCatalogBulkResultErrors, value: errors, color: colors.danger),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (nothing)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
                child: Text(
                  'No items processed.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            else
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    if (imported > 0)
                      _DetailSection(
                        title: l10n.printingCatalogBulkResultImported,
                        rows: result.imported
                            .map((r) => '${r.externalId} → ${r.id}')
                            .toList(growable: false),
                      ),
                    if (skipped > 0)
                      _DetailSection(
                        title: l10n.printingCatalogBulkResultSkipped,
                        rows: result.skipped
                            .map((r) => '${r.externalId} — ${r.reason}')
                            .toList(growable: false),
                      ),
                    if (errors > 0)
                      _DetailSection(
                        title: l10n.printingCatalogBulkResultErrors,
                        rows: result.errors
                            .map((r) => '${r.externalId} — ${r.error}')
                            .toList(growable: false),
                      ),
                  ],
                ),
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
  const _Stat({
    required this.label,
    required this.value,
    required this.color,
  });
  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) => Column(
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
        style: Theme.of(context).textTheme.bodySmall,
      ),
    ],
  );
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({required this.title, required this.rows});
  final String title;
  final List<String> rows;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final shown = rows.length <= 5 ? rows.length : 5;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
      child: ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
        title: Text('$title (${rows.length})'),
        subtitle: Text(
          rows.take(shown).join('\n'),
          style: Theme.of(context).textTheme.bodySmall,
          maxLines: shown,
          overflow: TextOverflow.ellipsis,
        ),
        children: rows.isEmpty
            ? const []
            : [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final row in rows)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: Text(
                            row,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                    ],
                  ),
                ),
                if (rows.length > shown)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
                    child: Text(
                      l10n.printingCatalogBulkResultTruncate(rows.length),
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
              ],
      ),
    );
  }
}
