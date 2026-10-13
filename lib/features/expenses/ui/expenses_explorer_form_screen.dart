import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/explorers_list_controller.dart';
import '../models/expenses_models.dart';

/// Create / edit a saved explorer (analysis config).
/// Phase 109 — UI-12.
class ExpensesExplorerFormScreen extends ConsumerStatefulWidget {
  const ExpensesExplorerFormScreen({
    super.key,
    this.explorerId,
    this.showAppBar = true,
  });

  final String? explorerId;
  final bool showAppBar;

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

  bool _loadingExisting = false;
  // Edit mode only: the explorer couldn't be loaded / no longer exists.
  bool _loadFailed = false;
  bool _notFound = false;
  String? _dateError;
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
    if (_loadFailed || _notFound) {
      setState(() {
        _loadFailed = false;
        _notFound = false;
        _loadingExisting = true;
      });
    }
    try {
      final list = ref.read(explorersListControllerProvider).explorers;
      ExplorerOut? found;
      for (final e in list) {
        if (e.id == widget.explorerId) {
          found = e;
          break;
        }
      }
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
        final failed =
            ref.read(explorersListControllerProvider).status ==
            ExplorersListStatus.error;
        setState(() {
          _loadingExisting = false;
          _loadFailed = failed;
          _notFound = !failed;
        });
        return;
      }
      final settings = found.decodedSettings;
      final explorer = found;
      setState(() {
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
      setState(() {
        _loadingExisting = false;
        _loadFailed = true;
      });
    }
  }

  Future<void> _save() async {
    if (_saving) return;
    final l10n = AppLocalizations.of(context)!;
    final formValid = _formKey.currentState?.validate() ?? false;
    final datesValid =
        _startTime == null ||
        _endTime == null ||
        !_endTime!.isBefore(_startTime!);
    setState(
      () =>
          _dateError = datesValid ? null : l10n.expensesExplorerEndBeforeStart,
    );
    if (!formValid || !datesValid) return;
    setState(() => _saving = true);
    final settings = ExplorerSettings(
      chartType: _chartType,
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      startTime: _startTime?.millisecondsSinceEpoch,
      // Inclusive end date: store the last millisecond of the picked day.
      endTime: _endTime == null
          ? null
          : DateTime(
                  _endTime!.year,
                  _endTime!.month,
                  _endTime!.day + 1,
                ).millisecondsSinceEpoch -
                1,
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
    final colors = Theme.of(context).extension<HoomiColors>()!;

    final confirmed = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.expensesExplorerDeleteConfirmTitle,
                style: Theme.of(ctx).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.expensesExplorerDeleteConfirmBody,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.xl),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: colors.danger,
                  foregroundColor: colors.surface,
                ),
                onPressed: () => Navigator.of(ctx).pop(true),
                child: Text(l10n.expensesExplorerDeleteCta),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              OutlinedButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: Text(l10n.expensesExplorerCancel),
              ),
            ],
          ),
        ),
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
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.expensesExplorerDeleteError,
          ),
        ),
      );
    }
  }

  Future<void> _pickDate({required bool start}) async {
    final initial = start
        ? (_startTime ?? DateTime.now())
        : (_endTime ?? DateTime.now());
    final firstDate = DateTime(2000);
    final lastDate = DateTime(2100);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial.isBefore(firstDate) ? firstDate : initial,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked == null || !mounted) return;
    setState(() {
      _dateError = null;
      if (start) {
        _startTime = picked;
      } else {
        _endTime = picked;
      }
    });
  }

  Widget _dateButton({
    required String label,
    required DateTime? value,
    required bool start,
    required DateFormat format,
    required AppLocalizations l10n,
  }) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _pickDate(start: start),
            icon: const Icon(Icons.event_outlined, size: 18),
            label: Text(
              value == null ? label : '$label: ${format.format(value)}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ),
        if (value != null)
          IconButton(
            tooltip: l10n.expensesTransactionsAllClear,
            icon: const Icon(Icons.clear),
            onPressed: () => setState(() {
              _dateError = null;
              if (start) {
                _startTime = null;
              } else {
                _endTime = null;
              }
            }),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (_loadingExisting || _loadFailed || _notFound) {
      // Keep the AppBar in every state so Back always works.
      return Scaffold(
        appBar: AppBar(title: Text(l10n.expensesExplorerFormEditTitle)),
        body: SafeArea(
          child: _loadingExisting
              ? const LoadingView()
              : ErrorView(
                  message: _notFound
                      ? l10n.expensesExplorerNotFound
                      : l10n.expensesExplorersLoadError,
                  onRetry: _notFound ? null : _loadExisting,
                ),
        ),
      );
    }
    final dateFmt = DateFormat.yMMMd(
      Localizations.localeOf(context).toString(),
    );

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
              icon: Icon(Icons.delete_outline, color: colors.danger),
              onPressed: _deleting ? null : _delete,
            ),
        ],
      ),
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _saving,
        submitLabel: l10n.expensesExplorerSave,
        cancelLabel: l10n.expensesExplorerCancel,
        onCancel: _saving ? null : () => context.pop(),
        onSubmit: _saving ? null : _save,
      ),
      body: SafeArea(
        child: HoomiOneUiResponsiveContent(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiOneUi.minimumSideMargin,
                vertical: HoomiSpacing.md,
              ),
              children: [
                HoomiOneUiFormSection(
                  title: l10n.expensesExplorerDetailsSection,
                  description: '', // Optional description
                  child: HoomiOneUiInteractionBlock(
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: InputDecoration(
                            labelText: l10n.expensesExplorerNameLabel,
                            border: const OutlineInputBorder(),
                          ),
                          // Backend: name required, max 64 chars.
                          maxLength: 64,
                          textInputAction: TextInputAction.next,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? l10n.expensesExplorerNameRequired
                              : null,
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        TextFormField(
                          controller: _descriptionController,
                          decoration: InputDecoration(
                            labelText: l10n.expensesExplorerDescriptionLabel,
                            border: const OutlineInputBorder(),
                          ),
                          maxLines: 2,
                          // settingsJson is capped at 4096 chars server-side.
                          maxLength: 500,
                        ),
                        const SizedBox(height: HoomiSpacing.md),
                        DropdownButtonFormField<ExplorerChartType>(
                          initialValue: _chartType,
                          decoration: InputDecoration(
                            labelText: l10n.expensesExplorerChartTypeLabel,
                            border: const OutlineInputBorder(),
                          ),
                          items: [
                            DropdownMenuItem(
                              value: ExplorerChartType.category,
                              child: Text(
                                l10n.expensesExplorerChartTypeCategory,
                              ),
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
                              child: Text(
                                l10n.expensesExplorerChartTypeHeatmap,
                              ),
                            ),
                          ],
                          onChanged: (v) =>
                              setState(() => _chartType = v ?? _chartType),
                        ),
                        const SizedBox(height: HoomiSpacing.md),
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
                        const SizedBox(height: HoomiSpacing.md),
                        _dateButton(
                          label: l10n.expensesExplorerStartTimeLabel,
                          value: _startTime,
                          start: true,
                          format: dateFmt,
                          l10n: l10n,
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        _dateButton(
                          label: l10n.expensesExplorerEndTimeLabel,
                          value: _endTime,
                          start: false,
                          format: dateFmt,
                          l10n: l10n,
                        ),
                        if (_dateError != null)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(
                              top: HoomiSpacing.xs,
                              start: HoomiSpacing.sm,
                            ),
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                _dateError!,
                                style: TextStyle(
                                  color: colors.danger,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                HoomiOneUiFormSection(
                  title: l10n.expensesExplorerSettingsSection,
                  description: '', // Optional description
                  child: HoomiOneUiInteractionBlock(
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _displayOrderController,
                          decoration: InputDecoration(
                            labelText: l10n.expensesExplorerDisplayOrderLabel,
                            border: const OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(6),
                          ],
                        ),
                        const SizedBox(height: HoomiSpacing.md),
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
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
