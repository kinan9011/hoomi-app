import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/env.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String _appVersion = '';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _appVersion = info.version;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.aboutTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          children: [
            ListTile(
              title: Text(l10n.appVersionLabel),
              trailing: Text(
                _appVersion.isEmpty ? '...' : _appVersion,
                style: theme.textTheme.bodyMedium,
              ),
            ),
            ListTile(
              title: Text(l10n.openSourceLicensesLabel),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => showLicensePage(
                context: context,
                applicationName: Env.appName,
                applicationVersion: _appVersion,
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
      ),
    );
  }
}
