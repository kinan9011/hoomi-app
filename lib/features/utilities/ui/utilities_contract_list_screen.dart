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

/// Lists all contracts for a meter with FAB to add and swipe-to-delete.
class UtilitiesContractListScreen extends ConsumerWidget {
  const UtilitiesContractListScreen({super.key, required this.meterId});

  final String meterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(contractListControllerProvider(meterId));

    // Background error SnackBar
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
      body = Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.description_outlined, size: 64, color: colors.inkMuted),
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
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.xl),
              child: Text(
                l10n.utilitiesContractsEmptyBody,
                style: TextStyle(fontSize: 14, color: colors.inkMuted),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xl),
            FilledButton(
              onPressed: () =>
                  context.push(AppRoutes.utilitiesContractCreate(meterId)),
              child: Text(l10n.utilitiesAddContractCta),
            ),
          ],
        ),
      );
    } else {
      body = ListView.separated(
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
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.utilitiesContractsTitle)),
      floatingActionButton: FloatingActionButton(
        tooltip: l10n.utilitiesAddContractCta,
        backgroundColor: colors.accent,
        foregroundColor: colors.accentInk,
        onPressed: () =>
            context.push(AppRoutes.utilitiesContractCreate(meterId)),
        child: const Icon(Icons.add),
      ),
      body: SafeArea(child: body),
    );
  }
}

// ─── Contract Card ────────────────────────────────────────────────────────────

class _ContractCard extends StatelessWidget {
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

  String _billingCycleLabel() {
    switch (contract.billingCycle) {
      case BillingCycle.monthly:
        return l10n.utilitiesContractBillingMonthly;
      case BillingCycle.quarterly:
        return l10n.utilitiesContractBillingQuarterly;
      case BillingCycle.annual:
        return l10n.utilitiesContractBillingAnnual;
      case BillingCycle.custom:
        return l10n.utilitiesContractBillingCustom;
    }
  }

  String _dateRange() {
    final fmt = DateFormat('d MMM yyyy');
    if (contract.startDate == null) return '';
    if (contract.endDate == null) {
      return 'From ${fmt.format(contract.startDate!)}';
    }
    return '${fmt.format(contract.startDate!)} – ${fmt.format(contract.endDate!)}';
  }

  @override
  Widget build(BuildContext context) {
    final cycleLabel = _billingCycleLabel();
    final dateRange = _dateRange();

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
        label:
            '$cycleLabel, ${contract.allowanceAmount} ${contract.allowanceUnit}',
        button: true,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.md,
            vertical: HoomiSpacing.sm,
          ),
          title: Text(
            cycleLabel,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: colors.ink,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (dateRange.isNotEmpty)
                Text(
                  dateRange,
                  style: TextStyle(fontSize: 13, color: colors.inkMuted),
                ),
              Text(
                '${contract.allowanceAmount} ${contract.allowanceUnit}',
                style: TextStyle(fontSize: 13, color: colors.inkSoft),
              ),
              if (contract.standingCharge > 0)
                Text(
                  'Standing: ${contract.standingCharge}',
                  style: TextStyle(fontSize: 13, color: colors.inkSoft),
                ),
            ],
          ),
          trailing: Icon(Icons.chevron_right, color: colors.inkMuted, size: 20),
          onTap: () => context.push(
            AppRoutes.utilitiesContractEdit(meterId, contract.id),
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
