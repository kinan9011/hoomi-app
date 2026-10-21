import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/utilities_contract_list_controller.dart';
import '../models/utilities_models.dart';
import 'utilities_contract_form_screen.dart';

class UtilitiesContractListScreen extends ConsumerStatefulWidget {
  const UtilitiesContractListScreen({super.key, required this.meterId});

  final String meterId;
  // final bool showAppBar;
  // Future constructor integration: this.showAppBar = true,

  @override
  ConsumerState<UtilitiesContractListScreen> createState() =>
      _UtilitiesContractListScreenState();
}

class _UtilitiesContractListScreenState
    extends ConsumerState<UtilitiesContractListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(contractListControllerProvider(widget.meterId));

    if (state.backgroundError) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.utilitiesDeleteContractError)),
          );
          ref
              .read(contractListControllerProvider(widget.meterId).notifier)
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
        onRetry: () => ref
            .read(contractListControllerProvider(widget.meterId).notifier)
            .load(),
      );
    } else if (state.contracts.isEmpty) {
      body = LayoutBuilder(
        builder: (context, constraints) => RefreshIndicator(
          onRefresh: () => ref
              .read(contractListControllerProvider(widget.meterId).notifier)
              .refresh(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: EmptyStateView(
                icon: Icons.description_outlined,
                title: l10n.utilitiesContractsEmpty,
                subtitle: l10n.utilitiesContractsEmptyBody,
                action: HButton(
                  icon: Icons.add_rounded,
                  label: l10n.utilitiesAddContractCta,
                  onPressed: () async {
                    await context.push(
                      Routes.meterContractCreate_(id: widget.meterId),
                    );
                    if (context.mounted) {
                      ref
                          .read(
                            contractListControllerProvider(
                              widget.meterId,
                            ).notifier,
                          )
                          .refresh();
                    }
                  },
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      final filteredContracts = state.contracts.where((c) {
        if (_searchQuery.isEmpty) return true;
        final providerMatch = c.provider.toLowerCase().contains(_searchQuery);
        final numberMatch =
            c.contractNumber?.toLowerCase().contains(_searchQuery) ?? false;
        return providerMatch || numberMatch;
      }).toList();

      body = Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: TextField(
              controller: _searchController,
              focusNode: _searchFocusNode,
              decoration: InputDecoration(
                hintText: l10n.utilitiesContractSearchHint,
                prefixIcon: Icon(Icons.search, color: colors.inkMuted),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear, color: colors.inkMuted),
                        tooltip: l10n.utilitiesClearSearchTooltip,
                        onPressed: () {
                          _searchController.clear();
                        },
                      )
                    : null,
                filled: true,
                fillColor: context.glass.field,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(999),
                  borderSide: BorderSide(color: context.glass.hair),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(999),
                  borderSide: BorderSide(color: context.glass.hair),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                  vertical: HoomiSpacing.sm,
                ),
              ),
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref
                  .read(contractListControllerProvider(widget.meterId).notifier)
                  .refresh(),
              child: filteredContracts.isEmpty
                  ? SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.all(HoomiSpacing.xl),
                        child: EmptyStateView(
                          icon: Icons.search_off,
                          title: l10n.utilitiesContractSearchEmpty,
                        ),
                      ),
                    )
                  : ListView.separated(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        16,
                        0,
                        16,
                        120,
                      ),
                      itemCount: filteredContracts.length,
                      separatorBuilder: (context2, index) =>
                          const SizedBox(height: 10),
                      itemBuilder: (ctx, i) => _ContractCard(
                        contract: filteredContracts[i],
                        meterId: widget.meterId,
                        l10n: l10n,
                        colors: colors,
                        onDelete: () => ref
                            .read(
                              contractListControllerProvider(
                                widget.meterId,
                              ).notifier,
                            )
                            .delete(filteredContracts[i].id),
                      ),
                    ),
            ),
          ),
        ],
      );
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: shellTopBar(context, title: l10n.utilitiesContractsTitle),
      floatingActionButton: HFab(
        label: l10n.utilitiesAddContractCta,
        onPressed: () async {
          await context.push(Routes.meterContractCreate_(id: widget.meterId));
          if (context.mounted) {
            ref
                .read(contractListControllerProvider(widget.meterId).notifier)
                .refresh();
          }
        },
      ),
      body: SafeArea(
        child: HoomiFoldAwarePane(
          child: CallbackShortcuts(
            bindings: <ShortcutActivator, VoidCallback>{
              const SingleActivator(LogicalKeyboardKey.keyF, control: true):
                  _searchFocusNode.requestFocus,
              const SingleActivator(LogicalKeyboardKey.escape): () {
                if (_searchController.text.isNotEmpty) {
                  _searchController.clear();
                } else {
                  _searchFocusNode.unfocus();
                }
              },
            },
            child: HoomiOneUiResponsiveContent(
              maxWidth: HoomiOneUi.defaultMaxContentWidth,
              padding: EdgeInsets.zero,
              child: body,
            ),
          ),
        ),
      ),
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
    final fmt = DateFormat('d MMM yyyy', l10n.localeName);
    if (contract.validUntil == null) {
      // Open-ended: the arrow points along the reading direction.
      final arrow = Bidi.isRtlLanguage(l10n.localeName) ? '←' : '→';
      return '${fmt.format(contract.validFrom)} $arrow';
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
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: HoomiSpacing.lg),
        child: Icon(Icons.delete_outline, color: colors.danger, size: 24),
      ),
      confirmDismiss: (_) async => _showDeleteSheet(context),
      onDismissed: (_) => onDelete(),
      child: Semantics(
        label: semanticsLabel,
        button: true,
        child: GlassCard(
          flat: true,
          padding: EdgeInsets.zero,
          onTap: () async {
            await context.push(
              Routes.meterContractEdit_(id: meterId, cid: contract.id),
            );
            if (context.mounted) {
              ref
                  .read(contractListControllerProvider(meterId).notifier)
                  .refresh();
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
                if (contract.contractNumber != null &&
                    contract.contractNumber!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      contract.contractNumber!,
                      style: TextStyle(fontSize: 13, color: colors.inkMuted),
                    ),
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
