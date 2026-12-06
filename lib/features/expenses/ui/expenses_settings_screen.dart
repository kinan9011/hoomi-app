import 'package:flutter/material.dart';

import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import 'expenses_exchange_rates_screen.dart';
import 'expenses_explorers_screen.dart';
import 'expenses_format_preferences_screen.dart';
import 'expenses_import_screen.dart';
import 'expenses_tags_screen.dart';
import 'expenses_templates_screen.dart';

/// Available tabs on the expenses settings screen.
enum SettingsTab {
  tags,
  templates,
  exchangeRates,
  explorers,
  import,
  preferences;

  String get urlKey {
    switch (this) {
      case SettingsTab.tags:
        return 'tags';
      case SettingsTab.templates:
        return 'templates';
      case SettingsTab.exchangeRates:
        return 'exchange-rates';
      case SettingsTab.explorers:
        return 'explorers';
      case SettingsTab.import:
        return 'import';
      case SettingsTab.preferences:
        return 'format';
    }
  }
}

/// Settings hub hosting the expense configuration sub-screens as pages,
/// switched by a scrollable row of glass chips (or a swipe).
class ExpensesSettingsScreen extends StatelessWidget {
  /// Whether to show the glass top bar. Defaults to `true`.
  final bool showAppBar;

  /// 0-based index matching [SettingsTab.values].
  final int initialTabIndex;

  const ExpensesSettingsScreen({
    super.key,
    this.showAppBar = true,
    this.initialTabIndex = 0,
  });

  String _label(AppLocalizations l10n, SettingsTab tab) {
    switch (tab) {
      case SettingsTab.tags:
        return l10n.expensesTagsTitle;
      case SettingsTab.templates:
        return l10n.expensesTemplatesTitle;
      case SettingsTab.exchangeRates:
        return l10n.expensesExchangeRatesTitle;
      case SettingsTab.explorers:
        return l10n.expensesExplorersTitle;
      case SettingsTab.import:
        return l10n.expensesImportTitle;
      case SettingsTab.preferences:
        return l10n.expensesFormatTitle;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tabs = SettingsTab.values;

    return DefaultTabController(
      length: tabs.length,
      initialIndex: initialTabIndex.clamp(0, tabs.length - 1),
      child: Builder(
        builder: (context) {
          final controller = DefaultTabController.of(context);
          return Scaffold(
            backgroundColor: Colors.transparent,
            // Opened from the drawer (no Back) → the bar shows the menu.
            appBar: showAppBar
                ? shellTopBar(context, title: l10n.expensesSettingsTitle)
                : null,
            body: SafeArea(
              top: !showAppBar,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (!showAppBar)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: BigTitle(
                        title: l10n.expensesSettingsTitle,
                        subtitle: l10n.expensesSettingsSubtitle,
                        module: HoomiModule.expenses,
                      ),
                    ),
                  ListenableBuilder(
                    listenable: controller,
                    builder: (context, _) => SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                      child: Row(
                        children: [
                          for (final (i, tab) in tabs.indexed)
                            Padding(
                              padding: const EdgeInsetsDirectional.only(end: 8),
                              child: HChip(
                                label: _label(l10n, tab),
                                selected: controller.index == i,
                                onTap: () => controller.animateTo(i),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const Expanded(
                    child: TabBarView(
                      children: [
                        ExpensesTagsScreen(showAppBar: false),
                        ExpensesTemplatesScreen(embedded: true),
                        ExpensesExchangeRatesScreen(),
                        ExpensesExplorersScreen(),
                        ExpensesImportScreen(showAppBar: false),
                        ExpensesFormatPreferencesScreen(showAppBar: false),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
