import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_contract_list_controller.dart';
import '../models/utilities_models.dart';
import 'utilities_contract_form_screen.dart';

class UtilitiesContractListScreen extends ConsumerWidget {
  const UtilitiesContractListScreen({super.key, required this.meterId});

  final String meterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(contractListControllerProvider(meterId));

    if (state.backgroundError) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.utilitiesDeleteContractError)),
          );
          ref
              .read(contractListControllerProvider(meterId).notifier)
              .clearBackgroundError();
        }
      });
    }

    Widget body;

    if (state.status == ContractListStatus.loading && state.contracts.isEmpty) {
      body = const LoadingView();
    } else if (state.status == ContractListStatus.failure &&
        state.contracts.isEmpty) {
      body = ErrorView(
        message: l10n.utilitiesContractLoadError,
        retryLabel: l10n.retry,
        onRetry: () =>
            ref.read(contractListControllerProvider(meterId).notifier).load(),
      );
    } else if (state.contracts.isEmpty) {
      body = LayoutBuilder(
        builder: (context, constraints) => RefreshIndicator(
          onRefresh: () => ref
              .read(contractListControllerProvider(meterId).notifier)
              .refresh(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.description_outlined,
                        size: 64, color: colors.inkMuted),
                    const SizedBox(height: HoomiSpacing.lg),
                    Text(
                      l10n.utilitiesContractsEmpty,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: colors.ink,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.sm),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: HoomiSpacing.xl),
                      child: Text(
                        l10n.utilitiesContractsEmptyBody,
                        style: TextStyle(fontSize: 14, color: colors.inkMuted),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: HoomiSpacing.xl),
                    FilledButton(
                      onPressed: () async {
                        await context
                            .push(Routes.meterContractCreate_(id: meterId));
                        if (context.mounted) {
                          ref
                              .read(contractListControllerProvider(meterId)
                                  .notifier)
                              .refresh();
                        }
                      },
                      child: Text(l10n.utilitiesAddContractCta),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      body = RefreshIndicator(
        onRefresh: () => ref
            .read(contractListControllerProvider(meterId).notifier)
            .refresh(),
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          itemCount: state.contracts.length,
          separatorBuilder: (context2, index) =>
              Divider(color: colors.hairlineSoft, height: 1),
          itemBuilder: (ctx, i) => _ContractCard(
            contract: state.contracts[i],
            meterId: meterId,
            l10n: l10n,
            colors: colors,
            onDelete: () => ref
                .read(contractListControllerProvider(meterId).notifier)
                .delete(state.contracts[i].id),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.utilitiesContractsTitle)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.utilitiesAddContractCta,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () async {
          await context.push(Routes.meterContractCreate_(id: meterId));
          if (context.mounted) {
            ref.read(contractListControllerProvider(meterId).notifier).refresh();
          }
        },
        child: const Icon(Icons.add),
      ),
      body: SafeArea(child: body),
    );
  }
}

bool _isContractActive(MeterContractOut c, DateTime now) {
  if (c.validFrom.isAfter(now)) return false;
  if (c.validUntil != null && c.validUntil!.isBefore(now)) return false;
  return true;
}

String _formatCurrency(double amount, String currencyCode) {
  try {
    final fmt = NumberFormat.simpleCurrency(name: currencyCode);
    return fmt.format(amount);
  } catch (_) {
    return '$amount $currencyCode';
  }
}

class _ContractCard extends ConsumerWidget {
  const _ContractCard({
    required this.contract,
    required this.meterId,
    required this.l10n,
    required this.colors,
    required this.onDelete,
  });

  final MeterContractOut contract;
  final String meterId;
  final AppLocalizations l10n;
  final HoomiColors colors;
  final VoidCallback onDelete;

  String _billingLabel() => billingModelLabel(l10n, contract.billingModel);

  String _cycleLabel() => periodKindLabel(l10n, contract.periodKind);

  String _dateRange() {
    final fmt = DateFormat('d MMM yyyy');
    if (contract.validUntil == null) {
      return '${fmt.format(contract.validFrom)} →';
    }
    return '${fmt.format(contract.validFrom)} – ${fmt.format(contract.validUntil!)}';
  }

  List<_ContractSummaryRow> _summaryRows() {
    final rows = <_ContractSummaryRow>[];
    if (contract.basePrice > 0) {
      rows.add(
        _ContractSummaryRow(
          label: l10n.utilitiesContractBasePrice,
          value: _formatCurrency(contract.basePrice, contract.currency),
        ),
      );
    }
    if (contract.unitRate > 0) {
      final label = contract.billingModel == BillingModel.allowance
          ? l10n.utilitiesContractOverageRate
          : l10n.utilitiesContractUnitRate;
      rows.add(
        _ContractSummaryRow(
          label: label,
          value: _formatCurrency(contract.unitRate, contract.currency),
        ),
      );
    }
    if (contract.standingCharge > 0) {
      rows.add(
        _ContractSummaryRow(
          label: l10n.utilitiesContractStandingCharge,
          value: _formatCurrency(contract.standingCharge, contract.currency),
        ),
      );
    }
    return rows;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = _isContractActive(contract, DateTime.now());
    final billingLabel = _billingLabel();
    final cycleLabel = _cycleLabel();
    final summary = _summaryRows();
    final semanticsLabel = active
        ? l10n.utilitiesContractActiveBadgeSemantics(
            contract.provider,
            billingLabel,
            cycleLabel,
          )
        : l10n.utilitiesContractInactiveBadgeSemantics(
            contract.provider,
            billingLabel,
            cycleLabel,
          );

    return Dismissible(
      key: ValueKey(contract.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: colors.danger.withValues(alpha: 0.12),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: HoomiSpacing.lg),
        child: Icon(Icons.delete_outline, color: colors.danger, size: 24),
      ),
      confirmDismiss: (_) async => _showDeleteSheet(context),
      onDismissed: (_) => onDelete(),
      child: Semantics(
        label: semanticsLabel,
        button: true,
        child: InkWell(
          onTap: () async {
            await context.push(
              Routes.meterContractEdit_(id: meterId, cid: contract.id),
            );
            if (context.mounted) {
              ref.read(contractListControllerProvider(meterId).notifier).refresh();
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        contract.provider,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: colors.ink,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (active)
                      _StatusBadge(
                        label: l10n.utilitiesContractActive,
                        color: colors.accent,
                        textColor: colors.accentInk,
                      )
                    else
                      _StatusBadge(
                        label: l10n.utilitiesContractInactive,
                        color: colors.hairline,
                        textColor: colors.inkMuted,
                      ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Row(
                  children: [
                    _TagPill(label: billingLabel, colors: colors),
                    const SizedBox(width: HoomiSpacing.xs),
                    _TagPill(label: cycleLabel, colors: colors),
                    const Spacer(),
                    Text(
                      _dateRange(),
                      style: TextStyle(fontSize: 12, color: colors.inkMuted),
                    ),
                  ],
                ),
                if (summary.isNotEmpty) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  for (final row in summary)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              row.label,
                              style: TextStyle(
                                fontSize: 13,
                                color: colors.inkSoft,
                              ),
                            ),
                          ),
                          Text(
                            row.value,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: colors.ink,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<bool?> _showDeleteSheet(BuildContext context) {
    return showModalBottomSheet<bool>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, size: 48, color: colors.danger),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              l10n.utilitiesDeleteContractTitle,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.utilitiesDeleteContractBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            Semantics(
              button: true,
              label: l10n.utilitiesDeleteContractConfirm,
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: colors.danger),
                  onPressed: () => Navigator.pop(ctx, true),
                  child: Text(l10n.utilitiesDeleteContractConfirm),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(l10n.utilitiesDeleteContractCancel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
  }
}

class _ContractSummaryRow {
  const _ContractSummaryRow({required this.label, required this.value});
  final String label;
  final String value;
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({
    required this.label,
    required this.color,
    required this.textColor,
  });

  final String label;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }
}

class _TagPill extends StatelessWidget {
  const _TagPill({required this.label, required this.colors});

  final String label;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        border: Border.all(color: colors.hairline),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: colors.inkSoft,
        ),
      ),
    );
  }
}
