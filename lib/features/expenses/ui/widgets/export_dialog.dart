import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/expenses_repository.dart';
import '../../models/transaction_query.dart';

/// Hands the exported CSV to the user (share sheet / "save to files").
typedef ExportCsvSink =
    Future<void> Function(String csv, String filename, Rect? origin);

Future<void> _shareCsv(String csv, String filename, Rect? origin) async {
  await Share.shareXFiles(
    [XFile.fromData(utf8.encode(csv), mimeType: 'text/csv', name: filename)],
    fileNameOverrides: [filename],
    // Required on iPad, where the share sheet is a popover.
    sharePositionOrigin: origin,
  );
}

/// One UI compliant export dialog for transactions.
///
/// Downloads the CSV for [filters] (or only [selectedIds]) and opens the
/// platform share sheet so the file can be saved or sent. [sink] replaces the
/// share sheet in tests.
Future<void> showExportDialog(
  BuildContext context, {
  required TransactionQuery filters,
  List<String>? selectedIds,
  @visibleForTesting ExportCsvSink? sink,
}) async {
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiOneUi.focusBlockRadius),
      ),
    ),
    builder: (ctx) => _ExportSheet(
      filters: filters,
      selectedIds: selectedIds,
      sink: sink ?? _shareCsv,
    ),
  );
}

class _ExportSheet extends ConsumerStatefulWidget {
  const _ExportSheet({
    required this.filters,
    required this.selectedIds,
    required this.sink,
  });

  final TransactionQuery filters;
  final List<String>? selectedIds;
  final ExportCsvSink sink;

  @override
  ConsumerState<_ExportSheet> createState() => _ExportSheetState();
}

class _ExportSheetState extends ConsumerState<_ExportSheet> {
  bool _exporting = false;
  bool _failed = false;

  bool get _hasSelection =>
      widget.selectedIds != null && widget.selectedIds!.isNotEmpty;

  Future<void> _export() async {
    if (_exporting) return;
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null || !box.hasSize
        ? null
        : box.localToGlobal(Offset.zero) & box.size;
    // Export returns every matching row; paging params do not apply.
    final query = {...widget.filters.toApiJson()}
      ..remove('page')
      ..remove('pageSize');
    if (_hasSelection) query['ids'] = widget.selectedIds;

    setState(() {
      _exporting = true;
      _failed = false;
    });
    try {
      final csv = await ref
          .read(expensesRepositoryProvider)
          .exportTransactionsCsv(query: query);
      final stamp = DateFormat('yyyyMMdd-HHmm').format(DateTime.now());
      await widget.sink(csv, 'hoomi-transactions-$stamp.csv', origin);
      if (!mounted) return;
      Navigator.of(context).pop();
    } catch (error, st) {
      printError(error, st, '[ExportDialog] export failed');
      if (!mounted) return;
      // Shown inline: a snackbar would sit behind the modal sheet.
      setState(() {
        _exporting = false;
        _failed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors =
        Theme.of(context).extension<HoomiColors>() ?? HoomiColors.light;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiOneUi.minimumSideMargin),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            Text(
              l10n.expensesTransactionsAllExport,
              style: HoomiOneUi.title(context),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              _hasSelection
                  ? l10n.expensesExportConfirmSelectedBody(
                      widget.selectedIds!.length,
                    )
                  : l10n.expensesExportConfirmBody,
              style: HoomiOneUi.body(context)?.copyWith(color: colors.inkMuted),
              textAlign: TextAlign.center,
            ),
            if (_failed) ...[
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.expensesExportError,
                style: HoomiOneUi.body(context)?.copyWith(color: colors.danger),
                textAlign: TextAlign.center,
              ),
            ],
            const SizedBox(height: HoomiSpacing.xl),
            FilledButton.icon(
              icon: _exporting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.download),
              onPressed: _exporting ? null : _export,
              label: Text(l10n.expensesTransactionsAllExport),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton(
              onPressed: _exporting ? null : () => Navigator.of(context).pop(),
              child: Text(l10n.commonCancel),
            ),
          ],
        ),
      ),
    );
  }
}
