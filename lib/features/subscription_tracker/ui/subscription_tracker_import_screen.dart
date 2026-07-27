import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/subscription_tracker_list_controller.dart';
import '../data/subscription_tracker_repository.dart';
import '../data/subscription_tracker_stats_provider.dart';
import '../models/subscription_tracker_models.dart';

class SubscriptionTrackerImportScreen extends ConsumerStatefulWidget {
  const SubscriptionTrackerImportScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  ConsumerState<SubscriptionTrackerImportScreen> createState() =>
      _SubscriptionTrackerImportScreenState();
}

class _SubscriptionTrackerImportScreenState
    extends ConsumerState<SubscriptionTrackerImportScreen> {
  static const int _maximumFileSize = 5 * 1024 * 1024;

  ImportPreview? _preview;
  String? _filePath;
  String? _fileName;
  String? _errorMessage;
  bool _previewing = false;
  bool _committing = false;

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
    });
  }

  Future<void> _previewNow() async {
    final path = _filePath;
    if (path == null || _previewing || _committing) return;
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
      setState(() => _preview = preview);
    } catch (_) {
      if (!mounted) return;
      setState(() => _errorMessage = l10n.subTrackerImportPreviewError);
    } finally {
      if (mounted) setState(() => _previewing = false);
    }
  }

  Future<void> _commit() async {
    final preview = _preview;
    if (preview == null || _previewing || _committing) return;
    final l10n = AppLocalizations.of(context)!;
    final rows = _mapRows(preview);
    if (rows == null) {
      setState(
        () => _errorMessage = preview.rows.length != preview.totalRows
            ? l10n.subTrackerImportPreviewIncomplete
            : l10n.subTrackerImportMappingIncomplete,
      );
      return;
    }

    setState(() {
      _committing = true;
      _errorMessage = null;
    });
    try {
      final result = await ref
          .read(subscriptionTrackerRepositoryProvider)
          .importCommit(rows: rows);
      if (!mounted) return;
      ref.invalidate(subscriptionTrackerListControllerProvider);
      ref.invalidate(subscriptionTrackerStatsProvider);
      ref.invalidate(subscriptionTrackerUpcomingProvider);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(
              l10n.subTrackerImportResult(result.created, result.failed),
            ),
          ),
        );
      if (result.failed == 0) {
        setState(() {
          _preview = null;
          _filePath = null;
          _fileName = null;
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _errorMessage = l10n.subTrackerImportCommitError);
    } finally {
      if (mounted) setState(() => _committing = false);
    }
  }

  List<TrackedSubscriptionCreate>? _mapRows(ImportPreview preview) {
    if (preview.rows.length != preview.totalRows ||
        preview.totalRows < 1 ||
        preview.totalRows > 500) {
      return null;
    }

    final mapped = <TrackedSubscriptionCreate>[];
    for (final row in preview.rows) {
      final values = <String, String>{};
      for (var index = 0; index < preview.headers.length; index++) {
        if (index >= row.length) continue;
        final header = preview.headers[index];
        final field = preview.autoMapping[header];
        if (field != null && field.trim().isNotEmpty) {
          values[_normalizeField(field)] = row[index].trim();
        }
      }

      final name = values['name'];
      final category = values['category'];
      final amount = double.tryParse(values['amount'] ?? '');
      final currency = values['currency'];
      final billingCycle = values['billingcycle'] ?? values['cycle'];
      final nextBilling = DateTime.tryParse(
        values['nextbilling'] ?? values['nextbillingdate'] ?? '',
      );
      final startedAt = DateTime.tryParse(
        values['startedat'] ?? values['startdate'] ?? '',
      );
      final normalizedCurrency = currency?.toLowerCase();
      final normalizedCycle = billingCycle?.toLowerCase();
      const supportedCycles = {'weekly', 'monthly', 'quarterly', 'yearly'};

      if (name == null ||
          name.isEmpty ||
          category == null ||
          category.isEmpty ||
          amount == null ||
          !amount.isFinite ||
          amount <= 0 ||
          normalizedCurrency == null ||
          !RegExp(r'^[a-z]{3}$').hasMatch(normalizedCurrency) ||
          normalizedCycle == null ||
          !supportedCycles.contains(normalizedCycle) ||
          nextBilling == null ||
          startedAt == null) {
        return null;
      }

      mapped.add(
        TrackedSubscriptionCreate(
          name: name,
          provider: values['provider'] ?? '',
          category: category,
          amount: amount,
          currency: normalizedCurrency,
          billingCycle: normalizedCycle,
          nextBilling: nextBilling,
          startedAt: startedAt,
          notes: values['notes'] ?? '',
        ),
      );
    }
    return mapped;
  }

  String _normalizeField(String value) {
    return value.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), '');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final busy = _previewing || _committing;

    return Scaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      appBar: AppBar(title: Text(l10n.subTrackerImportTitle)),
      bottomNavigationBar: _preview == null
          ? null
          : HoomiFoldAwarePane(
              child: HoomiOneUiBottomActionBar(
                child: FilledButton(
                  onPressed: busy ? null : _commit,
                  child: _committing
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.subTrackerImportCommit),
                ),
              ),
            ),
      body: HoomiFoldAwarePane(
        child: SafeArea(
          child: HoomiOneUiResponsiveContent(
            maxWidth: HoomiOneUi.formMaxContentWidth,
            child: ListView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
              children: [
                HoomiOneUiFormSection(
                  title: l10n.subTrackerImportPickFile,
                  description: l10n.subTrackerImportDescription,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FilledButton.tonalIcon(
                        icon: const Icon(Icons.upload_file),
                        onPressed: busy ? null : _pick,
                        label: Text(l10n.subTrackerImportPickFile),
                      ),
                      if (_fileName != null) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        Text(
                          _fileName!,
                          textAlign: TextAlign.start,
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.onSurfaceVariant,
                              ),
                        ),
                      ],
                      const SizedBox(height: HoomiSpacing.sm),
                      FilledButton.icon(
                        onPressed: _filePath == null || busy
                            ? null
                            : _previewNow,
                        icon: _previewing
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.preview_outlined),
                        label: Text(l10n.subTrackerImportPreview),
                      ),
                    ],
                  ),
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: HoomiSpacing.md),
                  HoomiInlineErrorBanner(
                    message: _errorMessage!,
                    retryLabel: l10n.retry,
                    onRetry: _preview == null ? _pick : _previewNow,
                  ),
                ],
                if (_preview != null) ...[
                  const SizedBox(height: HoomiSpacing.lg),
                  _PreviewTable(preview: _preview!),
                ],
                const SizedBox(height: HoomiSpacing.xl2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PreviewTable extends StatelessWidget {
  const _PreviewTable({required this.preview});

  final ImportPreview preview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return HoomiOneUiFormSection(
      title: l10n.subTrackerImportPreview,
      description: l10n.subTrackerImportRows(preview.totalRows),
      child: Column(
        children: [
          for (final header in preview.headers)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.table_chart_outlined),
              title: Text(header),
              subtitle: Text(
                preview.autoMapping[header] ?? l10n.subTrackerImportUnmapped,
              ),
            ),
        ],
      ),
    );
  }
}
