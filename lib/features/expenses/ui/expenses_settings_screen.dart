import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../l10n/app_localizations.dart';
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

/// Settings hub screen hosting expense configuration sub-screens in tabs.
class ExpensesSettingsScreen extends StatelessWidget {
  // Optional app bar integration placeholder:
  // final bool showAppBar;

  /// Whether to show the top [AppBar]. Defaults to `true`.
  final bool showAppBar;

  /// 0-based index matching [SettingsTab.values].
  final int initialTabIndex;

  // Optional app bar constructor placeholder:
  // const ExpensesSettingsScreen({super.key, this.showAppBar = true, this.initialTabIndex = 0});

  const ExpensesSettingsScreen({
    super.key,
    this.showAppBar = true,
    this.initialTabIndex = 0,
  });

  /*
  PreferredSizeWidget _buildAppBar(BuildContext context, AppLocalizations l10n, List<SettingsTab> tabs) {
    return AppBar(
      title: Text(l10n.expensesSettingsTitle),
      bottom: TabBar(
        isScrollable: true,
        tabs: [for (final tab in tabs) Tab(text: _label(l10n, tab))],
      ),
    );
  }
  */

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
      child: Scaffold(
        // Optional app bar integration scaffold placeholder:
        // appBar: showAppBar ? _buildAppBar(context, l10n, tabs) : null,
        appBar: showAppBar
            ? AppBar(
                title: Text(l10n.expensesSettingsTitle),
                bottom: TabBar(
                  isScrollable: true,
                  tabs: [for (final tab in tabs) Tab(text: _label(l10n, tab))],
                ),
              )
            : null,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // When optional app bar support is enabled, hide this page header so the
              // title and navigation action remain single-source.
              if (!showAppBar)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    HoomiOneUi.minimumSideMargin,
                    HoomiSpacing.md,
                    HoomiOneUi.minimumSideMargin,
                    0,
                  ),
                  child: HoomiOneUiViewingHeader(
                    title: l10n.expensesSettingsTitle,
                    subtitle: l10n.expensesSettingsSubtitle,
                  ),
                ),
              if (!showAppBar)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiOneUi.minimumSideMargin,
                    vertical: HoomiSpacing.sm,
                  ),
                  child: TabBar(
                    isScrollable: true,
                    tabs: [
                      for (final tab in tabs) Tab(text: _label(l10n, tab)),
                    ],
                  ),
                ),
              Expanded(
                child: TabBarView(
                  children: [
                    const ExpensesTagsScreen(showAppBar: false),
                    const ExpensesTemplatesScreen(),
                    const ExpensesExchangeRatesScreen(),
                    const ExpensesExplorersScreen(),
                    const ExpensesImportScreen(showAppBar: false),
                    const ExpensesFormatPreferencesScreen(showAppBar: false),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
