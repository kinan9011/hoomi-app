import 'package:flutter/material.dart';

import '../../../core/env.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.aboutTitle)),
      body: ListView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        children: [
          ListTile(
            title: Text(l10n.appVersionLabel),
            trailing: Text(environment['APP_VERSION'] as String, style: theme.textTheme.bodyMedium),
          ),
          ListTile(
            title: Text(l10n.openSourceLicensesLabel),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showLicensePage(
              context: context,
              applicationName: 'Hoomi',
              applicationVersion: environment['APP_VERSION'] as String,
            ),
          ),
          ListTile(
            title: Text(l10n.privacyPolicyLabel),
            trailing: const Icon(Icons.open_in_new),
            onTap: () {
              // Phase 8 stub — url_launcher integration deferred; no-op for now
            },
          ),
          ListTile(
            title: Text(l10n.termsOfServiceLabel),
            trailing: const Icon(Icons.open_in_new),
            onTap: () {
              // stub
            },
          ),
        ],
      ),
    );
  }
}
