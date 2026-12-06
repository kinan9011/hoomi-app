import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/confirm_delete_sheet.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../_shared/providers.dart';
import '../../../expenses/data/expense_quick_log.dart';
import '../../data/utilities_contract_list_controller.dart';
import '../../data/utilities_payment_list_controller.dart';
import '../../models/utilities_models.dart';
import '../utilities_meter_detail_screen.dart';

class MeterDetailPaymentsSection extends ConsumerWidget {
  const MeterDetailPaymentsSection({super.key, required this.meter});

  final MeterOut meter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final contracts = ref
        .watch(contractListControllerProvider(meter.id))
        .contracts;
    final contractId = contracts.isNotEmpty ? contracts.first.id : null;
    final state = contractId == null
        ? null
        : ref.watch(contractPaymentListControllerProvider(contractId));

    final total = state?.items.fold<double>(0, (a, p) => a + p.amount) ?? 0;
    final canLogExpense = ref
        .watch(usableModulesProvider)
        .contains(HoomiModule.expenses.id);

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
    } else if (state == null) {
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
      if (state.items.isNotEmpty) {
        children.add(
          Container(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.utilitiesPaymentTotalLabel,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: colors.inkSoft,
                    ),
                  ),
                ),
                Text(
                  total.toStringAsFixed(2),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                ),
              ],
            ),
          ),
        );
      }
      switch (state.status) {
        case PaymentListStatus.initial:
        case PaymentListStatus.loading:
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
        case PaymentListStatus.failure:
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
        case PaymentListStatus.empty:
          children.add(
            Padding(
              padding: const EdgeInsets.all(HoomiSpacing.sm),
              child: Text(
                l10n.utilitiesPaymentEmptyInline,
                style: TextStyle(fontSize: 13, color: colors.inkMuted),
              ),
            ),
          );
          break;
        case PaymentListStatus.loaded:
          for (final p in state.items) {
            children.add(
              MeterDetailPaymentRow(
                payment: p,
                onEdit: () => _editPayment(context, ref, l10n, contractId, p),
                onDelete: () =>
                    _deletePayment(context, ref, l10n, contractId, p),
                onLogExpense: canLogExpense
                    ? () => context.push(
                        expenseCreateUri(
                          amount: p.amount,
                          comment: meter.name,
                          date: p.paidAt,
                        ),
                      )
                    : null,
              ),
            );
          }
          break;
      }
      children.add(
        MeterDetailPaymentInlineAdd(contractId: contractId, meterId: meter.id),
      );
    }

    return MeterDetailSectionCard(
      title: l10n.utilitiesPaymentSectionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Future<void> _editPayment(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String contractId,
    MeterPaymentOut p,
  ) async {
    final amountController = TextEditingController(text: p.amount.toString());
    final noteController = TextEditingController(text: p.note);
    DateTime pickedDate = p.paidAt;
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
                    child: Text(
                      DateFormat(
                        'd MMM yyyy',
                        l10n.localeName,
                      ).format(pickedDate),
                    ),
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
                                        contractPaymentListControllerProvider(
                                          contractId,
                                        ).notifier,
                                      )
                                      .patch(
                                        p.id,
                                        MeterPaymentUpdate(
                                          amount: parsed,
                                          paidAt: pickedDate,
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
                                          l10n.utilitiesPaymentUpdateError,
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

  Future<void> _deletePayment(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    String contractId,
    MeterPaymentOut p,
  ) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => ConfirmDeleteSheet(
        icon: Icons.delete_outline,
        title: l10n.utilitiesPaymentDeleteTitle,
        description: l10n.utilitiesPaymentDeleteBody,
        destructiveLabel: l10n.utilitiesInlineDeleteTooltip,
        keepLabel: l10n.utilitiesInlineCancelAction,
        onConfirm: () async {
          if (!context.mounted) return;
          final messenger = ScaffoldMessenger.of(context);
          try {
            await ref
                .read(
                  contractPaymentListControllerProvider(contractId).notifier,
                )
                .delete(p.id);
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.utilitiesPaymentDeleteSuccess)),
            );
          } catch (_) {
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.utilitiesPaymentDeleteError)),
            );
          }
        },
      ),
    );
  }
}

class MeterDetailPaymentRow extends StatelessWidget {
  const MeterDetailPaymentRow({
    super.key,
    required this.payment,
    required this.onEdit,
    required this.onDelete,
    this.onLogExpense,
  });

  final MeterPaymentOut payment;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  /// Wave 4 cross-module link: null when the expenses module isn't usable.
  final VoidCallback? onLogExpense;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final date = DateFormat(
      'd MMM yyyy',
      l10n.localeName,
    ).format(payment.paidAt);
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
                  payment.amount.toStringAsFixed(2),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: colors.ink,
                  ),
                ),
                if (payment.note.isNotEmpty)
                  Text(
                    payment.note,
                    style: TextStyle(fontSize: 12, color: colors.inkSoft),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          if (onLogExpense != null)
            IconButton(
              tooltip: l10n.utilitiesPaymentLogExpenseTooltip,
              icon: const Icon(Icons.receipt_long_outlined, size: 18),
              onPressed: onLogExpense,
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

class MeterDetailPaymentInlineAdd extends ConsumerStatefulWidget {
  const MeterDetailPaymentInlineAdd({
    super.key,
    required this.contractId,
    required this.meterId,
  });

  final String contractId;
  final String meterId;

  @override
  ConsumerState<MeterDetailPaymentInlineAdd> createState() =>
      MeterDetailPaymentInlineAddState();
}

class MeterDetailPaymentInlineAddState
    extends ConsumerState<MeterDetailPaymentInlineAdd> {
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
    final parsed = double.tryParse(_amountController.text.trim());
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
            contractPaymentListControllerProvider(widget.contractId).notifier,
          )
          .add(
            MeterPaymentCreate(
              amount: parsed,
              paidAt: _date,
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
        SnackBar(content: Text(l10n.utilitiesPaymentAddError)),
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
            l10n.utilitiesPaymentAddCta,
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
                      DateFormat('d MMM yyyy', l10n.localeName).format(_date),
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
            alignment: AlignmentDirectional.centerEnd,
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
