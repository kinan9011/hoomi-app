import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/env.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../core/widgets/settings_card.dart';
import '../../../core/widgets/settings_tile.dart';
import '../../../l10n/app_localizations.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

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

    return ResponsiveScaffold(
      // appBar: widget.showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this title and
      // navigation action single-source.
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
                  _appVersion.isEmpty ? '...' : _appVersion,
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
              SettingsTile(
                title: l10n.privacyPolicyLabel,
                icon: Icons.privacy_tip_outlined,
                trailing: const Icon(Icons.open_in_new, size: 20),
                onTap: () {
                  // Phase 8 stub — url_launcher integration deferred; no-op for now
                },
              ),
              SettingsTile(
                title: l10n.termsOfServiceLabel,
                icon: Icons.gavel_outlined,
                trailing: const Icon(Icons.open_in_new, size: 20),
                onTap: () {
                  // stub
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
