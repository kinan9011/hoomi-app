import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../_shared/providers.dart';
import '../../shell/data/shell_layout_controller.dart';
import '../../shell/widgets/glass_top_bar.dart';

/// Importer ids, for tests and routing.
enum ImportSource {
  homebox,
  spoolman,
  moneyLover,
  bank,
  wallos,
  firefly,
  mealie,
  tandoor,
  grocy,
}

/// Module an [ImportSource] needs to be usable.
HoomiModule importSourceModule(ImportSource s) => switch (s) {
  ImportSource.homebox => HoomiModule.inventory,
  ImportSource.spoolman => HoomiModule.printing,
  ImportSource.moneyLover ||
  ImportSource.bank ||
  ImportSource.firefly => HoomiModule.expenses,
  ImportSource.wallos => HoomiModule.subscriptionTracker,
  ImportSource.mealie || ImportSource.tandoor => HoomiModule.recipes,
  ImportSource.grocy => HoomiModule.food,
};

/// Sources shown for the modules that are on and usable.
List<ImportSource> importSourcesFor(Set<String> usableModules) => [
  for (final s in ImportSource.values)
    if (usableModules.contains(importSourceModule(s).id)) s,
];

/// Where each source's flow lives. Money Lover and bank files go through the
/// expenses import screen (format preset for Money Lover), mounted under
/// `/import/bank` so it stacks on the hub's root navigator.
String importSourceRoute(ImportSource s) => switch (s) {
  ImportSource.homebox => Routes.importHomebox_,
  ImportSource.spoolman => Routes.importSpoolman_,
  ImportSource.moneyLover => '${Routes.importHub_}/bank?format=moneylover',
  ImportSource.bank => '${Routes.importHub_}/bank',
  ImportSource.wallos => Routes.importWallos_,
  ImportSource.firefly => Routes.importFirefly_,
  ImportSource.mealie => Routes.importMealie_,
  ImportSource.tandoor => Routes.importTandoor_,
  ImportSource.grocy => Routes.importGrocy_,
};

/// "Import data": one tile per source whose module is on in this collection.
/// Opening it also counts as answering the first-run import prompt.
class ImportHubScreen extends ConsumerStatefulWidget {
  const ImportHubScreen({super.key});

  @override
  ConsumerState<ImportHubScreen> createState() => _ImportHubScreenState();
}

class _ImportHubScreenState extends ConsumerState<ImportHubScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(shellLayoutControllerProvider.notifier).markImportPromptSeen();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final sources = importSourcesFor(ref.watch(usableModulesProvider));

    (String, String) texts(ImportSource s) => switch (s) {
      ImportSource.homebox => ('Homebox', l10n.migrationHomeboxSubtitle),
      ImportSource.spoolman => ('Spoolman', l10n.migrationSpoolmanSubtitle),
      ImportSource.moneyLover => (
        'Money Lover',
        l10n.migrationMoneyLoverSubtitle,
      ),
      ImportSource.bank => (
        l10n.migrationBankTitle,
        l10n.migrationBankSubtitle,
      ),
      ImportSource.wallos => ('Wallos', l10n.migrationWallosSubtitle),
      ImportSource.firefly => ('Firefly III', l10n.migrationFireflySubtitle),
      ImportSource.mealie => ('Mealie', l10n.migrationMealieSubtitle),
      ImportSource.tandoor => ('Tandoor', l10n.migrationTandoorSubtitle),
      ImportSource.grocy => ('Grocy', l10n.migrationGrocySubtitle),
    };

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        children: [
          BigTitle(
            title: l10n.migrationHubTitle,
            subtitle: l10n.migrationHubSubtitle,
          ),
          if (sources.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text(
                l10n.migrationHubEmpty,
                style: hText(context, 15, color: g.inkSoft),
              ),
            )
          else
            GlassList(
              children: [
                for (final s in sources)
                  HRow(
                    key: ValueKey('import-source-${s.name}'),
                    leading: ModIcon.module(importSourceModule(s), size: 44),
                    title: Text(texts(s).$1),
                    subtitle: Text(texts(s).$2),
                    trailing: ExcludeSemantics(
                      child: Icon(
                        Icons.chevron_right_rounded,
                        color: g.inkMuted,
                      ),
                    ),
                    onTap: () => context.push(importSourceRoute(s)),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
