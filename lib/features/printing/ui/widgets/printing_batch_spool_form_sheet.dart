import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_filaments_controller.dart';
import '../../data/printing_repository.dart';
import '../../data/printing_spools_controller.dart';
import '../../models/printing_models.dart';
import 'printing_filament_picker_sheet.dart';

/// Client-side row cap for the batch-create form. Matches the server
/// hard-limit of 50 rows per request (`repo_spool.go:282-350`).
const int kBatchSpoolRowCap = 50;

/// Modal sheet for creating up to [kBatchSpoolRowCap] identical-by-default
/// spools in a single round-trip. Each row picks its own filament +
/// initial weight + optional notes. Per-row validation runs before submit.
class PrintingBatchSpoolFormSheet extends ConsumerStatefulWidget {
  const PrintingBatchSpoolFormSheet({super.key});

  @override
  ConsumerState<PrintingBatchSpoolFormSheet> createState() =>
      _PrintingBatchSpoolFormSheetState();
}

class _PrintingBatchSpoolFormSheetState
    extends ConsumerState<PrintingBatchSpoolFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late List<_BatchRowState> _rows;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _rows = [_BatchRowState()];
  }

  void _addRow() {
    if (_rows.length >= kBatchSpoolRowCap) return;
    setState(() => _rows.add(_BatchRowState()));
  }

  void _removeRow(int index) {
    if (_rows.length <= 1) return;
    setState(() {
      _rows[index].dispose();
      _rows.removeAt(index);
    });
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;

    if (!_formKey.currentState!.validate()) return;

    // Per-row filament presence is enforced by each row's validator.
    // Belt-and-braces: any row with a null materialId is treated as
    // invalid and we abort with a generic error.
    final filaments = ref.read(printingFilamentsControllerProvider).filaments;
    final hasMissingFilament = _rows.any((r) => r.materialId == null);
    if (hasMissingFilament) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.printingBatchSpoolFilamentRequired)),
        );
      return;
    }
    // Filament must exist in the user's group.
    final validFilamentIds = filaments.map((f) => f.id).toSet();
    if (_rows.any((r) => !validFilamentIds.contains(r.materialId))) {
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.printingBatchSpoolFilamentRequired)),
        );
      return;
    }

    setState(() => _submitting = true);
    try {
      final creates = _rows
          .map(
            (r) => SpoolCreate(
              materialId: r.materialId!,
              weightTotal: r.weight,
              price: r.price,
              notes: r.notes,
            ),
          )
          .toList(growable: false);

      final repo = ref.read(printingRepositoryProvider);
      final created = await repo.batchCreateSpools(creates);
      // Refresh the spools list so the dashboard picks up the new rows.
      await ref.read(printingSpoolsControllerProvider.notifier).load();

      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(
            content: Text(l10n.printingBatchCreateSuccess(created.length)),
          ),
        );
    } catch (error) {
      printError(error, null, '[PrintingBatchSpoolFormSheet] submit failed');
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(
          SnackBar(content: Text(l10n.printingBatchCreateError)),
        );
    }
  }

  @override
  void dispose() {
    for (final r in _rows) {
      r.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final atCap = _rows.length >= kBatchSpoolRowCap;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: HoomiSpacing.lg,
          right: HoomiSpacing.lg,
          top: HoomiSpacing.md,
          bottom: MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.md,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 32,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.surfaceAlt,
                    borderRadius: BorderRadius.circular(
                      HoomiSpacing.radiusFull,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.printingBatchCreateTitle,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: _rows.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: HoomiSpacing.sm),
                  itemBuilder: (context, i) =>
                      _BatchRowTile(
                        state: _rows[i],
                        index: i,
                        onRemove: _rows.length > 1
                            ? () => _removeRow(i)
                            : null,
                        onChanged: () {
                          if (mounted) setState(() {});
                        },
                      ),
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Row(
                children: [
                  TextButton.icon(
                    onPressed: atCap ? null : _addRow,
                    icon: const Icon(Icons.add),
                    label: Text(l10n.printingBatchCreateAddRow),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Text(
                    '${_rows.length} / $kBatchSpoolRowCap',
                    style: textTheme.bodySmall?.copyWith(
                      color: atCap ? colors.danger : colors.inkMuted,
                    ),
                  ),
                  if (atCap) ...[
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: Text(
                        l10n.printingBatchCreateCapReached,
                        style: textTheme.bodySmall?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: HoomiSpacing.md),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: _submitting
                        ? null
                        : () => Navigator.of(context).pop(),
                    child: Text(l10n.cancel),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: FilledButton(
                      onPressed: _submitting ? null : _submit,
                      child: _submitting
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              l10n.printingBatchCreateSubmitCta(_rows.length),
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BatchRowState {
  String? materialId;
  String? materialName;
  final TextEditingController weightCtrl = TextEditingController();
  final TextEditingController priceCtrl = TextEditingController();
  final TextEditingController notesCtrl = TextEditingController();

  double get weight => double.tryParse(weightCtrl.text.trim()) ?? 0.0;
  double get price => double.tryParse(priceCtrl.text.trim()) ?? 0.0;
  String get notes => notesCtrl.text.trim();

  void dispose() {
    weightCtrl.dispose();
    priceCtrl.dispose();
    notesCtrl.dispose();
  }
}

class _BatchRowTile extends ConsumerWidget {
  const _BatchRowTile({
    required this.state,
    required this.index,
    required this.onChanged,
    this.onRemove,
  });

  final _BatchRowState state;
  final int index;
  final VoidCallback? onRemove;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final filaments = ref.watch(printingFilamentsControllerProvider).filaments;
    final selected = state.materialId == null
        ? null
        : filaments.where((f) => f.id == state.materialId).firstOrNull;

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        border: Border.all(color: colors.hairlineSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '#${index + 1}',
                style: textTheme.titleSmall?.copyWith(color: colors.inkMuted),
              ),
              const Spacer(),
              if (onRemove != null)
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: l10n.printingBatchCreateRemoveRow,
                  onPressed: onRemove,
                ),
            ],
          ),
          InkWell(
            onTap: () => _pickFilamentWithRef(context, ref),
            child: InputDecorator(
              decoration: InputDecoration(
                labelText: l10n.printingMaterialFieldLabel,
              ),
              child: Text(
                selected?.name ?? state.materialName ?? '—',
                style: textTheme.bodyLarge?.copyWith(
                  color: selected == null && state.materialId == null
                      ? colors.inkMuted
                      : null,
                ),
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextFormField(
            controller: state.weightCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
            ],
            decoration: InputDecoration(
              labelText: l10n.printingInitialWeightLabel,
            ),
            onChanged: (_) => onChanged(),
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return l10n.printingBatchSpoolWeightRequired;
              }
              final n = double.tryParse(v.trim());
              if (n == null || n <= 0) {
                return l10n.printingBatchSpoolWeightRequired;
              }
              return null;
            },
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextFormField(
            controller: state.priceCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
            ],
            decoration: const InputDecoration(
              labelText: 'Price (optional)',
            ),
            onChanged: (_) => onChanged(),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextFormField(
            controller: state.notesCtrl,
            maxLines: 1,
            decoration: InputDecoration(
              labelText: l10n.printingNotesFieldLabel,
            ),
          ),
        ],
      ),
    );
  }

  void _pickFilamentWithRef(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => PrintingFilamentPickerSheet(
        selectedFilamentId: state.materialId,
        onSelected: (id) {
          final filaments =
              ref.read(printingFilamentsControllerProvider).filaments;
          final filament = filaments.where((f) => f.id == id).firstOrNull;
          state.materialId = id;
          state.materialName = filament?.name;
          onChanged();
        },
      ),
    );
  }
}
