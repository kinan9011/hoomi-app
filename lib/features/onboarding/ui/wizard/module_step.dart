import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../data/onboarding_flow_controller.dart';
import 'wizard_parts.dart';

/// "What do you want to keep track of?" (`hoomi-screens2.jsx:377-391`): the
/// optional modules as pick tiles (ModIcon 38, name, check), two columns
/// when they fit. Core modules are always on and not listed. "Select
/// optional" / "Clear optional" and the picked count are kept from the old
/// step.
class ModuleStep extends ConsumerWidget {
  const ModuleStep({super.key});

  static const _gap = 10.0;

  /// A tile narrower than this (scaled with the text) drops to one column.
  static const _minTile = 135.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context)!;
    final g = context.glass;
    final flow = ref.watch(onboardingFlowProvider);
    final flowCtl = ref.read(onboardingFlowProvider.notifier);
    final picked = flow.inProgress.enabledModules;
    final optional = HoomiModule.values.where((m) => !m.isCore).toList();
    final count = optional.where((m) => picked.contains(m.id)).length;
    final core = picked.where((id) => HoomiModule.fromId(id)?.isCore ?? false);

    void toggle(HoomiModule m) => flowCtl.setEnabledModules(
      picked.contains(m.id)
          ? [...picked.where((id) => id != m.id)]
          : [...picked, m.id],
    );

    final tiles = [
      for (final m in optional)
        ChoiceTile(
          key: ValueKey('wizard.module.${m.id}'),
          toggle: true,
          selected: picked.contains(m.id),
          label: m.shortLabel(l),
          onTap: () => toggle(m),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ModIcon.module(m, size: 38),
                  const Spacer(),
                  ChoiceCheck(on: picked.contains(m.id)),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                m.shortLabel(l),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 14.5, weight: FontWeight.w800),
              ),
            ],
          ),
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StepHeading(
          title: l.onboardingAppsTitle,
          subtitle: l.onboardingAppsSubtitle(
            HoomiModule.inventory.shortLabel(l),
            HoomiModule.locations.shortLabel(l),
          ),
        ),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 4,
          children: [
            HButton.ghost(
              key: const ValueKey('wizard.modules.selectAll'),
              label: l.onboardingStepModulesSelectAll,
              onPressed: () => flowCtl.setEnabledModules([
                ...picked,
                for (final m in optional)
                  if (!picked.contains(m.id)) m.id,
              ]),
            ),
            HButton.ghost(
              key: const ValueKey('wizard.modules.clear'),
              label: l.onboardingStepModulesClear,
              onPressed: () => flowCtl.setEnabledModules([...core]),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(start: 8),
              child: Text(
                l.onboardingStepModulesCount(count, optional.length),
                style: hText(context, 13, color: g.inkSoft),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, c) {
            final min =
                MediaQuery.textScalerOf(context).scale(_minTile) * g.textScale;
            final cols = (c.maxWidth - _gap) / 2 >= min ? 2 : 1;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < tiles.length; i += cols) ...[
                  if (i > 0) const SizedBox(height: _gap),
                  IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var j = i; j < i + cols; j++) ...[
                          if (j > i) const SizedBox(width: _gap),
                          Expanded(
                            child: j < tiles.length
                                ? tiles[j]
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}
