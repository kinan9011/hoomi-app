import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_csv_import_controller.dart';
import '../models/utilities_models.dart';

const _requiredHeader = ['readingAt', 'value', 'readingType'];
const _optionalHeader = ['source', 'deviceId', 'note'];

String _csvTemplate() {
  final buf = StringBuffer();
  buf.writeln([..._requiredHeader, ..._optionalHeader].join(','));
  buf.writeln('2026-01-01T00:00:00Z,1000,cumulative,manual,,first reading');
  buf.writeln('2026-02-01T00:00:00Z,1100,cumulative,manual,,second reading');
  return buf.toString();
}

List<String> _splitLine(String line) {
  final out = <String>[];
  final buf = StringBuffer();
  var inQuotes = false;
  for (var i = 0; i < line.length; i++) {
    final c = line[i];
    if (inQuotes) {
      if (c == '"') {
        if (i + 1 < line.length && line[i + 1] == '"') {
          buf.write('"');
          i++;
        } else {
          inQuotes = false;
        }
      } else {
        buf.write(c);
      }
    } else {
      if (c == ',') {
        out.add(buf.toString());
        buf.clear();
      } else if (c == '"' && buf.isEmpty) {
        inQuotes = true;
      } else {
        buf.write(c);
      }
    }
  }
  out.add(buf.toString());
  return out;
}

List<List<String>> _parseRows(String text) {
  final lines = const LineSplitter()
      .convert(text)
      .where((l) => l.trim().isNotEmpty)
      .toList();
  if (lines.length <= 1) return const [];
  final rows = <List<String>>[];
  for (var i = 1; i < lines.length; i++) {
    rows.add(_splitLine(lines[i]));
  }
  return rows;
}

List<String> _missing(List<String> required, List<String> header) {
  return required.where((k) => !header.contains(k)).toList(growable: false);
}

class _CsvImportResultSnapshot {
  const _CsvImportResultSnapshot({
    required this.imported,
    required this.failed,
    required this.total,
  });
  final int imported;
  final List<ImportRowError> failed;
  final int total;
}

class UtilitiesCsvImportSheet extends ConsumerStatefulWidget {
  const UtilitiesCsvImportSheet({super.key, required this.meterId});

  final String meterId;

  @override
  ConsumerState<UtilitiesCsvImportSheet> createState() =>
      _UtilitiesCsvImportSheetState();
}

class _UtilitiesCsvImportSheetState
    extends ConsumerState<UtilitiesCsvImportSheet> {
  final _pasteController = TextEditingController();
  final _scrollController = ScrollController();

  String _text = '';
  _CsvImportResultSnapshot? _snapshot;

  @override
  void initState() {
    super.initState();
    _pasteController.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _pasteController.removeListener(_onTextChanged);
    _pasteController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final next = _pasteController.text;
    if (next == _text) return;
    setState(() {
      _text = next;
      _snapshot = null;
    });
  }

  Future<void> _submit(AppLocalizations l10n) async {
    final text = _pasteController.text;
    if (text.trim().isEmpty) return;
    FocusScope.of(context).unfocus();
    try {
      final result = await ref
          .read(csvImportControllerProvider.notifier)
          .importFromText(widget.meterId, text);
      if (!mounted) return;
      setState(() {
        _snapshot = _CsvImportResultSnapshot(
          imported: result.imported,
          failed: result.failed,
          total: result.total,
        );
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.utilitiesCsvImportSuccess)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.utilitiesCsvImportFailure)));
    }
  }

  Future<void> _downloadTemplate() async {
    await Clipboard.setData(ClipboardData(text: _csvTemplate()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          AppLocalizations.of(context)!.utilitiesCsvImportDownloadTemplate,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(csvImportControllerProvider);
    final submitting = state.status == CsvImportStatus.submitting;
    final parsing = state.status == CsvImportStatus.parsing;

    final lines = _text.trim().isEmpty
        ? const <String>[]
        : const LineSplitter().convert(_text);
    final headerRow = lines.isEmpty
        ? const <String>[]
        : _splitLine(lines.first).map(normalizeCsvHeader).toList();
    final rows = _parseRows(_text);
    final missing = headerRow.isEmpty
        ? const <String>[]
        : _missing(_requiredHeader, headerRow);
    final preview = rows.length > 10 ? rows.sublist(0, 10) : rows;
    final headerError = state.error is CsvImportHeaderException
        ? (missing.isNotEmpty
              ? l10n.utilitiesCsvImportHeaderMissing(missing.join(', '))
              : l10n.utilitiesCsvImportFailure)
        : null;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.utilitiesCsvImportTitle,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: colors.ink,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: submitting || parsing ? null : _downloadTemplate,
                  icon: const Icon(Icons.download_outlined, size: 18),
                  label: Text(l10n.utilitiesCsvImportDownloadTemplate),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.utilitiesCsvImportHint,
              style: TextStyle(fontSize: 13, color: colors.inkMuted),
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.utilitiesCsvImportPasteLabel,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: colors.inkSoft,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            TextField(
              controller: _pasteController,
              maxLines: 8,
              minLines: 4,
              enabled: !submitting && !parsing,
              style: TextStyle(
                fontSize: 13,
                fontFamily: 'monospace',
                color: colors.ink,
              ),
              decoration: InputDecoration(
                hintText: _csvTemplate().split('\n').first,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            _HeaderStatus(
              headerValid: headerRow.isEmpty ? null : missing.isEmpty,
              missing: missing,
              l10n: l10n,
              colors: colors,
              serverError: headerError,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.utilitiesCsvImportPreviewTitle,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: colors.inkSoft,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            _PreviewTable(header: headerRow, rows: preview, colors: colors),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.utilitiesCsvImportRowSummary(rows.length),
              style: TextStyle(fontSize: 12, color: colors.inkMuted),
            ),
            if (_snapshot != null) ...[
              const SizedBox(height: HoomiSpacing.md),
              _ResultBlock(snapshot: _snapshot!, l10n: l10n, colors: colors),
            ],
            const SizedBox(height: HoomiSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: submitting || parsing
                        ? null
                        : () => Navigator.pop(context),
                    child: Text(l10n.utilitiesCsvImportCancelAction),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed:
                        submitting ||
                            parsing ||
                            headerRow.isEmpty ||
                            missing.isNotEmpty
                        ? null
                        : () => _submit(l10n),
                    child: submitting || parsing
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colors.accentInk,
                            ),
                          )
                        : Text(
                            parsing
                                ? l10n.utilitiesCsvImportParsing
                                : l10n.utilitiesCsvImportSubmitAction,
                          ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
          ],
        ),
      ),
    );
  }
}

class _HeaderStatus extends StatelessWidget {
  const _HeaderStatus({
    required this.headerValid,
    required this.missing,
    required this.l10n,
    required this.colors,
    required this.serverError,
  });

  final bool? headerValid;
  final List<String> missing;
  final AppLocalizations l10n;
  final HoomiColors colors;
  final String? serverError;

  @override
  Widget build(BuildContext context) {
    final msg =
        serverError ??
        (missing.isNotEmpty
            ? l10n.utilitiesCsvImportHeaderMissing(missing.join(', '))
            : (headerValid == true
                  ? l10n.utilitiesCsvImportHeaderValid
                  : null));
    final color = serverError != null || missing.isNotEmpty
        ? colors.danger
        : headerValid == true
        ? colors.success
        : colors.inkMuted;
    final icon = missing.isNotEmpty || serverError != null
        ? Icons.error_outline
        : headerValid == true
        ? Icons.check_circle_outline
        : Icons.info_outline;
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.sm),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              msg ?? '—',
              style: TextStyle(fontSize: 13, color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewTable extends StatelessWidget {
  const _PreviewTable({
    required this.header,
    required this.rows,
    required this.colors,
  });

  final List<String> header;
  final List<List<String>> rows;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    if (header.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        decoration: BoxDecoration(
          color: colors.surfaceAlt,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        ),
        child: Text(
          '—',
          style: TextStyle(fontSize: 13, color: colors.inkMuted),
        ),
      );
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: HoomiSpacing.md,
        dataRowMinHeight: 32,
        dataRowMaxHeight: 36,
        headingRowHeight: 32,
        headingTextStyle: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: colors.inkSoft,
        ),
        dataTextStyle: TextStyle(fontSize: 12, color: colors.ink),
        columns: header
            .map((h) => DataColumn(label: Text(h)))
            .toList(growable: false),
        rows: rows
            .map((row) {
              return DataRow(
                cells: header
                    .asMap()
                    .entries
                    .map((entry) {
                      final i = entry.key;
                      final value = i < row.length ? row[i] : '';
                      return DataCell(Text(value));
                    })
                    .toList(growable: false),
              );
            })
            .toList(growable: false),
      ),
    );
  }
}

class _ResultBlock extends StatelessWidget {
  const _ResultBlock({
    required this.snapshot,
    required this.l10n,
    required this.colors,
  });

  final _CsvImportResultSnapshot snapshot;
  final AppLocalizations l10n;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.utilitiesCsvImportResultImported(snapshot.imported),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: snapshot.imported > 0 ? colors.success : colors.ink,
            ),
          ),
          Text(
            l10n.utilitiesCsvImportResultFailed(snapshot.failed.length),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: snapshot.failed.isEmpty ? colors.ink : colors.danger,
            ),
          ),
          if (snapshot.failed.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.utilitiesCsvImportResultErrorsTitle,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: colors.inkSoft,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            ...snapshot.failed.map(
              (e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 1),
                child: Text(
                  'row ${e.row}: ${e.error}',
                  style: TextStyle(fontSize: 12, color: colors.danger),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
