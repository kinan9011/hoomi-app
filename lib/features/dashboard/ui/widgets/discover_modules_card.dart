import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../_shared/providers.dart';
import '../../data/dashboard_layout_controller.dart';

/// Dismissible card advertising the disabled optional modules, so a user
/// who skimmed onboarding still discovers what's available.
class DiscoverModulesCard extends ConsumerWidget {
  const DiscoverModulesCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final dismissed = ref.watch(dashboardDiscoverDismissedProvider);
    final enabledModules = ref.watch(enabledModulesProvider);

    final disabled = HoomiModule.values
        .where((m) => !m.isCore && !enabledModules.contains(m.id))
        .toList(growable: false);

    if (dismissed || disabled.isEmpty) return const SizedBox.shrink();

    return HoomiCard(
      style: HoomiCardStyle.outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.explore_outlined, color: colors.accent),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  l10n.dashboardDiscoverTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 20),
                tooltip: l10n.dismiss,
                onPressed: () => ref
                    .read(dashboardDiscoverDismissedProvider.notifier)
                    .dismiss(),
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(l10n.dashboardDiscoverBody(disabled.length)),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              for (final module in disabled.take(4))
                Chip(
                  avatar: Icon(module.icon, size: 18),
                  label: Text(module.label(l10n)),
                ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton.tonal(
              onPressed: () => context.push(Routes.settingsModules_),
              child: Text(l10n.dashboardDiscoverBrowse),
            ),
          ),
        ],
      ),
    );
  }
}
