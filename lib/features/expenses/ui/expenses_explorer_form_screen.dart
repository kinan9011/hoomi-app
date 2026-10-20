import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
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
      // Not during mount: a deep link with an empty cache loads the list,
      // and Riverpod forbids changing a provider while the tree builds.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _loadExisting();
      });
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _displayOrderController.dispose();
    super.dispose();
  }

  /// Waits for the list load already in flight (the provider loads when it
  /// is first read), or starts one when the cached list is done but stale.
  /// Waiting instead of reading early keeps a deep link from showing "not
  /// found" while the list is still loading.
  Future<void> _awaitFreshList() async {
    bool busy(ExplorersListStatus s) =>
        s == ExplorersListStatus.initial || s == ExplorersListStatus.loading;
    if (!busy(ref.read(explorersListControllerProvider).status)) {
      await ref.read(explorersListControllerProvider.notifier).load();
      return;
    }
    final done = Completer<void>();
    final sub = ref.listenManual(explorersListControllerProvider, (_, next) {
      if (!busy(next.status) && !done.isCompleted) done.complete();
    });
    await done.future;
    sub.close();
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
        await _awaitFreshList();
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

    final confirmed = await showGlassSheet<bool>(
      context,
      title: l10n.expensesExplorerDeleteConfirmTitle,
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.expensesExplorerDeleteConfirmBody,
            style: hText(ctx, 15, color: ctx.glass.inkSoft),
          ),
          const SizedBox(height: 20),
          HButton.danger(
            full: true,
            icon: Icons.delete_rounded,
            label: l10n.expensesExplorerDeleteCta,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
          const SizedBox(height: 8),
          HButton.glass(
            full: true,
            label: l10n.expensesExplorerCancel,
            onPressed: () => Navigator.of(ctx).pop(false),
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
          child: HButton.glass(
            full: true,
            icon: Icons.event_rounded,
            label: value == null ? label : '$label: ${format.format(value)}',
            onPressed: () => _pickDate(start: start),
          ),
        ),
        if (value != null) ...[
          const SizedBox(width: 8),
          HIconButton(
            icon: Icons.close_rounded,
            label: l10n.expensesTransactionsAllClear,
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
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    if (_loadingExisting || _loadFailed || _notFound) {
      // Keep the top bar in every state so Back always works.
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            shellTopBar(context, title: l10n.expensesExplorerFormEditTitle),
            Expanded(
              child: _loadingExisting
                  ? const LoadingView()
                  : ErrorView(
                      message: _notFound
                          ? l10n.expensesExplorerNotFound
                          : l10n.expensesExplorersLoadError,
                      onRetry: _notFound ? null : _loadExisting,
                    ),
            ),
          ],
        ),
      );
    }
    final dateFmt = DateFormat.yMMMd(
      Localizations.localeOf(context).toString(),
    );

    // Form pattern: top bar with the title (and Delete when editing), glass
    // sections, sticky Cancel / Save bar.
    return Scaffold(
      backgroundColor: Colors.transparent,
      bottomNavigationBar: HoomiOneUiSubmitBar(
        isSubmitting: _saving,
        submitLabel: l10n.expensesExplorerSave,
        cancelLabel: l10n.expensesExplorerCancel,
        onCancel: _saving ? null : () => context.pop(),
        onSubmit: _saving ? null : _save,
      ),
      body: Form(
        key: _formKey,
        child: GlassScreen(
          top: shellTopBar(
            context,
            title: _isEdit
                ? l10n.expensesExplorerFormEditTitle
                : l10n.expensesExplorerFormCreateTitle,
            actions: [
              if (_isEdit)
                HIconButton(
                  icon: Icons.delete_rounded,
                  label: l10n.expensesExplorerDeleteCta,
                  onPressed: _deleting ? null : _delete,
                ),
            ],
          ),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: HoomiOneUi.formMaxContentWidth,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HoomiOneUiFormSection(
                      title: l10n.expensesExplorerDetailsSection,
                      description: '', // Optional description
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              labelText: l10n.expensesExplorerNameLabel,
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
                            ),
                            maxLines: 2,
                            // settingsJson is capped at 4096 chars server-side.
                            maxLength: 500,
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          DropdownButtonFormField<ExplorerChartType>(
                            isExpanded: true,
                            initialValue: _chartType,
                            decoration: InputDecoration(
                              labelText: l10n.expensesExplorerChartTypeLabel,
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
                                child: Text(
                                  l10n.expensesExplorerChartTypeTrend,
                                ),
                              ),
                              DropdownMenuItem(
                                value: ExplorerChartType.asset,
                                child: Text(
                                  l10n.expensesExplorerChartTypeAsset,
                                ),
                              ),
                              DropdownMenuItem(
                                value: ExplorerChartType.sankey,
                                child: Text(
                                  l10n.expensesExplorerChartTypeSankey,
                                ),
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
                            isExpanded: true,
                            initialValue: _type,
                            decoration: InputDecoration(
                              labelText: l10n.expensesExplorerTypeLabel,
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
                                child: Text(
                                  l10n.expensesStatisticsTypeTransfer,
                                ),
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
                                  style: hText(
                                    context,
                                    13,
                                    weight: FontWeight.w600,
                                    color: g.danger.fg,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    HoomiOneUiFormSection(
                      title: l10n.expensesExplorerSettingsSection,
                      description: '', // Optional description
                      child: Column(
                        children: [
                          TextFormField(
                            controller: _displayOrderController,
                            decoration: InputDecoration(
                              labelText: l10n.expensesExplorerDisplayOrderLabel,
                            ),
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(6),
                            ],
                          ),
                          const SizedBox(height: HoomiSpacing.md),
                          _SwitchRow(
                            label: l10n.expensesExplorerFavoriteLabel,
                            value: _isFavorite,
                            onChanged: (v) => setState(() => _isFavorite = v),
                          ),
                          _SwitchRow(
                            label: l10n.expensesExplorerPinnedLabel,
                            value: _isPinned,
                            onChanged: (v) => setState(() => _isPinned = v),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Label + glass switch row (replaces `SwitchListTile`); the whole row
/// toggles.
class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return HRow(
      title: Text(label),
      onTap: () => onChanged(!value),
      trailing: HToggle(
        value: value,
        onChanged: onChanged,
        semanticLabel: label,
      ),
    );
  }
}
