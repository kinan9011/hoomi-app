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
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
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

    return Scaffold(
      appBar: widget.showAppBar
          ? AppBar(
              title: Text(l10n.expensesClustersTitle),
              actions: [
                IconButton(
                  tooltip: l10n.expensesNormalizationRulesTitle,
                  icon: const Icon(Icons.rule_outlined),
                  onPressed: () =>
                      context.push(Routes.expensesNormalizationRules_),
                ),
              ],
            )
          : null,
      body: SafeArea(
        top: !widget.showAppBar,
        child: Column(
          children: [
            _StatusFilterBar(
              value: state.statusFilter,
              onChanged: controller.setStatusFilter,
            ),
            Expanded(child: _body(context, state, l10n, controller)),
          ],
        ),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    ClustersListState state,
    AppLocalizations l10n,
    ClustersListController controller,
  ) {
    switch (state.status) {
      case ClustersListStatus.idle:
      case ClustersListStatus.loading:
        return const LoadingView();
      case ClustersListStatus.error:
        return ErrorView(
          message: l10n.expensesClustersLoadError,
          onRetry: controller.load,
        );
      case ClustersListStatus.loaded:
        return RefreshIndicator(
          onRefresh: controller.load,
          child: state.clusters.isEmpty
              // Scrollable so pull-to-refresh also works on the empty state.
              ? LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Center(
                        child: EmptyStateView(
                          icon: Icons.scatter_plot_outlined,
                          title: l10n.expensesClustersEmpty,
                        ),
                      ),
                    ),
                  ),
                )
              : _list(state.clusters, l10n),
        );
    }
  }

  Widget _list(List<MerchantClusterOut> clusters, AppLocalizations l10n) {
    return HoomiOneUiResponsiveContent(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
        itemCount: clusters.length,
        separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.sm),
        itemBuilder: (context, i) =>
            _ClusterCard(cluster: clusters[i], l10n: l10n),
      ),
    );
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
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(l10n.expensesClustersStatusFilter),
            for (final o in _kClusterStatuses)
              ChoiceChip(
                label: Text(_statusLabel(l10n, o)),
                selected: o == value,
                onSelected: (_) => onChanged(o),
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
    final theme = Theme.of(context);
    final action = ref.watch(clusterActionControllerProvider);
    // One mutation at a time across the list.
    final anyBusy = action.inFlightId != null;
    final isBusy = action.inFlightId == cluster.id;
    final hiddenSamples = cluster.sampleMerchants.length - 5;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              cluster.canonicalName.isEmpty
                  ? l10n.expensesClusterUnnamed
                  : cluster.canonicalName,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              l10n.expensesClusterMembers(
                cluster.memberCount,
                cluster.transactionCount,
              ),
              style: theme.textTheme.bodySmall,
            ),
            if (cluster.sampleMerchants.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Wrap(
                spacing: HoomiSpacing.xs,
                runSpacing: HoomiSpacing.xs,
                children: [
                  for (final m in cluster.sampleMerchants.take(5))
                    Chip(
                      label: Text(
                        m,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                  if (hiddenSamples > 0)
                    Chip(
                      label: Text(
                        l10n.expensesClusterSampleMore(hiddenSamples),
                        style: theme.textTheme.bodySmall,
                      ),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
            ],
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (cluster.status == 'pending') ...[
                  TextButton(
                    onPressed: anyBusy
                        ? null
                        : () => _onReject(context, ref, cluster.id),
                    child: Text(l10n.expensesImportClustersReject),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  FilledButton.icon(
                    onPressed: anyBusy
                        ? null
                        : () => _onAccept(context, ref, cluster),
                    icon: isBusy
                        ? const SizedBox.square(
                            dimension: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check),
                    label: Text(l10n.expensesImportClustersAccept),
                  ),
                ] else
                  Chip(
                    label: Text(_statusLabel(l10n, cluster.status)),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
          ],
        ),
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
    final accepted = await showDialog<(String, String?)>(
      context: context,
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
    return AlertDialog(
      title: Text(l10n.expensesClusterAcceptTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<String?>(
              initialValue: _categoryId,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: l10n.expensesClusterAcceptCategoryLabel,
                border: const OutlineInputBorder(),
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
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: () => _submit(l10n),
          child: Text(l10n.expensesImportClustersAccept),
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

    return Scaffold(
      appBar: showAppBar
          ? AppBar(title: Text(l10n.expensesNormalizationRulesTitle))
          : null,
      body: SafeArea(
        top: !showAppBar,
        child: Column(
          children: [
            SwitchListTile(
              title: Text(l10n.expensesNormalizationRulesActiveToggle),
              value: state.active,
              onChanged: controller.setActive,
            ),
            Expanded(child: _body(context, state, l10n, controller)),
          ],
        ),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    NormalizationRulesState state,
    AppLocalizations l10n,
    NormalizationRulesController controller,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    switch (state.status) {
      case NormalizationRulesStatus.idle:
      case NormalizationRulesStatus.loading:
        return const LoadingView();
      case NormalizationRulesStatus.error:
        return ErrorView(
          message: l10n.expensesNormalizationRulesLoadError,
          onRetry: controller.load,
        );
      case NormalizationRulesStatus.loaded:
        if (state.rules.isEmpty) {
          return EmptyStateView(
            icon: Icons.rule_outlined,
            title: l10n.expensesNormalizationRulesEmpty,
          );
        }
        return RefreshIndicator(
          onRefresh: controller.load,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(
              horizontal: HoomiSpacing.md,
              vertical: HoomiSpacing.sm,
            ),
            itemCount: state.rules.length,
            separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.xs),
            itemBuilder: (context, i) {
              final rule = state.rules[i];
              return Card(
                child: ListTile(
                  title: Text(
                    rule.replacement,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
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
                      rule.active
                          ? Icons.check_circle_outline
                          : Icons.cancel_outlined,
                      color: rule.active ? colors.success : colors.inkMuted,
                    ),
                  ),
                ),
              );
            },
          ),
        );
    }
  }
}
