import 'package:flutter/material.dart';

import '../../../core/widgets/feature_placeholder_view.dart';
import '../../../l10n/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return FeaturePlaceholderView(
      icon: Icons.person_outline,
      title: l10n.profilePlaceholderTitle,
      body: l10n.profilePlaceholderBody,
      actionLabel: l10n.comingSoon,
    );
  }
}
