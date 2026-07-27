import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_card.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../../core/widgets/responsive_scaffold.dart';

class ModulesScreen extends ConsumerWidget {
  const ModulesScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final enabledModules = ref.watch(enabledModulesProvider);
    final width = MediaQuery.sizeOf(context).width;
    final columns = width > 1200
        ? 6
        : width > 800
        ? 5
        : 3;

    return ResponsiveScaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      appBar: AppBar(title: Text(l10n.settingsModulesTitle)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Text(l10n.settingsModulesSubtitle),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(
                HoomiSpacing.md,
                0,
                HoomiSpacing.md,
                HoomiSpacing.md,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: HoomiSpacing.sm,
                crossAxisSpacing: HoomiSpacing.sm,
                childAspectRatio: 1.1,
              ),
              itemCount: HoomiModule.values.length,
              itemBuilder: (context, index) {
                final module = HoomiModule.values[index];
                return ModuleCard(
                  key: ValueKey('settings.module.${module.id}'),
                  module: module,
                  enabled: module.isCore || enabledModules.contains(module.id),
                  locked: module.isCore,
                  onToggle: () => ref
                      .read(enabledModulesControllerProvider.notifier)
                      .toggle(module.id),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
