import 'package:flutter/material.dart';

import '../../../core/widgets/feature_placeholder_view.dart';
import '../../../l10n/app_localizations.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return FeaturePlaceholderView(
      icon: Icons.analytics_outlined,
      title: l10n.analyticsPlaceholderTitle,
      body: l10n.analyticsPlaceholderBody,
      actionLabel: l10n.comingSoon,
    );
  }
}
