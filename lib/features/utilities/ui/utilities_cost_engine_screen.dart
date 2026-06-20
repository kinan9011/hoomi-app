import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────

final _costEngineProvider = FutureProvider.autoDispose
    .family<CostEngineOut, String>(
      (ref, meterId) =>
          ref.watch(utilitiesRepositoryProvider).fetchCostEngine(meterId),
    );

// ─── Screen ───────────────────────────────────────────────────────────────────

class UtilitiesCostEngineScreen extends ConsumerWidget {
  const UtilitiesCostEngineScreen({super.key, required this.meterId});

  final String meterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(_costEngineProvider(meterId));

    return async.when(
      loading: () => const Scaffold(body: LoadingView()),
      error: (_, _) => Scaffold(
        body: ErrorView(
          message: l10n.utilitiesCostEngineLoadError,
          retryLabel: l10n.retry,
          onRetry: () => ref.refresh(_costEngineProvider(meterId)),
        ),
      ),
      data: (data) => _buildBody(context, data, l10n),
    );
  }

  Widget _buildBody(
    BuildContext context,
    CostEngineOut data,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final balanceColor =
        (data.prepaymentBalance ?? 0) >= 0 ? colors.success : colors.danger;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.utilitiesCostEngineTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            children: [
              HoomiCard(
                child: Column(
                  children: [
                    _DetailRow(
                      label: l10n.utilitiesCostEngineConsumed,
                      value:
                          Text(data.consumptionToDate.toStringAsFixed(2)),
                    ),
                    _DetailRow(
                      label: l10n.utilitiesCostEngineCost,
                      value: Text(data.costToDate.toStringAsFixed(2)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              if (data.prepaymentBalance != null)
                HoomiCard(
                  child: _DetailRow(
                    label: l10n.utilitiesCostEnginePrepayBalance,
                    value: Text(
                      data.prepaymentBalance!.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: balanceColor,
                      ),
                    ),
                  ),
                )
              else
                const SizedBox.shrink(),
              const SizedBox(height: HoomiSpacing.md),
              HoomiCard(
                child: _DetailRow(
                  label: l10n.utilitiesCostEngineProjection,
                  value: (data.projectedDaysRemaining == 0 &&
                          data.projectedEndBalance == null)
                      ? const Text('—')
                      : Text(l10n.utilitiesCostEngineDaysRemaining(
                          data.projectedDaysRemaining,
                        )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Private Widgets ──────────────────────────────────────────────────────────

class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: colors.inkSoft,
              ),
            ),
          ),
          Expanded(flex: 2, child: value),
        ],
      ),
    );
  }
}
