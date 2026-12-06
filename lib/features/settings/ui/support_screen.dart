import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/logging/logs.dart';
import '../../../core/prompts/support_nudge.dart';
import '../../../core/support_links.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/hoomi_mark.dart';
import '../../../core/widgets/legal_links.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import 'widgets/settings_row_icon.dart';

/// "Support the developer": hardcoded donation links ([kSupportLinks]).
/// Opening it also silences the 30-day reminder for the current release cycle.
class SupportScreen extends ConsumerStatefulWidget {
  const SupportScreen({super.key});

  @override
  ConsumerState<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends ConsumerState<SupportScreen> {
  @override
  void initState() {
    super.initState();
    _markSeen();
  }

  Future<void> _markSeen() async {
    try {
      final info = await PackageInfo.fromPlatform();
      await markSupportNudgeDone(
        ref.read(sharedPreferencesProvider),
        version: info.version,
      );
    } catch (e) {
      printLog('[SupportScreen] _markSeen: $e');
    }
  }

  String _label(AppLocalizations l10n, SupportLink link) => switch (link.id) {
    'buymeacoffee' => l10n.supportBuyMeACoffee,
    'paypal' => l10n.supportPayPal,
    _ => link.id,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context),
        children: [
          BigTitle(title: l10n.supportTitle),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Center(child: ExcludeSemantics(child: HoomiMark(size: 72))),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text(
              l10n.supportIntro,
              style: hText(context, 15, color: g.inkSoft),
            ),
          ),
          GlassList(
            children: [
              for (final link in kSupportLinks)
                HRow(
                  key: ValueKey('support-link-${link.id}'),
                  leading: SettingsRowIcon(link.icon),
                  title: Text(_label(l10n, link)),
                  trailing: ExcludeSemantics(
                    child: Icon(Icons.open_in_new_rounded, color: g.inkMuted),
                  ),
                  onTap: () => openLegalLink(context, link.url),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(
              l10n.supportThanks,
              style: hText(context, 13.5, color: g.inkMuted),
            ),
          ),
        ],
      ),
    );
  }
}
