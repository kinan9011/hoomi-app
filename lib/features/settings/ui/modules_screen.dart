import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../shell/widgets/glass_top_bar.dart';

/// Your apps (`hoomi-screens2.jsx:195`): per [HoomiModuleGroup] a `SecTitle` +
/// `GlassList` of modules; core ones read "Always on", the rest get an
/// [HToggle]. The toggle goes through [EnabledModulesController]; its
/// `userToggles` stream already drops a disabled module from the bar, Home
/// and sidebar pins (`ShellLayoutController.onModuleDisabled`).
class ModulesScreen extends ConsumerWidget {
  const ModulesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final enabledModules = ref.watch(enabledModulesProvider);

    Future<void> toggle(HoomiModule module, bool on) async {
      final message = on
          ? l10n.modulesTurnedOn(module.shortLabel(l10n))
          : l10n.modulesTurnedOff(module.shortLabel(l10n));
      await ref
          .read(enabledModulesControllerProvider.notifier)
          .toggle(module.id);
      if (context.mounted) showHToast(context, message);
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        children: [
          BigTitle(
            title: l10n.modulesYourAppsTitle,
            subtitle: l10n.modulesYourAppsSubtitle,
          ),
          for (final group in HoomiModuleGroup.values) ...[
            SecTitle(title: group.label(l10n)),
            GlassList(
              children: [
                for (final module in HoomiModule.values.where(
                  (m) => m.group == group,
                ))
                  _ModuleRow(
                    key: ValueKey('settings.module.${module.id}'),
                    module: module,
                    on: module.isCore || enabledModules.contains(module.id),
                    onChanged: (v) => toggle(module, v),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Greyscale 0.7 (CSS `grayscale(.7)`): saturation 0.3, Rec. 709 luma.
const double _s = 0.3;
const double _r = 0.2126 * (1 - _s);
const double _g = 0.7152 * (1 - _s);
const double _b = 0.0722 * (1 - _s);
const _greyscale = ColorFilter.matrix(<double>[
  _r + _s, _g, _b, 0, 0, //
  _r, _g + _s, _b, 0, 0, //
  _r, _g, _b + _s, 0, 0, //
  0, 0, 0, 1, 0, //
]);

class _ModuleRow extends StatelessWidget {
  const _ModuleRow({
    super.key,
    required this.module,
    required this.on,
    required this.onChanged,
  });

  final HoomiModule module;
  final bool on;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final name = module.shortLabel(l10n);
    Widget icon = ModIcon.module(module, size: 44);
    if (!on) {
      icon = Opacity(
        opacity: 0.75,
        child: ColorFiltered(colorFilter: _greyscale, child: icon),
      );
    }
    return HRow(
      leading: icon,
      title: Text(name),
      subtitle: Text(module.description(l10n)),
      trailing: module.isCore
          ? ConstrainedBox(
              // At 2x text the label wraps instead of squeezing the name.
              constraints: const BoxConstraints(maxWidth: 104),
              child: Text(
                l10n.onboardingStepModulesCoreLocked,
                textAlign: TextAlign.end,
                style: hText(
                  context,
                  12.5,
                  weight: FontWeight.w700,
                  color: context.glass.inkMuted,
                ),
              ),
            )
          : HToggle(value: on, onChanged: onChanged, semanticLabel: name),
      onTap: module.isCore ? null : () => onChanged(!on),
    );
  }
}
