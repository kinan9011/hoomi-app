import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/explorers_list_controller.dart';
import '../models/expenses_models.dart';

/// Create / edit a saved explorer (analysis config).
/// Phase 109 — UI-12.
class ExpensesExplorerFormScreen extends ConsumerStatefulWidget {
  const ExpensesExplorerFormScreen({super.key, this.explorerId});

  final String? explorerId;

  @override
  ConsumerState<ExpensesExplorerFormScreen> createState() =>
      _ExpensesExplorerFormScreenState();
}

class _ExpensesExplorerFormScreenState
    extends ConsumerState<ExpensesExplorerFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _displayOrderController = TextEditingController(text: '0');

  ExplorerChartType _chartType = ExplorerChartType.category;
  TransactionType? _type; // null = all
  bool _isFavorite = false;
  bool _isPinned = false;
  DateTime? _startTime;
  DateTime? _endTime;

  ExplorerOut? _existing; // ignore: unused_field
  bool _loadingExisting = false;
  bool _saving = false;
  bool _deleting = false;

  bool get _isEdit => widget.explorerId != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      _loadingExisting = true;
      _loadExisting();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _displayOrderController.dispose();
    super.dispose();
  }

  Future<void> _loadExisting() async {
    try {
      final list = ref.read(explorersListControllerProvider).explorers;
      ExplorerOut? found;
      for (final e in list) {
        if (e.id == widget.explorerId) {
          found = e;
          break;
        }
      }
      // ponytail: fall back to a state-machine load if the list doesn't have
      // this explorer yet (e.g. opened via a deep link). Avoids a fresh
      // fetch when the list is already in memory.
      if (found == null) {
        await ref.read(explorersListControllerProvider.notifier).load();
        found = ref
            .read(explorersListControllerProvider)
            .explorers
            .where((e) => e.id == widget.explorerId)
            .firstOrNull;
      }
      if (!mounted) return;
      if (found == null) {
        setState(() => _loadingExisting = false);
        return;
      }
      final settings = found.decodedSettings;
      final explorer = found;
      setState(() {
        _existing = explorer;
        _nameController.text = explorer.name;
        _descriptionController.text = settings.description ?? '';
        _displayOrderController.text = explorer.displayOrder.toString();
        _chartType = settings.chartType;
        _type = settings.type;
        _isFavorite = settings.isFavorite ?? false;
        _isPinned = settings.isPinned ?? false;
        _startTime = settings.startTime == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(settings.startTime!);
        _endTime = settings.endTime == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(settings.endTime!);
        _loadingExisting = false;
      });
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ExplorerForm] loadExisting failed');
      setState(() => _loadingExisting = false);
    }
  }

  Future<void> _save() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _saving = true);
    final l10n = AppLocalizations.of(context)!;
    final settings = ExplorerSettings(
      chartType: _chartType,
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      startTime: _startTime?.millisecondsSinceEpoch,
      endTime: _endTime?.millisecondsSinceEpoch,
      type: _type,
      isFavorite: _isFavorite,
      isPinned: _isPinned,
    );
    final displayOrder = int.tryParse(_displayOrderController.text.trim()) ?? 0;
    final name = _nameController.text.trim();
    final controller = ref.read(explorersListControllerProvider.notifier);
    try {
      if (_isEdit) {
        await controller.update(
          widget.explorerId!,
          ExplorerUpdate(
            name: name,
            settingsJson: settings.encode(),
            displayOrder: displayOrder,
          ),
        );
      } else {
        await controller.create(
          ExplorerCreate(
            name: name,
            settingsJson: settings.encode(),
            displayOrder: displayOrder,
          ),
        );
      }
      if (!mounted) return;
      context.pop();
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ExplorerForm] save failed');
      setState(() => _saving = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.expensesExplorerSaveError)));
    }
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.expensesExplorerDeleteConfirmTitle),
        content: Text(l10n.expensesExplorerDeleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.expensesExplorerCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.expensesExplorerDeleteCta),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _deleting = true);
    try {
      await ref
          .read(explorersListControllerProvider.notifier)
          .delete(widget.explorerId!);
      if (!mounted) return;
      context.pop();
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[ExplorerForm] delete failed');
      setState(() => _deleting = false);
    }
  }

  Future<void> _pickDate({required bool start}) async {
    final initial = start
        ? (_startTime ?? DateTime.now())
        : (_endTime ?? DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2010),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        if (start) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (_loadingExisting) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.expensesExplorerFormEditTitle)),
        body: const SafeArea(
          child: Center(child: CircularProgressIndicator()),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit
              ? l10n.expensesExplorerFormEditTitle
              : l10n.expensesExplorerFormCreateTitle,
        ),
        actions: [
          if (_isEdit)
            IconButton(
              tooltip: l10n.expensesExplorerDeleteCta,
              icon: const Icon(Icons.delete_outline),
              onPressed: _deleting ? null : _delete,
            ),
        ],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: l10n.expensesExplorerNameLabel,
                  border: const OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? '!' : null,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              DropdownButtonFormField<ExplorerChartType>(
                initialValue: _chartType,
                decoration: InputDecoration(
                  labelText: l10n.expensesExplorerChartTypeLabel,
                  border: const OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(
                    value: ExplorerChartType.category,
                    child: Text(l10n.expensesExplorerChartTypeCategory),
                  ),
                  DropdownMenuItem(
                    value: ExplorerChartType.trend,
                    child: Text(l10n.expensesExplorerChartTypeTrend),
                  ),
                  DropdownMenuItem(
                    value: ExplorerChartType.asset,
                    child: Text(l10n.expensesExplorerChartTypeAsset),
                  ),
                  DropdownMenuItem(
                    value: ExplorerChartType.sankey,
                    child: Text(l10n.expensesExplorerChartTypeSankey),
                  ),
                  DropdownMenuItem(
                    value: ExplorerChartType.heatmap,
                    child: Text(l10n.expensesExplorerChartTypeHeatmap),
                  ),
                ],
                onChanged: (v) => setState(() => _chartType = v ?? _chartType),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              TextFormField(
                controller: _descriptionController,
                decoration: InputDecoration(
                  labelText: l10n.expensesExplorerDescriptionLabel,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 2,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              TextFormField(
                controller: _displayOrderController,
                decoration: InputDecoration(
                  labelText: l10n.expensesExplorerDisplayOrderLabel,
                  border: const OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: HoomiSpacing.lg),
              DropdownButtonFormField<TransactionType?>(
                initialValue: _type,
                decoration: InputDecoration(
                  labelText: l10n.expensesExplorerTypeLabel,
                  border: const OutlineInputBorder(),
                ),
                items: [
                  DropdownMenuItem(
                    value: null,
                    child: Text(l10n.expensesStatisticsTypeAll),
                  ),
                  DropdownMenuItem(
                    value: TransactionType.expense,
                    child: Text(l10n.expensesStatisticsTypeExpense),
                  ),
                  DropdownMenuItem(
                    value: TransactionType.income,
                    child: Text(l10n.expensesStatisticsTypeIncome),
                  ),
                  DropdownMenuItem(
                    value: TransactionType.transfer,
                    child: Text(l10n.expensesStatisticsTypeTransfer),
                  ),
                ],
                onChanged: (v) => setState(() => _type = v),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _pickDate(start: true),
                      child: Text(
                        _startTime == null
                            ? l10n.expensesExplorerStartTimeLabel
                            : '${l10n.expensesExplorerStartTimeLabel}: '
                                  '${_startTime!.year}-${_startTime!.month.toString().padLeft(2, '0')}-${_startTime!.day.toString().padLeft(2, '0')}',
                      ),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _pickDate(start: false),
                      child: Text(
                        _endTime == null
                            ? l10n.expensesExplorerEndTimeLabel
                            : '${l10n.expensesExplorerEndTimeLabel}: '
                                  '${_endTime!.year}-${_endTime!.month.toString().padLeft(2, '0')}-${_endTime!.day.toString().padLeft(2, '0')}',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.lg),
              SwitchListTile(
                title: Text(l10n.expensesExplorerFavoriteLabel),
                value: _isFavorite,
                onChanged: (v) => setState(() => _isFavorite = v),
                contentPadding: EdgeInsets.zero,
              ),
              SwitchListTile(
                title: Text(l10n.expensesExplorerPinnedLabel),
                value: _isPinned,
                onChanged: (v) => setState(() => _isPinned = v),
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              FilledButton(
                onPressed: _saving ? null : _save,
                style: FilledButton.styleFrom(
                  backgroundColor: colors.accent,
                  foregroundColor: colors.accentInk,
                  padding: const EdgeInsets.symmetric(
                    vertical: HoomiSpacing.md,
                  ),
                ),
                child: Text(l10n.expensesExplorerSave),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
