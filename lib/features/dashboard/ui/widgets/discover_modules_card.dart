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
/// who skimmed onboarding still discovers what's available. Every chip and
/// the button open the modules screen in one tap.
class DiscoverModulesCard extends ConsumerWidget {
  const DiscoverModulesCard({super.key});

  static const int _maxChips = 4;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dismissed = ref.watch(dashboardDiscoverDismissedProvider);
    if (dismissed) return const SizedBox.shrink();
    final enabledModules = ref.watch(enabledModulesProvider);

    final disabled = HoomiModule.values
        .where((m) => !m.isCore && !enabledModules.contains(m.id))
        .toList(growable: false);
    if (disabled.isEmpty) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    void browse() => context.push(Routes.settingsModules_);
    final hiddenCount = disabled.length - _maxChips;

    Widget chip({required Widget label, Widget? avatar}) =>
        ActionChip(avatar: avatar, label: label, onPressed: browse);

    return HoomiCard(
      style: HoomiCardStyle.outline,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.explore_outlined, color: colors.accent),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  l10n.dashboardDiscoverTitle,
                  style: theme.textTheme.titleMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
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
          Text(
            l10n.dashboardDiscoverBody(disabled.length),
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              for (final module in disabled.take(_maxChips))
                chip(
                  avatar: Icon(module.icon, size: 18),
                  label: Text(
                    module.shortLabel(l10n),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              if (hiddenCount > 0)
                chip(label: Text(l10n.dashboardDiscoverMoreCount(hiddenCount))),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: FilledButton.tonal(
              onPressed: browse,
              child: Text(
                l10n.dashboardDiscoverBrowse,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
