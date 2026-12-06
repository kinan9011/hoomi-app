// Phase 23 (v2.3) — Merchant cluster review UI.
//
// Two screens:
//   - ExpensesClustersScreen: list pending/accepted/rejected clusters
//     with Accept/Reject actions per row.
//   - ExpensesNormalizationRulesScreen: read-only list of normalization
//     rules with an active-only toggle.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/clusters_controller.dart';
import '../models/expenses_v23_models.dart';

const _kClusterStatuses = ['pending', 'accepted', 'rejected'];

String _statusLabel(AppLocalizations l10n, String status) => switch (status) {
  'pending' => l10n.expensesImportClustersStatusPending,
  'accepted' => l10n.expensesImportClustersStatusAccepted,
  'rejected' => l10n.expensesImportClustersStatusRejected,
  _ => status,
};

class ExpensesClustersScreen extends ConsumerStatefulWidget {
  const ExpensesClustersScreen({super.key, this.showAppBar = false});
  final bool showAppBar;

  @override
  ConsumerState<ExpensesClustersScreen> createState() =>
      _ExpensesClustersScreenState();
}

class _ExpensesClustersScreenState
    extends ConsumerState<ExpensesClustersScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(clustersListControllerProvider);
    final controller = ref.read(clustersListControllerProvider.notifier);
    final top = widget.showAppBar
        ? shellTopBar(
            context,
            actions: [
              HIconButton(
                icon: Icons.rule_rounded,
                label: l10n.expensesNormalizationRulesTitle,
                onPressed: () =>
                    context.push(Routes.expensesNormalizationRules_),
              ),
            ],
          )
        : null;
    final header = <Widget>[
      if (widget.showAppBar)
        BigTitle(
          title: l10n.expensesClustersTitle,
          module: HoomiModule.expenses,
        ),
      _StatusFilterBar(
        value: state.statusFilter,
        onChanged: controller.setStatusFilter,
      ),
    ];

    final Widget body;
    if (state.status == ClustersListStatus.loaded) {
      // Scrollable either way so pull-to-refresh also works when empty.
      body = GlassScreen(
        top: top,
        onRefresh: controller.load,
        children: [
          ...header,
          if (state.clusters.isEmpty)
            EmptyStateView(
              icon: Icons.scatter_plot_outlined,
              title: l10n.expensesClustersEmpty,
            )
          else
            for (final c in state.clusters)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _ClusterCard(cluster: c, l10n: l10n),
              ),
        ],
      );
    } else {
      body = Column(
        children: [
          ?top,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: header,
            ),
          ),
          Expanded(
            child: state.status == ClustersListStatus.error
                ? ErrorView(
                    message: l10n.expensesClustersLoadError,
                    onRetry: controller.load,
                  )
                : const LoadingView(),
          ),
        ],
      );
    }

    return Scaffold(backgroundColor: Colors.transparent, body: body);
  }
}

class _StatusFilterBar extends StatelessWidget {
  const _StatusFilterBar({required this.value, required this.onChanged});

  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Semantics(
        container: true,
        label: l10n.expensesClustersStatusFilter,
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final o in _kClusterStatuses)
              HChip(
                label: _statusLabel(l10n, o),
                selected: o == value,
                onTap: () => onChanged(o),
              ),
          ],
        ),
      ),
    );
  }
}

class _ClusterCard extends ConsumerWidget {
  const _ClusterCard({required this.cluster, required this.l10n});

  final MerchantClusterOut cluster;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final action = ref.watch(clusterActionControllerProvider);
    // One mutation at a time across the list.
    final anyBusy = action.inFlightId != null;
    final isBusy = action.inFlightId == cluster.id;
    final hiddenSamples = cluster.sampleMerchants.length - 5;

    final g = context.glass;
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              HThumb(
                icon: Icons.storefront_rounded,
                hue: HoomiModule.expenses.hue,
                size: 44,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cluster.canonicalName.isEmpty
                          ? l10n.expensesClusterUnnamed
                          : cluster.canonicalName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: hText(context, 16, weight: FontWeight.w700),
                    ),
                    Text(
                      l10n.expensesClusterMembers(
                        cluster.memberCount,
                        cluster.transactionCount,
                      ),
                      style: hText(context, 14, color: g.inkSoft),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (cluster.sampleMerchants.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final m in cluster.sampleMerchants.take(5))
                  HPill(label: m),
                if (hiddenSamples > 0)
                  HPill(label: l10n.expensesClusterSampleMore(hiddenSamples)),
              ],
            ),
          ],
          const SizedBox(height: 12),
          if (cluster.status == 'pending')
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              runSpacing: 8,
              children: [
                HButton.glass(
                  small: true,
                  label: l10n.expensesImportClustersReject,
                  onPressed: anyBusy
                      ? null
                      : () => _onReject(context, ref, cluster.id),
                ),
                HButton(
                  small: true,
                  icon: Icons.check_rounded,
                  label: l10n.expensesImportClustersAccept,
                  loading: isBusy,
                  onPressed: anyBusy
                      ? null
                      : () => _onAccept(context, ref, cluster),
                ),
              ],
            )
          else
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: HPill(
                label: _statusLabel(l10n, cluster.status),
                tone: cluster.status == 'accepted' ? HTone.ok : HTone.warn,
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _onAccept(
    BuildContext context,
    WidgetRef ref,
    MerchantClusterOut cluster,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(clusterActionControllerProvider.notifier);
    final list = ref.read(clustersListControllerProvider.notifier);
    final accepted = await showGlassSheet<(String, String?)>(
      context,
      title: l10n.expensesClusterAcceptTitle,
      builder: (_) => _AcceptClusterDialog(cluster: cluster),
    );
    if (accepted == null) return;
    final result = await controller.accept(
      cluster.id,
      canonicalName: accepted.$1,
      categoryId: accepted.$2,
    );
    if (result != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesClusterAcceptedSuccess)),
      );
      await list.load();
    } else {
      messenger.showSnackBar(SnackBar(content: Text(_errorMessage(ref))));
    }
  }

  Future<void> _onReject(BuildContext context, WidgetRef ref, String id) async {
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(clusterActionControllerProvider.notifier);
    final list = ref.read(clustersListControllerProvider.notifier);
    var confirmed = false;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: false,
      builder: (_) => SafeArea(
        child: ConfirmDeleteSheet(
          icon: Icons.block_outlined,
          title: l10n.expensesClusterRejectConfirmTitle,
          description: l10n.expensesClusterRejectConfirmBody,
          destructiveLabel: l10n.expensesImportClustersReject,
          keepLabel: l10n.commonCancel,
          onConfirm: () => confirmed = true,
        ),
      ),
    );
    if (!confirmed) return;
    final result = await controller.reject(id);
    if (result != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesClusterRejectedSuccess)),
      );
      await list.load();
    } else {
      messenger.showSnackBar(SnackBar(content: Text(_errorMessage(ref))));
    }
  }

  String _errorMessage(WidgetRef ref) {
    final err = ref.read(clusterActionControllerProvider).lastError;
    if (err is ArgumentError) {
      return l10n.expensesClusterAcceptCanonicalNameRequired;
    }
    if (err is NotFoundException) return l10n.expensesClusterNotFound;
    if (err is ConflictException) return l10n.expensesClusterAlreadyProcessed;
    return l10n.commonActionFailed;
  }
}

/// Canonical name + optional category picker. Pops `(name, categoryId?)`.
class _AcceptClusterDialog extends ConsumerStatefulWidget {
  const _AcceptClusterDialog({required this.cluster});

  final MerchantClusterOut cluster;

  @override
  ConsumerState<_AcceptClusterDialog> createState() =>
      _AcceptClusterDialogState();
}

class _AcceptClusterDialogState extends ConsumerState<_AcceptClusterDialog> {
  late final TextEditingController _name = TextEditingController(
    text: widget.cluster.canonicalName,
  );
  String? _categoryId;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _submit(AppLocalizations l10n) {
    final v = _name.text.trim();
    if (v.isEmpty) {
      setState(() => _error = l10n.expensesClusterAcceptCanonicalNameRequired);
      return;
    }
    Navigator.of(context).pop((v, _categoryId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final categories =
        ref.watch(clusterCategoryOptionsProvider).valueOrNull ?? const [];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _name,
          autofocus: true,
          maxLength: 128,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _submit(l10n),
          onChanged: (_) {
            if (_error != null) setState(() => _error = null);
          },
          decoration: InputDecoration(
            labelText: l10n.expensesClusterAcceptCanonicalNameLabel,
            errorText: _error,
          ),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        DropdownButtonFormField<String?>(
          initialValue: _categoryId,
          isExpanded: true,
          decoration: InputDecoration(
            labelText: l10n.expensesClusterAcceptCategoryLabel,
          ),
          items: [
            DropdownMenuItem<String?>(
              value: null,
              child: Text(l10n.expensesFormCategoryNone),
            ),
            for (final c in categories)
              DropdownMenuItem<String?>(
                value: c.id,
                child: Text(c.name, overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: (v) => setState(() => _categoryId = v),
        ),
        const SizedBox(height: 20),
        HButton(
          full: true,
          label: l10n.expensesImportClustersAccept,
          onPressed: () => _submit(l10n),
        ),
        const SizedBox(height: 8),
        HButton.ghost(
          full: true,
          label: l10n.commonCancel,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

// ─── Normalization rules (read-only browser) ─────────────────────────────────

class ExpensesNormalizationRulesScreen extends ConsumerWidget {
  const ExpensesNormalizationRulesScreen({super.key, this.showAppBar = false});

  final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(normalizationRulesControllerProvider);
    final controller = ref.read(normalizationRulesControllerProvider.notifier);
    final top = showAppBar ? shellTopBar(context) : null;
    final header = <Widget>[
      if (showAppBar)
        BigTitle(
          title: l10n.expensesNormalizationRulesTitle,
          module: HoomiModule.expenses,
        ),
      GlassList(
        children: [
          HRow(
            title: Text(l10n.expensesNormalizationRulesActiveToggle),
            onTap: () => controller.setActive(!state.active),
            trailing: HToggle(
              value: state.active,
              onChanged: controller.setActive,
              semanticLabel: l10n.expensesNormalizationRulesActiveToggle,
            ),
          ),
        ],
      ),
      const SizedBox(height: 16),
    ];

    final Widget body;
    if (state.status == NormalizationRulesStatus.loaded) {
      body = GlassScreen(
        top: top,
        onRefresh: controller.load,
        children: [
          ...header,
          if (state.rules.isEmpty)
            EmptyStateView(
              icon: Icons.rule_outlined,
              title: l10n.expensesNormalizationRulesEmpty,
            )
          else
            GlassList(
              children: [for (final rule in state.rules) _RuleRow(rule: rule)],
            ),
        ],
      );
    } else {
      body = Column(
        children: [
          ?top,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: header,
            ),
          ),
          Expanded(
            child: state.status == NormalizationRulesStatus.error
                ? ErrorView(
                    message: l10n.expensesNormalizationRulesLoadError,
                    onRetry: controller.load,
                  )
                : const LoadingView(),
          ),
        ],
      );
    }
    return Scaffold(backgroundColor: Colors.transparent, body: body);
  }
}

class _RuleRow extends StatelessWidget {
  const _RuleRow({required this.rule});

  final NormalizationRuleOut rule;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    return HRow(
      title: Text(rule.replacement, maxLines: 1),
      subtitle: Text(
        '${l10n.expensesNormalizationRulesColPattern}: '
        '${rule.pattern.join(' · ')}',
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Tooltip(
        message: rule.active
            ? l10n.expensesNormalizationRulesActiveToggle
            : l10n.notifierIsInactive,
        child: Icon(
          rule.active ? Icons.check_circle_rounded : Icons.cancel_outlined,
          color: rule.active ? g.ok.fg : g.inkMuted,
        ),
      ),
    );
  }
}
