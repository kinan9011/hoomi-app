import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/subscription_tracker_repository.dart';
import '../data/subscription_tracker_sync.dart';
import '../models/subscription_tracker_models.dart';
import 'widgets/subscription_form_utils.dart';

/// Target fields a CSV column can map to. Keys match the backend's
/// `autoMapHeaders` output.
const _importFields = <String>[
  'name',
  'amount',
  'currency',
  'billingCycle',
  'category',
  'provider',
  'startedAt',
  'nextBilling',
  'notes',
];

const _requiredFields = <String>['name', 'amount', 'currency', 'billingCycle'];

const _maxImportRows = 500;

String _normalizeHeader(String value) =>
    value.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), '');

/// Fallback for headers the backend's `autoMapping` leaves unmapped (it knows
/// English labels only, e.g. no "Betrag" or "next payment").
String? _guessField(String header) {
  return switch (_normalizeHeader(header)) {
    'name' || 'subscription' || 'service' || 'title' => 'name',
    'provider' || 'vendor' || 'company' => 'provider',
    'amount' || 'price' || 'cost' || 'betrag' || 'preis' => 'amount',
    'currency' || 'waehrung' || 'wahrung' => 'currency',
    'billingcycle' || 'cycle' || 'interval' || 'frequency' => 'billingCycle',
    'category' || 'kategorie' => 'category',
    'startdate' || 'startedat' || 'started' || 'start' => 'startedAt',
    'nextbilling' ||
    'nextbillingdate' ||
    'nextpayment' ||
    'nextpaymentdate' ||
    'renewal' ||
    'renewaldate' ||
    'duedate' ||
    'due' => 'nextBilling',
    'notes' || 'note' || 'comment' => 'notes',
    _ => null,
  };
}

enum _RowProblem { name, amount, currency, cycle, date }

class _MappedRows {
  const _MappedRows(this.valid, this.csvRows, this.problems);

  final List<TrackedSubscriptionCreate> valid;

  /// CSV line number (header = 1) of each entry in [valid].
  final List<int> csvRows;
  final List<(int, _RowProblem)> problems;
}

class SubscriptionTrackerImportScreen extends ConsumerStatefulWidget {
  const SubscriptionTrackerImportScreen({super.key});

  @override
  ConsumerState<SubscriptionTrackerImportScreen> createState() =>
      _SubscriptionTrackerImportScreenState();
}

class _SubscriptionTrackerImportScreenState
    extends ConsumerState<SubscriptionTrackerImportScreen> {
  static const int _maximumFileSize = 5 * 1024 * 1024;

  ImportPreview? _preview;
  Map<String, String> _mapping = const {};
  String? _filePath;
  String? _fileName;
  String? _errorMessage;
  bool _previewing = false;
  bool _committing = false;
  SubscriptionsImportResult? _result;
  List<int> _committedCsvRows = const [];

  bool get _busy => _previewing || _committing;

  Future<void> _pick() async {
    final l10n = AppLocalizations.of(context)!;
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: const ['csv'],
      allowMultiple: false,
      withData: false,
    );
    if (!mounted || result == null || result.files.isEmpty) return;

    final file = result.files.single;
    if (file.size > _maximumFileSize) {
      setState(() => _errorMessage = l10n.subTrackerImportFileTooLarge);
      return;
    }
    if (file.path == null) {
      setState(() => _errorMessage = l10n.subTrackerImportPathUnavailable);
      return;
    }
    setState(() {
      _filePath = file.path;
      _fileName = file.name;
      _errorMessage = null;
      _preview = null;
      _result = null;
    });
    await _previewNow();
  }

  Future<void> _previewNow() async {
    final path = _filePath;
    if (path == null || _busy) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _previewing = true;
      _errorMessage = null;
    });
    try {
      final preview = await ref
          .read(subscriptionTrackerRepositoryProvider)
          .importPreview(filePath: path);
      if (!mounted) return;
      setState(() {
        _preview = preview;
        _mapping = {
          for (final h in preview.headers)
            h: _importFields.contains(preview.autoMapping[h])
                ? preview.autoMapping[h]!
                : (_guessField(h) ?? ''),
        };
      });
    } catch (error) {
      if (!mounted) return;
      setState(
        () => _errorMessage = error is CsvTooLargeException
            ? l10n.subTrackerImportFileTooLarge
            : error is ForbiddenException
            ? l10n.stFormNoPermission
            : l10n.subTrackerImportPreviewError,
      );
    } finally {
      if (mounted) setState(() => _previewing = false);
    }
  }

  List<String> _missingRequired() {
    final mapped = _mapping.values.toSet();
    return [
      for (final f in _requiredFields)
        if (!mapped.contains(f)) f,
    ];
  }

  _MappedRows _mapRows(ImportPreview preview) {
    final valid = <TrackedSubscriptionCreate>[];
    final csvRows = <int>[];
    final problems = <(int, _RowProblem)>[];
    final rows = preview.rows.take(_maxImportRows).toList();
    final locale = Localizations.localeOf(context).toString();

    for (var r = 0; r < rows.length; r++) {
      final row = rows[r];
      final csvRow = r + 2;
      final values = <String, String>{};
      for (var i = 0; i < preview.headers.length && i < row.length; i++) {
        final field = _mapping[preview.headers[i]] ?? '';
        if (field.isNotEmpty) values[field] = row[i].trim();
      }

      final name = values['name'] ?? '';
      final amount = parseLocalizedAmount(
        values['amount'] ?? '',
        locale: locale,
      );
      final currency = (values['currency'] ?? '').toUpperCase();
      final cycle = normalizeImportCycle(values['billingCycle']);
      final rawStart = values['startedAt'] ?? '';
      final rawNext = values['nextBilling'] ?? '';
      final startedAt = rawStart.isEmpty
          ? calendarDateUtc(DateTime.now())
          : parseImportDate(rawStart);
      final explicitNext = rawNext.isEmpty ? null : parseImportDate(rawNext);

      final _RowProblem? problem = name.isEmpty
          ? _RowProblem.name
          : amount == null || amount <= 0
          ? _RowProblem.amount
          : !RegExp(r'^[A-Z]{3}$').hasMatch(currency)
          ? _RowProblem.currency
          : cycle == null
          ? _RowProblem.cycle
          : startedAt == null || (rawNext.isNotEmpty && explicitNext == null)
          ? _RowProblem.date
          : null;
      if (problem != null) {
        problems.add((csvRow, problem));
        continue;
      }

      final category = (values['category'] ?? '').trim();
      valid.add(
        TrackedSubscriptionCreate(
          name: name.length > 255 ? name.substring(0, 255) : name,
          provider: values['provider'] ?? '',
          category: category.isEmpty ? 'other' : category.toLowerCase(),
          amount: amount!,
          currency: currency,
          billingCycle: cycle!,
          nextBilling: explicitNext ?? nextRenewalFrom(startedAt!, cycle),
          startedAt: startedAt!,
          notes: values['notes'] ?? '',
        ),
      );
      csvRows.add(csvRow);
    }
    return _MappedRows(valid, csvRows, problems);
  }

  Future<void> _commit() async {
    final preview = _preview;
    if (preview == null || _busy) return;
    final l10n = AppLocalizations.of(context)!;
    final mapped = _mapRows(preview);
    if (_missingRequired().isNotEmpty || mapped.valid.isEmpty) return;

    setState(() {
      _committing = true;
      _errorMessage = null;
    });
    try {
      final result = await ref
          .read(subscriptionTrackerRepositoryProvider)
          .importCommit(rows: mapped.valid);
      if (!mounted) return;
      if (result.created > 0) {
        ref.read(subscriptionTrackerDataRevisionProvider.notifier).bump();
      }
      setState(() {
        _result = result;
        _committedCsvRows = mapped.csvRows;
        _preview = null;
      });
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              l10n.subTrackerImportResult(result.created, result.failed),
            ),
          ),
        );
    } catch (error) {
      if (!mounted) return;
      setState(
        () => _errorMessage = error is ForbiddenException
            ? l10n.stFormNoPermission
            : l10n.subTrackerImportCommitError,
      );
    } finally {
      if (mounted) setState(() => _committing = false);
    }
  }

  void _reset() {
    setState(() {
      _preview = null;
      _result = null;
      _filePath = null;
      _fileName = null;
      _errorMessage = null;
      _mapping = const {};
    });
  }

  String _fieldLabel(AppLocalizations l10n, String field) {
    return switch (field) {
      'name' => l10n.subTrackerName,
      'amount' => l10n.subTrackerAmount,
      'currency' => l10n.subTrackerCurrency,
      'billingCycle' => l10n.subTrackerBillingCycle,
      'category' => l10n.subTrackerCategory,
      'provider' => l10n.subTrackerProvider,
      'startedAt' => l10n.stFormStartDate,
      'nextBilling' => l10n.subTrackerNextBilling,
      'notes' => l10n.subTrackerNotes,
      _ => l10n.subTrackerImportUnmapped,
    };
  }

  String _problemLabel(AppLocalizations l10n, _RowProblem p) {
    return switch (p) {
      _RowProblem.name => l10n.stFormImportErrName,
      _RowProblem.amount => l10n.stFormImportErrAmount,
      _RowProblem.currency => l10n.stFormImportErrCurrency,
      _RowProblem.cycle => l10n.stFormImportErrCycle,
      _RowProblem.date => l10n.stFormImportErrDate,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final preview = _preview;
    final mapped = preview == null ? null : _mapRows(preview);
    final missing = preview == null ? const <String>[] : _missingRequired();
    final canCommit =
        mapped != null && missing.isEmpty && mapped.valid.isNotEmpty && !_busy;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.subTrackerImportTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      bottomNavigationBar: mapped == null
          ? null
          : HoomiFoldAwarePane(
              child: HoomiOneUiBottomActionBar(
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    minimumSize: const Size(64, 48),
                  ),
                  onPressed: canCommit ? _commit : null,
                  child: _committing
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          l10n.stFormImportCommitCount(mapped.valid.length),
                          textAlign: TextAlign.center,
                        ),
                ),
              ),
            ),
      body: HoomiFoldAwarePane(
        child: SafeArea(
          child: HoomiOneUiResponsiveContent(
            maxWidth: HoomiOneUi.formMaxContentWidth,
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
              children: [
                HoomiOneUiFormSection(
                  title: l10n.subTrackerImportPickFile,
                  description: l10n.subTrackerImportDescription,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FilledButton.tonalIcon(
                        style: FilledButton.styleFrom(
                          minimumSize: const Size(64, 48),
                        ),
                        icon: _previewing
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.upload_file),
                        onPressed: _busy ? null : _pick,
                        label: Text(
                          _fileName == null
                              ? l10n.subTrackerImportPickFile
                              : l10n.stFormImportChooseAnother,
                        ),
                      ),
                      if (_fileName != null) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        Row(
                          children: [
                            const Icon(Icons.description_outlined, size: 18),
                            const SizedBox(width: HoomiSpacing.xs),
                            Expanded(
                              child: Text(
                                _fileName!,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurfaceVariant,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: HoomiSpacing.md),
                  HoomiInlineErrorBanner(
                    message: _errorMessage!,
                    retryLabel: l10n.retry,
                    onRetry: _filePath == null ? _pick : _previewNow,
                  ),
                ],
                if (preview != null && mapped != null)
                  _buildPreview(context, l10n, preview, mapped, missing),
                if (_result != null) _buildResult(context, l10n, _result!),
                const SizedBox(height: HoomiSpacing.xl2),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPreview(
    BuildContext context,
    AppLocalizations l10n,
    ImportPreview preview,
    _MappedRows mapped,
    List<String> missing,
  ) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final sample = preview.rows.isEmpty ? const <String>[] : preview.rows.first;
    return HoomiOneUiFormSection(
      title: l10n.subTrackerImportPreview,
      description: l10n.subTrackerImportRows(preview.totalRows),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < preview.headers.length; i++) ...[
            _ColumnMapping(
              header: preview.headers[i],
              sample: i < sample.length ? sample[i] : '',
              value: _mapping[preview.headers[i]] ?? '',
              fieldLabel: (f) => _fieldLabel(l10n, f),
              onChanged: _busy
                  ? null
                  : (field) => setState(() {
                      _mapping = {
                        for (final e in _mapping.entries)
                          // One column per field: picking a field elsewhere
                          // unmaps it from the previous column.
                          e.key: e.key == preview.headers[i]
                              ? field
                              : (field.isNotEmpty && e.value == field
                                    ? ''
                                    : e.value),
                      };
                    }),
            ),
            const SizedBox(height: HoomiSpacing.sm),
          ],
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.stFormImportDefaultsNote,
            style: theme.textTheme.bodySmall?.copyWith(color: colors.inkMuted),
          ),
          const SizedBox(height: HoomiSpacing.md),
          if (missing.isNotEmpty)
            _Notice(
              icon: Icons.error_outline,
              color: theme.colorScheme.error,
              text: l10n.stFormImportMissingColumns(
                missing.map((f) => _fieldLabel(l10n, f)).join(', '),
              ),
            )
          else ...[
            _Notice(
              icon: Icons.check_circle_outline,
              color: colors.success,
              text: l10n.stFormImportReady(mapped.valid.length),
            ),
            if (preview.totalRows > _maxImportRows) ...[
              const SizedBox(height: HoomiSpacing.sm),
              _Notice(
                icon: Icons.info_outline,
                color: colors.warning,
                text: l10n.stFormImportTruncated(
                  _maxImportRows,
                  preview.totalRows,
                ),
              ),
            ],
            if (mapped.problems.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              _Notice(
                icon: Icons.warning_amber_rounded,
                color: colors.warning,
                text: l10n.stFormImportSkipped(mapped.problems.length),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              for (final (row, problem) in mapped.problems.take(10))
                Padding(
                  padding: const EdgeInsetsDirectional.only(
                    start: HoomiSpacing.xl,
                    top: 2,
                  ),
                  child: Text(
                    l10n.subTrackerImportRowError(
                      row,
                      _problemLabel(l10n, problem),
                    ),
                    style: theme.textTheme.bodySmall,
                  ),
                ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildResult(
    BuildContext context,
    AppLocalizations l10n,
    SubscriptionsImportResult result,
  ) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    int csvRow(int serverRow) =>
        serverRow >= 1 && serverRow <= _committedCsvRows.length
        ? _committedCsvRows[serverRow - 1]
        : serverRow;
    return HoomiOneUiFormSection(
      title: l10n.subTrackerImportResult(result.created, result.failed),
      description: '',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (result.errors.isNotEmpty) ...[
            Text(
              l10n.stFormImportFailedRows,
              style: theme.textTheme.titleSmall?.copyWith(color: colors.danger),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            for (final e in result.errors.take(20))
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  l10n.subTrackerImportRowError(csvRow(e.row), e.message),
                  style: theme.textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: HoomiSpacing.md),
          ],
          if (result.created > 0)
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size(64, 48)),
              onPressed: () => context.go(Routes.subscriptionTrackerAll_),
              child: Text(l10n.stFormImportViewList),
            ),
          const SizedBox(height: HoomiSpacing.sm),
          OutlinedButton(
            style: OutlinedButton.styleFrom(minimumSize: const Size(64, 48)),
            onPressed: () {
              _reset();
              _pick();
            },
            child: Text(l10n.stFormImportChooseAnother),
          ),
        ],
      ),
    );
  }
}

class _ColumnMapping extends StatelessWidget {
  const _ColumnMapping({
    required this.header,
    required this.sample,
    required this.value,
    required this.fieldLabel,
    required this.onChanged,
  });

  final String header;
  final String sample;
  final String value;
  final String Function(String field) fieldLabel;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    // Header + sample above a full-width picker: a header/picker Row squeezed
    // long German/Arabic labels into one letter per line at 320dp.
    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.bgRaised,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            header.isEmpty ? '—' : header,
            style: theme.textTheme.titleSmall,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (sample.isNotEmpty)
            Text(
              sample,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          const SizedBox(height: HoomiSpacing.sm),
          DropdownButtonFormField<String>(
            key: ValueKey('import.$header.$value'),
            initialValue: value,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.stFormImportMapsTo,
              isDense: true,
            ),
            items: [
              DropdownMenuItem(
                value: '',
                child: Text(
                  l10n.subTrackerImportUnmapped,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              for (final f in _importFields)
                DropdownMenuItem(
                  value: f,
                  child: Text(
                    _requiredFields.contains(f)
                        ? l10n.stFormRequiredMark(fieldLabel(f))
                        : fieldLabel(f),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: onChanged == null ? null : (v) => onChanged!(v ?? ''),
          ),
        ],
      ),
    );
  }
}

class _Notice extends StatelessWidget {
  const _Notice({required this.icon, required this.color, required this.text});

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: HoomiSpacing.sm),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
        ),
      ],
    );
  }
}
