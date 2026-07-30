// Phase 115 — UI-15. Settings hub: tabs replicating the v2 settings.vue screen.

import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import 'expenses_exchange_rates_screen.dart';
import 'expenses_explorers_screen.dart';
import 'expenses_format_preferences_screen.dart';
import 'expenses_import_screen.dart';
import 'expenses_tags_screen.dart';
import 'expenses_templates_screen.dart';

enum SettingsTab {
  tags('tags'),
  templates('templates'),
  exchangeRates('exchange-rates'),
  explorer('explorer'),
  import('import'),
  preferences('preferences');

  const SettingsTab(this.urlKey);

  final String urlKey;

  static SettingsTab fromUrlKey(String? key) {
    if (key == null) return SettingsTab.tags;
    for (final tab in SettingsTab.values) {
      if (tab.urlKey == key) return tab;
    }
    return SettingsTab.tags;
  }
}

/// Tabbed settings hub mirroring `pages/expenses/settings.vue`.
///
/// Each tab body is the existing dedicated screen (tags, templates, exchange
/// rates, explorers, import, format preferences) embedded without their own
/// AppBar so the host owns the chrome.
class ExpensesSettingsScreen extends StatelessWidget {
  const ExpensesSettingsScreen({super.key, this.initialTabIndex = 0});

  /// 0-based index matching [SettingsTab.values]. Expected to be wired from
  /// the `?tab=...` query parameter by the router factory.
  final int initialTabIndex;

  String _label(AppLocalizations l10n, SettingsTab tab) {
    switch (tab) {
      case SettingsTab.tags:
        return l10n.expensesSettingsTabTags;
      case SettingsTab.templates:
        return l10n.expensesSettingsTabTemplates;
      case SettingsTab.exchangeRates:
        return l10n.expensesSettingsTabExchangeRates;
      case SettingsTab.explorer:
        return l10n.expensesSettingsTabExplorer;
      case SettingsTab.import:
        return l10n.expensesSettingsTabImport;
      case SettingsTab.preferences:
        return l10n.expensesSettingsTabPreferences;
    }
  }

  Widget _bodyFor(SettingsTab tab) {
    switch (tab) {
      case SettingsTab.tags:
        return const ExpensesTagsScreen();
      case SettingsTab.templates:
        return const ExpensesTemplatesScreen();
      case SettingsTab.exchangeRates:
        return const ExpensesExchangeRatesScreen();
      case SettingsTab.explorer:
        return const ExpensesExplorersScreen();
      case SettingsTab.import:
        return const ExpensesImportScreen();
      case SettingsTab.preferences:
        return const ExpensesFormatPreferencesScreen(showAppBar: false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tabs = SettingsTab.values;
    final safeIndex = initialTabIndex.clamp(0, tabs.length - 1);

    return DefaultTabController(
      length: tabs.length,
      initialIndex: safeIndex,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.expensesSettingsTitle),
          bottom: TabBar(
            isScrollable: true,
            tabs: [for (final tab in tabs) Tab(text: _label(l10n, tab))],
          ),
        ),
        body: TabBarView(
          children: [for (final tab in tabs) _bodyFor(tab)],
        ),
      ),
    );
  }
}
