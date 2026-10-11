import 'dart:io';

import '../../../core/api/app_exception.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_data_table.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/meta_chip.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/clusters_controller.dart';
import '../data/expenses_repository.dart';
import '../data/import_batches_list_controller.dart';
import '../data/import_job_status_controller.dart';
import '../data/import_rules_list_controller.dart';
import '../models/expenses_models.dart';
import '../models/expenses_v23_models.dart';
import 'widgets/import_progress_card.dart';

/// Screen widget for importing expenses (CSV/OFX/QIF), managing batches, and configuring rules.
class ExpensesImportScreen extends ConsumerStatefulWidget {
  // Optional app bar integration placeholder:
  // final bool showAppBar;

  /// Whether to show the top [AppBar]. Defaults to `false` when embedded.
  final bool showAppBar;

  // Optional app bar constructor placeholder:
  // const ExpensesImportScreen({super.key, this.showAppBar = true});

  const ExpensesImportScreen({super.key, this.showAppBar = false});

  @override
  ConsumerState<ExpensesImportScreen> createState() =>
      _ExpensesImportScreenState();
}

class _ExpensesImportScreenState extends ConsumerState<ExpensesImportScreen> {
  String _format = 'csv';
  String? _accountId;
  String? _pickedFilename;
  Uint8List? _pickedBytes;
  ImportPreviewResponse? _preview;
  bool _busy = false;
  String? _errorMessage;
  String? _activeJobId;

  /*
  PreferredSizeWidget _buildAppBar(BuildContext context, AppLocalizations l10n) {
    return AppBar(
      title: Text(l10n.expensesImportTitle),
      actions: [
        IconButton(
          tooltip: l10n.expensesImportTemplateDownload,
          icon: const Icon(Icons.download_outlined),
          onPressed: _downloadTemplate,
        ),
      ],
      bottom: TabBar(
        tabs: [
          Tab(text: l10n.expensesImportTabPreview),
          Tab(text: l10n.expensesImportTabBatches),
          Tab(text: l10n.expensesImportTabRules),
        ],
      ),
    );
  }
  */

  Future<void> _pickFile() async {
    final res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv', 'ofx', 'qif'],
      withData: true,
    );
    if (res == null || res.files.isEmpty) return;
    final f = res.files.first;
    setState(() {
      _pickedFilename = f.name;
      _pickedBytes = f.bytes;
      _preview = null;
      _errorMessage = null;
      final ext = f.name.split('.').last.toLowerCase();
      if (ext == 'ofx' || ext == 'qif' || ext == 'csv') {
        _format = ext;
      }
    });
  }

  Future<void> _runPreview() async {
    if (_pickedBytes == null || _pickedFilename == null) return;
    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    try {
      final repo = ref.read(expensesRepositoryProvider);
      final res = await repo.importPreview(
        filePath: _pickedFilename ?? 'import.csv',
        filename: _pickedFilename,
        format: _format,
        accountId: _accountId ?? '',
      );
      if (mounted) {
        setState(() {
          _preview = res;
          _busy = false;
        });
      }
    } catch (err) {
      if (mounted) {
        setState(() {
          _errorMessage = userErrorMessage(
            err,
            AppLocalizations.of(context)!.expensesImportPreviewError,
          );
          _busy = false;
        });
      }
    }
  }

  Future<void> _enqueueImport() async {
    if (_pickedBytes == null || _pickedFilename == null) return;
    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    try {
      final repo = ref.read(expensesRepositoryProvider);
      final res = await repo.enqueueImport(
        filePath: _pickedFilename ?? 'import.csv',
        filename: _pickedFilename,
        format: _format,
        accountId: _accountId ?? '',
      );
      if (mounted) {
        setState(() {
          _activeJobId = res.jobId;
          _busy = false;
        });
      }
    } catch (err) {
      if (mounted) {
        setState(() {
          _errorMessage = userErrorMessage(
            err,
            AppLocalizations.of(context)!.expensesImportConfirmError,
          );
          _busy = false;
        });
      }
    }
  }

  Future<void> _downloadTemplate() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final repo = ref.read(expensesRepositoryProvider);
      final tpl = await repo.fetchImportTemplate();
      if (!mounted) return;
      if (tpl.isEmpty) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.expensesImportTemplateEmpty)),
        );
        return;
      }
      // Write the template to a temp CSV file and hand it to the OS share sheet
      // so the user can save it / open it in their spreadsheet app, matching
      // the Vue SettingsImportTab `handleDownloadTemplate` behaviour.
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/expenses_import_template.csv');
      await file.writeAsString(tpl, flush: true);
      await Share.shareXFiles([
        XFile(
          file.path,
          mimeType: 'text/csv',
          name: 'expenses_import_template.csv',
        ),
      ], subject: l10n.expensesImportTitle);
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportTemplateReady(tpl.length))),
      );
    } catch (err) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(userErrorMessage(err, l10n.commonActionFailed))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        // Optional app bar integration scaffold placeholder:
        // appBar: widget.showAppBar ? _buildAppBar(context, l10n) : null,
        appBar: widget.showAppBar
            ? AppBar(
                title: Text(l10n.expensesImportTitle),
                actions: [
                  IconButton(
                    tooltip: l10n.expensesImportTemplateDownload,
                    icon: const Icon(Icons.download_outlined),
                    onPressed: _downloadTemplate,
                  ),
                ],
                bottom: TabBar(
                  tabs: [
                    Tab(text: l10n.expensesImportTabPreview),
                    Tab(text: l10n.expensesImportTabBatches),
                    Tab(text: l10n.expensesImportTabRules),
                    Tab(text: l10n.expensesImportTabClusters),
                  ],
                ),
              )
            : null,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // When optional app bar support is enabled, hide this page header so the
              // title and navigation action remain single-source.
              if (!widget.showAppBar)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    HoomiOneUi.minimumSideMargin,
                    HoomiSpacing.md,
                    HoomiOneUi.minimumSideMargin,
                    0,
                  ),
                  child: HoomiOneUiViewingHeader(
                    title: l10n.expensesImportTitle,
                    subtitle: l10n.expensesImportSubtitle,
                    action: IconButton(
                      tooltip: l10n.expensesImportTemplateDownload,
                      icon: const Icon(Icons.download_outlined),
                      onPressed: _downloadTemplate,
                    ),
                  ),
                ),
              if (!widget.showAppBar)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiOneUi.minimumSideMargin,
                    vertical: HoomiSpacing.sm,
                  ),
                  child: TabBar(
                    tabs: [
                      Tab(text: l10n.expensesImportTabPreview),
                      Tab(text: l10n.expensesImportTabBatches),
                      Tab(text: l10n.expensesImportTabRules),
                      Tab(text: l10n.expensesImportTabClusters),
                    ],
                  ),
                ),
              Expanded(
                child: TabBarView(
                  children: [
                    _PreviewTab(
                      pickedFilename: _pickedFilename,
                      pickedBytes: _pickedBytes,
                      format: _format,
                      accountId: _accountId,
                      preview: _preview,
                      busy: _busy,
                      errorMessage: _errorMessage,
                      activeJobId: _activeJobId,
                      onPickFile: _pickFile,
                      onFormatChanged: (v) => setState(() => _format = v),
                      onAccountIdChanged: (v) => setState(() => _accountId = v),
                      onRunPreview: _runPreview,
                      onEnqueueImport: _enqueueImport,
                      onClearError: () => setState(() => _errorMessage = null),
                      onDismissJob: () => setState(() => _activeJobId = null),
                    ),
                    const _BatchesTab(),
                    const _RulesTab(),
                    const _ClustersTab(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// PREVIEW TAB
// ─────────────────────────────────────────────────────────────────────────────

class _PreviewTab extends StatelessWidget {
  const _PreviewTab({
    required this.pickedFilename,
    required this.pickedBytes,
    required this.format,
    required this.accountId,
    required this.preview,
    required this.busy,
    required this.errorMessage,
    required this.activeJobId,
    required this.onPickFile,
    required this.onFormatChanged,
    required this.onAccountIdChanged,
    required this.onRunPreview,
    required this.onEnqueueImport,
    required this.onClearError,
    required this.onDismissJob,
  });

  final String? pickedFilename;
  final Uint8List? pickedBytes;
  final String format;
  final String? accountId;
  final ImportPreviewResponse? preview;
  final bool busy;
  final String? errorMessage;
  final String? activeJobId;

  final VoidCallback onPickFile;
  final ValueChanged<String> onFormatChanged;
  final ValueChanged<String?> onAccountIdChanged;
  final VoidCallback onRunPreview;
  final VoidCallback onEnqueueImport;
  final VoidCallback onClearError;
  final VoidCallback onDismissJob;

  static const _supportedFormats = ['csv', 'ofx', 'qif', 'csv-default'];

  static String _formatLabel(String fmt) {
    switch (fmt.toLowerCase()) {
      case 'csv':
        return 'CSV';
      case 'ofx':
        return 'OFX';
      case 'qif':
        return 'QIF';
      case 'csv-default':
        return 'CSV (Default)';
      default:
        return fmt;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final availableFormats = _supportedFormats.contains(format)
        ? _supportedFormats
        : [..._supportedFormats, format];

    return HoomiOneUiResponsiveContent(
      child: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiOneUi.minimumSideMargin,
          vertical: HoomiSpacing.md,
        ),
        children: [
          if (errorMessage != null) ...[
            ErrorView(message: errorMessage!, onRetry: onClearError),
            const SizedBox(height: HoomiSpacing.md),
          ],

          // File Picker Block
          HoomiOneUiInteractionBlock(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    FilledButton.icon(
                      onPressed: onPickFile,
                      icon: const Icon(Icons.upload_file_outlined),
                      label: Text(l10n.expensesImportPickFile),
                    ),
                    const SizedBox(width: HoomiSpacing.md),
                    Expanded(
                      child: Text(
                        pickedFilename ?? l10n.expensesImportPickFileHint,
                        style: TextStyle(
                          fontSize: 14,
                          color: pickedFilename != null
                              ? colors.onSurface
                              : colors.onSurfaceVariant,
                          fontWeight: pickedFilename != null
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Configuration Block
          HoomiOneUiFormSection(
            title: l10n.expensesImportFormatLabel,
            description: l10n.expensesImportSubtitle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DropdownButtonFormField<String>(
                  key: const Key('importFormatDropdown'),
                  initialValue: availableFormats.contains(format)
                      ? format
                      : availableFormats.first,
                  decoration: InputDecoration(
                    labelText: l10n.expensesImportFormatLabel,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                    ),
                  ),
                  items: availableFormats.map((fmt) {
                    return DropdownMenuItem<String>(
                      value: fmt,
                      child: Text(_formatLabel(fmt)),
                    );
                  }).toList(),
                  onChanged: (v) {
                    if (v != null) {
                      onFormatChanged(v);
                    }
                  },
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextField(
                  controller: TextEditingController(text: accountId ?? ''),
                  decoration: InputDecoration(
                    labelText: l10n.expensesImportAccountIdLabel,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                    ),
                  ),
                  onChanged: (v) => onAccountIdChanged(v.isEmpty ? null : v),
                ),
              ],
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: FilledButton.tonal(
                  onPressed: pickedBytes != null && !busy ? onRunPreview : null,
                  child: Text(l10n.expensesImportRunPreview),
                ),
              ),
              const SizedBox(width: HoomiSpacing.md),
              Expanded(
                child: FilledButton(
                  onPressed: pickedBytes != null && !busy
                      ? onEnqueueImport
                      : null,
                  child: Text(l10n.expensesImportRunConfirm),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.lg),

          // Results / Job status
          if (activeJobId != null) ...[
            HoomiOneUiFocusBlock(
              child: Column(
                children: [
                  _JobProgressSection(
                    jobId: activeJobId!,
                    onDismiss: onDismissJob,
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextButton(
                    onPressed: onDismissJob,
                    child: Text(l10n.expensesImportDismiss),
                  ),
                ],
              ),
            ),
          ] else if (busy) ...[
            const Padding(
              padding: EdgeInsets.all(HoomiSpacing.xl),
              child: LoadingView(),
            ),
          ] else if (preview != null) ...[
            _PreviewTable(preview: preview!),
          ] else ...[
            EmptyStateView(
              icon: Icons.preview_outlined,
              title: l10n.expensesImportEmptyPreview,
            ),
          ],
        ],
      ),
    );
  }
}

class _JobProgressSection extends ConsumerWidget {
  const _JobProgressSection({required this.jobId, required this.onDismiss});

  final String jobId;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pollState = ref.watch(importJobStatusControllerProvider(jobId));
    final controller = ref.read(
      importJobStatusControllerProvider(jobId).notifier,
    );

    return ImportProgressCard(
      state: pollState,
      onRetry: controller.retry,
      onCancel: controller.cancel,
    );
  }
}

class _PreviewTable extends StatelessWidget {
  const _PreviewTable({required this.preview});

  final ImportPreviewResponse preview;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
          child: Text(
            l10n.expensesImportPreviewSummary(
              preview.totalRows,
              preview.rows.length,
            ),
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
        HoomiDataTable(
          columns: [
            DataColumn(label: Text(l10n.expensesImportColumnDate)),
            DataColumn(label: Text(l10n.expensesImportColumnAmount)),
            DataColumn(label: Text(l10n.expensesImportColumnCurrency)),
            DataColumn(label: Text(l10n.expensesImportColumnDescription)),
            DataColumn(label: Text(l10n.expensesImportColumnType)),
            DataColumn(label: Text(l10n.expensesImportColumnCategory)),
          ],
          rows: [
            for (final r in preview.rows)
              DataRow(
                cells: [
                  DataCell(Text(r.date.toString())),
                  DataCell(Text(r.amount.toStringAsFixed(2))),
                  DataCell(Text(r.currency)),
                  DataCell(Text(r.description)),
                  DataCell(Text(r.type)),
                  DataCell(Text(r.categoryName)),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// BATCHES TAB
// ─────────────────────────────────────────────────────────────────────────────

class _BatchesTab extends ConsumerWidget {
  const _BatchesTab();

  Future<void> _confirmRollback(
    BuildContext context,
    WidgetRef ref,
    ImportBatchOut batch,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (ctx) => ConfirmDeleteSheet(
        icon: Icons.undo,
        title: l10n.expensesImportRollbackConfirm,
        description: '',
        destructiveLabel: l10n.expensesImportRollback,
        keepLabel: l10n.expensesImportRuleCancel,
        onConfirm: () async {
          final messenger = ScaffoldMessenger.of(context);
          try {
            await ref
                .read(importBatchesListControllerProvider.notifier)
                .rollback(batch.id);
            if (!context.mounted) return;
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.expensesImportRollbackSuccess)),
            );
          } catch (err) {
            if (!context.mounted) return;
            messenger.showSnackBar(
              SnackBar(
                content: Text(userErrorMessage(err, l10n.commonActionFailed)),
              ),
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(importBatchesListControllerProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return HoomiOneUiResponsiveContent(
      child: Builder(
        builder: (context) {
          if (state.status == ImportBatchesListStatus.loading) {
            return const LoadingView();
          }
          if (state.status == ImportBatchesListStatus.error) {
            return Padding(
              padding: const EdgeInsets.all(HoomiOneUi.minimumSideMargin),
              child: ErrorView(
                message: l10n.expensesImportBatchesLoadError,
                onRetry: () => ref
                    .read(importBatchesListControllerProvider.notifier)
                    .load(),
              ),
            );
          }
          final batches = state.batches;
          if (batches.isEmpty) {
            return EmptyStateView(
              icon: Icons.history,
              title: l10n.expensesImportBatchesEmpty,
            );
          }

          final dateFmt = DateFormat.yMMMd();

          return ListView.separated(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiOneUi.minimumSideMargin,
              vertical: HoomiSpacing.md,
            ),
            itemCount: batches.length,
            separatorBuilder: (context, index) =>
                const SizedBox(height: HoomiSpacing.sm),
            itemBuilder: (ctx, i) {
              final b = batches[i];
              return HoomiOneUiFocusBlock(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  b.filename,
                                  style: HoomiOneUi.mainList(context),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: HoomiSpacing.sm),
                              HoomiStatusPill(
                                label: l10n.expensesImportBatchStatusCompleted,
                                color: colors.success,
                              ),
                            ],
                          ),
                          const SizedBox(height: HoomiSpacing.xs),
                          Text(
                            l10n.expensesImportBatchDetails(
                              b.format,
                              b.rowCount,
                              dateFmt.format(b.importedAt),
                            ),
                            style: TextStyle(
                              fontSize: 13,
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.undo, color: colors.danger),
                      tooltip: l10n.expensesImportRollback,
                      onPressed: () => _confirmRollback(context, ref, b),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// RULES TAB
// ─────────────────────────────────────────────────────────────────────────────

class _RulesTab extends ConsumerWidget {
  const _RulesTab();

  Future<void> _openRuleSheet(
    BuildContext context,
    WidgetRef ref, [
    ImportRuleOut? rule,
  ]) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (ctx) => _RuleFormSheet(rule: rule),
    );
  }

  Future<void> _confirmDeleteRule(
    BuildContext context,
    WidgetRef ref,
    ImportRuleOut rule,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    await showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (ctx) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.expensesImportRuleDeleteConfirmTitle,
        description: l10n.expensesImportRuleDeleteConfirmBody,
        destructiveLabel: l10n.expensesImportRuleDelete,
        keepLabel: l10n.expensesImportRuleCancel,
        onConfirm: () async {
          final messenger = ScaffoldMessenger.of(context);
          try {
            await ref
                .read(importRulesListControllerProvider.notifier)
                .delete(rule.id);
          } catch (err) {
            if (!context.mounted) return;
            messenger.showSnackBar(
              SnackBar(
                content: Text(userErrorMessage(err, l10n.commonActionFailed)),
              ),
            );
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(importRulesListControllerProvider);
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openRuleSheet(context, ref),
        icon: const Icon(Icons.add),
        label: Text(l10n.expensesImportRuleNew),
      ),
      body: HoomiOneUiResponsiveContent(
        child: Builder(
          builder: (context) {
            if (state.status == ImportRulesListStatus.loading) {
              return const LoadingView();
            }
            if (state.status == ImportRulesListStatus.error) {
              return Padding(
                padding: const EdgeInsets.all(HoomiOneUi.minimumSideMargin),
                child: ErrorView(
                  message: l10n.expensesImportRulesLoadError,
                  onRetry: () => ref
                      .read(importRulesListControllerProvider.notifier)
                      .load(),
                ),
              );
            }
            final rules = state.rules;
            if (rules.isEmpty) {
              return EmptyStateView(
                icon: Icons.rule_outlined,
                title: l10n.expensesImportRulesEmpty,
              );
            }

            return ListView.separated(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiOneUi.minimumSideMargin,
                vertical: HoomiSpacing.md,
              ),
              itemCount: rules.length,
              separatorBuilder: (context, index) =>
                  const SizedBox(height: HoomiSpacing.sm),
              itemBuilder: (ctx, i) {
                final r = rules[i];
                return HoomiOneUiFocusBlock(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              r.payeePattern,
                              style: HoomiOneUi.mainList(context),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: HoomiSpacing.xs),
                            Text(
                              l10n.expensesImportRuleDetails(
                                r.categoryId ?? '—',
                                r.priority,
                              ),
                              style: TextStyle(
                                fontSize: 13,
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        tooltip: l10n.expensesImportRuleEdit,
                        onPressed: () => _openRuleSheet(context, ref, r),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete_outline, color: colors.danger),
                        tooltip: l10n.expensesImportRuleDelete,
                        onPressed: () => _confirmDeleteRule(context, ref, r),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _RuleFormSheet extends ConsumerStatefulWidget {
  const _RuleFormSheet({this.rule});

  final ImportRuleOut? rule;

  @override
  ConsumerState<_RuleFormSheet> createState() => _RuleFormSheetState();
}

class _RuleFormSheetState extends ConsumerState<_RuleFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _payeeController;
  late final TextEditingController _categoryController;
  late final TextEditingController _priorityController;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _payeeController = TextEditingController(
      text: widget.rule?.payeePattern ?? '',
    );
    _categoryController = TextEditingController(
      text: widget.rule?.categoryId ?? '',
    );
    _priorityController = TextEditingController(
      text: (widget.rule?.priority ?? 0).toString(),
    );
  }

  @override
  void dispose() {
    _payeeController.dispose();
    _categoryController.dispose();
    _priorityController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final notifier = ref.read(importRulesListControllerProvider.notifier);
      final payee = _payeeController.text.trim();
      final cat = _categoryController.text.trim();
      final categoryId = cat.isEmpty ? null : cat;
      final priority = int.tryParse(_priorityController.text.trim()) ?? 0;

      final req = ImportRuleCreate(
        payeePattern: payee,
        categoryId: categoryId,
        priority: priority,
      );

      if (widget.rule == null) {
        await notifier.create(req);
      } else {
        await notifier.update(widget.rule!.id, req);
      }
      if (mounted) Navigator.of(context).pop();
    } catch (err) {
      if (mounted) {
        setState(() => _busy = false);
        messenger.showSnackBar(SnackBar(content: Text(err.toString())));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              HoomiOneUiFormSection(
                title: widget.rule == null
                    ? l10n.expensesImportRuleNew
                    : l10n.expensesImportRuleEdit,
                description: l10n.expensesImportSubtitle,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextFormField(
                      controller: _payeeController,
                      decoration: InputDecoration(
                        labelText: l10n.expensesImportRulePatternLabel,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusMd,
                          ),
                        ),
                      ),
                      validator: (v) => v == null || v.trim().isEmpty
                          ? l10n.expensesImportRulePatternLabel
                          : null,
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextFormField(
                      controller: _categoryController,
                      decoration: InputDecoration(
                        labelText: l10n.expensesImportRuleCategoryLabel,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusMd,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    TextFormField(
                      controller: _priorityController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        labelText: l10n.expensesImportRulePriorityLabel,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusMd,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              HoomiOneUiSubmitBar(
                submitLabel: l10n.expensesImportRuleSave,
                cancelLabel: l10n.expensesImportRuleCancel,
                isSubmitting: _busy,
                onSubmit: _submit,
                onCancel: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CLUSTERS TAB — merchant cluster review + normalization rules
// (Phase 23 — D-06 / D-07, mirrors the Vue SettingsImportTab Clusters surface)
// ─────────────────────────────────────────────────────────────────────────────

class _ClustersTab extends ConsumerWidget {
  const _ClustersTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(clustersListControllerProvider);
    final controller = ref.read(clustersListControllerProvider.notifier);

    return HoomiOneUiResponsiveContent(
      child: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiOneUi.minimumSideMargin,
          vertical: HoomiSpacing.md,
        ),
        children: [
          _ClustersHeader(state: state, controller: controller, l10n: l10n),
          const SizedBox(height: HoomiSpacing.md),
          _ClustersList(state: state, controller: controller),
          const SizedBox(height: HoomiSpacing.lg),
          const _NormalizationRulesSection(),
        ],
      ),
    );
  }
}

class _ClustersHeader extends StatelessWidget {
  const _ClustersHeader({
    required this.state,
    required this.controller,
    required this.l10n,
  });

  final ClustersListState state;
  final ClustersListController controller;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.expensesImportClustersHeading,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.expensesImportClustersDescription,
            style: TextStyle(fontSize: 13, color: colors.inkMuted),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Row(
            children: [
              _StatusChip(
                label: l10n.expensesImportClustersStatusPending,
                selected: state.statusFilter == 'pending',
                onTap: () => controller.setStatusFilter('pending'),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              _StatusChip(
                label: l10n.expensesImportClustersStatusAccepted,
                selected: state.statusFilter == 'accepted',
                onTap: () => controller.setStatusFilter('accepted'),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              _StatusChip(
                label: l10n.expensesImportClustersStatusRejected,
                selected: state.statusFilter == 'rejected',
                onTap: () => controller.setStatusFilter('rejected'),
              ),
              const Spacer(),
              IconButton(
                tooltip: l10n.expensesExchangeRateRefreshCta,
                icon: Icon(Icons.refresh, color: colors.accent),
                onPressed: () => controller.load(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(HoomiSpacing.sm),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: 4,
        ),
        decoration: BoxDecoration(
          color: selected ? colors.accent : colors.surface,
          borderRadius: BorderRadius.circular(HoomiSpacing.sm),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: selected ? colors.accentInk : colors.ink,
          ),
        ),
      ),
    );
  }
}

class _ClustersList extends ConsumerWidget {
  const _ClustersList({required this.state, required this.controller});

  final ClustersListState state;
  final ClustersListController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    if (state.status == ClustersListStatus.loading && state.clusters.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(HoomiSpacing.lg),
        child: LoadingView(),
      );
    }
    if (state.status == ClustersListStatus.error && state.clusters.isEmpty) {
      return ErrorView(
        message: state.error?.toString() ?? l10n.expensesStatisticsLoadError,
        onRetry: () => controller.load(),
      );
    }
    if (state.clusters.isEmpty) {
      return HoomiOneUiFocusBlock(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Text(
          l10n.expensesClustersEmpty,
          style: TextStyle(fontSize: 14, color: colors.inkMuted),
          textAlign: TextAlign.center,
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: controller.load,
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: state.clusters.length,
        separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
        itemBuilder: (context, i) {
          final c = state.clusters[i];
          return _ClusterRow(cluster: c);
        },
      ),
    );
  }
}

class _ClusterRow extends ConsumerWidget {
  const _ClusterRow({required this.cluster});

  final MerchantClusterOut cluster;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final actionState = ref.watch(clusterActionControllerProvider);
    final isBusy = actionState.inFlightId == cluster.id;

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cluster.canonicalName.isNotEmpty
                ? cluster.canonicalName
                : l10n.expensesImportClustersNoCanonical,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: 4,
            children: [
              HoomiMetaChip(
                icon: Icons.people_outline,
                label:
                    '${cluster.memberCount} ${l10n.expensesImportClustersMembers}',
              ),
              HoomiMetaChip(
                icon: Icons.receipt_long_outlined,
                label: '${cluster.transactionCount} tx',
              ),
              HoomiMetaChip(icon: Icons.flag_outlined, label: cluster.status),
            ],
          ),
          if (cluster.sampleMerchants.isNotEmpty) ...[
            const SizedBox(height: HoomiSpacing.xs),
            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: cluster.sampleMerchants
                  .take(5)
                  .map((s) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surface,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        s,
                        style: TextStyle(
                          fontSize: 11,
                          fontFamily: 'monospace',
                          color: colors.ink,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    );
                  })
                  .toList(growable: false),
            ),
          ],
          const SizedBox(height: HoomiSpacing.sm),
          if (cluster.status == 'pending')
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: isBusy ? null : () => _onReject(context, ref),
                  child: Text(l10n.expensesImportClustersReject),
                ),
                const SizedBox(width: HoomiSpacing.xs),
                FilledButton(
                  onPressed: isBusy ? null : () => _onAccept(context, ref),
                  child: Text(l10n.expensesImportClustersAccept),
                ),
              ],
            )
          else
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                cluster.status,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.inkMuted,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _onAccept(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final nameCtrl = TextEditingController(text: cluster.canonicalName);
    final categoryCtrl = TextEditingController();
    final accepted = await showDialog<(String, String?)>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(l10n.expensesClusterAcceptTitle),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: l10n.expensesClusterAcceptCanonicalNameLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: categoryCtrl,
                decoration: InputDecoration(
                  labelText: l10n.expensesClusterAcceptCategoryOptional,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(null),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () {
                final v = nameCtrl.text.trim();
                if (v.isEmpty) return;
                Navigator.of(ctx).pop((
                  v,
                  categoryCtrl.text.trim().isEmpty
                      ? null
                      : categoryCtrl.text.trim(),
                ));
              },
              child: Text(l10n.expensesImportClustersAccept),
            ),
          ],
        );
      },
    );
    if (accepted == null) return;
    final result = await ref
        .read(clusterActionControllerProvider.notifier)
        .accept(
          cluster.id,
          canonicalName: accepted.$1,
          categoryId: accepted.$2,
        );
    if (result != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportClusterAcceptSuccess)),
      );
      await ref.read(clustersListControllerProvider.notifier).load();
    } else {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            ref.read(clusterActionControllerProvider).lastError?.toString() ??
                l10n.expensesStatisticsLoadError,
          ),
        ),
      );
    }
  }

  Future<void> _onReject(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final result = await ref
        .read(clusterActionControllerProvider.notifier)
        .reject(cluster.id);
    if (result != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportClusterRejectSuccess)),
      );
      await ref.read(clustersListControllerProvider.notifier).load();
    } else {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            ref.read(clusterActionControllerProvider).lastError?.toString() ??
                l10n.expensesStatisticsLoadError,
          ),
        ),
      );
    }
  }
}

class _NormalizationRulesSection extends ConsumerWidget {
  const _NormalizationRulesSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(normalizationRulesControllerProvider);
    final controller = ref.read(normalizationRulesControllerProvider.notifier);

    return HoomiOneUiFocusBlock(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.expensesImportNormalizationRulesHeading,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
                ),
              ),
              Text(
                l10n.expensesNormalizationRulesActiveToggle,
                style: TextStyle(fontSize: 13, color: colors.inkMuted),
              ),
              Switch(value: state.active, onChanged: controller.setActive),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.expensesImportNormalizationRulesDescription,
            style: TextStyle(fontSize: 13, color: colors.inkMuted),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          if (state.status == NormalizationRulesStatus.loading)
            const Padding(
              padding: EdgeInsets.all(HoomiSpacing.lg),
              child: LoadingView(),
            )
          else if (state.status == NormalizationRulesStatus.error)
            ErrorView(
              message:
                  state.error?.toString() ?? l10n.expensesStatisticsLoadError,
              onRetry: () => controller.load(),
            )
          else if (state.rules.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
              child: Text(
                l10n.expensesImportNormalizationRulesEmpty,
                style: TextStyle(fontSize: 14, color: colors.inkMuted),
                textAlign: TextAlign.center,
              ),
            )
          else
            HoomiDataTable(
              columns: [
                DataColumn(
                  label: Text(l10n.expensesNormalizationRulesColPattern),
                ),
                DataColumn(
                  label: Text(l10n.expensesNormalizationRulesColReplacement),
                ),
                DataColumn(
                  label: Text(l10n.expensesNormalizationRulesColTarget),
                ),
              ],
              rows: [
                for (final r in state.rules)
                  DataRow(
                    cells: [
                      DataCell(Text(r.replacement)),
                      DataCell(Text(r.targetField)),
                      DataCell(
                        Text(
                          r.batchId.length >= 8
                              ? r.batchId.substring(0, 8)
                              : r.batchId,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
