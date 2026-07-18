import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/expenses_repository.dart';
import '../data/import_batches_list_controller.dart';
import '../data/import_rules_list_controller.dart';
import '../models/expenses_models.dart';

/// Import wizard: file picker → preview (≤100 rows) → confirm + batches list
/// (with rollback) + rules CRUD + CSV template download. Phase 106 — UI-09.
class ExpensesImportScreen extends ConsumerStatefulWidget {
  const ExpensesImportScreen({super.key});

  @override
  ConsumerState<ExpensesImportScreen> createState() =>
      _ExpensesImportScreenState();
}

class _ExpensesImportScreenState extends ConsumerState<ExpensesImportScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.expensesImportTitle),
        actions: [
          IconButton(
            tooltip: l10n.expensesImportTemplateDownload,
            icon: const Icon(Icons.download_outlined),
            onPressed: _downloadTemplate,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            _Tabs(
              current: _tab,
              onChanged: (i) => setState(() => _tab = i),
              labels: const [
                'expensesImportTabPreview',
                'expensesImportTabBatches',
                'expensesImportTabRules',
              ],
            ),
            Expanded(
              child: switch (_tab) {
                0 => const _PreviewTab(),
                1 => const _BatchesTab(),
                _ => const _RulesTab(),
              },
            ),
          ],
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

// ─── Tabs ────────────────────────────────────────────────────────────────────

class _Tabs extends StatelessWidget {
  const _Tabs({
    required this.current,
    required this.onChanged,
    required this.labels,
  });

  final int current;
  final ValueChanged<int> onChanged;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final resolved = labels
        .map((key) {
          switch (key) {
            case 'expensesImportTabPreview':
              return l10n.expensesImportTabPreview;
            case 'expensesImportTabBatches':
              return l10n.expensesImportTabBatches;
            case 'expensesImportTabRules':
              return l10n.expensesImportTabRules;
          }
          return key;
        })
        .toList(growable: false);
    return Row(
      children: [
        for (var i = 0; i < resolved.length; i++)
          Expanded(
            child: InkWell(
              onTap: () => onChanged(i),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: i == current ? colors.accent : colors.surface,
                      width: 2,
                    ),
                  ),
                ),
                child: Center(
                  child: Text(
                    resolved[i],
                    style: TextStyle(
                      fontWeight: i == current
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: i == current ? colors.ink : colors.inkMuted,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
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
      });
    }
  }

  Future<void> _runPreview() async {
    final l10n = AppLocalizations.of(context)!;
    if (_pickedFilePath == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesImportPickFile)));
      return;
    }
    setState(() => _busy = true);
    final repo = ref.read(expensesRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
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
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportPreviewError)),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _runConfirm() async {
    final l10n = AppLocalizations.of(context)!;
    if (_pickedFilePath == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesImportPickFile)));
      return;
    }
    setState(() => _busy = true);
    final repo = ref.read(expensesRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final res = await repo.importConfirm(
        filePath: _pickedFilePath!,
        filename: _pickedFilename,
        format: _formatController.text.trim(),
        accountId: _accountIdController.text.trim(),
      );
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            l10n.expensesImportResultSummary(
              res.result.inserted,
              res.result.skipped,
              res.result.failed,
            ),
          ),
        ),
      );
      // Refresh batches list so the new batch shows up.
      await ref.read(importBatchesListControllerProvider.notifier).load();
      if (!mounted) return;
      setState(() => _preview = null);
    } catch (error) {
      printError(error, null, '[ExpensesImportScreen] importConfirm failed');
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportConfirmError)),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return ListView(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      children: [
        Row(
          children: [
            FilledButton.icon(
              onPressed: _busy ? null : _pickFile,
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
              onPressed: _busy ? null : _runPreview,
              child: Text(l10n.expensesImportRunPreview),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            FilledButton(
              onPressed: _busy || _preview == null ? null : _runConfirm,
              child: Text(l10n.expensesImportRunConfirm),
            ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.md),
        if (_busy) const LoadingView(),
        if (!_busy && _preview == null)
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: Center(
              child: Text(
                l10n.expensesImportEmptyPreview,
                style: TextStyle(color: colors.inkMuted),
              ),
            ),
          ),
        if (!_busy && _preview != null) _PreviewTable(preview: _preview!),
      ],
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
        body = ErrorView(
          message: l10n.expensesImportBatchesLoadError,
          onRetry: () =>
              ref.read(importBatchesListControllerProvider.notifier).load(),
        );
      case ImportBatchesListStatus.loaded:
        if (state.batches.isEmpty) {
          body = _EmptyState(
            icon: Icons.history,
            title: l10n.expensesImportBatchesEmpty,
          );
        } else {
          body = ListView.separated(
            itemCount: state.batches.length,
            separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.xs),
            itemBuilder: (context, i) {
              final b = state.batches[i];
              return _BatchRow(
                batch: b,
                onRollback: () => _confirmRollback(context, ref, b.id),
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
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(l10n.expensesImportRollbackConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.expensesImportRuleCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.expensesImportRollback),
          ),
        ],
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
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  batch.filename,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: colors.ink,
                  ),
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
          TextButton(
            onPressed: onRollback,
            child: Text(l10n.expensesImportRollback),
          ),
        ],
      ),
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
        body = ErrorView(
          message: l10n.expensesImportRulesLoadError,
          onRetry: () =>
              ref.read(importRulesListControllerProvider.notifier).load(),
        );
      case ImportRulesListStatus.loaded:
        if (state.rules.isEmpty) {
          body = _EmptyState(
            icon: Icons.rule_outlined,
            title: l10n.expensesImportRulesEmpty,
          );
        } else {
          body = ListView.separated(
            itemCount: state.rules.length,
            separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.xs),
            itemBuilder: (context, i) {
              final r = state.rules[i];
              return _RuleRow(
                rule: r,
                onEdit: () => _editRule(context, ref, existing: r),
                onDelete: () => _deleteRule(context, ref, r.id),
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
    final request = await showDialog<ImportRuleCreate>(
      context: context,
      builder: (ctx) => _RuleDialog(existing: existing),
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
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.xs,
      ),
      child: Row(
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
          IconButton(
            icon: Icon(Icons.edit_outlined, color: colors.accent),
            onPressed: onEdit,
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: colors.accent),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

class _RuleDialog extends StatefulWidget {
  const _RuleDialog({this.existing});

  final ImportRuleOut? existing;

  @override
  State<_RuleDialog> createState() => _RuleDialogState();
}

class _RuleDialogState extends State<_RuleDialog> {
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
    return AlertDialog(
      title: Text(l10n.expensesImportRuleEdit),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.expensesImportRuleCancel),
        ),
        FilledButton(
          onPressed: () {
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
          child: Text(l10n.expensesImportRuleSave),
        ),
      ],
    );
  }
}

// ─── Empty State ─────────────────────────────────────────────────────────────

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 56, color: colors.inkMuted),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
