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

import '../../../core/routing/generated/manifest.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
import '../data/clusters_controller.dart';
import '../models/expenses_v23_models.dart';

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
    final colors = Theme.of(context).extension<HoomiColors>()!;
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
            Expanded(child: _body(context, state, colors, l10n, controller)),
          ],
        ),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    ClustersListState state,
    HoomiColors colors,
    AppLocalizations l10n,
    ClustersListController controller,
  ) {
    switch (state.status) {
      case ClustersListStatus.idle:
      case ClustersListStatus.loading:
        return const LoadingView();
      case ClustersListStatus.error:
        if (state.clusters.isEmpty) {
          return EmptyStateView(
            icon: Icons.error_outline,
            title: state.error?.toString() ?? l10n.expensesStatisticsLoadError,
          );
        }
        return Column(
          children: [
            _ErrorBanner(
              message: state.error?.toString() ?? '',
              colors: colors,
            ),
            Expanded(child: _list(context, state.clusters, l10n)),
          ],
        );
      case ClustersListStatus.loaded:
        if (state.clusters.isEmpty) {
          return EmptyStateView(
            icon: Icons.scatter_plot_outlined,
            title: l10n.expensesClustersEmpty,
          );
        }
        return RefreshIndicator(
          onRefresh: controller.load,
          child: _list(context, state.clusters, l10n),
        );
    }
  }

  Widget _list(
    BuildContext context,
    List<MerchantClusterOut> clusters,
    AppLocalizations l10n,
  ) {
    return HoomiOneUiResponsiveContent(
      padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      child: ListView.separated(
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
    final options = const ['pending', 'accepted', 'rejected'];
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Row(
        children: [
          Text(l10n.expensesClustersStatusFilter),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Wrap(
              spacing: HoomiSpacing.xs,
              children: options
                  .map(
                    (o) => ChoiceChip(
                      label: Text(o),
                      selected: o == value,
                      onSelected: (_) => onChanged(o),
                    ),
                  )
                  .toList(growable: false),
            ),
          ),
        ],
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
    final isBusy = action.inFlightId == cluster.id;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              cluster.canonicalName.isEmpty
                  ? '(unnamed)'
                  : cluster.canonicalName,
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
                children: cluster.sampleMerchants
                    .take(5)
                    .map(
                      (m) => Chip(
                        label: Text(
                          m,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall,
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                    )
                    .toList(growable: false),
              ),
            ],
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (cluster.status == 'pending') ...[
                  TextButton(
                    onPressed: isBusy
                        ? null
                        : () => _onReject(context, ref, cluster.id),
                    child: Text(l10n.commonCancel),
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  FilledButton.icon(
                    onPressed: isBusy
                        ? null
                        : () => _onAccept(context, ref, cluster),
                    icon: const Icon(Icons.check),
                    label: Text(l10n.expensesClustersTitle),
                  ),
                ] else
                  Chip(
                    label: Text(cluster.status),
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
    final accepted = await _showAcceptDialog(context, cluster);
    if (accepted == null) return;
    final result = await controller.accept(
      cluster.id,
      canonicalName: accepted.$1,
      categoryId: accepted.$2,
    );
    if (result != null) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.expensesImportJobCompleted)),
      );
      await ref.read(clustersListControllerProvider.notifier).load();
    } else {
      messenger.showSnackBar(SnackBar(content: Text(_errorMessage(ref, l10n))));
    }
  }

  Future<void> _onReject(BuildContext context, WidgetRef ref, String id) async {
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(clusterActionControllerProvider.notifier);
    final result = await controller.reject(id);
    if (result != null) {
      await ref.read(clustersListControllerProvider.notifier).load();
    } else {
      messenger.showSnackBar(SnackBar(content: Text(_errorMessage(ref, l10n))));
    }
  }

  String _errorMessage(WidgetRef ref, AppLocalizations l10n) {
    final err = ref.read(clusterActionControllerProvider).lastError;
    if (err is ArgumentError)
      return l10n.expensesClusterAcceptCanonicalNameRequired;
    // Best-effort mapping for 404 / 409 responses.
    final text = err?.toString() ?? '';
    if (text.contains('404')) return l10n.expensesClusterNotFound;
    if (text.contains('409')) return l10n.expensesClusterAlreadyProcessed;
    return text;
  }

  /// Returns the canonical name + optional category id, or null if cancelled.
  Future<(String, String?)?> _showAcceptDialog(
    BuildContext context,
    MerchantClusterOut cluster,
  ) async {
    final nameCtrl = TextEditingController(text: cluster.canonicalName);
    final categoryCtrl = TextEditingController();
    String? errorText;
    return showDialog<(String, String?)>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setState) {
            return AlertDialog(
              title: Text(l10n.expensesClusterAcceptTitle),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.expensesClusterAcceptCanonicalNameLabel,
                      errorText: errorText,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextField(
                    controller: categoryCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.expensesClusterAcceptCategoryOptional,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(null),
                  child: Text(l10n.commonCancel),
                ),
                FilledButton(
                  onPressed: () {
                    final v = nameCtrl.text.trim();
                    if (v.isEmpty) {
                      setState(
                        () => errorText =
                            l10n.expensesClusterAcceptCanonicalNameRequired,
                      );
                      return;
                    }
                    Navigator.of(ctx).pop((
                      v,
                      categoryCtrl.text.trim().isEmpty
                          ? null
                          : categoryCtrl.text.trim(),
                    ));
                  },
                  child: Text(l10n.expensesClustersTitle),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.message, required this.colors});
  final String message;
  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: colors.danger,
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Text(message),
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
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
              child: Row(
                children: [
                  Text(l10n.expensesNormalizationRulesActiveToggle),
                  Switch(value: state.active, onChanged: controller.setActive),
                ],
              ),
            ),
            Expanded(child: _body(context, state, l10n)),
          ],
        ),
      ),
    );
  }

  Widget _body(
    BuildContext context,
    NormalizationRulesState state,
    AppLocalizations l10n,
  ) {
    switch (state.status) {
      case NormalizationRulesStatus.idle:
      case NormalizationRulesStatus.loading:
        return const LoadingView();
      case NormalizationRulesStatus.error:
        return EmptyStateView(
          icon: Icons.error_outline,
          title: state.error?.toString() ?? '',
        );
      case NormalizationRulesStatus.loaded:
        if (state.rules.isEmpty) {
          return EmptyStateView(
            icon: Icons.rule_outlined,
            title: l10n.expensesNormalizationRulesEmpty,
          );
        }
        return ListView.separated(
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
                title: Text(rule.replacement),
                subtitle: Text(rule.pattern.join(' · ')),
                trailing: rule.active
                    ? const Icon(Icons.check_circle_outline)
                    : const Icon(Icons.cancel_outlined),
              ),
            );
          },
        );
    }
  }
}
