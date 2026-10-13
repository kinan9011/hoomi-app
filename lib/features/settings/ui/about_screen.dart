import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../core/widgets/settings_tile.dart';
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
    try {
      final info = await PackageInfo.fromPlatform();
      if (!mounted) return;
      setState(() {
        _appVersion = info.buildNumber.isEmpty
            ? info.version
            : '${info.version} (${info.buildNumber})';
      });
    } catch (e) {
      printLog('[AboutScreen] _loadVersion: $e');
    }
  }

  Future<void> _openPrivacyPolicy() async {
    var opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(Env.privacyPolicyUrl),
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      printLog('[AboutScreen] _openPrivacyPolicy: $e');
    }
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.aboutLinkError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return ResponsiveScaffold(
      appBar: AppBar(title: Text(l10n.aboutTitle)),
      body: ListView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        children: [
          SettingsCard(
            children: [
              SettingsTile(
                title: l10n.appVersionLabel,
                icon: Icons.info_outline,
                trailing: Text(
                  _appVersion.isEmpty ? '…' : _appVersion,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
              SettingsTile(
                title: l10n.openSourceLicensesLabel,
                icon: Icons.code,
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: Env.appName,
                  applicationVersion: _appVersion,
                ),
              ),
              // ponytail: no terms-of-service URL exists yet; add a tile
              // here once Env carries one.
              SettingsTile(
                title: l10n.privacyPolicyLabel,
                icon: Icons.privacy_tip_outlined,
                trailing: const Icon(Icons.open_in_new, size: 20),
                onTap: _openPrivacyPolicy,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
