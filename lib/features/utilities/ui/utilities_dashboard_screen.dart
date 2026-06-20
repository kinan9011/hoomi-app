import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/theme/appearance_notifier.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/section_header.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_meters_controller.dart';
import '../models/utilities_models.dart';
import 'widgets/utilities_meter_card.dart';

/// Dashboard listing all utility meters grouped by type.
class UtilitiesDashboardScreen extends ConsumerWidget {
  const UtilitiesDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final metersState = ref.watch(utilitiesMetersControllerProvider);
    final controller =
        ref.read(utilitiesMetersControllerProvider.notifier);

    // State guard 1: initial loading with no cached meters
    if (metersState.status == UtilitiesMetersStatus.loading &&
        metersState.meters.isEmpty) {
      return Scaffold(
        body: LoadingView(message: l10n.utilitiesLoadingMeters),
      );
    }

    // State guard 2: total failure with no cached meters
    if (metersState.status == UtilitiesMetersStatus.failure &&
        metersState.meters.isEmpty) {
      return Scaffold(
        body: ErrorView(
          message: l10n.utilitiesErrorState,
          retryLabel: l10n.retry,
          onRetry: controller.load,
        ),
      );
    }

    // State guard 3: empty — no meters exist
    if (metersState.status == UtilitiesMetersStatus.empty) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.utilitiesTitle)),
        body: EmptyStateView(
          icon: Icons.electrical_services_outlined,
          title: l10n.utilitiesEmptyHeading,
          subtitle: l10n.utilitiesEmptyBody,
          action: FilledButton(
            onPressed: () => context.push(AppRoutes.utilitiesMeterCreate),
            child: Text(l10n.utilitiesEmptyCta),
          ),
        ),
        floatingActionButton: _buildFab(context, l10n, colors),
      );
    }

    // Background error: show SnackBar with stale-data notice
    if (metersState.backgroundError) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.utilitiesRefreshError)),
          );
          controller.clearBackgroundError();
        }
      });
    }

    return Scaffold(
      floatingActionButton: _buildFab(context, l10n, colors),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: controller.refresh,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final breakpoint = constraints.breakpoint;
              final hPad = switch (breakpoint) {
                LayoutBreakpoint.compact => HoomiSpacing.md,
                LayoutBreakpoint.medium => HoomiSpacing.lg,
                LayoutBreakpoint.expanded => HoomiSpacing.xl,
              };

              final items = _buildSliverItems(
                context,
                ref,
                l10n,
                metersState.meters,
              );

              return CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverAppBar(
                    pinned: true,
                    backgroundColor: colors.bgRaised,
                    title: Text(
                      l10n.utilitiesTitle,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w600,
                        color: colors.ink,
                      ),
                    ),
                    actions: [
                      IconButton(
                        icon: const Icon(Icons.add),
                        tooltip: l10n.utilitiesAddMeterTooltip,
                        onPressed: () =>
                            context.push(AppRoutes.utilitiesMeterCreate),
                      ),
                    ],
                  ),
                  SliverPadding(
                    padding: EdgeInsets.symmetric(horizontal: hPad),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate(items),
                    ),
                  ),
                  const SliverPadding(
                    padding: EdgeInsets.only(bottom: HoomiSpacing.xl2),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  List<Widget> _buildSliverItems(
    BuildContext context,
    WidgetRef ref,
    AppLocalizations l10n,
    List<MeterOut> meters,
  ) {
    final items = <Widget>[];
    const typeOrder = [
      MeterType.electricity,
      MeterType.gas,
      MeterType.water,
      MeterType.heating,
      MeterType.other,
    ];

    for (final type in typeOrder) {
      final group = meters.where((m) => m.type == type).toList();
      if (group.isEmpty) continue;

      items.add(SectionHeader(label: _sectionLabel(l10n, type)));
      for (final meter in group) {
        items.add(
          Padding(
            padding: const EdgeInsets.only(bottom: HoomiSpacing.sm),
            child: UtilitiesMeterCard(
              meter: meter,
              onTap: () =>
                  context.push(AppRoutes.utilitiesMeterDetail(meter.id)),
            ),
          ),
        );
      }
    }
    return items;
  }

  Widget _buildFab(
    BuildContext context,
    AppLocalizations l10n,
    HoomiColors colors,
  ) {
    return FloatingActionButton(
      tooltip: l10n.utilitiesAddMeterTooltip,
      backgroundColor: colors.accent,
      foregroundColor: colors.accentInk,
      onPressed: () => context.push(AppRoutes.utilitiesMeterCreate),
      child: const Icon(Icons.add),
    );
  }

  String _sectionLabel(AppLocalizations l10n, MeterType type) =>
      switch (type) {
        MeterType.electricity => l10n.utilitiesSectionElectricity,
        MeterType.gas => l10n.utilitiesSectionGas,
        MeterType.water => l10n.utilitiesSectionWater,
        MeterType.heating => l10n.utilitiesSectionHeating,
        MeterType.other => l10n.utilitiesSectionOther,
      };
}
