import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/utilities_contract_list_controller.dart';
import '../../data/utilities_device_list_controller.dart';
import '../../data/utilities_meter_form_controller.dart';
import '../../data/utilities_payment_list_controller.dart';
import '../../data/utilities_prepayment_list_controller.dart';
import '../../data/utilities_reading_edit_controller.dart';
import '../../data/utilities_reading_history_controller.dart';
import '../../data/utilities_repository.dart';
import '../../models/utilities_models.dart';
import '../utilities_csv_import_sheet.dart';
import '../utilities_meter_detail_screen.dart';
import 'utilities_meter_card.dart';
import 'utilities_meter_edit_sheet.dart';
import 'utilities_reading_form_sheet.dart';
import 'meter_detail_section_card.dart';
import 'meter_detail_usage_section.dart';
import 'meter_detail_contracts_section.dart';
import 'meter_detail_header.dart';

class MeterDetailPrepaymentSection extends ConsumerWidget {
  const MeterDetailPrepaymentSection({required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final contracts = ref
        .watch(contractListControllerProvider(meter.id))
        .contracts;
    final contractId = contracts.isNotEmpty ? contracts.first.id : null;
    final prepayState = contractId == null
        ? null
        : ref.watch(contractPrepaymentListControllerProvider(contractId));

    final children = <Widget>[];
    if (contractId == null) {
      children.add(
        Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Text(
            l10n.utilitiesContractsNoContractSelected,
            style: TextStyle(fontSize: 13, color: colors.inkMuted),
          ),
        ),
      );
    } else if (prepayState == null) {
      children.add(
        const Padding(
          padding: EdgeInsets.all(HoomiSpacing.md),
          child: SizedBox(
            height: 24,
            child: Center(
              child: SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          ),
        ),
      );
    } else {
      switch (prepayState.status) {
        case PrepaymentListStatus.initial:
        case PrepaymentListStatus.loading:
          children.add(
            const Padding(
              padding: EdgeInsets.all(HoomiSpacing.md),
              child: SizedBox(
                height: 24,
                child: Center(
                  child: SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
            ),
          );
          break;
        case PrepaymentListStatus.failure:
          children.add(
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Text(
                l10n.utilitiesDeleteContractError,
                style: TextStyle(color: colors.danger, fontSize: 13),
              ),
            ),
          );
          break;
        case PrepaymentListStatus.empty:
          children.add(
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Text(
                l10n.utilitiesPrepaymentEmptyInline,
                style: TextStyle(fontSize: 13, color: colors.inkMuted),
              ),
            ),
          );
          break;
        case PrepaymentListStatus.loaded:
          for (final a in prepayState.items) {
            children.add(
              MeterDetailPrepaymentRow(
                item: a,
                onEdit: () =>
                    _editAdjustment(context, ref, l10n, contractId, a),
                onDelete: () =>
                    _deleteAdjustment(context, ref, l10n, contractId, a),
              ),
            );
          }
          break;
      }
      children.add(
        MeterDetailPrepaymentInlineAdd(
          contractId: contractId,
          meterId: meter.id,
        ),
      );
    }

    return MeterDetailSectionCard(
      title: l10n.utilitiesPrepaymentSectionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Future<void> _editAdjustment(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String contractId,
    PrepaymentAdjustmentOut a,
  ) async {
    final amountController = TextEditingController(text: a.amount.toString());
    final noteController = TextEditingController(text: a.note);
    DateTime pickedDate = a.effectiveFrom;
    bool submitting = false;
    String? amountError;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setLocal) => Padding(
            padding: EdgeInsets.only(
              left: HoomiSpacing.lg,
              right: HoomiSpacing.lg,
              top: HoomiSpacing.lg,
              bottom: MediaQuery.of(ctx).viewInsets.bottom + HoomiSpacing.lg,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.utilitiesReadingEditTitle,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(ctx).extension<HoomiColors>()!.ink,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: amountController,
                  enabled: !submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesInlineAmountLabel,
                    errorText: amountError,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                InkWell(
                  onTap: submitting
                      ? null
                      : () async {
                          final now = DateTime.now();
                          final date = await showDatePicker(
                            context: ctx,
                            initialDate: pickedDate,
                            firstDate: DateTime(2000),
                            lastDate: now.add(const Duration(days: 1)),
                          );
                          if (date == null) return;
                          setLocal(() {
                            pickedDate = date;
                          });
                        },
                  child: InputDecorator(
                    decoration: InputDecoration(
                      labelText: l10n.utilitiesInlineDateLabel,
                    ),
                    child: Text(DateFormat('d MMM yyyy').format(pickedDate)),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextField(
                  controller: noteController,
                  enabled: !submitting,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesInlineNoteLabel,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: submitting ? null : () => Navigator.pop(ctx),
                        child: Text(l10n.utilitiesInlineCancelAction),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.md),
                    Expanded(
                      child: FilledButton(
                        onPressed: submitting
                            ? null
                            : () async {
                                final parsed = double.tryParse(
                                  amountController.text.trim(),
                                );
                                if (parsed == null) {
                                  setLocal(
                                    () => amountError =
                                        l10n.utilitiesReadingValueRequired,
                                  );
                                  return;
                                }
                                setLocal(() {
                                  submitting = true;
                                  amountError = null;
                                });
                                try {
                                  await ref
                                      .read(
                                        contractPrepaymentListControllerProvider(
                                          contractId,
                                        ).notifier,
                                      )
                                      .patch(
                                        a.id,
                                        PrepaymentAdjustmentUpdate(
                                          amount: parsed,
                                          effectiveFrom: pickedDate,
                                          note: noteController.text,
                                        ),
                                      );
                                  if (!ctx.mounted) return;
                                  Navigator.pop(ctx);
                                } catch (_) {
                                  setLocal(() {
                                    submitting = false;
                                  });
                                  if (ctx.mounted) {
                                    ScaffoldMessenger.of(ctx).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          l10n.utilitiesPrepaymentUpdateError,
                                        ),
                                      ),
                                    );
                                  }
                                }
                              },
                        child: Text(l10n.utilitiesReadingSaveChanges),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
    amountController.dispose();
    noteController.dispose();
  }

  Future<void> _deleteAdjustment(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String contractId,
    PrepaymentAdjustmentOut a,
  ) async {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.utilitiesReadingDeleteTitle),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.utilitiesInlineCancelAction),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: colors.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.utilitiesMeterHeaderDelete),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(contractPrepaymentListControllerProvider(contractId).notifier)
          .delete(a.id);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesPrepaymentDeleteSuccess)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesPrepaymentDeleteError)),
      );
    }
  }
}

class MeterDetailPrepaymentRow extends StatelessWidget {
  const MeterDetailPrepaymentRow({
    required this.item,
    required this.onEdit,
    required this.onDelete,
  });

  final PrepaymentAdjustmentOut item;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final date = DateFormat('d MMM yyyy').format(item.effectiveFrom);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.hairlineSoft)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: TextStyle(fontSize: 12, color: colors.inkMuted),
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  item.amount.toStringAsFixed(2),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                ),
                if (item.note.isNotEmpty)
                  Text(
                    item.note,
                    style: TextStyle(fontSize: 12, color: colors.inkSoft),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.utilitiesInlineEditTooltip,
            icon: const Icon(Icons.edit_outlined, size: 18),
            onPressed: onEdit,
          ),
          IconButton(
            tooltip: l10n.utilitiesInlineDeleteTooltip,
            icon: Icon(Icons.delete_outline, size: 18, color: colors.danger),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

class MeterDetailPrepaymentInlineAdd extends ConsumerStatefulWidget {
  const MeterDetailPrepaymentInlineAdd({
    required this.contractId,
    required this.meterId,
  });

  final String contractId;
  final String meterId;

  @override
  ConsumerState<MeterDetailPrepaymentInlineAdd> createState() =>
      MeterDetailPrepaymentInlineAddState();
}

class MeterDetailPrepaymentInlineAddState
    extends ConsumerState<MeterDetailPrepaymentInlineAdd> {
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime _date = DateTime.now();
  bool _submitting = false;
  String? _amountError;

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submit(AppLocalizations l10n) async {
    final text = _amountController.text.trim();
    final parsed = double.tryParse(text);
    if (parsed == null) {
      setState(() => _amountError = l10n.utilitiesReadingValueRequired);
      return;
    }
    setState(() {
      _submitting = true;
      _amountError = null;
    });
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref
          .read(
            contractPrepaymentListControllerProvider(
              widget.contractId,
            ).notifier,
          )
          .add(
            PrepaymentAdjustmentCreate(
              amount: parsed,
              effectiveFrom: _date,
              note: _noteController.text,
            ),
          );
      if (!mounted) return;
      _amountController.clear();
      _noteController.clear();
      setState(() {
        _submitting = false;
        _date = DateTime.now();
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesPrepaymentAddError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.only(top: HoomiSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.utilitiesPrepaymentAddCta,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colors.inkSoft,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _amountController,
                  enabled: !_submitting,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: l10n.utilitiesInlineAmountLabel,
                    errorText: _amountError,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.xs),
              Expanded(
                child: InkWell(
                  onTap: _submitting
                      ? null
                      : () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: _date,
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now().add(
                              const Duration(days: 1),
                            ),
                          );
                          if (picked != null) {
                            setState(() => _date = picked);
                          }
                        },
                  child: InputDecorator(
                    decoration: InputDecoration(
                      isDense: true,
                      hintText: l10n.utilitiesInlineDateLabel,
                    ),
                    child: Text(
                      DateFormat('d MMM yyyy').format(_date),
                      style: TextStyle(fontSize: 14, color: colors.ink),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          TextField(
            controller: _noteController,
            enabled: !_submitting,
            decoration: InputDecoration(
              isDense: true,
              hintText: l10n.utilitiesInlineNoteLabel,
            ),
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.tonal(
              onPressed: _submitting ? null : () => _submit(l10n),
              child: Text(l10n.utilitiesInlineAddAction),
            ),
          ),
        ],
      ),
    );
  }
}
