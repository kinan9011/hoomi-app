import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/hoomi_mark.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import 'widgets/settings_row_icon.dart';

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
      showHToast(
        context,
        AppLocalizations.of(context)!.aboutLinkError,
        icon: Icons.error_rounded,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        children: [
          BigTitle(title: l10n.aboutTitle),
          // Brand header: the logo mark over the app name.
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Column(
              children: [
                const ExcludeSemantics(child: HoomiMark(size: 72)),
                const SizedBox(height: 12),
                Text(
                  Env.appName,
                  style: hText(context, 24, weight: FontWeight.w800),
                ),
              ],
            ),
          ),
          GlassList(
            children: [
              HRow(
                leading: const SettingsRowIcon(Icons.info_outline_rounded),
                title: Text(l10n.appVersionLabel),
                subtitle: Text(_appVersion.isEmpty ? '…' : _appVersion),
              ),
              HRow(
                leading: const SettingsRowIcon(Icons.code_rounded),
                title: Text(l10n.openSourceLicensesLabel),
                trailing: ExcludeSemantics(
                  child: Icon(Icons.chevron_right_rounded, color: g.inkMuted),
                ),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: Env.appName,
                  applicationVersion: _appVersion,
                ),
              ),
              // ponytail: no terms-of-service URL exists yet; add a row
              // here once Env carries one.
              HRow(
                leading: const SettingsRowIcon(Icons.privacy_tip_outlined),
                title: Text(l10n.privacyPolicyLabel),
                trailing: ExcludeSemantics(
                  child: Icon(Icons.open_in_new_rounded, color: g.inkMuted),
                ),
                onTap: _openPrivacyPolicy,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
