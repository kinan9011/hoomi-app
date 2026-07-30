import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/inline_error_banner.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/expenses_repository.dart';
import '../data/import_batches_list_controller.dart';
import '../data/import_job_status_controller.dart';
import '../data/import_rules_list_controller.dart';
import '../models/expenses_models.dart';
import 'widgets/import_progress_card.dart';

/// Import wizard: file picker → preview (≤100 rows) → confirm + batches list
/// (with rollback) + rules CRUD + CSV template download. Phase 106 — UI-09.
class ExpensesImportScreen extends ConsumerStatefulWidget {
  const ExpensesImportScreen({
    super.key,
    this.showAppBar = false,
  });

  final bool showAppBar;

  @override
  ConsumerState<ExpensesImportScreen> createState() =>
      _ExpensesImportScreenState();
}

class _ExpensesImportScreenState extends ConsumerState<ExpensesImportScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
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
                  ],
                ),
              )
            : PreferredSize(
                preferredSize: const Size.fromHeight(kTextTabBarHeight),
                child: AppBar(
                  toolbarHeight: 0,
                  bottom: TabBar(
                    tabs: [
                      Tab(text: l10n.expensesImportTabPreview),
                      Tab(text: l10n.expensesImportTabBatches),
                      Tab(text: l10n.expensesImportTabRules),
                    ],
                  ),
                ),
              ),
        body: const SafeArea(
          child: TabBarView(
            children: [
              _PreviewTab(),
              _BatchesTab(),
              _RulesTab(),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _downloadTemplate() async {
    final l10n = AppLocalizations.of(context)!;
    final repo = ref.read(expensesRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final csv = await repo.fetchImportTemplate();
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            csv.isEmpty
                ? 'Empty template'
                : 'Template ready (${csv.length} chars)',
          ),
        ),
      );
    } catch (error) {
      printError(
        error,
        null,
        '[ExpensesImportScreen] fetchImportTemplate failed',
      );
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportPreviewError)),
      );
    }
  }
}

// ─── Preview Tab ────────────────────────────────────────────────────────────

class _PreviewTab extends ConsumerStatefulWidget {
  const _PreviewTab();

  @override
  ConsumerState<_PreviewTab> createState() => _PreviewTabState();
}

class _PreviewTabState extends ConsumerState<_PreviewTab> {
  final _formatController = TextEditingController(text: 'csv-default');
  final _accountIdController = TextEditingController();
  String? _pickedFilePath;
  String? _pickedFilename;
  ImportPreviewResponse? _preview;
  bool _busy = false;
  String? _errorMessage;

  /// Phase 22 (v2.3): when non-null, an async import job is in flight and
  /// the wizard mounts the polling controller for this job id.
  String? _activeJobId;

  @override
  void dispose() {
    _formatController.dispose();
    _accountIdController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.any);
    if (result != null && mounted) {
      setState(() {
        _pickedFilePath = result.files.single.path;
        _pickedFilename = result.files.single.name;
        _errorMessage = null;
      });
    }
  }

  Future<void> _runPreview() async {
    final l10n = AppLocalizations.of(context)!;
    if (_pickedFilePath == null) {
      setState(() => _errorMessage = l10n.expensesImportPickFile);
      return;
    }
    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    final repo = ref.read(expensesRepositoryProvider);
    try {
      final preview = await repo.importPreview(
        filePath: _pickedFilePath!,
        filename: _pickedFilename,
        format: _formatController.text.trim(),
        accountId: _accountIdController.text.trim(),
      );
      if (!mounted) return;
      setState(() => _preview = preview);
    } catch (error) {
      printError(error, null, '[ExpensesImportScreen] importPreview failed');
      if (!mounted) return;
      setState(() => _errorMessage = l10n.expensesImportPreviewError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Phase 22 (v2.3): replaces the synchronous `/import/confirm` with an
  /// async enqueue + poll loop. Returns immediately with `{job_id}` and the
  /// wizard mounts the polling controller.
  Future<void> _runEnqueue() async {
    final l10n = AppLocalizations.of(context)!;
    if (_pickedFilePath == null) {
      setState(() => _errorMessage = l10n.expensesImportPickFile);
      return;
    }
    setState(() {
      _busy = true;
      _errorMessage = null;
    });
    final repo = ref.read(expensesRepositoryProvider);
    try {
      final enqueue = await repo.enqueueImport(
        filePath: _pickedFilePath!,
        filename: _pickedFilename,
        format: _formatController.text.trim(),
        accountId: _accountIdController.text.trim(),
      );
      if (!mounted) return;
      setState(() {
        _activeJobId = enqueue.jobId;
        _busy = false;
        _preview = null;
      });
    } catch (error) {
      printError(error, null, '[ExpensesImportScreen] enqueueImport failed');
      if (!mounted) return;
      setState(() {
        _busy = false;
        _errorMessage = l10n.expensesImportConfirmError;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return ListView(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
      children: [
        HoomiOneUiResponsiveContent(
          padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (_errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
                  child: HoomiInlineErrorBanner(
                    message: _errorMessage!,
                    retryLabel: 'Dismiss',
                    onRetry: () => setState(() => _errorMessage = null),
                  ),
                ),
              Row(
                children: [
                  FilledButton.icon(
                    onPressed: _busy || _activeJobId != null
                        ? null
                        : _pickFile,
                    icon: const Icon(Icons.upload_file_outlined),
                    label: Text(l10n.expensesImportPickFile),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Text(
                      _pickedFilename ?? l10n.expensesImportPickFileHint,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: colors.inkMuted),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextField(
                controller: _formatController,
                decoration: InputDecoration(
                  labelText: l10n.expensesImportFormatLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextField(
                controller: _accountIdController,
                decoration: InputDecoration(
                  labelText: l10n.expensesImportAccountIdLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              Row(
                children: [
                  FilledButton.tonal(
                    onPressed:
                        _busy || _activeJobId != null ? null : _runPreview,
                    child: Text(l10n.expensesImportRunPreview),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  FilledButton(
                    onPressed: _busy ||
                            _activeJobId != null ||
                            _pickedFilePath == null
                        ? null
                        : _runEnqueue,
                    child: Text(l10n.expensesImportRunConfirm),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: HoomiSpacing.md),
        // Phase 22 (v2.3): when a job is queued, the progress card replaces
        // the synchronous preview table.
        if (_activeJobId != null)
          _JobProgressSection(
            jobId: _activeJobId!,
            onCompleted: () async {
              await ref.read(importBatchesListControllerProvider.notifier).load();
              if (!mounted) return;
              setState(() {
                _activeJobId = null;
                _preview = null;
                _pickedFilePath = null;
                _pickedFilename = null;
              });
            },
            onCancel: () {
              ref
                  .read(importJobStatusControllerProvider(_activeJobId!)
                      .notifier)
                  .cancel();
              setState(() => _activeJobId = null);
            },
          ),
        if (_busy) const LoadingView(),
        if (!_busy && _activeJobId == null && _preview == null)
          HoomiOneUiResponsiveContent(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: EmptyStateView(
              icon: Icons.preview_outlined,
              title: l10n.expensesImportEmptyPreview,
            ),
          ),
        if (!_busy && _activeJobId == null && _preview != null)
          HoomiOneUiResponsiveContent(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
            child: _PreviewTable(preview: _preview!),
          ),
      ],
    );
  }
}

/// Phase 22 (v2.3): subscribes to the polling controller for a single
/// import job and renders the progress card. Hands off to the parent's
/// `onCompleted` / `onCancel` callbacks when the loop terminates.
class _JobProgressSection extends ConsumerWidget {
  const _JobProgressSection({
    required this.jobId,
    required this.onCompleted,
    required this.onCancel,
  });

  final String jobId;
  final Future<void> Function() onCompleted;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final state = ref.watch(importJobStatusControllerProvider(jobId));
    final controller =
        ref.read(importJobStatusControllerProvider(jobId).notifier);

    ref.listen<ImportJobPollState>(
      importJobStatusControllerProvider(jobId),
      (prev, next) {
        if (prev?.status == ImportJobPollStatus.polling &&
            next.status == ImportJobPollStatus.completed) {
          messenger.showSnackBar(
            SnackBar(
              content: Text(
                l10n.expensesImportResultSummary(
                  next.job?.inserted ?? 0,
                  next.job?.skipped ?? 0,
                  next.job?.failed ?? 0,
                ),
              ),
            ),
          );
          onCompleted();
        } else if (prev?.status == ImportJobPollStatus.polling &&
            next.status == ImportJobPollStatus.failed) {
          messenger.showSnackBar(
            SnackBar(
              content: Text(
                next.job != null && next.job!.errorMessage.isNotEmpty
                    ? next.job!.errorMessage
                    : l10n.expensesImportJobFailed,
              ),
            ),
          );
        } else if (next.status == ImportJobPollStatus.stalled) {
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.expensesImportJobStalled)),
          );
        }
      },
    );

    return HoomiOneUiResponsiveContent(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: ImportProgressCard(
        state: state,
        onRetry: () => controller.retry(),
        onCancel: onCancel,
      ),
    );
  }
}

class _PreviewTable extends StatelessWidget {
  const _PreviewTable({required this.preview});

  final ImportPreviewResponse preview;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final dateFmt = DateFormat('yyyy-MM-dd', locale);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
          child: Text(
            'Total: ${preview.totalRows} · Showing ${preview.rows.length}',
            style: TextStyle(
              color: colors.inkMuted,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: const [
              DataColumn(label: Text('Date')),
              DataColumn(label: Text('Amount')),
              DataColumn(label: Text('Cur')),
              DataColumn(label: Text('Description')),
              DataColumn(label: Text('Type')),
              DataColumn(label: Text('Category')),
            ],
            rows: preview.rows
                .map(
                  (r) => DataRow(
                    cells: [
                      DataCell(
                        Text(
                          dateFmt.format(
                            DateTime.fromMillisecondsSinceEpoch(r.date),
                          ),
                        ),
                      ),
                      DataCell(Text(r.amount.toStringAsFixed(2))),
                      DataCell(Text(r.currency)),
                      DataCell(Text(r.description)),
                      DataCell(Text(r.type)),
                      DataCell(Text(r.categoryName)),
                    ],
                  ),
                )
                .toList(growable: false),
          ),
        ),
      ],
    );
  }
}

// ─── Batches Tab ────────────────────────────────────────────────────────────

class _BatchesTab extends ConsumerWidget {
  const _BatchesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(importBatchesListControllerProvider);

    Widget body;
    switch (state.status) {
      case ImportBatchesListStatus.initial:
      case ImportBatchesListStatus.loading:
        body = const LoadingView();
      case ImportBatchesListStatus.error:
        body = Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: HoomiInlineErrorBanner(
            message: l10n.expensesImportBatchesLoadError,
            retryLabel: 'Retry',
            onRetry: () =>
                ref.read(importBatchesListControllerProvider.notifier).load(),
          ),
        );
      case ImportBatchesListStatus.loaded:
        if (state.batches.isEmpty) {
          body = EmptyStateView(
            icon: Icons.history,
            title: l10n.expensesImportBatchesEmpty,
          );
        } else {
          body = ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
            itemCount: state.batches.length,
            separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
            itemBuilder: (context, i) {
              final b = state.batches[i];
              return HoomiOneUiResponsiveContent(
                padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
                child: HoomiOneUiFocusBlock(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: _BatchRow(
                    batch: b,
                    onRollback: () => _confirmRollback(context, ref, b.id),
                  ),
                ),
              );
            },
          );
        }
    }
    return RefreshIndicator(
      onRefresh: () =>
          ref.read(importBatchesListControllerProvider.notifier).load(),
      child: body,
    );
  }

  Future<void> _confirmRollback(
    BuildContext context,
    WidgetRef ref,
    String batchId,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.expensesImportRollbackConfirm,
                style: Theme.of(ctx).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: colors.danger,
                  foregroundColor: colors.surface,
                ),
                onPressed: () => Navigator.of(ctx).pop(true),
                child: Text(l10n.expensesImportRollback),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: Text(l10n.expensesImportRuleCancel),
              ),
            ],
          ),
        ),
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final deleted = await ref
          .read(importBatchesListControllerProvider.notifier)
          .rollback(batchId);
      messenger.showSnackBar(
        SnackBar(
          content: Text(l10n.expensesImportRollbackDone(deleted.deleted)),
        ),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportBatchesLoadError)),
      );
    }
  }
}

class _BatchRow extends StatelessWidget {
  const _BatchRow({required this.batch, required this.onRollback});

  final ImportBatchOut batch;
  final VoidCallback onRollback;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final dateFmt = DateFormat('yyyy-MM-dd HH:mm', locale);

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      batch.filename,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: colors.ink,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: colors.success.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Completed',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.success,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                '${batch.format} · ${batch.rowCount} rows · ${dateFmt.format(batch.importedAt)}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: colors.inkMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: HoomiSpacing.sm),
        IconButton(
          onPressed: onRollback,
          icon: Icon(Icons.undo, color: colors.danger),
          tooltip: l10n.expensesImportRollback,
        ),
      ],
    );
  }
}

// ─── Rules Tab ───────────────────────────────────────────────────────────────

class _RulesTab extends ConsumerWidget {
  const _RulesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(importRulesListControllerProvider);

    Widget body;
    switch (state.status) {
      case ImportRulesListStatus.initial:
      case ImportRulesListStatus.loading:
        body = const LoadingView();
      case ImportRulesListStatus.error:
        body = Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: HoomiInlineErrorBanner(
            message: l10n.expensesImportRulesLoadError,
            retryLabel: 'Retry',
            onRetry: () =>
                ref.read(importRulesListControllerProvider.notifier).load(),
          ),
        );
      case ImportRulesListStatus.loaded:
        if (state.rules.isEmpty) {
          body = EmptyStateView(
            icon: Icons.rule_outlined,
            title: l10n.expensesImportRulesEmpty,
          );
        } else {
          body = ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
            itemCount: state.rules.length,
            separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
            itemBuilder: (context, i) {
              final r = state.rules[i];
              return HoomiOneUiResponsiveContent(
                padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
                child: HoomiOneUiFocusBlock(
                  padding: const EdgeInsets.all(HoomiSpacing.md),
                  child: _RuleRow(
                    rule: r,
                    onEdit: () => _editRule(context, ref, existing: r),
                    onDelete: () => _deleteRule(context, ref, r.id),
                  ),
                ),
              );
            },
          );
        }
    }

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () =>
              ref.read(importRulesListControllerProvider.notifier).load(),
          child: body,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _editRule(context, ref),
        tooltip: l10n.expensesImportRuleNew,
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _editRule(
    BuildContext context,
    WidgetRef ref, {
    ImportRuleOut? existing,
  }) async {
    final request = await showModalBottomSheet<ImportRuleCreate>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) => _RuleFormSheet(existing: existing),
    );
    if (request == null) return;
    if (!context.mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      if (existing == null) {
        await ref
            .read(importRulesListControllerProvider.notifier)
            .create(request);
      } else {
        await ref
            .read(importRulesListControllerProvider.notifier)
            .update(existing.id, request);
      }
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportRuleSaved)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportRuleSaveError)),
      );
    }
  }

  Future<void> _deleteRule(
    BuildContext context,
    WidgetRef ref,
    String id,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Delete this rule?',
                style: Theme.of(ctx).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: colors.danger,
                  foregroundColor: colors.surface,
                ),
                onPressed: () => Navigator.of(ctx).pop(true),
                child: const Text('Delete'),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: Text(l10n.expensesImportRuleCancel),
              ),
            ],
          ),
        ),
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(importRulesListControllerProvider.notifier).delete(id);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportRuleDeleted)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportRuleSaveError)),
      );
    }
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({
    required this.rule,
    required this.onEdit,
    required this.onDelete,
  });

  final ImportRuleOut rule;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                rule.payeePattern,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: colors.ink,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                'category: ${rule.categoryId ?? "—"} · priority ${rule.priority}',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: colors.inkMuted,
                ),
              ),
            ],
          ),
        ),
        Switch(
          value: true, // Dummy toggle per UI specs
          activeThumbColor: colors.success,
          onChanged: (val) {},
        ),
        IconButton(
          icon: Icon(Icons.edit_outlined, color: colors.accent),
          onPressed: onEdit,
        ),
        IconButton(
          icon: Icon(Icons.delete_outline, color: colors.danger),
          onPressed: onDelete,
        ),
      ],
    );
  }
}

class _RuleFormSheet extends StatefulWidget {
  const _RuleFormSheet({this.existing});

  final ImportRuleOut? existing;

  @override
  State<_RuleFormSheet> createState() => _RuleFormSheetState();
}

class _RuleFormSheetState extends State<_RuleFormSheet> {
  late final TextEditingController _pattern;
  late final TextEditingController _category;
  late final TextEditingController _priority;

  @override
  void initState() {
    super.initState();
    _pattern = TextEditingController(text: widget.existing?.payeePattern ?? '');
    _category = TextEditingController(text: widget.existing?.categoryId ?? '');
    _priority = TextEditingController(
      text: (widget.existing?.priority ?? 0).toString(),
    );
  }

  @override
  void dispose() {
    _pattern.dispose();
    _category.dispose();
    _priority.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: HoomiOneUiResponsiveContent(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.expensesImportRuleEdit,
                    style: HoomiOneUi.title(context),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  TextField(
                    controller: _pattern,
                    decoration: InputDecoration(
                      labelText: l10n.expensesImportRulePatternLabel,
                      hintText: l10n.expensesImportRulePatternHint,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextField(
                    controller: _category,
                    decoration: InputDecoration(
                      labelText: l10n.expensesImportRuleCategoryLabel,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextField(
                    controller: _priority,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: l10n.expensesImportRulePriorityLabel,
                    ),
                  ),
                ],
              ),
            ),
          ),
          HoomiOneUiSubmitBar(
            isSubmitting: false,
            submitLabel: l10n.expensesImportRuleSave,
            cancelLabel: l10n.expensesImportRuleCancel,
            onCancel: () => Navigator.of(context).pop(),
            onSubmit: () {
              final pattern = _pattern.text.trim();
              final category = _category.text.trim();
              final priority = int.tryParse(_priority.text.trim()) ?? 0;
              if (pattern.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.expensesImportPickFile)),
                );
                return;
              }
              Navigator.of(context).pop(
                ImportRuleCreate(
                  payeePattern: pattern,
                  categoryId: category.isEmpty ? null : category,
                  priority: priority,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
