import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/privacy/privacy_consent.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../notifications/ui/widgets/notification_settings_parts.dart'
    show NotificationIconSquare;

/// Settings > Privacy: opt-in switches for crash reports and anonymous usage
/// analytics. Both are off until chosen ([privacyConsentProvider]).
class PrivacyToggleTiles extends ConsumerWidget {
  const PrivacyToggleTiles({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final consent = ref.watch(privacyConsentProvider);
    final notifier = ref.read(privacyConsentProvider.notifier);

    Widget tile({
      required Key key,
      required IconData icon,
      required String title,
      required String subtitle,
      required bool value,
      required ValueChanged<bool> onChanged,
    }) {
      // One screen-reader node for the whole row (also its tap target).
      return MergeSemantics(
        child: HRow(
          key: key,
          leading: NotificationIconSquare(icon: icon),
          title: Text(title),
          subtitle: Text(subtitle),
          onTap: () => onChanged(!value),
          trailing: HToggle(
            value: value,
            semanticLabel: title,
            onChanged: onChanged,
          ),
        ),
      );
    }

    return GlassList(
      children: [
        tile(
          key: const Key('privacy.crashToggle'),
          icon: Icons.bug_report_rounded,
          title: l10n.privacyCrashReportsTitle,
          subtitle: l10n.privacyCrashReportsSubtitle,
          value: consent.crashReporting,
          onChanged: notifier.setCrashReporting,
        ),
        tile(
          key: const Key('privacy.analyticsToggle'),
          icon: Icons.insights_rounded,
          title: l10n.privacyAnalyticsTitle,
          subtitle: l10n.privacyAnalyticsSubtitle,
          value: consent.analytics,
          onChanged: notifier.setAnalytics,
        ),
      ],
    );
  }
}
